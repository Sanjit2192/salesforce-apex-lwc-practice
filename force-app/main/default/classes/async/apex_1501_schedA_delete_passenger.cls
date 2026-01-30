public class apex_1501_schedA_delete_passenger Implements Schedulable 
{
    Public Void Execute(SchedulableContext sc)
    {
        apex_1511_batchA_delete_passenger ss = new apex_1511_batchA_delete_passenger();
        Database.ExecuteBatch(ss);
        
    }

}