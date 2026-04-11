trigger OpportunityTrigger on Opportunity (before insert,Before Update) { 
    if(trigger.isBefore && (trigger.isInsert || trigger.Isupdate)){
        System.debug('op in Insert=========>'+ JSON.Serialize(trigger.new));
        //OpportunityOwnerManagerController.populateOppOwnerManger(trigger.new);
    }
}