trigger WiFiCredentialTrigger on Wi_Fi_Credential__c (before insert, before update) {

    EmailValidator.validateEmail(Trigger.new);

}