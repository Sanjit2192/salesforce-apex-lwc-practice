public class apex_1812_Eg1_createAccount_WO_Const 
{

    public string FirstName    {get; set;}
    public string LastName     {get; set;}
    public string Phone        {get; set;}
    public string Email        {get; set;}
    public string Fax          {get; set;}
    
    
    public string Msg          {get; set;}
    
    public void createContact()
    {
        try
        {
            Contact C= New Contact();
            C.FirstName = FirstName;
            C.LastName = LastName;
            C.Phone = Phone;
            C.Email = Email;
            C.Fax= Fax;
            
            Insert C;
            
            Msg ='Wow!!!!! Contact Created Successfully and thier Id is :' + C.Id;
        }
        Catch(Exception E)
        {
            Msg = 'OOPS!!! Contact is Not created successfully due to : ' +E.getMessage();
        }
    }
    
}