public with sharing class HelloWorld {
    @AuraEnabled (cacheable=true)
    public static String sayHello() {
        return 'Hello, Welcome to practice the LWC in Salesforce!';
    }
    @AuraEnabled (cacheable=true)
    public static List<Contact> getContacts(String accId) {
        return [SELECT Id, Name FROM Contact WHERE AccountId = :accId];
    }
    @AuraEnabled //(cacheable=true)
    public static List<Opportunity> getOppties(String accId) {
        return [SELECT Id, Name,AccountId FROM Opportunity WHERE AccountId = :accId];
    }
}