public class Apex_0801_Eg1_QueueableApex Implements Queueable
{

    Public Void Execute(QueueableContext QC)
    {
        Apex_2312_Eg1_SendEmailAgain mail = new Apex_2312_Eg1_SendEmailAgain();
        mail.EmailAdd ='sanjitlokare143@gmail.com';
        mail.EmailSubject='Hi Good Morning';
        mail.EmailBody ='THis Emails is sent via ASYNC Queue By Queueable APex';
        mail.sendEmail();
    }
}