public class apex_1612_Eg1_CalcAreaOfFigure 
{
    Public figure_1312 fig  {get;set;}   
    
    Public apex_1612_Eg1_CalcAreaOfFigure()
    {
        fig = new figure_1312();
    }
    
    
    Public Void CalcArea()
    {
        if(fig.FigName == 'Rectangle')
        {
            
            CalcAreaRect();
        }
        else if(fig.FigName == 'Traingle')
        {
            CalcAreaTria();
        }
        else if(fig.FigName == 'Trapezium')
        {
            CalcAreaTrape();
        }
        else
        {
            fig.Area = 0;
        }
        
        
    }
    
     void CalcAreaRect()
    {
        fig.Area = fig.Measure1 * fig.Measure2;
        System.debug(fig.Area);
    }
     void CalcAreaTria()
    {
        fig.Area = 0.5 * fig.Measure1 * fig.Measure2;
        System.debug(fig.Area);
    }
     void CalcAreaTrape()
    {
        fig.Area = (0.5 * (fig.Measure1 + fig.Measure2)) * fig.Measure3;
        System.debug(fig.Area);
    }

}