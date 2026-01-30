public class ContactWrapper_1612
{
    @AuraEnabled public string accountName;
    @AuraEnabled public string contactName;
    @AuraEnabled public boolean isSelected;
    
    public ContactWrapper_1612(String accountName, String contactName, Boolean isSelected)
    {
        this.accountName = accountName;
        this.contactName = contactName;
        this.isSelected = isSelected;
    }

}