public class Ap_2101_eg1_Pass_GenerateReciept implements Queueable
{
    Private Map<id,Passenger__c> passengerMap = new Map<id,Passenger__c >();
    
    Public Ap_2101_eg1_Pass_GenerateReciept(Map<Id,Passenger__c> newMap)
    {
        this.passengerMap = newMap;
    }
 
    Public Void execute(QueueableContext QC)
    {
        List<Fee_and_Payments__c> fees_to_insert = new List<Fee_and_Payments__c>();
        
        for(Passenger__c P : passengerMap.Values())
        {
             if(P.Registration_Fee__c != Null && P.Registration_Fee__c > 0)
            {
                Fee_and_Payments__c newReciept = New Fee_and_Payments__c();
                newReciept.Passenger__c = P.Id;
                newReciept.Payment_Mode__c ='Upi';
                newReciept.Amount__c = P.Registration_Fee__c;
            
                fees_to_insert.add(newReciept);
            }
        }
        
        if(!fees_to_insert.isEmpty())
        {
            Database.insert(fees_to_insert,false);
        } 
        
        // way 2
        
       /* List<Fee_and_Payments__c> fees_to_insert = new List<Fee_and_Payments__c>();
        
        for(Id I : newMap.keySet())
        {
            // Passenger__c P = newMap.get(I);
            
             if(newMap.get(I).Registration_Fee__c != Null && newMap.get(I).Registration_Fee__c > 0)
             {
                Fee_and_Payments__c newReciept = New Fee_and_Payments__c();
                newReciept.Passenger__c = I;
                newReciept.Payment_Mode__c ='Upi';
                newReciept.Amount__c = newMap.get(I).Registration_Fee__c;
            
                fees_to_insert.add(newReciept);
             }
        }
        
        if(!fees_to_insert.isEmpty())
        {
            Database.insert(fees_to_insert,false);
        } */
        
    }
    
}