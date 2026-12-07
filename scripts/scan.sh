#!/bin/sh
# The exact command from Salesforce's ISVforce Guide for the security review report.
sf code-analyzer run --rule-selector AppExchange --rule-selector Recommended:Security --output-file CodeAnalyzerReport.html
