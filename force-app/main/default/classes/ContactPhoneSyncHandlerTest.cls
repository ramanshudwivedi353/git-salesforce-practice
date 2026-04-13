@IsTest
private class ContactPhoneSyncHandlerTest {
    @IsTest
    static void syncsPhoneAfterInsert() {
        Account acc = new Account(Name = 'Insert Sync Account');
        insert acc;

        Test.startTest();
        insert new Contact(
            LastName = 'Insert Contact',
            Phone = '555-0101',
            AccountId = acc.Id
        );
        Test.stopTest();

        Account updatedAccount = [
            SELECT Phone
            FROM Account
            WHERE Id = :acc.Id
        ];
        Assert.areEqual('555-0101', updatedAccount.Phone, 'Account phone should match inserted contact phone');
    }

    @IsTest
    static void syncsPhoneAfterUpdate() {
        Account acc = new Account(Name = 'Update Sync Account');
        insert acc;

        Contact con = new Contact(
            LastName = 'Update Contact',
            Phone = '555-0201',
            AccountId = acc.Id
        );
        insert con;

        con.Phone = '555-0202';

        Test.startTest();
        update con;
        Test.stopTest();

        Account updatedAccount = [
            SELECT Phone
            FROM Account
            WHERE Id = :acc.Id
        ];
        Assert.areEqual('555-0202', updatedAccount.Phone, 'Account phone should match updated contact phone');
    }

    @IsTest
    static void syncsNewAccountWhenContactAccountChanges() {
        Account oldAccount = new Account(Name = 'Old Account', Phone = '555-0301');
        Account newAccount = new Account(Name = 'New Account');
        insert new List<Account>{ oldAccount, newAccount };

        Contact con = new Contact(
            LastName = 'Moved Contact',
            Phone = '555-0302',
            AccountId = oldAccount.Id
        );
        insert con;

        con.AccountId = newAccount.Id;
        con.Phone = '555-0303';

        Test.startTest();
        update con;
        Test.stopTest();

        Map<Id, Account> accountsById = new Map<Id, Account>([
            SELECT Phone
            FROM Account
            WHERE Id IN :new Set<Id>{ oldAccount.Id, newAccount.Id }
        ]);

        Assert.areEqual('555-0302', accountsById.get(oldAccount.Id).Phone, 'Old account should keep its last synced value');
        Assert.areEqual('555-0303', accountsById.get(newAccount.Id).Phone, 'New account should receive the moved contact phone');
    }

    @IsTest
    static void handlesBulkContactsAndContactsWithoutAccounts() {
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < 200; i++) {
            accounts.add(new Account(Name = 'Bulk Account ' + i));
        }
        insert accounts;

        List<Contact> contacts = new List<Contact>();
        Set<Id> accountIds = new Set<Id>();
        for (Integer i = 0; i < 200; i++) {
            accountIds.add(accounts[i].Id);
            contacts.add(new Contact(
                LastName = 'Bulk Contact ' + i,
                Phone = '555-' + String.valueOf(1000 + i),
                AccountId = accounts[i].Id
            ));
        }
        contacts.add(new Contact(
            LastName = 'No Account Contact',
            Phone = '555-9999'
        ));

        Test.startTest();
        insert contacts;
        Test.stopTest();

        List<Account> updatedAccounts = [
            SELECT Phone
            FROM Account
            WHERE Id IN :accountIds
        ];

        Assert.areEqual(200, updatedAccounts.size(), 'All bulk accounts should still be queryable');
        for (Account acc : updatedAccounts) {
            Assert.isNotNull(acc.Phone, 'Every related account should receive a synced phone');
        }
    }
}
