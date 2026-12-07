public with sharing class AccountSyncController {

    @AuraEnabled
    public static List<Account> getAccounts(List<Id> ids) {
        return [SELECT Id, Name, AnnualRevenue FROM Account WHERE Id IN :ids WITH USER_MODE];
    }

    @AuraEnabled
    public static void saveContacts(List<Contact> newContacts) {
        insert as user newContacts;
    }
}
