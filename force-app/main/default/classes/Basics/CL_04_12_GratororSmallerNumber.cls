public class CL_04_12_GratororSmallerNumber {
    
    @AuraEnabled
    Public static String gratorSmaller(Integer Num1,Integer Num2,Integer Num3)
    {
        String Result;
        
        If(Num1 >= Num2 && Num1 >= Num3)
        {
            Result = 'grator Number is : ' + Num1;
        }
        else if(Num2 >= Num1 && Num2 >= Num3)
        {
            Result = 'grator Number is : ' + Num2;
        }
        else
        {
            Result = 'grator Number is : ' + Num3;
        }
        
        return Result;
    }

}