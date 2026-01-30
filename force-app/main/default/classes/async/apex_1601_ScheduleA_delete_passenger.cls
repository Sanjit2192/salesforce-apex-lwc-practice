public class apex_1601_ScheduleA_delete_passenger Implements Schedulable
{
    Public Void execute(SchedulableContext sc)
    {
        apex_1601_BatchA_delete_passenger ss = new apex_1601_BatchA_delete_passenger();
        Database.executeBatch(ss);
    }

}