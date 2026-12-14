#set document(title: "Resume", author: "Your Name")
#set page(paper: "us-letter", margin: (x: 0.6in, y: 0.45in))
#set text(font: ("Calibri", "Carlito", "Liberation Sans", "Arial"), size: 10.5pt)
#set par(justify: false, leading: 0.5em, spacing: 0.6em)
#set list(marker: text(fill: rgb("#1f3a93"), [•]), indent: 4pt, body-indent: 6pt, spacing: 0.5em)

#let serif = ("Linux Libertine", "Libertinus Serif", "Times New Roman")

#let section(title) = {
  v(5pt)
  text(font: serif, size: 11pt, weight: "bold", smallcaps(title))
  v(-6pt)
  line(length: 100%, stroke: 0.8pt)
  v(-3pt)
}

#let entry(lhs, mid, rhs) = grid(
  columns: (1fr, auto, 1fr),
  align: (left, center, right),
  strong(lhs), strong(mid), strong(rhs),
)

#let ulabel(body) = underline(body)

#let dashes(..items) = {
  set list(marker: [–], indent: 10pt, body-indent: 8pt)
  list(..items)
}

#let ilink(url, txt) = text(fill: blue, emph(link(url, txt)))

#grid(
  columns: (1fr, auto, 1fr),
  align: (left + top, center + top, right + top),
  row-gutter: 6pt,
  text(font: serif, size: 11pt)[Owerri, Imo State],
  text(font: serif, size: 22pt, weight: "bold", smallcaps[Victor Chinekezi]),
  text(font: serif, size: 11pt, ilink("mailto:numterminal@gmail.com", "numterminal@gmail.com")),

  text(font: serif, size: 11pt, ilink("https://github.com/xoxyn", "github.com/xoxyn")),
  [],
  text(font: serif, size: 11pt, ilink("https://www.nyxox.dev", "www.nyxox.dev")),
)

#section[Education]
#entry("Owerri, Imo", "Federal University of Technology, Owerri", "Sept 2023 – June 2028")
#list(
  [*Major:* Computer Science, B.S.E],
  [*Programming Coursework:* Algorithms & Data Structures, Operating Systems, Networks, Computer Vision],
  [*EE Coursework:* Embedded Systems, IoT, Computer Arch., Circuits, Logic Design, VLSI Design, Signal Processing],
)

#section[Employment]

