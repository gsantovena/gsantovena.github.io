---
layout: single
title: Resume
tags: [resume, certifications, work, experience]
modified: 2026-12-06
permalink: /resume/
excerpt: "Work experience, certifications, trainings."
toc: true
toc_label: "Overview"
toc_icon: "book"
toc_sticky: true
toc_levels: 2
#image:
#  feature: sample-image-3.jpg
#  credit: WeGraphics
#  creditlink: http://wegraphics.net/downloads/free-ultimate-blurred-background-pack/
---

<div class="resume-actions" markdown="0">
  <a class="btn btn--primary" href="{{ '/assets/files/resume.pdf' | relative_url }}" download="Gerardo-Santovena-Resume.pdf"><i class="fas fa-file-pdf" aria-hidden="true"></i> Download PDF</a>
  <button type="button" class="btn btn--inverse" onclick="window.print()"><i class="fas fa-print" aria-hidden="true"></i> Print</button>
</div>

<header class="resume-print-header" markdown="0">
  <h1>{{ site.author.name }}</h1>
  <p class="resume-print-header__title">DevOps &amp; Site Reliability Engineer</p>
  <p class="resume-print-header__contact">
    {{ site.author.location }} ·
    <a href="mailto:{{ site.author.email }}">{{ site.author.email }}</a> ·
    <a href="{{ site.url }}">{{ site.url | remove: 'https://' }}</a> ·
    <a href="https://www.linkedin.com/in/gsantovena">linkedin.com/in/gsantovena</a> ·
    <a href="https://github.com/gsantovena">github.com/gsantovena</a> ·
    <a href="https://www.credly.com/users/gerardo-santovena/badges">Credly</a>
  </p>
</header>

## Professional Summary

DevOps and Site Reliability Engineer with 20+ years of experience designing, automating, and operating
production infrastructure across AWS, GCP, Azure, and on-premises environments. Certified Kubernetes
Administrator and Terraform Associate with deep Linux expertise, a track record of leading SRE and
network operations teams, and a background as a certified technical trainer. Currently focused on
AI-assisted software delivery: applying agentic coding tools and structured workflows such as
Spec-Driven Development to ship infrastructure and application changes faster without trading away
reliability, security, or reviewability.

## Work Experience

### Northfield IT

**DevOps Engineer** · 2022 – Present
{: .job-meta}

* Partner with stakeholders to gather requirements and translate them into technical specifications,
  architecture designs, and delivery plans for cloud and on-premises systems.
* Design, build, and operate automated infrastructure using Infrastructure as Code, containerization,
  and CI/CD pipelines, reducing manual effort and configuration drift across environments.
* Model data flows, processes, and network topologies to evaluate the performance, scalability, and
  reliability of proposed architectures before implementation.
* Lead the integration, rollout, and lifecycle management of operating systems, networking, and
  application platforms, including upgrades, troubleshooting, and runbook creation.
* Embed automated testing, security controls, and quality gates into the delivery pipeline to catch
  defects and vulnerabilities before they reach production.
* Introduced AI-assisted engineering practices to the delivery workflow, using agentic coding tools
  with Spec-Driven Development to accelerate automation, documentation, and dependency/security
  maintenance while keeping every change peer-reviewed and pipeline-validated.

### Pythian

**Linux Site Reliability Consultant** · 2018 – 2022
{: .job-meta}

* Delivered SRE consulting to multiple enterprise clients, owning the design, implementation, and
  operation of production systems across **Linux, Windows, GCP, AWS, Azure, Kubernetes,
  Elasticsearch/Kibana, Redis, HAProxy, Hadoop/Ambari, Datadog, and New Relic**.
* Resolved client-reported and alert-driven incidents within contractual SLAs, performing root cause
  analysis and implementing permanent fixes to prevent recurrence.
* Automated configuration management with **Puppet** and **Ansible**, and developed scripts and
  tooling to enforce system health and eliminate repetitive operational work (toil).
* Designed and implemented CI/CD pipelines to standardize builds and deployments for client teams.
* Planned and executed zero/low-downtime platform upgrades, migrations, and configuration changes.
* Managed competing priorities across concurrent clients and projects, staying composed and
  methodical during high-severity production incidents.

### Vantage Media

**Lead SRE & Network Operations Manager** · 2015 – 2017
{: .job-meta}

* Led the SRE and network operations function, balancing hands-on engineering with team leadership
  and on-call ownership.
* Partnered with development teams to ship new features, services, and releases with production
  readiness built in from the start.
* Owned site reliability and performance: defined monitoring, scaled infrastructure to meet traffic
  demand, and led response to site-down incidents.
* Built internal automation tools that reduced manual operations and improved deployment consistency.
* Drove continuous improvement of infrastructure quality and documented system designs and
  operational procedures.

### Web Dev Inc

**Network Operations Manager** · 2015
{: .job-meta}

* Directed incident management, monitoring, and tracking, ensuring service-level and process
  compliance.
* Built a proactive operations culture centered on SLA adherence and meaningful, metrics-driven
  reporting.
