public  class Create_Account_03_12 
{
    Public String AccName {get; set;}
    Public String AccPhone {get; set;}
    Public String AccIndustry {get; set;}
    Public String AccRating {get; set;}
    Public String AccDescription {get; set;}
    Public String AccFax {get; set;}
    Public String AccType {get; set;}
    Public String Msg {get; set;}
    public Boolean showSuccess { get; set; }
    
    Public Void CreateAccount()
    {
        if(String.isBlank(AccName))
        {
            ApexPages.addMessage(new ApexPages.Message(
               ApexPages.Severity.ERROR, 'Account Name is Required.'));
        }
        
        Try
        {
            Account A = New Account();
            A.Name = AccName;
            A.Phone = AccPhone;
            A.Industry = AccIndustry;
            A.Rating = AccRating;
            A.Fax= AccFax;
            A.Type= AccType;
            A.Description = AccDescription;
            Insert A;
            
            ApexPages.AddMessage(new ApexPages.Message(
                ApexPages.Severity.CONFIRM,'Account Created Succesfully. Id : ' + A.Id));
            
            AccName = AccPhone = AccIndustry = AccRating = AccDescription = AccFax = AccType = null;
            showSuccess = true;
        }
        
        Catch(DMLException E)
        {
           ApexPages.AddMessage(new ApexPages.Message(
                ApexPages.Severity.ERROR, 'DML Error' + E.getMessage())); 
        }
        
        Catch(Exception E)
        {
            ApexPages.AddMessage(new ApexPages.Message(
                ApexPages.Severity.ERROR, 'Unexpected Error : ' + E.getMessage()));
        }
        
    }
}