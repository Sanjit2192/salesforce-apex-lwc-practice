public class Apex_2011_Area_Calulator_Practice1 
{
    private static final Decimal PI = Decimal.valueOf('3.141592653589793');
    
    @AuraEnabled
    public Static Decimal AreaCalc(Decimal Num1, Decimal Num2,Decimal Num3,String selectedShape)
    {
        Decimal Result;
        
        if (selectedShape == null) {
            return 0;
        }
        
        If(selectedShape == 'Triangle'){
            Result = AreaTraingle(Num1,Num2);
        }
        else If(selectedShape == 'Rectangle'){
            Result = AreaRectangle(Num1,Num2);
        }
        else If(selectedShape == 'Circle'){
            Result =  AreaCircle(Num1);
        }
        else If(selectedShape == 'Trapezium'){
            Result = AreaTrapezium(Num1,Num2,Num3);
        }
        else If(selectedShape == 'Square'){
            Result = AreaSquare(Num1);
        }
        else{
            Result=0;
        }
        
        Return Result;
    }
    
    
    
    
    
    static Decimal AreaTraingle(Decimal B,Decimal H)
    {
        return 0.5 * B * H;
    }   
    static Decimal AreaRectangle(Decimal L,Decimal Breadth)
    {
        return  Breadth * L;
    }
    static Decimal AreaCircle(Decimal R)
    {
        return PI * R * R;
    }
    static Decimal AreaTrapezium(Decimal B1,Decimal B2,Decimal H)
    {
        return 0.5 * (B1+B2) * H;
    }
    static Decimal AreaSquare(Decimal S1)
    {
        return  S1 * S1;
    }
}