public class Apex_0601_Eg2_ScheduleApex Implements Schedulable
{

    Public Void execute(SchedulableContext SC)
    {
        Apex_0201_Eg2_BatchApex ss= new Apex_0201_Eg2_BatchApex();
        Database.ExecuteBatch(ss);
    }
}