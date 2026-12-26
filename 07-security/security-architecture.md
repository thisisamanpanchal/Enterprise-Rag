# Security Architecture (summary draft)

## In simple words
People only see what they were already allowed to see, and the AI is never given anything else.

| Threat | Prevent | Detect | Test |
|---|---|---|---|
| Unauthorised retrieval | Filter in search, recheck in database | Audit logs | Users with different rights ask the same question |
| Cross-tenant leak | Tenant filter, composite keys, row-level security | Alerts on mismatches | Isolation tests in CI |
| Prompt injection in documents | Treat document text as data, no tools (A-14) | Flag suspicious text | Poisoned test documents |
| Malicious upload | Type and signature checks, malware scan | Scan alerts | Test files |
| Data sent to model provider | Approved contract, minimum text, masking | Egress logs | Review payloads |
| Stolen token | Short expiry, MFA, rotation | Unusual access alerts | Session tests |
| API abuse | Rate and size limits | Traffic alerts | Load tests |

Encryption in transit and at rest; secrets in a secrets manager; no document text in logs. Prompt injection cannot be fully prevented, only reduced.

## Still to do
STRIDE threat model, D60 to D62, recovery steps per threat.
