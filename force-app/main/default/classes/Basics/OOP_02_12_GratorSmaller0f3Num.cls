public class OOP_02_12_GratorSmaller0f3Num 
{
    
    @future
    Public Static Void ChoiceSelect(Integer M,Integer N,Integer O,String C)
    {
        If(C =='Grator' || C =='Grater' || C =='Bigger')
        {
            CalcGrator(M, N, O);
        }
        Else If(C =='Smaller' || C =='Small' || C =='smaler' || C =='little')
        {
            CalcSmaller(M, N, O);
        }
        Else
        {
            System.Debug('Sorry, We dont calculate here, Plase enter valid details');
        }
    }
    
    
    Static Void CalcGrator(Integer X,Integer Y,Integer Z)
    {
        if(X >= Y && X >= Z){
            System.Debug('Grator number Is : ' + X);
        }
        Else If(Y >=X && Y >=Z)
        {
            System.Debug('Grator number Is : ' + Y);
        }
        else
        {
            System.Debug('Grator number Is : ' + Z);
        }
    }
    
    
    Static Void CalcSmaller(Integer A,Integer B,Integer C)
    {
        if(A <= B && A <= C){
            System.Debug('Smaller number Is : ' + A);
        }
        Else If(B <=A && B <=C)
        {
            System.Debug('Smaller number Is : ' + B);
        }
        else
        {
            System.Debug('Smaller number Is : ' + C);
        }
    }
}