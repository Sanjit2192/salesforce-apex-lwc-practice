public class AC_0812_SumEvenNum extends AC_0812_GratorSmaller3Num
{

    Public Integer Num   {get; set;}
    Public Integer Res   {get; set;}
    
    Public void SumEven()
    {
        Integer Count =0;
        Res =0;
        
        While(Count <=Num)
        {
            Res = Res + Count;
            Count = Count +2;
        }
    }
}