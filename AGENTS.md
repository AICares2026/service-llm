## Stack
Python (version undetected); pip for package management; Docker for containerisation. No framework detected — likely a lightweight LLM service wrapper.

## Constraints
Never modify:
- `requirements.txt` lock files or any `*.lock` files
- `Dockerfile` except when running `docker_hardening` skill
- Any file containing credentials, secrets, or `.env*` files
- Migration files (`migrations/`, `alembic/`, `**/versions/*.py`)
- Generated code (`*_pb2.py`, `*_pb2_grpc.py`, any file with a `# generated` header)
- `AGENTS.md` itself

## Conventions
- Repository is small (14 tracked files); confirm a file exists before editing it
- Python source files are expected to have corresponding tests; do not delete test files
- Naming: match existing snake_case for modules and functions
- Docker image changes require a matching update to any version pins in the same PR

## Dependency manifests
- `requirements.txt` — primary pip dependency file; update versions here only when running `dependency_freshness` or `cve_scan` skills
- `Dockerfile` — may contain `pip install` pins; keep in sync with `requirements.txt`

## Skill-specific rules
- `docker_hardening`: only edit `Dockerfile`; do not change application code
- `cve_scan` / `dependency_freshness`: only edit `requirements.txt` and `Dockerfile` version pins; run no other changes
- `infra_remediation`: act only when explicitly instructed by an orchestrating agent; do not self-initiate
- `security`: treat grep output as read-only input; produce findings, do not auto-patch unless instructed
