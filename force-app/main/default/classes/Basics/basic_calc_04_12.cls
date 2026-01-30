public class basic_calc_04_12
{
    // Miss .Calculator
    Public Integer Num1 {get; set;}
    Public Integer Num2 {get; set;}
    Public Integer Result {get; set;}
    Public String Choice {get; set;}
    
    
    // Area Calc
    
    Public Decimal Height {get; set;}
    Public Decimal Height1 {get; set;}
    Public Decimal Length {get; set;}
    Public Decimal Breadth {get; set;}
    Public Decimal Base {get; set;}
    Public Decimal Base1 {get; set;}
    Public Decimal Base2 {get; set;}
    Public Decimal AreaResult {get; set;}
    Public String Operation {get; set;}
    
    
    Public void basicCalc()
    {
        If(Choice=='Addition')
        {
            Result = Add2num();
        }
        else If(Choice=='Subtraction')
        {
           Result = Sub2num();
        }
        else If(Choice=='Multiplication')
        {
            Result = Multiplication2num();
        }
        else If(Choice=='Division')
        {
           Result = Division2num();
        }
        else
        {
            Result = 0;
        }
    }
    
    Integer Add2num()
    {
        Return Num1 + Num2;
    }
    
    Integer Sub2num()
    {
        Return Num1 - Num2;
    }
    
    Integer Multiplication2num()
    {
        Return Num1 * Num2;
    }
    
    Integer Division2num()
    {
        Return Num1 / Num2;
    }
    
    // Area Calccc
    
    public void AreaCalculator()
    {
        if (Height == null) Height = 0;
        if (Length == null) Length = 0;
        if (Breadth == null) Breadth = 0;
        if (Base1 == null) Base1 = 0;
        if (Base2 == null) Base2 = 0;
        
        if(Operation == 'Traingle')
        {
            AreaResult = areaTraingle();
        }
        else if(Operation == 'Rectangle')
        {
           AreaResult = areaRectangle();
        }
        else if(Operation == 'Trapezium')
        {
           AreaResult = areaTrapezium();
        }
        else
        {
            AreaResult = 0;
        }
    }
    
    Decimal areaTraingle()
    {
        return (Base * Height1) / 2;
    }
    Decimal areaRectangle()
    {
        return  Length * Breadth;
    }
    Decimal areaTrapezium()
    {
        return ((Base1 + Base2) * Height) / 2;
    }

}