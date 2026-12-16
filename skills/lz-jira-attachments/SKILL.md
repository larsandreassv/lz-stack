---
name: lz-jira-attachments
description: Upload images, videos, or other files to a Jira issue, and show screenshots inline in a comment or description. Use when a Jira ticket needs a screenshot, recording, or attachment.
---

# Jira attachments

Pick the route by what the user wants:

- **Images visible inside a comment or description** (the usual case for before/after screenshots): embed them inline, one comment per changed page or state, with its before and after together. See below.
- **Videos, or files that should just be attached**: use the script. See "Attach only".

Markdown links to attachments render as plain links, never as images. Do not use them when the user wants to see the image in the text.

## Embed inline (Atlassian MCP)

Do not also attach the same file with the script or with phase 2 of the upload. Embedding attaches it automatically, and a second upload creates a duplicate.

1. For each file, call `executeWrite` with `uploadAttachmentToJiraIssue` and `inputs: { issueIdOrKey, filePath }` (no `fileId`). It returns an `uploadCommand`.
2. Run that command in the shell (`curl.exe` on Windows PowerShell, not the `curl` alias). The response contains `data.id`, the media file ID. The collection is in the command's URL (`collection=...`). The upload token lasts about 20 minutes; call the tool again for a fresh one if it has expired. Keep the token out of your messages and files.
3. Read each image's pixel size:

   ```powershell
   Add-Type -AssemblyName System.Drawing; $i = [Drawing.Image]::FromFile($path); "$($i.Width)x$($i.Height)"; $i.Dispose()
   ```

4. Call `addOrEditJiraIssueComment` (or `editJiraIssue` for the description) with `contentFormat: "html"`. Place each image where it belongs with a media node, using the id and collection from step 2 and the size from step 3:

   ```html
   <figure data-type="media-single" data-layout="align-start" data-width="60" data-width-type="percentage"><div data-type="media" data-media-type="file" data-id="<id>" data-collection="<collection>" data-alt="<filename>" data-width="<pixel width>" data-height="<pixel height>"></div></figure>
   ```

   Both size pairs are required for correct spacing. The figure's `data-width` is the display width; without `data-width-type="percentage"` Jira reads it as pixels. The media element's `data-width`/`data-height` are the image's real pixel size; without them Jira cannot work out the aspect ratio and leaves large gaps around the image.

   Write the body as consecutive `<p>` and `<figure>` elements, without empty paragraphs or `<br>` between them. Use the `inlineFileId` arrays only when appending at the end is acceptable: they cannot set the pixel size.
5. Check with `listJiraIssueComments` (`responseContentFormat: "html"`) that the body contains the media nodes with `data-width-type="percentage"`.

### Before/after screenshots

When the user wants before and after screenshots on a ticket:

- Show both inline (media nodes as above), never as links or plain attachments.
- Show only the state before the entire change and the state after the entire change. Do not post intermediate iterations or extra screenshots, and no headings, findings, or notes in the image comments.
- Post one comment per changed page or state, with both its before and after images in that same comment. Do not put the before and after in separate comments, and do not combine several pages in one comment.
- Structure each comment as a bold title (the page or state), a "Before"/"After" label (in the ticket's language), the before `<figure>`, the after label, then the after `<figure>`.
- Post the comments one at a time, in page order. Parallel calls are saved in random order. If comments end up out of order or duplicated, edit their bodies (by `commentId`) rather than adding more.
- Use distinct filenames such as `before-<topic>.png` and `after-<topic>.png`.

### Reuse images already attached to the ticket

When fixing up earlier comments, do not re-upload. Images written as `<img src=".../attachment/content/<id>">` are external links and may not render for others. Get each attachment's media id with `executeRead` `downloadJiraIssueAttachment` (`inputs: { attachmentId }`, `responseFields: ["downloadUrl"]`): the UUID in `https://api.media.atlassian.com/file/<uuid>/binary?...` is the `data-id`. Do not run the download command or print the URL's token. Use `data-collection="contentId-<issue numeric id>"`; Jira resolves it server-side. Edit the old comments by `commentId` instead of deleting them.

To replace a comment you posted earlier, pass its `commentId` to edit it instead of adding a new one.

## Attach only (script)

1. Run `jira-attach.ps1` (in this skill's folder). Use descriptive, unique filenames: they are what people see in Jira.

   ```powershell
   & "<skill-dir>\jira-attach.ps1" -Issue PROJ-123 -Path .\before.png, .\after.mp4
   ```

   It reads `JIRA_EMAIL`, `JIRA_API_TOKEN` (a scoped token with `write:attachment:jira`), `JIRA_SITE_URL`, and optional `JIRA_CLOUD_ID` from the environment. If they are missing, check the User-scope environment variables before asking the user to set them (see `SETUP.md`). Keep the token out of commands, output, and files.

2. The script prints one Markdown link per uploaded file. Include those links in the comment text only when a link is what the user wants.

Done when every image the user asked for is visible in the comment or description, or, for attach-only, when every file has a printed link.
