public class OpportunityOwnerManagerController {
    // When Opportunity will get Create Opportunity OwnersManager__c Should have value
    // Opportunity record owner is a user and that user is having manager so populate the value
    
    Public Static Void populateOppOwnerManger(List<Opportunity> newOppList){
        
        Set<Id> oppOwnerIdSet = New Set<Id>(); 
        System.debug('op=========>'+ JSON.Serialize(newOppList));
        For(Opportunity opp : newOppList){
            if(opp.OwnerId != Null){
                oppOwnerIdSet.add(opp.OwnerId );
            }
        }
        if(!oppOwnerIdSet.IsEmpty()){
            Map<Id, User> OppOwnerManagerMap = New Map<Id, User>([Select Id,ManagerId FROM User Where Id In:oppOwnerIdSet] );
            For(Opportunity opp : newOppList){
                if(OppOwnerManagerMap.ContainsKey(opp.OwnerId)){
                    opp.OwnersManager__c = OppOwnerManagerMap.get(opp.OwnerId).ManagerId;
                }
            }
        }        
    }
    
    //Show the max Closed Opportunity Amount On Account with out Aggregrate query
    Public Static Void maxClosedOpportunityAmountNew(List<Opportunity> newOppList, Map<Id,Opportunity> mapOfOpporty){ // will the newopplist is handel the delete as well if yes any possiblbity that it will overrider the insert or undelete list?
        Set<Id> accIdSet = New Set<Id>();
        if(!newOppList.isEmpty()){
            for(Opportunity newOpp : newOppList){
                if(mapOfOpporty != Null){
                    Opportunity oldOpp = mapOfOpporty.get(newOpp.id);
                    if(newOpp.AccountId != oldOpp.AccountId){
                        accIdSet.add(oldOpp.AccountId );
                        accIdSet.add(newOpp.AccountId );
                    }else{
                        accIdSet.add(newOpp.AccountId );
                    }
                }else{
                    accIdSet.add(newOpp.AccountId );
                }
            }
        }
        if(!accIdSet.isEmpty()){
            Map<ID, Decimal> mapAccIdToOpportunityAmount = new Map<ID, Decimal>();
            List<Account> listAccToUpdate = New List<Account>();
            List<Opportunity> listOpprtunity = [Select Id, Name , Amount, AccountID From Opportunity where isClosed = true And AccountId In : accIdset ];
            For(Opportunity opp :listOpprtunity){
                Decimal maxAmount = mapAccIdToOpportunityAmount.get(opp.AccountId);
                if(opp.Amount != null && (maxAmount == null || opp.Amount > maxAmount)){
                    mapAccIdToOpportunityAmount.put(opp.AccountId,opp.amount);
                }
            }
            For(Id accId :accIdSet){
                Account acc = New Account();
                acc.id = accId;
                //acc.maxOpportunityAmount = mapAccIdToOpportunityAmount.get(accId); will create the field later will code is correct accurate optmized
                listAccToUpdate.add(acc);
            }
            if(!listAccToUpdate.isEmpty()){
                Update listAccToUpdate;
            }
        }
    }
}