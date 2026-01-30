public class Beginner_Level_Apex_Programs 
{
    // Sum of Even Numbers
    
    public  static Integer sumOfEvenNum(Integer N)
    {
        Integer Sum=0;
        for(integer i=0; i<=N; i+=2)
        {
            sum +=i;
        }
        System.Debug(Sum);
        return Sum;    
    }
    
    
    // Factorial of a Number
    
    Public Static Integer findFactorial(Integer N)
    {
        Integer fact=1;
        for(Integer i=1; i<=N; i++)
        {
            fact *= i;
        }
        System.Debug(fact);
        return fact;
    }
    
    // Factorial of a Number print serries
    
    Public Static Integer seriesFactorial(Integer N)
    {
        Integer fact=1;
        String output='';
        for(integer i = N; i >= 1; i--){
            fact *= i;
            output += i + ' ';
        }
        System.Debug(output + ' : '+ fact);
        
        return(fact);
    }
    
    // prime numbers
    
    public static void calcPrimeNum(Integer N)
    {
        Boolean isPrime = true;
        
        if(N <= 1)
        {
            isPrime =  false;
        }
        String output='1 ';
        Integer sum=0;
        
        for(Integer i =2; i < Math.sqrt(N); i++){
            if(Math.mod(N,i) == 0){   // used mod operator beacuase % is not suppoerted in APEX and Math.mod(dividend,divisor) also return reamainder .
                isPrime = false;
                sum += i;
                output += i +' ';
                
            }
        }
         System.debug(output + ' : ' + sum);
         System.debug(N + ' is prime? ' + isPrime);
    }
    
    
    
    
        
        
        
        
        
    
    
    
    
    
    
    
    
    
    
    
    
    
}