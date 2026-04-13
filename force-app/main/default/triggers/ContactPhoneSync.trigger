trigger ContactPhoneSync on Contact (after insert, after update) {
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        ContactPhoneSyncHandler.syncPhoneToAccounts(
            Trigger.new,
            Trigger.isUpdate ? Trigger.oldMap : null
        );
    }
}
