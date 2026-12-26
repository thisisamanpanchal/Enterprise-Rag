# Project Overview

## The problem, in simple words
Employees cannot find the right company information quickly. Documents sit in many places, old versions look like new ones, managers answer the same questions repeatedly, and some documents must be seen only by certain people.

## The proposed solution
An assistant that answers questions in plain language, using only company-approved documents the person is allowed to see, and shows where each answer came from.

"RAG" (Retrieval-Augmented Generation) in one line: **first find the relevant pages, then let the AI write an answer from those pages.**

## The lifecycle, in simple words

| # | Stage | What happens | Question it answers |
|---|---|---|---|
| 1 | Discover | Meet management and users | What hurts, and for whom? |
| 2 | Define | Write requirements, scope, success measures | What must be true when we finish? |
| 3 | Approve | Business, budget, data and security sign-off | Are we allowed to build this? |
| 4 | Design | High-level and low-level design, technology decisions | How will it work? |
| 5 | Prove | Proof of concept on real sample documents | Does it work well enough? |
| 6 | Build | Engineers deliver in milestones | Is it being built as designed? |
| 7 | Test | Software, security, answer quality, performance | Is it correct and safe? |
| 8 | Accept | Business users try their real tasks (UAT) | Does it solve their problem? |
| 9 | Release | Controlled production rollout with rollback | Can we release safely? |
| 10 | Operate | Monitor quality, cost, incidents; improve | Is it still working and worth it? |

## Three-part roadmap

| Part | Name | Main outputs | Exit gate |
|---|---|---|---|
| 1 | Business discovery and stakeholder communication | Stakeholders, meetings, BRD, scope, risks, success criteria, ROI | G1: business, budget and data access approved |
| 2 | Solution architecture and technical design | FR, NFR, HLD, RAG pipelines, security, data, APIs, LLD, POC | G2: design approved and POC go decision |
| 3 | Implementation, testing and deployment | Team plan, build, testing, UAT, release, operations | G3: UAT sign-off and go-live approval |

## Working steps mapped to parts

| Step | Content | Part | State |
|---|---|---|---|
| 1 | Foundation documents | - | Drafted |
| 2 | Business discovery | 1 | In progress (Stage 1 of 4) |
| 3 | Requirements and HLD | 2 | Partial draft |
| 4 | Document ingestion | 2 | Partial draft |
| 5 | Online retrieval | 2 | Partial draft |
| 6 | Advanced RAG, security, database | 2 | Partial draft |
| 7 | API, LLD, POC | 2 | Partial draft |
| 8 | Engineering and implementation | 3 | Not started |
| 9 | Testing, UAT, deployment, operations | 3 | Not started |

Part 1 stages: **S1** stakeholders and discovery setup, **S2** question bank and meeting conversations, **S3** existing systems (As-Is, To-Be, gap), **S4** business documents and approval.
