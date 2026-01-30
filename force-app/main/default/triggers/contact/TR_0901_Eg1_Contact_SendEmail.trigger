trigger TR_0901_Eg1_Contact_SendEmail on Contact (before insert, after insert, before update, after update, before delete, after delete, after undelete) 
{
    
    if(trigger.isBefore == true && trigger.isInsert == true)     //  before insert...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From Before insert trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    
    if(trigger.isAfter == true && trigger.isInsert == true)     //  After insert...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From After insert trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    if(trigger.isBefore == true && trigger.isUpdate == true)     //  before Update...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From Before  Update trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    if(trigger.isAfter == true && trigger.isUpdate == true)     //  After update...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From After Update trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    if(trigger.isBefore == true && trigger.isDelete == true)     //  before Delete...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From Before Delete trigger';
        EM.EmailBody = 'This Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    if(trigger.isAfter == true && trigger.isDelete == true)     //  After Delete...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From After Delete trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }
    
    if(trigger.isAfter == true && trigger.isUndelete == true)     //  After Undelete...
    {
        Apex_2312_Eg1_SendEmailAgain  EM = new Apex_2312_Eg1_SendEmailAgain();
        EM.EmailAdd ='sanjitlokare143@gmail.com';
        Em.EmailSubject = 'Good Morning - From After Undelete trigger';
        EM.EmailBody = 'THis Email Is generated due to triggers..................';
        Em.sendEmail();
    }

}