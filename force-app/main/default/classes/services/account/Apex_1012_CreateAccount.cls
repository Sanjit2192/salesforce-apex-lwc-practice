public class Apex_1012_CreateAccount 
{
    Public String Name  {get; set;}
    Public String Phone  {get; set;}
    Public String Rating  {get; set;}
    Public String Industry  {get; set;}
    
    Public String Msg  {get; set;}
    
    public void createAccount()
    {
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
    }

}