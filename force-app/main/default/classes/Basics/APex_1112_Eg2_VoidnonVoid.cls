public class APex_1112_Eg2_VoidnonVoid {
    
    // write a logic to calculate (Num2 + Num2)*(Num1 - Nnum2)  ===> 50+20   x  50-20 ===> 70 * 30 ==>2100
    // Cannot declare any variables and must use min  2 or methods to calulate
    
    Public Static Integer Add(Integer Num1,Integer Num2)
    {
        return Num1 + Num2 ;
    }
    
    Public Static Integer Sub(Integer Num1,Integer Num2)
    {
        return Num1 -  Num2 ;
    }
    Public Static Integer Multiply(Integer Num1,Integer Num2)
    {
        system.debug(Add(Num1,Num2) * Sub(Num1,Num2));
        return 0;
    }

}