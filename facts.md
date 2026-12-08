# Verified Facts Bank (Truth Source)

This file is the **single factual ground truth** for all master CV variants and any
on-demand tailored CVs. AI agents tailoring a CV **must only** draw skills,
metrics, roles, dates, and projects that are explicitly documented here (or already
present in the master variant `.tex` files). Never invent metrics, inflate scope,
or claim items listed under **Explicitly Excluded**.

---

## Identity & Contact

- **Name:** Valerii Zhyla
- **Phone:** `+49-1522-413-9431`
- **Email:** `valeriizhyla@gmail.com`
- **LinkedIn:** `https://linkedin.com/in/valerii-zhyla`
- **GitHub:** `https://github.com/ValeriiZhyla`
- **Location / Work Setup:** Germany (currently Remote, Germany)

---

## Core Engineering Strengths

- Deep **JVM / Java** knowledge (including JVM profiling) and production backend engineering (Spring Boot).
- Deep **SQL & relational database** knowledge (PostgreSQL profiling/optimization, zero-downtime DB migrations, Oracle, CloudNativePG).
- Strong **software architecture**, **distributed systems**, **ADRs / design reviews**, **zero-trust architecture**, and **UML** modeling proficiency.
- Production reliability & delivery: **observability, metrics, alerting**, **Kubernetes / Helm** deployment automation, and deep **GitLab CI/CD** expertise.
- Practical **Python / FastAPI / MCP** engineering for AI workflows, developer automation, and AI-ready technical documentation.
- Technical leadership: mentoring engineers and running internal knowledge-sharing workshops (AI, Java, Spring Boot, Kubernetes).

---

## Work Experience

### Senior Software Engineer (Full-time) — VIVAVIS AG
- **Dates:** May 2024 – Present
- **Location:** Remote, Germany
- **Confirmed stack:**
  - **Backend & distributed systems:** Java, Spring Boot, PostgreSQL, TimescaleDB (full production feature set), CloudNativePG, Kubernetes, NATS Core, NATS JetStream, mTLS, OAuth 2.0/OIDC, JWT, RBAC.
  - **AI & engineering automation:** primarily Python, FastAPI, SQLAlchemy, Pydantic, Model Context Protocol (MCP).
- **Verified achievements:**
  1. **B2B integration productization:** Drove the transition from bespoke B2B integrations to reusable product capabilities across an enterprise software portfolio, adopted by approximately 10 major customers and established as the standard for new integrations.
  2. **High-throughput energy data platform:** Owned the architecture and core implementation of a highly available energy data platform (Java, Spring Boot, NATS Core / NATS JetStream, PostgreSQL, TimescaleDB, CloudNativePG, Kubernetes), modernizing legacy components with horizontally scalable services designed for sustained 1M+ events/min and recovery from component failures. Served as primary technical point of contact for multiple teams adopting the platform, defining integration patterns, service boundaries, and rollout approaches.
  3. **Funded AI engineering initiative & MCP automation:** Launched a funded AI engineering initiative; technically lead a cross-team group of engineers developing Python/FastAPI MCP integrations and automation for code review, onboarding, and integration testing, used by dozens of employees across Engineering, QA, and Product.
  4. **Cross-team architectural leadership, ADRs & mentoring:** Initiated architectural improvements by identifying systemic bottlenecks, validating solutions through proofs of concept, running design evaluations and architecture reviews, writing ADRs, and guiding engineering teams through implementation and operational handover. Mentor engineers and run internal knowledge-sharing workshops on AI, Java, Spring Boot, and Kubernetes.
  5. **Service contracts & decoupling:** Drove the shift from rigid, centrally managed abstractions to team-owned data models and service contracts, designing and implementing the initial solutions while preserving stable external interfaces.
  6. **Automated Kubernetes / Helm installer (10+ products, ongoing):** Currently building a fully automated Helm-based Kubernetes infrastructure installer handling database migrations, secrets, and configuration across 10+ selectable enterprise products. *(Tailor-in for Platform/K8s-heavy roles; frame honestly as ongoing work unless updated.)*
  7. **Product-wide AI-ready documentation transformation (100+ engineers, ongoing):** Currently reforming product documentation across an organization of 100+ engineers into a structure that evolves alongside rapid AI-assisted development. *(Tailor-in for Staff/AI-transformation/DevEx roles; frame honestly as ongoing work.)*
  8. **Zero-trust security architecture (cloud, on-prem, hybrid):** Designed, architected, and rolled out a zero-trust security architecture using mTLS, OAuth 2.0, OIDC, JWT, and RBAC across cloud, on-premises, and hybrid deployments under critical-infrastructure (KRITIS) security constraints, establishing end-to-end authentication and encryption standards across microservices.
  9. **Production reliability & performance:** Hands-on ownership of observability, metrics, alerting (Prometheus, Grafana, Loki), zero-downtime database migrations (Liquibase), and JVM / PostgreSQL profiling.

