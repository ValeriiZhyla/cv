# Verified Facts Bank (Truth Source)

This file is the **single factual ground truth** for all master CV variants and any
on-demand tailored CVs. AI agents tailoring a CV **must only** draw skills,
metrics, roles, dates, and projects that are explicitly documented here (or already
present in the master variant `.tex` files). Never invent metrics, inflate scope,
or attach technologies to roles/bullets where they are not confirmed below.

---

## Identity & Contact

- **Name:** Valerii Zhyla
- **Phone:** `+49-1522-413-9431`
- **Email:** `valeriizhyla@gmail.com`
- **LinkedIn:** `https://linkedin.com/in/valerii-zhyla`
- **GitHub:** `https://github.com/ValeriiZhyla`
- **Location / Work Setup:** Germany (currently Remote, Germany)

---

## Work Experience

### Senior Software Engineer (Full-time) — VIVAVIS AG
- **Dates:** May 2024 – Present
- **Location:** Remote, Germany
- **Verified achievements:**
  1. **B2B integration productization:** Drove the transition from bespoke B2B integrations to reusable product capabilities across an enterprise software portfolio, adopted by approximately 10 major customers and established as the standard for new integrations.
  2. **High-throughput energy data platform:** Owned the architecture and core implementation of a highly available energy data platform, modernizing legacy components with horizontally scalable services designed for sustained 1M+ events/min and recovery from component failures.
  3. **Funded AI engineering initiative & MCP automation:** Launched a funded AI engineering initiative; technically lead a cross-team group of engineers developing MCP integrations and automation for code review, onboarding, and integration testing, used by dozens of employees across Engineering, QA, and Product.
  4. **Cross-team architectural leadership:** Initiated architectural improvements by identifying systemic bottlenecks, validating solutions through proofs of concept, and guiding engineering teams through implementation and operational handover.
  5. **Service contracts & decoupling:** Drove the shift from rigid, centrally managed abstractions to team-owned data models and service contracts, designing and implementing the initial solutions while preserving stable external interfaces.

### Software Engineer (Part-time) — VIVAVIS AG
- **Dates:** Jul 2021 – May 2024
- **Location:** Remote, Germany
- **Verified achievements:**
  1. **Spring Boot modernization:** Advocated for Spring Boot adoption over proprietary Java frameworks, reengineered legacy backend services, and analyzed existing architectures to support modernization.
  2. **Kubernetes & high availability:** Designed and deployed Kubernetes-based infrastructure and highly available applications to meet strict availability SLAs.
  3. **Regulatory & stakeholder translation:** Translated regulatory and business requirements into technical specifications, collaborating with stakeholders on interface design and implementation.

### Working Student Software Engineer (Part-time) — IDS GmbH
- **Dates:** Mar 2018 – Jul 2021
- **Location:** Ettlingen, Germany
- **Verified achievements:**
  1. **Full-stack enterprise apps:** Designed, developed, and maintained full-stack enterprise applications, including backend services, database integrations, and user interfaces.
  2. **Database & workflow automation:** Designed and maintained PostgreSQL and Oracle database schemas, queries, and integrations, while automating operational workflows.

---

## Education

- **Institution:** Karlsruhe Institute of Technology (KIT), Karlsruhe, Germany
- **M.Sc. Computer Science:** Apr 2022 – May 2024
- **B.Sc. Computer Science:** Oct 2017 – Mar 2022

---

## Verified Technical Skills

- **Languages:** Java, Python, SQL
- **Backend:** Spring Boot, FastAPI
- **Distributed Systems:** NATS JetStream, Apache Kafka, Event-Driven Architecture
- **AI & Tooling:** Model Context Protocol (MCP), LLM evaluation pipelines, AI-assisted engineering automation
- **Data & Storage:** PostgreSQL, Redis, CloudNativePG, SQLite (and Oracle from IDS GmbH)
- **Infrastructure:** Kubernetes, Helm, Docker (Docker Compose)

---

## Languages

- **English:** C1
- **German:** C1
- **Ukrainian:** Native
- **Russian:** Native

---

## Selected Projects (Public, Verified)

### Job Radar (`github.com/ValeriiZhyla/job-radar` · `jobs.valeriizhyla.com`)
- **What it is:** Self-hosted, multi-user AI job-search workspace and application tracker built with Python, FastAPI, SQLite, and Docker Compose.
- **Verified architecture & AI engineering highlights:**
  - Two-stage budgeted LLM screening & verification pipeline via OpenRouter (BYOK with per-account encrypted credentials and hard per-run/monthly USD limits).
  - Three unprivileged Docker containers (`web`, durable background `worker`, and a networkless `cv-parser` sandbox for untrusted CV parsing).
  - Local stdio MCP server and remote HTTPS MCP server with OAuth 2.1 for AI clients (read-only by default with guarded write controls and prompt-injection containment).
  - Optional email digests and Telegram bot notifications.
- **When to include:** Default on `variants/ai-platform.tex`; optional swap-in on tailored CVs for Python, FastAPI, AI/LLM, or MCP roles. Usually omit on pure Java/enterprise backend CVs to maximize space for VIVAVIS impact.

---

## TODO — Valerii to Confirm (Do NOT assume until filled in)

Until confirmed below, **do not** attach specific technologies from the Skills section to individual VIVAVIS Senior SE bullets:
- [ ] Exact stack used for the **1M+ events/min energy data platform** (e.g., Java/Spring Boot, NATS JetStream vs. Kafka, PostgreSQL/CloudNativePG, Redis, Kubernetes).
- [ ] Exact stack used for the **funded AI engineering initiative / MCP integrations** (e.g., Python/FastAPI, TypeScript, specific LLM providers).
- [ ] Exact stack used for the **B2B integration productization** and **service contracts**.
- [ ] Any additional verified scale/team metrics (e.g., team count, latency/uptime SLAs, M.Sc. thesis topic if relevant to AI/distributed systems).
