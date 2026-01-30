public class Apex_0801_Eg2_QueueableApex Implements Queueable
{
    Public Void Execute(QueueableContext QC)
    {
        // 01. Call Apex Batch
        
        Apex_0501_Eg1_BatchApex BA = new Apex_0501_Eg1_BatchApex();
        Database.ExecuteBatch(BA);
        
        // 02. Call Schedule Batch
        
        Apex_0601_Eg1_ScheduleApex SA = New Apex_0601_Eg1_ScheduleApex();
        String crn = '00 45 21 08 01 ? 2026';
        System.Schedule('Happy BDAY' , crn, SA);
        
        
    }

}