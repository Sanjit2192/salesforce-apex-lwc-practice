public class apex_1512_wrapper_CollegeStudentList 
{
    List<student_Info> StudentBasicInfo;
    
    Public  void CreteStudentList()
    {     
        // student 1
        
        student_Info s1 = New student_Info();
        s1.Name ='Sanjit Lokare';
        s1.age = 23;
        s1.DOB = Date.newInstance(2003, 08, 19);
        s1.Marks = 69.60;
        s1.IndianCitizen = True;
        s1.Company = New Account(Name = 'Dell Technologies', Phone='8795462132', Industry='Banking', Rating='Hot');
        
        Contact s1g1 = New Contact(FirstName='Rajendra', LastName='Lokare',Phone='7894566549',Email='RL@gmail.com');
        Contact s1g2 = New Contact(FirstName='Surekha', LastName='Lokare',Phone='7894566588',Email='SL@gmail.com');
        
        s1.Gaurdians = New List<Contact>{s1g1, s1g2};
            
        Account s1g1_cmp = New Account(Name='Farmer',Industry='Agriculture',Rating='Hot');
        Account s1g2_cmp = New Account(Name='HouseWife',Industry='Home',Rating='Hot');
        
        s1.Guardian_Company = New Map<Contact,Account>{s1g1 => s1g1_cmp, s1g2 => s1g2_cmp};
            
                        
        // student 2
        
        student_Info s2 = New student_Info();
        s2.Name ='Sumit Lokare';
        s2.age = 24;
        s2.DOB = Date.newInstance(2001, 09, 20);
        s2.Marks = 75.26;
        s2.IndianCitizen = True;
        s2.Company = New Account(Name = 'Meditap', Phone='8795462111', Industry='Healthcare', Rating='Hot');
        
        Contact s2g1 = New Contact(FirstName='Rajendra', LastName='Lokare',Phone='7894566549',Email='RL@gmail.com');
        Contact s2g2 = New Contact(FirstName='Surekha', LastName='Lokare',Phone='7894566588',Email='SL@gmail.com');
        
        s2.Gaurdians = New List<Contact>{s2g1, s2g2};
            
        Account s2g1_cmp = New Account(Name='Farmer',Industry='Agriculture',Rating='Hot');
        Account s2g2_cmp = New Account(Name='HouseWife',Industry='Home',Rating='Hot');
        
        s2.Guardian_Company = New Map<Contact,Account>{s2g1 => s2g1_cmp, s2g2 => s2g2_cmp};
            
            
            
        // Wrapper Class with List (Very common)
        
            StudentBasicInfo = New List<student_Info>{};
            StudentBasicInfo.add(s1);
            StudentBasicInfo.add(s2);
        
        System.Debug(StudentBasicInfo);
            
    }
}   