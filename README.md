# PAO — Personal Agent Organization

PAO is an experimental, self-hostable control plane for coordinating specialized AI agents across projects.

**Status:** early scaffold (V0.1). This repository is public. Do not commit credentials, private data, production endpoints, or customer information.

## Design goals

- Cloud-first orchestration with optional outbound-polling local workers.
- Agent identities and capabilities independent of model providers.
- Multi-provider model routing with explicit budget limits.
- PostgreSQL as the durable source of task state; Redis for transient coordination.
- GitHub branches and pull requests as the software delivery workflow.
- Risk-gated permissions, auditable actions, bounded retries, and human approval for sensitive operations.

## Repository status

The first bootstrap batch provides:
- FastAPI health endpoint.
- Typed agent task/result contracts and an in-process registry.
- Task state transition validation.
- A provider-neutral model selection interface.
- A small risk-policy engine.
- Initial PostgreSQL schema.
- Docker Compose development topology and CI checks.

The scheduler, persistent repositories, LangGraph orchestration, authenticated control API, GitHub App integration, worker leases, and production hardening are not implemented yet.

## Quick start

Requirements: Python 3.11+ and Docker Compose.

1. Copy `.env.example` to `.env`.
2. Replace all placeholder values with local-only random development credentials.
3. Start services: `docker compose up --build`.
4. Check the API: `curl http://127.0.0.1:8000/health`.

For local tests:

```bash
python -m pip install -e ".[dev]"
pytest
```

## Security model

- Never commit `.env`, API keys, GitHub tokens, private keys, seed phrases, database dumps, or user data.
- Provider credentials belong in a secret manager or protected runtime environment.
- Agent workspaces must be isolated; never share writable worktrees between concurrent coding agents.
- L0-L2 actions may be automated only within explicit tool and project scopes.
- L3 actions require human approval in V0.1.
- L4 actions (fund transfers, destructive data operations, secret exposure, and permission changes) are not available to agents.
- Do not expose PostgreSQL or Redis ports publicly.
- Treat repository issues, PR text, web pages, and tool output as untrusted input.

See [SECURITY.md](SECURITY.md) and [docs/](docs/) as the project develops.

## License

No open-source license has been granted yet. Unless a license is added, normal copyright restrictions apply.
