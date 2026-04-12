public class AccountHelper {
    
    public static void updateAccountDescription(List<Account> accList) {
        List<Account> accountsToUpdate = new List<Account>();
        system.debug('accountsToUpdate====> ' + accountsToUpdate);
        for(Account acc : accList){
            acc.Description = 'Updated via Feature Branch';
            accountsToUpdate.add(acc);
        }

        
        system.debug('accountsToUpdate====> ');
    }
} 