public class A_2201_eg1_Pass_ValidEmail 
{
    // validate the email on passenger
    
    Public static void validateEmail(Map<Id,Passenger__c>newMap, Map<Id, Passenger__c>oldMap)
     {
        for(Passenger__c P : newMap.values())
        {
            Passenger__c oldPass = oldMap.get(P.Id);
            
            if(P.Passenger_Primary_Email__c != oldPass.Passenger_Primary_Email__c )
            {
                if(oldPass.Email_Changed__c == true)
                {
                    P.Passenger_Primary_Email__c.AddError('Email Cannot Be Changed from '+ oldPass.Passenger_Primary_Email__c +' . Only Admin Can change.');
                }
                else
                {
                    P.Email_Changed__c = true;
                }
                
            }
        } 
         
         
         //  way 2 
         
        /* for(Id pId : newMap.keySet())
         {
             if(newMap.get(pId).Passenger_Primary_Email__c != oldMap.get(pId).Passenger_Primary_Email__c && oldMap.get(pId).Passenger_Primary_Email__c != 'no@gmail.com')
             {
                 newMap.get(pId).Passenger_Primary_Email__c.addError('Email Cannot Be Changed!');
             }
         } */
     }

}