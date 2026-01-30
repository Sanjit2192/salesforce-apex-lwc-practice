public class Apex_0701_Eg2_ScheduleApex_Insertion Implements Schedulable
{

    Public Void Execute(SchedulableContext SC)
    {
        Apex_0601_Eg2_BatchApex_Insertion LeadInsertion = new Apex_0601_Eg2_BatchApex_Insertion(100);
        
        Database.ExecuteBatch(LeadInsertion);
    }
}