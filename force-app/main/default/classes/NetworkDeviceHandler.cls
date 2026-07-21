public class NetworkDeviceHandler {

    public static void checkReplacement(List<Network_Device__c> devices){

        for(Network_Device__c dev : devices){

            Integer health = 100;

            // Device Age
            if(dev.Installation_Date__c != null){

                Integer age = Date.today().year() - dev.Installation_Date__c.year();

                if(age >= 8){
                    health -= 30;
                }
                else if(age >=5){
                    health -= 15;
                }
            }

            // Device Status
            if(dev.Status__c == 'Down'){
                health -= 25;
            }
            else if(dev.Status__c == 'Maintenance'){
                health -= 10;
            }

            // Last Maintenance
            if(dev.Last_Maintenance__c != null){

                Integer days =
                    dev.Last_Maintenance__c.daysBetween(Date.today());

                if(days > 180){
                    health -= 20;
                }
            }

            // Don't allow negative
            if(health < 0){
                health = 0;
            }

            dev.Health_Score__c = health;

            // Issue Count based on Health
            Integer issueCount;

            if(health >= 90){
                issueCount = 0;
            }
            else if(health >=70){
                issueCount = 2;
            }
            else if(health >=50){
                issueCount = 5;
            }
            else if(health >=30){
                issueCount = 8;
            }
            else{
                issueCount = 12;
            }

            dev.Issue_Count__c = issueCount;

            // Recommendation
            if(health < 40){

                dev.Replacement_Required__c = true;
                dev.Recommendation__c = 'Replace Immediately';

            }
            else if(health < 70){

                dev.Replacement_Required__c = false;
                dev.Recommendation__c = 'Service Required';

            }
            else{

                dev.Replacement_Required__c = false;
                dev.Recommendation__c = 'Healthy Device';

            }

        }

    }

}