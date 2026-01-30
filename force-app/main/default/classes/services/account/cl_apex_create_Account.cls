public with sharing class cl_apex_create_Account {

    @AuraEnabled
    public static string AccountCreate(String AccName,String AccPhone,String Accrating, String AccDesc,String AccIndustry)
    {
        String msg;
        try
        {
            Account A = New Account();
            AccName ='Bhagavat Gita';
            AccPhone='7894562357';
            Accrating='hot';
            AccIndustry='Banking';
            AccDesc='Create Using Apex Inn LWC';
            INSERT A;

            msg='Woww!!!! Account created succesfully';



        } 
        catch (Exception e) 
        {
            msg='oooppss!!! Account Not created Succesfully' + e.getMessage();
        }
        return msg;
    }
    
}