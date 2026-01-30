public class Apex_1012_CreateAccount_eg2
{
    
    

    @AuraEnabled
    Public Static String createAccount(String Name,String Phone, String Industry, String Rating){
        String Msg;
        
        try
        {
            Account A = New Account();
            A.Name = Name;
            A.Phone = Phone;
            A.Rating=Rating;
            A.Industry= Industry;
            
            Insert A;
            
            Msg ='WOW !!!!! Account Created Succesfully ' + A.Id;
        }
        Catch(Exception E)
        {
            Msg='OOPS!!!! Account is Not created Successfully due to : ' +E.getMessage(); 
        }
        return Msg;
    }
}