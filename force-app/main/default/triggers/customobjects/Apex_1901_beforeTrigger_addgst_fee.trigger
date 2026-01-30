trigger Apex_1901_beforeTrigger_addgst_fee on Passenger__c (before insert) 
{

    list<Passenger__c> allList= trigger.new;
    
    // custom setting value
    Passenger_GST_Values__c custom_gst = Passenger_GST_Values__c.getOrgDefaults();
        
   // decimal Economy = custom_gst.Economy_gst__c;
  //  decimal Business = custom_gst.Business_GST__c;
   // decimal Class_One = custom_gst.X1st_Class_GST__c;
  //  decimal VIP_Class = custom_gst.VIP_Class_GST__c;
    
    Map<String, Decimal> gstMap = new Map<String, Decimal>{
                                                          'Economy' => custom_gst.Economy_gst__c,
                                                          'Business' => custom_gst.Business_GST__c,
                                                           'VIP Class' => custom_gst.VIP_Class_GST__c,
                                                           '1st Class' => custom_gst.X1st_Class_GST__c
                                                          };
    
    for(Passenger__c  P : allList)
    {   
        
        decimal gstPercent = gstMap.get(P.Class__c);
        
        P.Registration_Fee__c = P.Registration_Fee__c + (P.Registration_Fee__c * gstPercent) / 100;
       
        
    }
}