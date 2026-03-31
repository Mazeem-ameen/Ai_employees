# Silver Task Processing Protocol (Superseded by Platinum)

This document defines the automated logic for processing tasks in the AI Employee Vault. For 24/7 automation and Gmail integration, see **Platinum_Protocol.md**.

## Workflow Logic (Automation Loop)

For each new file detected in `/Needs_Action`:

1.  **Ingestion**:
    *   Read and parse the task file (including frontmatter for source/timestamp).
    *   Assign a unique Task ID if not present.

2.  **Planning**:
    *   Create a detailed implementation plan in `/Plans/[task_id]_plan.md`.
    *   Determine if the task is **Internal** (Bronze) or **External/Sensitive** (Silver/MCP).

3.  **Tiered Execution**:
    *   **Bronze (Internal)**: Simple file operations, basic replies, or data sorting. Execute immediately.
    *   **Silver (External/MCP)**:
        *   Move task to `MCP/Pending_Approval/`.
        *   Update `Dashboard.md` under **🚨 APPROVAL REQUIRED**.
        *   **Pause** until human approval is confirmed (checked in `Dashboard.md`).
        *   Once approved, move to `MCP/Approved/` and run the corresponding script in `MCP/`.

4.  **Reporting**:
    *   Update `Dashboard.md`: Move from Pending/Approval to **Completed Tasks**.
    *   Log the outcome (Success/Failure/Time) in `Logs/audit_trail.log`.

5.  **Finalization**:
    *   Move the original task file from `Needs_Action` (or `MCP/Approved`) to `/Done`.
    *   Clear the corresponding plan from `/Plans` or archive it.

## Monitoring
- Use the `Watchers/` scripts to populate `/Needs_Action`.
- The AI Employee checks `/Needs_Action` and `Dashboard.md` for new work or approvals on every interaction.
