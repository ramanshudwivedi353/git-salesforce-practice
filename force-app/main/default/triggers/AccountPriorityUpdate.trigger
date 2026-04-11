trigger AccountPriorityUpdate on Account (after insert, after update) {
    List<Opportunity> oppsToUpdate = new List<Opportunity>();
    
    Set<Id> accountIds = new Set<Id>();
    for (Account acc : Trigger.new) {
        accountIds.add(acc.Id);
    }
    
    // Get all opportunities for these accounts
    List<Opportunity> relatedOpps = [
        SELECT Id, LastModifiedDate 
        FROM Opportunity 
        WHERE AccountId IN :accountIds
    ];
    
    // Update opportunity description with priority
    for (Opportunity opp : relatedOpps) {
        opp.Description = 'Updated due to account priority change';
        oppsToUpdate.add(opp);
    }
    
    // Bulk update
    if (!oppsToUpdate.isEmpty()) {
        update oppsToUpdate;
    }
}