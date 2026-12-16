# Setup: lz-jira-attachments

The script uploads files to Jira through the REST API, because the Atlassian MCP cannot upload non-inline attachments. Everything else (comments, descriptions, transitions) stays in the MCP.

## 1. Create a scoped API token

1. Go to https://id.atlassian.com/manage-profile/security/api-tokens.
2. Select **Create API token with scopes**.
3. Name it (e.g. `copilot-jira-attachments`) and choose an expiry (max 365 days).
4. App: **Jira**.
5. Scopes (granular):

   | Scope | Why |
   | --- | --- |
   | `write:attachment:jira` | Upload the file. |
   | `read:attachment:jira` | The response returns the attachment's metadata (id, filename, size). |
   | `read:user:jira` | The response includes the attachment's author. |
   | `read:avatar:jira` | The author object includes avatar URLs. |

   The last three cover data the upload response returns, not anything the script uses. Atlassian lists all four as required for `POST /rest/api/3/issue/{key}/attachments`, though it is unclear how strictly the read scopes are enforced. You can start with the two attachment scopes and add the user/avatar scopes if uploads fail with 401/403.

   Alternative: the classic scope `write:jira-work` also works, but grants far more (editing issues, comments, worklogs, etc.).

6. Copy the token. It cannot be shown again.

The token can never exceed your own Jira permissions: you also need the **Create attachments** project permission.

## 2. Find your Cloud ID (for scoped tokens)

Scoped tokens only work through the Atlassian API gateway (`https://api.atlassian.com/ex/jira/{cloudId}`), not your Jira site URL. Find your cloud ID at:

```text
https://<your-site>.atlassian.net/_edge/tenant_info
```

If you use an unscoped API token instead, omit `JIRA_CLOUD_ID` and the script posts directly to `JIRA_SITE_URL`.

## 3. Set environment variables

```powershell
[Environment]::SetEnvironmentVariable('JIRA_EMAIL', 'you@example.com', 'User')
[Environment]::SetEnvironmentVariable('JIRA_API_TOKEN', '<token>', 'User')
[Environment]::SetEnvironmentVariable('JIRA_SITE_URL', 'https://<your-site>.atlassian.net', 'User')
[Environment]::SetEnvironmentVariable('JIRA_CLOUD_ID', '<cloud-id>', 'User') # Required for scoped tokens
```

Restart the Copilot app (and any terminals) so they pick up the variables.

## 4. Verify

```powershell
& "$env:USERPROFILE\.copilot\skills\lz-jira-attachments\jira-attach.ps1" -Issue PROJ-123 -Path .\test.png
```

Success prints a Markdown link to the attachment. Delete the test attachment in Jira afterwards.

## Limitations

The script prints links to the uploaded files, and the agent includes them in comments written through the MCP. Files appear in the issue's attachment panel and as links in the comment, not inline: use the MCP inline flow in `SKILL.md` for screenshots that should render inside a comment.

## Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| `Set JIRA_EMAIL and JIRA_API_TOKEN` | Variables not set, or the app was not restarted after setting them. |
| `Set JIRA_SITE_URL` | `JIRA_SITE_URL` not set and `-SiteUrl` not passed. |
| 401 Unauthorized | Wrong email/token, expired token, or a scoped token used without `JIRA_CLOUD_ID`. |
| 403 Forbidden | Missing scope, or you lack the Create attachments permission in the project. |
| 404 Not Found | Wrong issue key, or you cannot browse that project. |
| 413 Payload Too Large | File exceeds Jira's attachment size limit. |
