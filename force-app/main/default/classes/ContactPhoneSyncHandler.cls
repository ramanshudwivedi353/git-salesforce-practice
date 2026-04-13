public with sharing class ContactPhoneSyncHandler {
    public static void syncPhoneToAccounts(List<Contact> newContacts, Map<Id, Contact> oldContactMap) {
        if (newContacts == null || newContacts.isEmpty()) {
            return;
        }

        if (!Schema.sObjectType.Account.fields.Phone.isUpdateable()) {
            return;
        }

        Map<Id, Account> accountsById = new Map<Id, Account>();

        for (Contact con : newContacts) {
            if (con.AccountId == null) {
                continue;
            }

            Contact oldCon = oldContactMap == null ? null : oldContactMap.get(con.Id);
            Boolean shouldSync = oldCon == null ||
                con.Phone != oldCon.Phone ||
                con.AccountId != oldCon.AccountId;

            if (shouldSync) {
                accountsById.put(
                    con.AccountId,
                    new Account(
                        Id = con.AccountId,
                        Phone = con.Phone
                    )
                );
            }
        }

        if (!accountsById.isEmpty()) {
            update accountsById.values();
        }
    }
}
