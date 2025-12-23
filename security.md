# Security Model

## Goals
- Zero secrets in source control
- Least-privilege access
- Runtime-only secret exposure
- Audit-friendly configuration

## Secret Storage
All sensitive values are stored using **Nomad Variables**, including:
- Database credentials
- Encryption keys

Secrets are never:
- Hardcoded in job files
- Stored in Git
- Logged in plaintext

## Secret Injection
Secrets are injected using a Nomad `template` stanza with `env = true`.
They exist only:
- At allocation runtime
- In the task environment

## Access Control
- Nomad ACLs restrict who can read variables
- Job files are safe for public or shared repos

## Network Security
- Database access restricted to internal network
- Only HTTP/HTTPS exposed externally
- Optional TLS for MariaDB

## Compliance Benefits
- Meets zero-trust principles
- Audit-safe job specifications
- Clear separation of config and secrets