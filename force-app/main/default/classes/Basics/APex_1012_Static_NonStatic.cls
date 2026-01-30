public class APex_1012_Static_NonStatic
{
    Public Static Integer X =10;
    Public Integer Y =10;
    
    Public Static void ABC(Integer Z)
    {
        X= X+Z;

        System.debug(X);
          
    }
    Public void EFG(Integer Z)
    {
        
        Y =Y+Z;
        System.debug(Y);
        // ABC();    // Error - Not static method cannot be called in static method
    }

}