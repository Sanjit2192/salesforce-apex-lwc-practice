public class Sum_Of_Even_Odd_Upto_N 
{
     Integer Start;
     Integer Num = 10;
     Integer Result;
     String Choice ;
    
    Public void Calculatechoice()
    {
        If(Choice == Null || Choice == '' || Num == null)
        {
            System.Debug('Please Enter All the required data before procedding');
        }
        Else If(Choice =='Even' || Choice =='EvenNumber' || Choice =='Even Number')
        {
        SumEvenNumber();
        }
        Else If(Choice == 'Odd' || Choice =='OddNumber' || Choice =='Odd Number')  
        {
        SumOddNumber();
        }
        Else
         {
            System.debug('Invalid Choice');
        }
    } 
    
    
    Void SumEvenNumber()
    {
        Start = 0;
        Result = 0;
        
        While(Start <= Num)
        {
        Result = Result + Start;
        Start = Start + 2;
         }
        System.Debug('The Sum Of the Even Number Up to ' + Num + ' is : ' + Result);
    }
    
    
     Void SumOddNumber()
    {
        Start = 1;
        Result = 0;
        
        While(Start <= Num)
        {
        Result = Result + Start;
        Start = Start + 2;
        }
        System.Debug('The Sum Of the Odd Number Up to : ' + Num + ' is : ' + Result);
    }
}