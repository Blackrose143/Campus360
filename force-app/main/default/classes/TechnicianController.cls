public with sharing class TechnicianController {

    @AuraEnabled(cacheable=true)
    public static Integer getAvailableTechnicians() {

        return [
            SELECT Count()
            FROM Technician__c
            WHERE Status__c = 'Available'
        ];

    }

}