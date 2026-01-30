import { LightningElement } from 'lwc';

import addEmployeDetails from '@salesforce/apex/Apex_StudentWrapper_1512_Info.addEmployeDetails'
export default class Lwc_1512_StudentWrapper_Info extends LightningElement
{
    FirstName;
    MiddleName;
    LastName;
    PhoneNumber;
    Email;
    City;
    State;
    indianCitizen;

    applicants=[];

    columns = [
        {label:'FirstName', fieldName:'FirstName', editable:'true'},
        {label:'MiddleName', fieldName:'MiddleName'},
        {label:'LastName', fieldName:'LastName'},
        
        {label:'PhoneNumber', fieldName:'PhoneNumber'},
        {label:'Email', fieldName:'Email'},
        {label:'City', fieldName:'City'},
        {label:'State', fieldName:'State'},
        {label:'Indian Citizen', fieldName:'indianCitizen', type:'boolean'}
    ];

    camFName(event)
    {
        this.FirstName =event.target.value;
    }
    camMName(event)
    {
        this.MiddleName =event.target.value;
    }
    camLName(event)
    {
        this.LastName =event.target.value;
    }
    camPHName(event)
    {
        this.PhoneNumber =event.target.value;
    }
    camEName(event)
    {
        this.Email =event.target.value;
    }
    camCName(event)
    {
        this.City =event.target.value;
    }
    camSName(event)
    {
        this.State =event.target.value;
    }
    camIndCitiName(event)
    {
        this.indianCitizen =event.target.checked;
    }


    saveDetails(event)
    {
        addEmployeDetails({
            FirstName:this.FirstName,
            MiddleName:this.MiddleName,
            LastName:this.LastName,
            PhoneNumber:this.PhoneNumber,
            Email: this.Email,
            City:this.City,
            State:this.State,
            indianCitizen:this.indianCitizen

        })
        .then(result => {
         /*   this.applicants = result.map((item, index) => ({
                ...item,
                key:index
            }));*/

            const newRows = result.map((item) => ({
                ...item,
                key:Date.now()+Math.random()    // generate unique key
            }));

            this.applicants = [...this.applicants, ...newRows];     // append new rows to existing table

            this.clearDetails();
        })
        .catch(error => {
            console.error(error);
        });
    }

    clearDetails(event)
    {
        this.FirstName='';
        this.MiddleName ='';
        this.LastName='';
        this.PhoneNumber='';
        this.Email='';
        this.City='';
        this.State='';
        this.indianCitizen='';

    }
}