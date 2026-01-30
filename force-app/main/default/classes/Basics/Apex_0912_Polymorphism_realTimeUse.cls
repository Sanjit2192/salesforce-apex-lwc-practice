public class Apex_0912_Polymorphism_realTimeUse 
{

    Public integer Num1 {get; set;}
    Public integer Num2 {get; set;}
    Public integer Num3 {get; set;}
    Public integer Result {get; set;}
    Public String Choice {get; set;}
    
    
    Public void Calculate()
    {
        If(Choice == 'EV'){
            Calculate(Num1);
        }
        else if(Choice == 'GR')
        {
            Calculate(Num1,Num2,Num3);
        }
        else if(Choice == 'Area')
        {
            Calculate(Num1,Num2);
        }
        else
        {
            result=0;
        }
    }
    
    Public Void Calculate(Integer X)
    {
        Integer Count = 0;
        Result = 0;
        
        While(Count <=  X)
        {
            Result = Result + Count;
            Count = Count + 2;
        }
    }
    
    Public Void Calculate(Integer X,Integer Y)
    {
        Result =X * Y;
    }
    
    Public Void Calculate(Integer X,Integer Y,Integer Z)
    {
        If(Num1 >= Num2 && Num1 >= Num3)
        {
            Result =Num1;
        }
        Else if(Num2 >= Num1 && Num2 >= Num3)
        {
             Result =Num2;
        }
        else
        {
             Result =Num3;
        }
    }
    
    
}