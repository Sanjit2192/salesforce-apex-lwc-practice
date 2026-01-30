public class Apex_0901_Eg1_ScheduleA_UpdateDHI implements Schedulable 
{
    Public Void Execute(SchedulableContext SC)
    {
        Apex_0901_Eg1_BatchA_UpdateDHI updateDHIField = new Apex_0901_Eg1_BatchA_UpdateDHI();
        
        Database.ExecuteBatch(updateDHIField);
    }

}