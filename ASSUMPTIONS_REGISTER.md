# Assumptions Register

**None of these is a confirmed stakeholder decision.** They are placeholders so design thinking can start. Numbers are proposals to be validated.

| ID | Assumption | Confirm with | If wrong, this changes | Status |
|---|---|---|---|---|
| A-01 | One enterprise of about 2,000 employees, head office in India | CEO | Sizing, cost, data law | Unconfirmed |
| A-02 | 6 departments: HR, Finance, Legal, Compliance, IT, Product/Support | Business Head | Permission model, rollout order | Unconfirmed |
| A-03 | About 1,200 monthly active users, 100 concurrent at peak | CIO | Scaling, rate limits, LLM capacity | Unconfirmed |
| A-04 | About 50,000 documents, 500,000 pages, 5% change per month | Department managers | Ingestion capacity, storage, embedding cost | Unconfirmed |
| A-05 | 20–30% of pages are scanned and need OCR | Department managers | OCR cost and accuracy | Unconfirmed |
| A-06 | Documents are mainly English, some Hindi | End users, HR | Model choice, OCR, evaluation set | Unconfirmed |
| A-07 | Sources are SharePoint, a file server and manual upload | IT Manager | Connectors, scope | Unconfirmed |
| A-08 | A corporate identity provider with SSO and MFA exists | IT, Security | Authentication design | Unconfirmed |
| A-09 | Source systems hold usable access permissions | IT, Security | Effort to build document-level access; possible blocker | Unconfirmed |
| A-10 | A cloud-hosted LLM is allowed for non-restricted data under an approved contract | Security, Compliance, DPO | Could force private or self-hosted models | Unconfirmed |
| A-11 | The most restricted documents are excluded from the first release | Legal, Compliance | Security scope and timeline | Unconfirmed |
| A-12 | Personal data is in scope, so India's DPDP Act 2023 and its rules need review | DPO, Legal | Consent, retention, deletion duties | Unconfirmed |
| A-13 | First release is a web app; no mobile app or chat-tool integration | Product Owner | Frontend scope | Unconfirmed |
| A-14 | First release is read-only: it answers and cites, and takes no actions | CTO, Product Owner | Agent design, risk | Unconfirmed |
| A-15 | Proposed targets: 95% of answers start within 5 s; 99.5% monthly availability in business hours | CIO, Business Head | Architecture and cost | Unconfirmed |
| A-16 | One organisation at launch; the design keeps a tenant ID for later | CTO | Isolation model | Unconfirmed |
| A-17 | Team is five engineers plus one Solution Architect | CTO, Project Manager | Roadmap and scope | Given in brief |
| A-18 | Budget is not yet known | Finance, CEO | Model, hosting and scope choices | Open |
