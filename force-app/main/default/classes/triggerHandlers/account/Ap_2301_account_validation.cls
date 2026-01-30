public class Ap_2301_account_validation 
{
    // validate the Annual revenue of account 
    
    Public static void validateAccount(List<Account>newList)
    {
        for(Account A : newList)
        {
            if(A.AnnualRevenue >= 1000000)
            {
                A.Rating = 'Hot';
            }
        }
    }
    
    // prevent from delete if industry is "banking"
    
    Public static void validateIndustryAcc(List<Account>oldList)
    {
        for(Account A : oldList)
        {
            if(A.Industry == 'Banking')
            {
                A.addError('Banking Accounts cannot be deleted for audit reasons.');
            }
            
        }
    }
   
}