* Managed vendor relationships, performance reporting, and escalations.

**Senior Systems Administrator** · 2012 – 2014
{: .job-meta}

* Designed, implemented, and maintained redundant, scalable cloud infrastructure for n-tier web
  applications built on multiple languages, running on Linux and Windows Server 2008/2012.
* Administered **MySQL, PostgreSQL, and SQL Server 2008** database systems.
* Maintained the corporate LAN and site-to-site VPNs connecting international offices.
* Documented system architectures and provided 24/7 monitoring of production sites.

### Agroamérica

**Chief Technical Officer** · 2011 – 2012
{: .job-meta}

* Set technology direction and led the design and delivery of new infrastructure projects.
* Managed the technical support and end-user support teams.

### ACS Guatemala

**Senior Systems Engineer** · 2009 – 2011
{: .job-meta}

* Administered and troubleshot Linux and Windows Server environments.
* Designed and implemented infrastructure projects for enterprise clients.

### Prosisco / Executrain

**Technology Consultant & Trainer** · 2005 – 2009
{: .job-meta}

* Designed, deployed, migrated, and supported Microsoft Windows Server, Active Directory, ISA Server,
  Exchange Server, IIS, and SQL Server environments for organizations across Guatemala.
* Designed, deployed, migrated, and supported Linux systems.
* Microsoft Certified Trainer (MCT) for the MCSE Messaging and Security tracks.
* Delivered CompTIA A+, Network+, and Linux+ certification training, plus Java and PHP courses.

### ITM

**Technology Consultant, Trainer & Developer** · 2001 – 2005
{: .job-meta}

* Consulted on Linux, Windows, Solaris, and Mac OS X systems.
* Developed web applications in ASP.NET and PHP.
* Delivered Java, ASP.NET, and Linux administration training.

## AI-Assisted Engineering

Hands-on practitioner of AI-assisted software delivery, treating coding agents as force multipliers
inside a disciplined engineering process rather than a replacement for one.

* **Spec-Driven Development (SDD):** Write the specification first (requirements, constraints,
  acceptance criteria, and an implementation plan) and use it as the contract that drives agent
  output, so generated code is traceable, testable, and reviewable against explicit intent.
* **Organic-Driven Development:** For exploratory work, evolve the solution iteratively in short
  feedback loops with the agent, letting structure emerge from working code, then consolidate what
  was learned into specs, tests, and documentation.
* **Agentic coding tools:** Daily use of Claude Code for infrastructure, automation, and application
  work, including project-level context files (`CLAUDE.md`), custom skills and slash commands, hooks,
  MCP server integrations, and subagents for parallel tasks.
* **Context engineering:** Curate repository context, conventions, and guardrails so agents produce
  output consistent with team standards on the first pass.
* **Guardrails & governance:** Keep humans in the loop with branch-per-change workflows, pull request
  review, CI validation, least-privilege tool permissions, and secret hygiene for all AI-generated
  changes.
* **Applied use cases:** Infrastructure as Code, CI/CD pipelines, dependency and security-vulnerability
  remediation, troubleshooting, and technical documentation.

## Technologies

* **Operating Systems:** Linux (CentOS, CoreOS, Debian, Red Hat, Ubuntu), Windows Server
* **Cloud Platforms:** Amazon Web Services (AWS), Google Cloud Platform (GCP), Microsoft Azure
* **AWS Services:** CloudFormation, CloudFront, CloudWatch, CodeCommit, EC2, ECS, Elastic Beanstalk,
  ElastiCache, EMR, OpsWorks, RDS, Redshift, Route 53, S3, SES, SNS, VPC, WorkSpaces, AWS CLI
* **Containers & Orchestration:** Docker, Kubernetes
* **Infrastructure as Code:** AWS CloudFormation, Terraform
* **Configuration Management:** Ansible, Chef, Puppet
* **CI/CD:** GitHub Actions, Jenkins, CI/CD pipeline design and implementation
* **Observability & Monitoring:** Amazon CloudWatch, Datadog, Elasticsearch & Kibana, New Relic
* **Databases & Caching:** MySQL, PostgreSQL, Redis, SQL Server
* **Data & Streaming:** Apache Hadoop (Ambari), Apache Kafka, Apache ZooKeeper
* **Networking & Load Balancing:** F5 BIG-IP (iRules), HAProxy, LAN/VPN
* **AI-Assisted Development:** Claude Code, Model Context Protocol (MCP), Spec-Driven Development
* **Programming Languages:** C#, Go, Java, Perl, PHP, Python, Scala, Tcl

## Certifications

[Credly Profile](https://www.credly.com/users/gerardo-santovena/badges)

* Certified Kubernetes Administrator
* Google Cloud Certified - Associate Cloud Engineer
* AWS Certified Solutions Architect
* AWS Certified Developer
* Linux Foundation Certified System Administrator
* HashiCorp Certified: Terraform Associate
* CompTIA A+
* CompTIA Network+
* CompTIA Linux+
* MCSA +Messaging
* MCT
