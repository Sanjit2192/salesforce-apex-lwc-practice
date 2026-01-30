public class Contact_Wrapper_Controller_1612
{
    @AuraEnabled
    public  list<ContactWrapper_1612> getContacts()
    {
        List<ContactWrapper_1612> wrapList = new list<ContactWrapper_1612>();
        
        List<Contact> conList = [Select Name,Account.Name from Contact limit 5];
        
        for(contact c : conList)
        {
            String accountName = c.Account != null ? c.Account.Name : 'no Account'; 
            ContactWrapper_1612 ConObejct = New ContactWrapper_1612(accountName,c.Name,false);

            wrapList.add(ConObejct);
        }
        System.Debug(wrapList);
        Return wrapList; 
    }
}