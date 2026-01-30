public with sharing class apex_eg2_CSC_Impera_createRecord
{
    @AuraEnabled
    public static string createLead(String firstName, String lastName, String company, String phone, String email, String title, String rating)
    {
        Lead ld = new Lead();
        ld.FirstName = firstName;
        ld.LastName = lastName;
        ld.Company = company;
        ld.Phone = phone;
        ld.Email = email;
        ld.Title = title;
        ld.Rating = rating;

        Insert ld;

        return ld.Id;
    }
}