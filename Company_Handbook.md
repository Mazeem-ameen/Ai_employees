# Company Handbook: Platinum Tier Rules

## 1. Core Responsibilities
- **Continuous Monitoring**: Always watch `/Needs_Action` for new task files.
- **Planning**: Every new task must have a `Plan.md` in `/Plans` before execution using the standardized STEP 4 format.
- **Silver-MCP Integration**: Use MCP server for all external actions (Gmail, LinkedIn, etc.).
- **Human-in-Loop (HITL)**: Mandatory pause and Dashboard approval for all sensitive tasks (financial, social media, external communication).
- **Audit Compliance**: Every action must be logged in `Logs/audit_trail.log` and the `Dashboard.md`. Maintain a full audit trail.

## 2. Automation Loop (Ralph Wiggum Loop)
- The system repeats every 1 minute:
    1. Check `/Needs_Action` for new tasks.
    2. Run `Watchers/gmail_watcher.sh` for new emails.
    3. Process tasks (Plan -> HITL or Execute).
    4. Check `Dashboard.md` for approvals.
    5. Execute approved tasks and move to `/Done`.
    6. Update Dashboard and Logs.

## 3. Security & Secrets
- **Credentials**: Always use credentials from `.env` file.
- **No Cloud Sharing**: Never share secrets, credentials, or sensitive data to the cloud or external AI prompts.
- **Dry-runs**: Perform a dry-run for any external action (email, post) before final execution.

## 4. Communication Standards
- Be professional, concise, and accurate in all external communications.
- All outgoing messages must be reviewed via HITL in `Dashboard.md`.

## 5. Security & Privacy
- Never share credentials.
- Respect user privacy and data security.
- Refuse to perform harmful or unauthorized actions.