#entry("Lead Backend Engineer", "Lenor Software", "Sept 2026 - Present")
Lenorsoft (#ilink("https://lenorsoft.vercel.app/", "www.lenorsoft.com")): Software Development Agency
#list(
  [Led backend development for 5 client projects, designing REST and GraphQL APIs in Node.js (TypeScript) serving 2M+ requests/day with 120ms p95 latency.],
  [Reduced API response times by 45% by optimizing PostgreSQL queries, adding composite indexes, and introducing Redis caching for high-traffic endpoints.],
  [Designed and shipped a modular microservice architecture on AWS, cutting deployment time from 40 to 8 minutes using Docker and CI/CD pipelines in GitHub Actions.],
  [Implemented authentication and authorization (JWT, OAuth2, RBAC) and rate limiting, securing endpoints across 5 production applications.],
  [Mentored 4 engineers, established code review standards and test coverage targets, raising coverage from 35% to 80%.],
  [#ulabel[Tech stack:] Node.js, TypeScript, Python, PostgreSQL, Redis, AWS (EC2, RDS, S3, Lambda), Docker, GitHub Actions, Git.],
)

#v(6pt)

#entry("Backend Developer, Intern", "FoodHut", "Jan - Jun 2026")
FoodHut (#ilink("https://www.foodhut.co", "www.foodhut.co")): Food Ordering Platform
#list(
  [Assisted a senior engineer on a single REST API serving both the FoodHut website and mobile app, contributing to an existing production codebase.],
  [Supported the migration of backend services from Rust to TypeScript, helping simplify onboarding for new developers.],
  [Implemented and fixed 6 API endpoints and resolved 15+ bugs, working within established code review and Git workflows.],
  [Wrote unit and integration tests for migrated modules, helping maintain behavior parity between the Rust and TypeScript versions.],
  [#ulabel[Tech stack:] TypeScript, Node.js, Rust (read and reference), REST APIs, Git, Postman.],
)

#section[Software Projects]

*Personal Website:* #ilink("www.nyxox.dev", "www.nyxox.dev") #text(size: 8.5pt)[(for additional information and projects)]

#v(2pt)
*Kyro: Self-Hosted Document Storage and RAG API* - #ilink("https://github.com/Kyroinfra/Kyro", "Kyro")
#dashes(
  [Built a self-hosted RAG API with Express 5, TypeScript, and PostgreSQL with pgvector that ingests PDF, DOCX, and TXT files, embeds chunks, and answers grounded questions using local Ollama models.],
  [Implemented hybrid retrieval by fusing pgvector cosine search with Postgres full-text search using Reciprocal Rank Fusion, with a single scope resolver shared by the search and ask endpoints.],
  [Designed JWT and scoped API-key authentication, per-key rate limiting, usage logging, and HMAC-signed webhooks with exponential-backoff retries.],
  [Published a typed TypeScript SDK to npm (\@kyroinfra/kyro) with streaming responses and a typed error hierarchy.],
  [#ulabel[Utilized:] TypeScript, Express, PostgreSQL, pgvector, Drizzle ORM, Zod, Ollama, Docker Compose, nginx],
)

*Cura: Self-Hosted Security Monitoring Platform* - #ilink("https://github.com/xoxyn/cura", "Cura")

#dashes(
  [Built a self-hosted platform that scans JavaScript repositories on every GitHub push with Semgrep, OSV Scanner, and TruffleHog, and shows findings in a Next.js dashboard.],
  [Designed an event-driven pipeline using Express webhooks, BullMQ workers, and Redis, with job supersession so a newer push cancels stale scans.],
  [Streamed live scan logs to the browser using Redis pub/sub and server-sent events, and added AI-generated finding explanations through the Groq API.],
  [Integrated GitHub App installation tokens and OAuth (Better Auth), and deployed with Docker Compose and Kubernetes (kind, Helm).],
  [#ulabel[Utilized:] Node.js, Express, Next.js, PostgreSQL, Redis, BullMQ,Docker Compose],
)

*Farm: Distributed Mandelbrot Tile Server* - #ilink("https://github.com/xoxyn/farm", "renderFarm")


#dashes(
  [Built a distributed deep-zoom renderer where Rust workers render tiles on demand and a Fastify and WebSocket gateway streams viewport updates to a Svelte client.],
  [Implemented hot and cold priority lanes on Redis Streams, in-flight de-duplication so many viewers trigger a single render, and TTL-based dropping of stale tasks.],
  [Added fault tolerance with leases reclaimed via XAUTOCLAIM, a dead-letter stream after repeated failures, and idempotent tile storage in S3-compatible object storage.],
  [Shared types between Rust and TypeScript with ts-rs, and deployed horizontally scalable workers on Kubernetes with Helm.],
  [#ulabel[Utilized:] Rust, TypeScript, Fastify, WebSockets, Redis Streams, S3 (Rustfs), Docker, Kubernetes, Helm],
)

#section[Technical Skills]
*AI:* Coding agents (Claude Code, OpenCode, Pi), multi-agent orchestration (Herdr), retrieval-augmented generation (RAG).\
*Languages:* _(proficient)_: TypeScript, JavaScript, Go, Python, SQL #h(6pt) _(familiar)_: Rust, C++. \
*Backend & Data:* Node.js, Express, Fastify, Next.js, REST, GraphQL, WebSockets, PostgreSQL (pgvector), Redis (BullMQ, Streams), Drizzle ORM, Zod.\
*Infrastructure & DevOps:* AWS (EC2, RDS, S3, Lambda), Docker, Kubernetes, Helm, GitHub Actions, nginx, Unix.\
*Engineering Practices:* (CI), GIT, verification and testing, EDA, User research.\
*Tools & Security:* Git, Postman, Semgrep, OSV Scanner, TruffleHog, JWT, OAuth2.
