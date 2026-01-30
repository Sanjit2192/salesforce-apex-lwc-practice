public with sharing class StudentWrapper_1512_Info
 {
    @AuraEnabled Public String FirstName;
    @AuraEnabled Public String MiddleName;
    @AuraEnabled Public String LastName;
    @AuraEnabled Public String PhoneNumber;
    @AuraEnabled Public String Email;
    @AuraEnabled Public String City;
    @AuraEnabled Public String State;
    @AuraEnabled Public Boolean indianCitizen;

    Public StudentWrapper_1512_Info(String FirstName, String MiddleName, String LastName,String PhoneNumber,String Email,String City,String State,Boolean indianCitizen)
    {
        this.FirstName = FirstName;
        this.MiddleName = MiddleName;
        this.LastName = LastName;
        this.PhoneNumber= PhoneNumber;
        this.Email = Email;
        this.City = City;
        this.State= State;
        this.indianCitizen = indianCitizen;
    }
  
}