public class Apex_0601_Eg1_ScheduleApex Implements Schedulable
{
    Public Void execute(SchedulableContext EFG)
    {
        Apex_2312_Eg1_SendEmailAgain Em =  New Apex_2312_Eg1_SendEmailAgain();
        
        Em.EmailAdd = 'sanjitlokare143@gmail.com';
        Em.EmailSubject ='Happy New Year 2026....';
        Em.EmailBody ='<b>Hello,</b> <p></p> <b>HAPPY NEW YEAR 2026</b> <p></p><b>Batch OF 171</b> <p></p> <b>Sanjit Lokare</b>';
        Em.sendEmail();
    }
}