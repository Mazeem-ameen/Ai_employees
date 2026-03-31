# Platinum Protocol: 24/7 AI Employee Automation

The Platinum Tier upgrade introduces the **Ralph Wiggum Loop** for continuous 24/7 task monitoring and execution.

## 1. Monitoring & Ingestion (Continuous)
The AI Employee repeats this sequence every minute:
1.  **Check `/Needs_Action`**: Look for new task files.
2.  **Check Gmail**: Run `Watchers/gmail_watcher.sh` to fetch unread emails.
3.  **Process Tasks**: Follow the Standard Task Logic (Section 2).
4.  **Check Approvals**: Monitor `Dashboard.md` for user approvals.
5.  **Update Reporting**: Keep `Dashboard.md` and `Logs/audit_trail.log` current.

## 2. Standard Task Logic (STEP 4)
For each new file in `/Needs_Action`:
1.  **Ingestion**: Read and understand the task from the file.
2.  **Planning**: Create a `Plan.md` in `/Plans/[task_id]_plan.md` using this format:
    ```markdown
    # Plan
    ## Task:
    <task description>
    ## Steps:
    - Step 1
    - Step 2
    ...
    ## Status:
    Pending
    ```
3.  **Execution Strategy**:
    - **Non-sensitive**: Execute immediately.
    - **Sensitive/External**: Move the file to `MCP/Pending_Approval/` and pause for Human-in-Loop (HITL) approval.
4.  **Reporting**:
    - Move task from **Pending** to **Completed** or **Approval Required** in `Dashboard.md`.
    - Log completion in `Logs/audit_trail.log` using format: `[Task ID] - [Timestamp] - [Action Taken]`.
5.  **Finalization**: Once executed, move the original task file to `/Done`.

## 3. Post-Approval Workflow
If a task is moved to `MCP/Pending_Approval/`:
1.  Wait for the user to mark approval in `Dashboard.md` (`[ ]` → `[x]`).
2.  **Post-Approval Execution**:
    - Run the task via the appropriate script in `MCP/`.
    - Move the original task file to `/Done`.
    - Update `Dashboard.md` and `Logs/`.
    - Notify the user: "Task <task_id> executed after approval".

## 4. Automation Control
- The **Ralph Wiggum Loop** is managed using the `/loop` command to ensure 24/7 autonomous operation.
