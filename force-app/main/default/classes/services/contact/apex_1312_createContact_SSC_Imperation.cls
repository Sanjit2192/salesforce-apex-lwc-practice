public with sharing class apex_1312_createContact_SSC_Imperation 
{
    @AuraEnabled
    public static string createContact(String Fname,String LName, String Email,String Phone)
    {
        String Msg;
        try 
        {
            Contact C = New Contact();
            C.FirstName = Fname;
            C.LastName = LName;
            C.Email = Email;
            C.Phone = Phone;

            Insert C;

            Msg='Wowww!!!! Contact Created Succesfully and contact id is  , ' + C.Id;
            
        } 
        catch (Exception e)
        {
            Msg='OOOOOPS !!! Contact Not created successfully and the ERROR is : ' + e.getMessage() ;
        }

        Return Msg;
    }
}