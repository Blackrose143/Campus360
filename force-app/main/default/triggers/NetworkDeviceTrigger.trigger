trigger NetworkDeviceTrigger on Network_Device__c (before insert, before update) {

    NetworkDeviceHandler.checkReplacement(Trigger.new);

}