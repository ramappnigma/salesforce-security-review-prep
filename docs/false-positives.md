# False-positive notes (sample)

Salesforce asks for one entry per flagged issue you are not changing: where the code is and why it is safe.
Use Salesforce's own template for the real submission:
https://developer.salesforce.com/docs/platform/isvforce/guide/security-review-document-responses.html

## 1. pmd:ApexCRUDViolation, SyncConfigService.cls line 6

- Code: `SELECT Id, Endpoint_Path__c, Batch_Size__c FROM Sync_Config__c LIMIT 1`
- What it reads: `Sync_Config__c`, a setup object in this package's own namespace (exsaas).
- Who writes it: only the package's admin setup page. No end user screen writes or shows it.
- Access: granted by the package's `Sync_Admin` permission set.
- Why system mode: the sync job needs the endpoint path and batch size even when the running user has no access to the setup object. No customer data is in this object.
- Salesforce lists "custom objects belonging to your namespace with a bespoke security policy" as a case where the check can be skipped, if the policy is documented in the submission:
  https://developer.salesforce.com/docs/platform/isvforce/guide/secure-code-violation-access-settings.html
