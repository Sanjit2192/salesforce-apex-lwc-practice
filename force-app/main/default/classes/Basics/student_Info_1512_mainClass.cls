public with sharing class student_Info_1512_mainClass
 {
    @AuraEnabled(cacheable=true)

    public static List<student_Info_1512_WrapperClass> CreateStudentList()
    {

        Contact s1g1 = New Contact(FirstName='Rajendra', LastName='Lokare',Phone='7894566549',Email='RL@gmail.com');
        Contact s1g2 = New Contact(FirstName='Surekha', LastName='Lokare',Phone='7894566588',Email='SL@gmail.com');

        Account s1g1_cmp = New Account(Name='Farmer',Industry='Agriculture',Rating='Hot');
        Account s1g2_cmp = New Account(Name='HouseWife',Industry='Home',Rating='Hot');


        List<student_Info_1512_WrapperClass> StudentBasicInfo = New List<student_Info_1512_WrapperClass>{};

        student_Info_1512_WrapperClass student = New student_Info_1512_WrapperClass(
        'Sanjit Lokare', 
        23, 
        Date.newInstance(2003, 8, 19),
        69.80, 
        true, New Account(Name = 'Dell Technologies', Phone='8795462132', Industry='Banking', Rating='Hot'),
        New List<Contact>{s1g1,s1g2},
        New Map<Contact,Account>{s1g1 => s1g1_cmp,s1g2 => s1g2_cmp}
        );

        StudentBasicInfo.add(student);

        Return StudentBasicInfo;


    }
}