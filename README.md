# Salesforce security review prep: sample package

A small managed package used in a walkthrough of Salesforce security review prep.
The first commit has four common problems. Each later commit fixes one of them.

| Commit | What changes |
| --- | --- |
| Sample package before security review prep | Starting point, 5 Code Analyzer findings |
| Fix 1 | `WITH SECURITY_ENFORCED` replaced by `WITH USER_MODE`, `insert as user`, class raised to API 67.0 |
| Fix 2 | `with sharing` on the global class |
| Fix 3 | Dynamic SOQL with bind variables and `AccessLevel.USER_MODE` |
| Fix 4 | No access token in debug logs, callout through a Named Credential |

After the fixes, one finding is left on purpose (`SyncConfigService`). It is explained in [docs/false-positives.md](docs/false-positives.md).

## Run the scan

```sh
sf plugins install @salesforce/plugin-code-analyzer
sh scripts/scan.sh
```

That runs the command from Salesforce's ISVforce Guide and writes `CodeAnalyzerReport.html`.
Code Analyzer needs Java 11 or later for the PMD engine. `code-analyzer.yml` turns off the Flow engine, because this package has no flows.

Note: the scan does not flag `WITH SECURITY_ENFORCED`. Salesforce's Secure Coding Guide says it isn't allowed in AppExchange packages, and Apex can't use it at API 67.0, so check for it yourself:

```sh
grep -rn "SECURITY_ENFORCED" force-app
```

## Official docs

- Required materials: https://developer.salesforce.com/docs/platform/isvforce/guide/security-review-required-materials.html
- Code Analyzer scan: https://developer.salesforce.com/docs/platform/isvforce/guide/security-review-code-analyzer-scan.html
- Source Code Scanner (Checkmarx): https://developer.salesforce.com/docs/platform/isvforce/guide/security-review-partner-security-portal-scanners.html
- Connected app and ECA requirements: https://developer.salesforce.com/docs/platform/isvforce/guide/secure-code-ac-eca.html
- Sharing rules: https://developer.salesforce.com/docs/platform/isvforce/guide/secure-code-violation-sharing-rules.html
- CRUD/FLS: https://developer.salesforce.com/docs/platform/secure-coding/guide/secure-coding-access-control-protect-from-crud-fls-vulnerabilities.html
- Apex API 67.0 changes: https://developer.salesforce.com/docs/atlas.en-us.apexcode.meta/apexcode/apex_security_sharing_chapter.htm
- False-positive template: https://developer.salesforce.com/docs/platform/isvforce/guide/security-review-document-responses.html

The Apex here is a teaching sample. It has not been deployed or compiled against an org.

Made by [Appnigma](https://www.appnigma.ai/marketplace-apps/?utm_source=github&utm_medium=referral&utm_campaign=salesforce). MIT license.
