# Snowflake Cortex Agent in Microsoft Teams

Connect a Snowflake Cortex agent to Microsoft Teams so business users can ask
questions of their data in plain English — right inside Teams — using a governed,
read-only role.

This repo contains a complete, from-scratch setup guide and the SQL scripts used
to wire Snowflake to Microsoft Entra ID (Azure AD) and expose Cortex agents in Teams.

---

## What this does

```
A user types a question in Teams
   -> Microsoft logs them in (Entra ID / OAuth)
   -> Snowflake checks who they are + which ROLE they have
   -> the Cortex agent runs (read-only) and answers in the chat
```

A user asks "Which insurers have the highest claim rejection rates?" in plain
English and gets a governed, accurate answer drawn from the Snowflake warehouse —
no SQL, no dashboards, no leaving Teams.

---

## Contents

| File | What it is |
|------|-----------|
| `Cortex_Agent_MicrosoftTeams_Guide.docx` | The full step-by-step guide (create the Microsoft/Azure account, connect Snowflake, use it in Teams) |
| `SecurityIntegration_Microsoftteams.sql` | Creates the Snowflake EXTERNAL_OAUTH security integration that trusts your Entra ID tenant |
| `readerrolesetup_microsoftteams.sql` | Creates a read-only role and grants it exactly what a Cortex agent needs (governance layer) |

---

## The setup, in short

1. **Microsoft side** — create/confirm an Azure (Entra ID) tenant, find your Tenant ID, set up Teams.
2. **Grant admin consent** for the two Snowflake apps in your Microsoft tenant (browser).
3. **Create the security integration** in Snowflake (`SecurityIntegration_Microsoftteams.sql`) using your Tenant ID.
4. **Create a reader role + grants** (`readerrolesetup_microsoftteams.sql`) so business users query the agent read-only, never as ACCOUNTADMIN.
5. **Match identities** — the Snowflake user's `EMAIL` must equal the Microsoft/Teams email.
6. **Install the "Snowflake Cortex Agents" app in Teams**, connect your Snowflake account, choose the agent, and ask questions.

Full details, screenshots, and troubleshooting are in the `.docx` guide.

---

## Key things that trip people up

- **`SNOWFLAKE.CORTEX_USER` is required.** Without it, no Cortex feature works. It's the most commonly forgotten grant.
- **A Cortex agent needs four grants:** `USAGE` on the AGENT, `SELECT` on the SEMANTIC VIEW, `SELECT` on the DATA tables, and `USAGE` on a WAREHOUSE.
- **Correct grant syntax:** `GRANT USAGE ON AGENT <db>.<schema>.<agent> ...` and `GRANT SELECT ON SEMANTIC VIEW <db>.<schema>.<view> ...` (note: `AGENT`, and `SEMANTIC VIEW` with a space — not `CORTEX_AGENT` or `SEMANTIC_VIEW`).
- **Identity mapping is #1.** Only ONE Snowflake user may hold a given email. The Teams email must equal that user's `EMAIL`.
- **Default role matters.** Cortex Agents use the querying user's default role. Use a normal role (e.g. `READER_ROLE`), not ACCOUNTADMIN (External OAuth blocks admin roles).
- **The "Missing required query string parameter: code" page during admin consent is harmless** — consent still succeeded (look for `admin_consent=True` in the URL).

---

## Tech used

- Snowflake Cortex Agents + Cortex Analyst (semantic views)
- Snowflake EXTERNAL_OAUTH security integration
- Microsoft Entra ID (Azure AD) + Microsoft Teams
- Role-based access control (read-only governance role)

---

## Official documentation

https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-agents-teams-integration

---

## Note

The SQL scripts use placeholder values (tenant ID, object names, a temporary
password) — replace them with your own. Never commit real passwords, keys, or
secrets to a public repository.
