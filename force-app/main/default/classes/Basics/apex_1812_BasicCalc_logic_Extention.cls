public class apex_1812_BasicCalc_logic_Extention 
{
    public Integer Num1      {get; set;}
    public Integer Num2      {get; set;}
    
    public Decimal Result    {get; set;}
    
    public String Choice     {get; set;}
    
    public Account acc;
    
    
     //  Mandatory Parameterized Constructor
    public apex_1812_BasicCalc_logic_Extention(ApexPages.StandardController sc)
    {
        acc= (Account) sc.getRecord();
    }
    
      // Custom logic method
    
    Public Void calcResult()
    {
        If(Choice =='Addition')
        {
            calcSum();
        }
        else if(Choice == 'Subtraction')
        {
            calcSubtra();
        }
        else if(Choice == 'Multiplication')
        {
            calcMultiply();
        }
        else if(Choice == 'Division')
        {
            calcDivision();
        }
        else
        {
            Result = 0;
        }
    }
    
    void calcSum()
    {
        Result = Num1 + Num2;
    }
    
    void calcSubtra()
    {
        Result = Num1 - Num2;
    }
    
    void calcMultiply()
    {
        Result = Num1 * Num2;
    }
    
    void calcDivision()
    {
        Result = Num1 / Num2;
    }

}