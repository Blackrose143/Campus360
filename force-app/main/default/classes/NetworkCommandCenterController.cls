public class NetworkCommandCenterController {
	public class DashboardData {
    @AuraEnabled public Integer totalDevices;
    @AuraEnabled public Integer activeDevices;
    @AuraEnabled public Integer downDevices;
    @AuraEnabled public Integer maintenanceDevices;
}
@AuraEnabled(cacheable=true)
    public static DashboardData getDashboardData() {

       DashboardData data = new DashboardData();

data.totalDevices = [
    SELECT COUNT()
    FROM Network_Device__c
];

data.activeDevices = [
    SELECT COUNT()
    FROM Network_Device__c
    WHERE Status__c = 'Active'
];

data.downDevices = [
    SELECT COUNT()
    FROM Network_Device__c
    WHERE Status__c = 'Down'
];

data.maintenanceDevices = [
    SELECT COUNT()
    FROM Network_Device__c
    WHERE Status__c = 'Maintenance'
];

return data;
    }




}