public with sharing class SyncConfigService {

    // Reads this package's own setup object. Only the package's admin setup
    // page writes it, and access comes from the Sync_Admin permission set.
    public static Sync_Config__c getConfig() {
        return [SELECT Id, Endpoint_Path__c, Batch_Size__c FROM Sync_Config__c LIMIT 1];
    }
}
