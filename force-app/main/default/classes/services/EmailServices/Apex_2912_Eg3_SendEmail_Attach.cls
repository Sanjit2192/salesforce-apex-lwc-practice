public class Apex_2912_Eg3_SendEmail_Attach {

    @AuraEnabled
    public static String sendEmail(String toAddresses,String subject,String body,Id contentDocumentId)
    {
        try {

            if (String.isBlank(toAddresses) || String.isBlank(subject)) {
                return 'To Address and Subject are mandatory.';
            }

            if (contentDocumentId == null) {
                return 'Please upload a file before sending email.';
            }

            List<ContentVersion> cvList = [SELECT Title, VersionData, FileExtension FROM ContentVersion WHERE ContentDocumentId = :contentDocumentId AND IsLatest = true LIMIT 1];

            if (cvList.isEmpty()) {
                return 'Uploaded file not found.';
            }

            ContentVersion cv = cvList[0];

            Messaging.EmailFileAttachment attach = new Messaging.EmailFileAttachment();
            attach.setFileName(cv.Title + '.' + cv.FileExtension);
            attach.setBody(cv.VersionData);
            attach.setContentType('application/pdf');

            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();

            mail.setToAddresses(new List<String>{ toAddresses });
            mail.setSubject(subject);
            mail.setHtmlBody(body +'<br/><br/><b>Regards</b><br/>Batch OF171<br/>Sanjit Lokare');
            
            mail.setFileAttachments( new List<Messaging.EmailFileAttachment>{ attach } );

            Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ mail } );

            return 'Email sent successfully.';

        } catch (Exception e) {
            return 'Email failed : ' + e.getMessage();
        }
    }
}