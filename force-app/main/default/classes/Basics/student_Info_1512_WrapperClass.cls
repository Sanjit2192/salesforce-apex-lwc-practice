public with sharing class student_Info_1512_WrapperClass {
    @AuraEnabled Public String Name;
    @AuraEnabled Public Integer Age;
    @AuraEnabled Public Date DOB;
    @AuraEnabled Public Decimal Marks;
    @AuraEnabled Public Boolean IndianCitizen;
    @AuraEnabled Public Account Company;
    @AuraEnabled Public List<Contact> Gaurdians;
    @AuraEnabled Public Map<Contact,Account> Gaurdian_Company;

    public  student_Info_1512_WrapperClass(String Name, Integer Age, Date DOB, Decimal Marks, Boolean IndianCitizen, Account Company, List<Contact> Gaurdians, Map<Contact,Account> Gaurdian_Company)
    {
        this.Name = Name;
        this.Age = Age;
        this.DOB = DOB;
        this.Marks = Marks;
        this.IndianCitizen = IndianCitizen;
        this.Company = Company;
        this.Gaurdians = Gaurdians;
        this.Gaurdian_Company = Gaurdian_Company;

    }
}