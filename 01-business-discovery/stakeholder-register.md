# Stakeholder Register (Part 1, Stage 1)

**Purpose:** records who is affected, what each person decides, and what the architect must learn from them. Names are filled in once real people are assigned. Diagram: D02.

## 1. Register

| ID | Stakeholder | Responsibility in this project | Cares most about | Influence | Interest |
|---|---|---|---|---|---|
| S-01 | CEO | Sponsor; approves investment and direction | Value, risk, reputation | High | Medium |
| S-02 | CTO | Technology direction, architecture approval | Fit, maintainability, build or buy | High | High |
| S-03 | CIO | Internal IT and information systems | Integration, operations, data governance | High | High |
| S-04 | Business Head | Owns business outcomes and priorities | Time saved, adoption | High | High |
| S-05 | Department Managers | Own documents and approve their use | Accuracy, current versions, access | Medium | High |
| S-06 | IT Manager | Identity, network, source-system access | Supportability, access requests | Medium | High |
| S-07 | Security Team | Security requirements and sign-off | Leaks, misuse, audit | High | Medium |
| S-08 | Compliance Team | Regulatory and policy obligations | Retention, audit evidence | High | Medium |
| S-09 | Finance Team | Budget, cost tracking; also a user group | Run cost, return | High | Low |
| S-10 | Data Protection Officer | Personal-data obligations (where applicable) | Lawful use, deletion, minimisation | High | Medium |
| S-11 | End Users | Ask questions, give feedback, test | Fast, correct, easy | Low | High |
| S-12 | Infrastructure Team | Environments, deployment, backup | Capacity, reliability | Medium | Medium |
| S-13 | Product Owner | Owns backlog and acceptance | Priorities, usefulness | High | High |
| S-14 | Project Manager | Plan, risks, meetings, tracking | Timeline, dependencies | Medium | High |

Engagement rule: high influence and high interest → work closely; high influence, lower interest → keep satisfied; high interest, lower influence → keep informed and involve in testing.

## 2. Responsibility matrix (RACI)

One Accountable person per decision. **SA** = Solution Architect, **PO** = Product Owner, **PM** = Project Manager.

| Decision or deliverable | Accountable | Responsible | Consulted | Informed |
|---|---|---|---|---|
| Business problem and goals | Business Head | SA, PO | Dept Managers, End Users | CEO, CTO |
| Business requirements (BRD) | Business Head | SA, PO | Dept Managers, Compliance | PM, CTO |
| Scope | Business Head | PO, SA | CTO, CIO, Finance | All |
| Budget | CEO | Finance | SA, CTO, PM | Business Head |
| Data access for each source | CIO | IT Manager | Dept Managers, DPO | Security, SA |
| Security requirements | Security lead | SA, Security | Compliance, DPO, IT | CTO |
| Architecture | CTO | SA | Security, Infrastructure, IT | PO, PM |
| Privacy assessment | DPO | DPO, SA | Legal, Compliance | CIO |
| Plan and risk tracking | PM | PM | SA, PO | Business Head |
| UAT sign-off | Business Head | Dept Managers, End Users | PO, SA | CEO, CTO |
| Production go-live | CTO | Infrastructure, SA | Security, PO, IT | CEO, Business Head |

## 3. What to ask each stakeholder

| Stakeholder | Ask | Why / what it affects |
|---|---|---|
| CEO | What business result would make this worth funding? | Success criteria and scope |
| CEO | What failure would worry you most? | Risk tolerance, release strategy |
| CTO | What must we reuse, and what is not allowed? | Technology choices |
| CTO | Who will maintain this after launch? | Architecture complexity |
| CIO | Which systems hold the official documents? | Connectors and data ownership |
| Business Head | Which department should benefit first, and how will we measure it? | Pilot and baseline metrics |
| Department Managers | Which document is correct when two versions disagree? | Version rules and retrieval filters |
| Department Managers | Who may see which documents? | Permission model |
| IT Manager | How do people sign in, and where are permissions stored? | Authentication and access sync |
| Security | Which data must never leave our environment? | Model hosting and provider choice |
| Compliance | What must be logged, and for how long? | Audit design and retention |
| Finance | What one-time and monthly budget range is realistic? | Models, hosting, scope |
| DPO | What personal data is in these documents? | Masking, deletion, lawful use |
| End Users | Show me the last time you struggled to find something. | Real test questions and workflow |
| Infrastructure | Which cloud or data centre, and what limits? | Deployment design |
| Product Owner | What is the smallest release people would use? | MVP boundary |
| Project Manager | Which dates, dependencies and people are fixed? | Roadmap |

## 4. Open questions
| ID | Question | Owner |
|---|---|---|
| Q-01 | Who is the named executive sponsor? | CEO |
| Q-02 | Is there a DPO or equivalent role? | Legal |
| Q-03 | Which department is the pilot? (Suggested: HR, then IT) | Business Head |
| Q-04 | What budget range applies? | Finance, CEO |
