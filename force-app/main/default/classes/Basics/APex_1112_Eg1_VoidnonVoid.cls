public class APex_1112_Eg1_VoidnonVoid
{   
    // write an apex code to create contact and account and link them
    
    
    Public static String AccName       {get; set;}
    Public static String ConLastName   {get; set;}
    Public static String ConEmail      {get; set;}
    Public static String Choice        {get; set;}
    
    Public static void MainWaiter()
    {
        if(String.isBlank(Choice))
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please Select Correct Option'));
        }
        
        if(Choice == 'A')
        {
            String accId =CreateAcc();
            if(accId != Null){
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, ' Account Created Successfully with ID ' + accId ));
            }
        }
        
        else if(Choice == 'C')
        {
            String contId = CreateCont();
            if(contId != NULL)
            {
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Contact Created Successfully with ID ' + contId));
            }
        }
        
        else if(Choice == 'ACL')
        {
            if(String.isBlank(AccName) || String.isBlank(ConLastName))
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Both Account Name and Contact Last Name are required for linking.'));
            }
            String contId = CreateAccContLink();
            if(contId != Null)
            {
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Account and Contact created & linked. Contact Id: ' + contId));
            }
        }
    }
    
    // create Account
    
    static String CreateAcc()
    {
        String Msg;
        
        Try
        {
            Account A = New Account();
            A.Name=AccName;
            Insert A;
            
            Msg = A.id;
        }
        Catch(Exception E)
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Account Is Not created successfully' + E.getMessage()));
            Msg = E.getMessage();
        }
        
        return Msg;
    }
    
    // Create Contact
    
    static String CreateCont()
    {
        String Msg;
        
        Try
        {
            Contact C = New Contact();
            C.LastName = ConLastName;
            C.Email= ConEmail;
            Insert C;
            
            Msg = C.id;
        }
        Catch(Exception E)
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.SEVERITY.ERROR, 'Contact Is Not created successfully' + E.getMessage()));
            Msg = E.getMessage();
        }
        return Msg;
    }
    
    static String CreateAccContLink()
    {
        String Msg;
        
        Try
        {
            Contact C = New Contact();
            C.LastName = ConLastName;
            C.Email= ConEmail;
            C.AccountId = CreateAcc();
            Insert C;
            
            Msg = C.id;
        }
        Catch(Exception E)
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Account and Contact creation & linked is Failed.' + E.getMessage() ));
            Msg = E.getMessage();
        }
        return Msg;
    }
}