public class apex_1812_Eg1_createAccount_With_Const 
{
    // Sobject Data Type
    
    public Contact C   {get; set;}
    
    Public String Msg    {get; set;}
    
    
    
    public apex_1812_Eg1_createAccount_With_Const()
    {
        C = New Contact();
    } 
    
    public void createContact()
    {
        try
        {
            Insert C;
            
            Msg ='Wow!!!!! Contact Created Successfully and thier Id is :' + C.Id;
        }
        Catch(Exception E)
        {
            Msg = 'OOPS!!! Contact is Not created successfully due to : ' +E.getMessage();
        }
    }

}