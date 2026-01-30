import { LightningElement ,wire} from 'lwc';

import CreateStudentList from '@salesforce/apex/student_Info_1512_mainClass.CreateStudentList'
import CompanyName from '@salesforce/schema/User.CompanyName';
export default class Lwc_1512_student_Info_wrapper extends LightningElement 
{

    students=[];

    columns = [
        {label:'Name', fieldName:'Name'},
        {label:'Age', fieldName:'Age', type:'number'},
        {label:'DOB', fieldName:'DOB', type:'date'},
        {label:'Marks', fieldName:'Marks', type:'decimal'},
        {label:'Indian Citizen', fieldName:'IndianCitizen', type:'boolean'},
        { label: 'Company', fieldName: 'companyName' }
    ];

    @wire(CreateStudentList)
    wiredStudents({data,error}){
        if(data)
        {
            this.students = data.map((item,index) => ({
                ...item,
                key: index,
                CompanyName : item.Company ? item.Company.Name: ''
            }));
            this.error = undefined;
        }
        else if(error)
        {
            this.error = error;
             this.students = [];
        }
    }

}