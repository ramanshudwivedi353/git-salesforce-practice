public with sharing class CreateContactApexClass {
    @AuraEnabled
    public static Contact createContactRec(String firstName, String lastName, String email, String phone) {
        Contact newContact = new Contact();
            newContact.FirstName = firstName;
            newContact.LastName = lastName;
            newContact.Email = email;   
            newContact.Phone = phone;
            
        try {
            insert newContact;
            return newContact;
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static Contact createContactRecord(ContactWrapper contactWrapper) {
        Contact newContact = new Contact();
            newContact.FirstName = contactWrapper.firstName;
            newContact.LastName = contactWrapper.lastName;
            newContact.Email = contactWrapper.email;   
            newContact.Phone = contactWrapper.phone;
            
        try {
            insert newContact;
            return newContact;
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    public class ContactWrapper {
        @AuraEnabled public String firstName { get; set; }
        @AuraEnabled public String lastName { get; set; }
        @AuraEnabled public String email { get; set; }
        @AuraEnabled public String phone { get; set; }
    }
}