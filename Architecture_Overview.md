# Architecture Overview

## Purpose
This document describes the architecture of the n8n deployment on Nomad using an existing MariaDB database.

## High-Level Design
The system is designed to keep n8n **stateless**, with all persistent data stored externally in MariaDB.

User → Ingress (Traefik / HTTP) → n8n (Nomad Task) → MariaDB
↑
Nomad Variables

markdown
Copy code

## Components
- **Nomad**: Schedules and manages the n8n service
- **Docker**: Runs the n8n container
- **n8n**: Workflow automation engine
- **MariaDB**: Persistent datastore
- **Nomad Variables**: Secure secret storage

## Key Architectural Decisions
- SQLite is disabled to avoid data loss
- Secrets are injected at runtime only
- Database is accessed over a private network
- n8n can be restarted or rescheduled without losing data

## Scalability
- n8n is stateless and horizontally scalable
- Storage is decoupled from compute
- Scaling requires DB capacity planning

## Failure Handling
- Container crashes do not cause data loss
- Node failures trigger rescheduling
- MariaDB availability is a hard dependency
