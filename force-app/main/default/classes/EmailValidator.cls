public class EmailValidator {

    public static void validateEmail(List<Wi_Fi_Credential__c> credentials) {

        for(Wi_Fi_Credential__c credential : credentials) {

            if(credential.Email__c != null &&
               !credential.Email__c.toLowerCase().endsWith('ac.in')) {

                credential.Email__c.addError(
                    'Only college email addresses (ac.in) are allowed.'
                );
            }
        }
    }
}