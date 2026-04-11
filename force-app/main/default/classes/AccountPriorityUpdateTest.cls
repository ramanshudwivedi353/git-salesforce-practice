@isTest
public class AccountPriorityUpdateTest {
    
    @testSetup
    static void setupTestData() {
        // Create test account
        Account testAccount = new Account(
            Name = 'Test Account',
            Account_Priority__c = 'High'
        );
        insert testAccount;
        
        // Create related opportunity
        Opportunity testOpp = new Opportunity(
            Name = 'Test Opportunity',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            AccountId = testAccount.Id
        );
        insert testOpp;
    }
    
    @isTest
    static void testAccountPriorityUpdate() {
        // Get test data
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        
        // Update account priority
        testAccount.Account_Priority__c = 'Medium';
        Test.startTest();
        update testAccount;
        Test.stopTest();
        
        // Verify opportunity was updated
        Opportunity updatedOpp = [
            SELECT Id, Description 
            FROM Opportunity 
            WHERE AccountId = :testAccount.Id
        ];
        
        System.assertEquals(
            'Updated due to account priority change', 
            updatedOpp.Description
        );
    }
}