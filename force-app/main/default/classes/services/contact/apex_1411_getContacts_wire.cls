public with sharing class apex_1411_getContacts_wire 
{
   @AuraEnabled(cacheable=true)
   
   public static List<Contact> getContacts(String searchTXT)
   {
    String st=  '%' + searchTXT + '%';
    List<Contact> allCon = [Select Id, FirstName, LastName, Email, Phone, Fax, MailingCity, MailingCountry, Description From Contact Where LastName LIKE : st] ;
    Return allCon;
 
   }
}