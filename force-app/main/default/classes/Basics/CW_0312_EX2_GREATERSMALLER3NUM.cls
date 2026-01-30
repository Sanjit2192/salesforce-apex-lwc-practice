public class CW_0312_EX2_GREATERSMALLER3NUM 
{
     Public Integer Num1;   
     Public Integer Num2;
     Public Integer Num3;
     Public String choice;
    
    Public Void Method()
    {
       If  (choice =='greater')
        {
          CalGreater();  
        }
        Else If (choice =='Smaller')
        {
          CalSmaller();  
        }
        Else
        {
            System.debug('I Love u sir');
        }
    }
    Void CalGreater()
    {
       If (Num1 > Num2 && Num1 > Num3)
       {
           System.Debug('The greater Number is' + Num1);
       }
        Else If (Num2 > Num1 && Num2 > Num3)
        {
          System.Debug('The greater Number is' + Num2);  
        }
        Else
        {
          System.Debug('The greater Number is' + Num3);  
        }
    }
    Void CalSmaller()
    {
      If (Num1 < Num2 && Num1 < Num3)
       {
           System.Debug('The Smaller Number is' + Num1);
       }
        Else If (Num2 < Num1 && Num2 < Num3)
        {
          System.Debug('The Smaller Number is' + Num2);  
        }
        Else
        {
          System.Debug('The Smaller Number is' + Num3);  
        }  
    }
}