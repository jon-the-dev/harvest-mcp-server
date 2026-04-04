# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| latest  | Yes       |

## Reporting a Vulnerability

**Do NOT open a public GitHub issue for security vulnerabilities.**

Email **security@zerodaysec.com** with:

- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if known)

We will acknowledge within **48 hours** and aim to release fixes for critical issues within **30 days**.

## Credential Security

This server requires two environment variables:

| Variable | Description |
|----------|-------------|
| `HARVEST_ACCOUNT_ID` | Your Harvest account ID (found in your Harvest URL or account settings) |
| `HARVEST_API_KEY` | A Harvest Personal Access Token or OAuth 2.0 token |

**Best practices:**
- Use a **Personal Access Token** scoped to a dedicated Harvest user with the minimum permissions needed.
- Prefer a dedicated service-account user rather than a personal admin account for automated integrations.
- Store credentials in a `.env` file locally and ensure `.env` is in your `.gitignore` — **never commit credentials to source control**.
- Rotate your API key immediately if it is exposed or you suspect unauthorized access.

## Security Considerations

- This server exposes Harvest project, client, and time-entry data to the AI assistant that invokes it. Harvest data may include client names, billing rates, and employee time records — ensure the deployment environment is appropriately access-controlled.
- Docker deployments run as a non-root user (see `Dockerfile`). Do not override `USER` without understanding the security implications.
- Network access from the deployment environment to `api.harvestapp.com` should be restricted to this integration only in production environments.
