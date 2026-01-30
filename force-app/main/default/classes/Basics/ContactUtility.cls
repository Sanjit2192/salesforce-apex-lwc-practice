public class ContactUtility {
    public static void viewContacts(){
        List<Contact> C = [Select id,FirstName,LastName,Phone,Email,Fax,MailingCity FROM Contact];
        Integer Count = C.Size();
            System.Debug('Total Number Of Account in the System : '+Count);
        
        For(Contact Cont : C){
            String FullName = 'First Name : '+ Cont.FirstName + ' , Last Name : ' + Cont.LastName;
            System.Debug(FullName);
        }
    }
}