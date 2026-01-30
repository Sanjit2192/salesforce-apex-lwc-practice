public virtual class AC_0812_GratorSmaller3Num extends AC_0812_Add2Num
{
 
    Public Integer N1   {get; set;}
    Public Integer N2   {get; set;}
    Public Integer N3   {get; set;}
    Public Integer Result1   {get; set;}
    
    Public void gratornum(){
        If(N1 >= N2 && N1 >=N3)
        {
            Result1 = N1;
        }
        else if(N2>=N1 && N2 >=N3)
        {
            Result1= N2;
        }
        else
        {
            Result1 = N3;
        }
    }
}