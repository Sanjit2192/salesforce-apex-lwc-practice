public class Create_Account_02_12 {
    
    Public  void CreateAccount()
    {
        
        List <Account> AllAccounts = New List<Account> {};
            
            
        Account A1 = New Account(Name = 'A1 Technology',Phone = '789456134',Industry = 'Banking');
        Account A2 = New Account(Name = 'A2 Technology',Phone = '789456134',Industry = 'Banking');
        Account A3 = New Account(Name = 'A3 Technology',Phone = '789456134',Industry = 'Banking');
        Account A4 = New Account(Name = 'A4 Technology',Phone = '789456134',Industry = 'Banking');
        Account A5 = New Account(Name = 'A5 Technology',Phone = '789456134',Industry = 'Banking');
        Account A6 = New Account(Name = 'A6 Technology',Phone = '789456134',Industry = 'Banking');
        Account A7 = New Account(Name = 'A7 Technology',Phone = '789456134',Industry = 'Banking');
        Account A8 = New Account(Name = 'A8 Technology',Phone = '789456134',Industry = 'Banking');

        
        AllAccounts.Add(A1);
        AllAccounts.Add(A2);
        AllAccounts.Add(A3);
        AllAccounts.Add(A4);
        AllAccounts.Add(A5);
        AllAccounts.Add(A6);
        AllAccounts.Add(A7);
        AllAccounts.Add(A8);
        
        Insert AllAccounts;
    }
    
    Public void InsertAccounts()
    {
        Integer Num = 100;
        
        Integer Start =1;
        List <Account> NewListAccount = New List<Account>();
        
        While(Start <= Num)
        {
            Account Acc = New Account();
            Acc.Name = 'Iskcon ' + Start + 'Temple';
            Acc.Phone = '7458963217';
            Acc.Industry = 'Entertainment';
            Acc.Type = 'Prospect';
            Acc.Rating ='Hot';
            
            NewListAccount.Add(Acc);
            Start++;
        }
        Insert NewListAccount;
        System.debug('Account Created succesfully....');
        
        For(Account a :NewListAccount){
            System.debug('Created Account Id: ' + a.Id);
        }
    }
}