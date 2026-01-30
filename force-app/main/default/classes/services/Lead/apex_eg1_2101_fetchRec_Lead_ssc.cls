public with sharing class apex_eg1_2101_fetchRec_Lead_ssc 
{
    @AuraEnabled(cacheable = true)
    public static list<Lead> getRecord(String searchtext) 
    {
        String text = '%' + searchtext + '%';

        return [Select Id, Name, Title, Company, Email, Status, Phone From Lead Where Name Like : text];
    }
}