public class AreaCalclator_03_12 {
    
    Public Integer LENGHT_B1;
    Public Integer Breadth_B2;
    Public Integer Height;
    Public String Choice;
    Public String Msg;
    
    Decimal Result;
    
    
    Public Void CalulateArea()
    {
        If(Choice == 'Rectangle'){
            AreaOfRectangle();
        }
        else If(Choice == 'Trapezium')
        {
            AreaOfTrapezium();
        }
        else If (Choice == 'Triangle')
        {
            AreaOfTriangle();
        }
        Else
        {
            Msg = 'Select Valid Choice ';
        }
        
    }
    
    void AreaOfTrapezium()
    {
        If(LENGHT_B1 == Null || Breadth_B2 == Null || Height == Null )
        {
            Msg = 'Enter Valid Inputs';
        }
        else
        {
            Result = 0.5 * (LENGHT_B1 + Breadth_B2) * Height;
        }
    }
    
    void AreaOfRectangle()
    {
        If(LENGHT_B1 == Null || Breadth_B2 == Null)
        {
            Msg = 'Enter Valid Inputs';
        }
        Else
        {
            Result = LENGHT_B1 * Breadth_B2;
        }
        
    }
    
    void AreaOfTriangle()
    {
        If(LENGHT_B1 == Null || Height == Null)
        {
            Msg = 'Enter Valid Inputs';
        }
        Else
        {
            Result = 0.5 * LENGHT_B1 * Height;
        }
    }
    

}