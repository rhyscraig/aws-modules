# 🚨 READ FIRST — EVERY NEW SESSION

**MANDATORY:** Before doing ANY work on HOAD Cloud infrastructure, read this:

**👉 [🤖 Claude Orientation: Complete Architecture Guide (2026-04-27)](https://darkmothcreative.atlassian.net/wiki/spaces/hoadcloudp/pages/15237122)**

This is NOT optional. It covers:
- Repository structure (all repos in rhyscraig org)
- AWS landing zone & account vending (AVM)
- Terraform backend configuration (no backend.tf!)
- GitHub OIDC workflow
- Config management (config/orgs/<org>.tfvars pattern)
- State files & where everything lives
- Makefile for local deployments
- Common operations & troubleshooting

**Read time:** 15-20 minutes. Worth every second to avoid reinventing patterns.

**If you're reading this and haven't read the orientation page yet:** Stop. Read it first. Then come back to this file.

---

# Project Configuration

## Confluence Integration

This repository is configured for automatic documentation to Confluence.

**Target Space**: `Hoad-cloud-platforms`  
**Jira Project**: `HCP`  
**Instance**: darkmothcreative.atlassian.net

### When to Document

Use the Confluence skill to generate docs for:
- New API endpoints or backend changes
- Architecture decisions (ADR)
- Infrastructure changes or deployments
- Runbooks and operational guides
- Feature specifications
- Troubleshooting guides

### How Claude Should Use the Confluence Skill

**Always**:
1. Use the Confluence skill when user asks to document anything
2. Pass `repo_path="."` to automatically use this repo's configuration
3. Set `dry_run=False` only after user approval

**Example**:
```python
skill.document(
    task="Document the new payment API",
    repo_path=".",
    dry_run=False
)
```

The skill will automatically:
- Create/update pages in the `Hoad-cloud-platforms` space
- Link related issues in the `HCP` Jira project
- Validate all inputs and permissions
- Create tasks for undocumented APIs