### Software Engineer (Part-time) — VIVAVIS AG
- **Dates:** Jul 2021 – May 2024
- **Location:** Remote, Germany
- **Verified achievements:**
  1. **Spring Boot modernization:** Advocated for Spring Boot adoption over proprietary Java frameworks, reengineered legacy backend services, and analyzed existing architectures to support modernization.
  2. **Kubernetes & CI/CD modernization:** Designed and deployed Kubernetes-based infrastructure and highly available applications to meet strict availability SLAs; built CI/CD pipelines with GitLab CI/CD, Docker, and Kubernetes to move from legacy deployment methods to container-based strategies.
  3. **Distributed services & integration:** Designed and improved fault-tolerant distributed services and high-load microservices using REST, MQ communication, Spring Boot, and Apache frameworks (including Apache Camel).
  4. **Database optimization:** Optimized high-load production PostgreSQL databases for throughput and reliability.
  5. **Testing & quality practices:** Led adoption of automated testing and TDD practices in Java projects using JUnit, Mockito, and Cucumber.
  6. **Regulatory & international stakeholders:** Translated regulatory and business requirements into technical specifications, collaborating with stakeholders across multiple countries on interface design and reusable solutions.

### Working Student Software Engineer (Part-time) — IDS GmbH
- **Dates:** Mar 2018 – Jul 2021
- **Location:** Ettlingen, Germany
- **Verified achievements:**
  1. **Full-stack & internal web apps:** Designed, developed, and maintained full-stack enterprise applications—including internal data analysis and visualization web apps using Spring Boot and Vue.js, and data processing/analysis tools in Java and Python.
  2. **Legacy refactoring:** Contributed to refactoring a critical legacy system to improve performance, reliability, and maintainability.
  3. **Database & workflow automation:** Designed, maintained, and optimized PostgreSQL and Oracle database schemas, queries, and integrations; automated operational tasks and workflows with Bash and Python.

---

## Education

- **Institution:** Karlsruhe Institute of Technology (KIT), Karlsruhe, Germany
- **M.Sc. Computer Science:** Apr 2022 – May 2024 *(final grade 1.6; do not show grades or thesis by default on CVs)*
  - *Official Specializations:*
    - **Software Engineering and Compiler Construction** (1.6): Software Architecture and Quality (1.0), Software-Evolution (1.3), Model-Driven Software Development (1.3), Requirements Engineering (1.3), Software Engineering II, Software Product Line Engineering, Software Test and Quality Management.
    - **Telematics** (1.7): Distributed Computing (1.0), Web Applications and Service-Oriented Architectures II, Telematics.
  - *Elective:* Data Science I (1.7), Computer Architecture, Formal Systems.
  - *Minor:* Business Economics (2.0; Entrepreneurship & Startup Experience 1.3, Market Engineering, Auction Theory).
  - *Master's Thesis (1.0 — omit by default):* "Performance Modeling of Distributed Computing" (collaboration involving the CERN computational grid). Reference only if explicitly requested, emphasizing distributed systems / automation rather than ML.
- **B.Sc. Computer Science:** Oct 2017 – Mar 2022 *(do not show grade or thesis by default on CVs)*
  - *Minor:* Business Administration (1.9; Financial Data Science 1.7, Financial & Cost Accounting 1.3, Finance & Accounting).
  - *Notable Electives:* Web Applications & Service-Oriented Architectures I (1.0), Mobile Computing & IoT, HCI.
  - *Bachelor's Thesis (omit by default):* "Analysis and Guarantee of Operational Requirements of Microservices".

