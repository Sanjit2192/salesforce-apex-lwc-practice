public class Apex_0701_Eg1_FutureApex
{
    @future
    Public Static Void Method1()     // ASynchronous
    {
        System.Debug('Method 1 ----> Good Morning');
        System.Debug('Method 1 ----> Good Morning');
        System.Debug('Method 1 ----> Good Morning');
    }
    
    
    Public Static Void Method2()      // ASynchronous
    {
        System.Debug('Method 2 ----> Good Afternnon');
        System.Debug('Method 2 ----> Good Afternnon');
        System.Debug('Method 2 ----> Good Afternnon');
    }
    
    
    Public Static Void Method3()       // ASynchronous
    {
        System.Debug('Method 3 ----> Good Evening');
        Method1();
        System.Debug('Method 3 ----> Good Evening');
        Method2();
        System.Debug('Method 3 ----> Good Evening');
    }
}