# MCP External Actions Workflow

## Overview
The MCP (Master Control Program) manages tasks that require external interaction, such as sending emails or posting to social media.

## Workflow
1. **Queueing**: A task is moved to `MCP/Pending_Approval/` when it requires external action.
2. **Approval**:
   - For sensitive/financial tasks, a human MUST move the file to `MCP/Approved/`.
   - For non-sensitive tasks, the AI Employee can move the file to `Approved/` according to pre-defined rules.
3. **Execution**: The AI Employee runs the corresponding script (e.g., `gmail_sender.sh`) on tasks in `MCP/Approved/`.
4. **Completion**: Once executed, the task file is moved to `MCP/Executed/` with an execution log.

## Human-in-Loop (HiL)
- **Financial Actions**: Mandatory HiL approval.
- **Sensitive Data**: Mandatory HiL approval.
- **Social Media Posts**: Mandatory HiL approval before public posting.

## External Scripts
- `MCP/gmail_sender.sh`: Sends an email using provided recipient, subject, and body.
- `MCP/linkedin_poster.sh`: Posts content to LinkedIn.
