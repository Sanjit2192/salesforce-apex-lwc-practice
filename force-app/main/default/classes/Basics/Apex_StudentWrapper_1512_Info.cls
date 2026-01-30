public with sharing class Apex_StudentWrapper_1512_Info
 {
    @AuraEnabled(Cacheable= true)
    public static List<StudentWrapper_1512_Info> addEmployeDetails(String FirstName, String MiddleName, String LastName,String PhoneNumber,String Email,String City,String State,Boolean indianCitizen,List<StudentWrapper_1512_Info> existingList)
    {
       if(existingList == null)
       {
        existingList = new List<StudentWrapper_1512_Info>();
       }

       StudentWrapper_1512_Info applicant = New StudentWrapper_1512_Info(FirstName,MiddleName,LastName,PhoneNumber,Email,City,State,indianCitizen);

       existingList.add(applicant);

       Return existingList;

    }
}