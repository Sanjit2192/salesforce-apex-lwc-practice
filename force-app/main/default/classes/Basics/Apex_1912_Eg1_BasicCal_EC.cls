public class Apex_1912_Eg1_BasicCal_EC 
{
    public Integer Num1     {get; set;}
    public Integer Num2     {get; set;}
    
    public Integer Result     {get; set;}
    
    public String Choice     {get; set;}
    
    Public Contact cont;
    public String Msg     {get; set;}
    
    
    Public Apex_1912_Eg1_BasicCal_EC(ApexPages.StandardController sc)
    {
        cont =(Contact) sc.getRecord();
    }
    
    Public Void SaveConRecord()
    {
        try
        {
            UPDATE cont;
            Msg = 'WOW.... Contact Updated succesfully';
        }
        catch(Exception E)
        {
            Msg='OOPS!!! Contact Failed to Update due to '+ E.getMessage();
        }
    }
    
    
    Public Void calcResult()
    {
       if(Choice == 'Additon')
       {
         calcAdd();
       }
       else if(Choice=='Subtraction')
       {
         calcSub();
       }
       else if(Choice=='Multiplication')
       {
         calcMultiply();
       }
       else if(Choice=='Division')
       {
         calcDivide();
       }
        else
       {
         Result = 0;
       }
        
    }
    
    
    void calcAdd()
    {
        Result= Num1 + Num2;
    }
    
        void calcSub()
    {
        Result= Num1 - Num2;
    }
    
        void calcMultiply()
    {
        Result= Num1 * Num2;
    }
    
        void calcDivide()
    {
        Result= Num1 / Num2;
    }
    
    
    

}