---

## Verified Technical Skills

### Core (Active, Interview-Ready)
- **Languages:** Java (deep JVM, GraalVM, JNI, JNA), Python, SQL (deep DB/SQL), Bash
- **Backend & APIs:** Spring Boot, FastAPI, SQLAlchemy, Pydantic, REST, gRPC, GraphQL, OpenAPI / Swagger, Protobuf, Hibernate, JDBC, Apache Camel
- **Distributed Systems & Messaging:** NATS Core, NATS JetStream, Apache Kafka, Event-Driven Architecture, Microservices
- **AI & Developer Tooling:** Model Context Protocol (MCP), LLM evaluation pipelines, AI-assisted engineering automation, Coding Agents
- **Data & Storage:** PostgreSQL (profiling & tuning), TimescaleDB, CloudNativePG, Redis, S3 / MinIO, SQLite, Oracle, Liquibase, Zero-Downtime DB Migrations
- **Infrastructure, CI/CD & Observability:** Kubernetes, Helm, Docker, Docker Compose, GitLab CI/CD (strong), GitHub Actions, Nginx, Caddy, Traefik, Prometheus, Grafana, Loki, Alerting, Maven
- **Security & Auth:** OAuth 2.0 / 2.1, OIDC, JWT, RBAC, mTLS, Zero-Trust Architecture
- **Testing & Architecture:** JUnit, Mockito, Cucumber, Testcontainers, Playwright, TDD, Software Architecture, DDD (Domain-Driven Design), ADRs, UML, JVM Profiling

### Working Familiarity (Include Only When Relevant; Do Not Oversell as Primary Specialty)
- **Languages (tailor into Technical Skills when a posting requires them; do not invent prior production roles):** Kotlin, Go
- **Cloud & IaC:** AWS, Terraform
- **Observability:** OpenTelemetry
- **Frontend / Full-stack:** TypeScript, JavaScript, HTML, CSS, React, Next.js (multiple full-stack projects); Vue.js (historical — IDS GmbH)

### Academic / Prior Exposure (Context Only; Omit from Standard CVs Unless Directly Relevant)
- **Languages (university background):** C, C++, Haskell, Prolog, Clojure

---

## Languages

- **English:** C1
- **German:** C1
- **Ukrainian:** Native
- **Russian:** Native

---

## Open Source Projects (Public, Verified — Omit by Default)

### Job Radar (`github.com/ValeriiZhyla/job-radar` · `jobs.valeriizhyla.com`)
- **What it is:** Self-hosted, multi-user AI job-search workspace and application tracker built with Python, FastAPI, SQLite, and Docker Compose.
- **Verified architecture & AI engineering highlights:**
  - Two-stage budgeted LLM screening & verification pipeline via OpenRouter (BYOK with per-account encrypted credentials and hard per-run/monthly USD limits).
  - Three unprivileged Docker containers (`web`, durable background `worker`, and a networkless `cv-parser` sandbox for untrusted CV parsing).
  - Local stdio MCP server and remote HTTPS MCP server with OAuth 2.1 for AI clients (read-only by default with guarded write controls and prompt-injection containment).
  - Optional email digests and Telegram bot notifications.
- **When to include:** Omit from master CVs by default. Optionally add under an **Open Source** section (not "Selected Project") only when tailoring for AI-native startups, DevTools, or Applied AI roles that specifically value public LLM/MCP repositories.

---

## Explicitly Excluded (Do NOT Use)

- **Legacy post-uni percentages and rough counts:** Do not pull unverified or inflated numbers from early-career drafts (`300%`, `400%`, `200%`, `80%`, `60%`, `50%`, `30%`, `10 TB`, `99.99%`, `200k+ LOC`, `50+`, `40+`, `20+`, `10+`, `8`, `6`). Keep only the vetted metrics above (`~10 major customers`, `1M+ events/min`, `dozens of employees`).
- **Unconfirmed / university-only skills:** Do not list `MongoDB`, `Apache Hadoop`, `Apache Spark`, or `PyTorch` unless explicitly re-confirmed by Valerii.
