public class AccountFuture {
    @future
    public static void updateAccountDescriptions(List<Id> accountIds) {
        List<Account> accounts = [SELECT Id, Description FROM Account WHERE Id IN :accountIds];
        for (Account acc : accounts) {
            acc.Description = 'Description are updated by Future Method';
        }
        update accounts;
    }
}

// List<Account> accs = [SELECT Id FROM Account LIMIT 5];
// List<Id> ids = new List<Id>();
// for (Account a : accs) {
//    ids.add(a.Id);
// }

// AccountFuture.updateAccountDescriptions(ids);
// System.debug('The Future method has been called. Check the description in a few seconds.');