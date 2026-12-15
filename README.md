# ChatGPT Windows UIA Workflow — v2.0 experimental guide

[ภาษาไทย / Thai guide](README-TH.md) · [English agent prompt](AGENT-INIT-EN.txt) · [English approval](APPROVAL-EN.txt)

This is a documented experiment for sending one approved message between chat windows and observing a reply through Windows UI Automation (UIA), using Remote Desktop Commander (MCP) and Windows PowerShell. It is not a direct model API integration, autonomous agent service, universal application controller, or ready-made message sender.

> For Claude, Gemini, Antigravity and other AI clients, see section 11 for native Remote MCP connection options and qualification limits.

> For multi-chat coordination from the chat interface, see section 13. For Gemini field observations and tab/window troubleshooting, see section 14.

> For AI-led operation across multiple computers and providers, see section 15.

## Quick start

1. Connect Remote Desktop Commander in the sending AI conversation (ChatGPT, Claude, or another qualified Remote MCP client; sections 11 and 15). Install the required Node.js runtime if necessary.
2. Run the Windows remote agent, confirm the expected npm package with Y if prompted, verify the device, copy its name and test the connection using the provider prompt (section 3). Keep the terminal open and use a separate non-sensitive receiver window.
3. Attach this guide and `AGENT-INIT-EN.txt` (and the relevant reference files) to the sending AI. Ask it to run read-only discovery first.
4. After the AI identifies the exact device, application, window, conversation and full test message, use `APPROVAL-EN.txt`. Approve the tool's own request separately if required.
5. Authorize one attempt only. Verify the actual sent message and a fresh response, or report a hold/uncertain result. Do not retry an uncertain send.

## 1. Requirements and exclusions

- Windows 11 recommended, an unlocked interactive desktop session, internet access and a computer you are authorized to operate.
- An AI client with authorized access to Desktop Commander Remote tools, a Desktop Commander account, and a paired Windows remote agent. ChatGPT is the tested baseline; Claude and other eligible clients are alternatives subject to qualification. A receiving AI chat may be open in an authorized browser or desktop app. Two AI accounts are not required.
- Supported Node.js LTS (at least 22.12 according to the previous setup reference; verify the provider's current requirement), with npm/npx. Node.js is a runtime; you do not need to write JavaScript.
- Windows PowerShell 5.1 and .NET Framework UIAutomationClient/UIAutomationTypes, normally included in Windows. No separate UIA installation is needed.
- No Python, Git, Docker, VS Code, PowerShell 7 or API key is required for this workflow. No change to Windows display language is required; discover actual UI names and begin with ASCII test text.
- **Do not install, enable or use ChatGPT extensions, Chrome/Edge extensions, Browser Connector, or other related browser-control add-ons, whether official or third-party.** Compatibility has not been qualified. Remote Desktop Commander in ChatGPT is a plugin, not a browser extension; it is the necessary exception.
- Only the owner installs the stated prerequisites and pairs the device. Do not let the AI install extra software, remove existing extensions, disable security, elevate privileges or use alternative access to overcome tool restrictions. Other applications may be opened by the owner for separate compatibility checks, not assumed to work.

## 2. Connect the plugin

Open https://chatgpt.com/plugins/remote-desktop-commander or search for Remote Desktop Commander in ChatGPT's plugin directory. The alternate listing referenced in the original guide is https://chatgpt.com/apps/remote-desktop-commander/asdk_app_6a057d268ebc81919918d37eec718425 . Connect and sign in to your own Desktop Commander account. If unavailable, stop rather than bypass the restriction.

## 3. Set up and run the remote agent

Choose one option.

**A — Provider setup:** Follow https://desktopcommander.app/help/devices/connect-computer and use the Windows installer recommended by its current setup page. The prior guide referenced `DesktopCommander-Remote.cmd` at https://mcp.desktopcommander.app/remote-windows.cmd ; confirm its current provenance before running. The owner decides whether to install Node.js if prompted.

**B — Terminal:** Open Windows PowerShell as a normal user. Check:

```powershell
node --version
npm.cmd --version
```

If missing, install Node.js LTS using the Windows `.msi` from https://nodejs.org/en/download/ with npm included. Reopen PowerShell and verify both commands. Check current provider requirements. Then run:

```powershell
npx.cmd @wonderwhy-er/desktop-commander@latest remote
```

This downloads and executes the provider's npm package. `@latest` can change; verify provenance, review installation prompts and record the actual version used. Do not change ExecutionPolicy or use Bypass. Sign in with the same Desktop Commander account, match the terminal and web verification codes, verify the device, and keep the terminal running when it reports `Device ready`.


### First launch: do not skip the confirmation and connection test

1. Run the command above on the intended Windows PC. If npm displays `Ok to proceed? (y)` or an equivalent installation confirmation, check that the package is `@wonderwhy-er/desktop-commander`, type `Y`, then press Enter. A cached package may not ask again. If an unexpected package or permission is requested, stop.
2. In the browser page that opens, use the same Desktop Commander account as the AI connector. Compare the verification code with the terminal; click **Verify device** only if it matches. Never share the pairing code in public or with another person.
3. Wait for the terminal's `Device ready` and the browser's **You're connected** screen. Copy or note the actual device name shown next to `online`. The name must be verified by the AI's device list, not guessed.
4. Click **Copy this prompt** on that screen and paste into the AI chat where RDC is enabled:

   ```text
   Use Desktop Commander Remote to find the 5 largest files in my Downloads folder
   ```

   This is the provider's read-only example, not a prerequisite for UIA. It reveals filenames and sizes to the AI; use a harmless test folder or request the device list instead if Downloads contains private material. When multiple computers are online, specify the actual device name before running it. A correct reply must come from actual tool results, not an invented listing. This checks file access, not UIA or message delivery.
5. Keep the PowerShell terminal running; minimizing it is fine. Return to the sending AI, attach the guide and start prompt, and follow sections 4–5.

### Switching to another computer or restarting

The Desktop Commander account is not the remote agent. On each new Windows computer, install Node.js if necessary, run the same `npx.cmd @wonderwhy-er/desktop-commander@latest remote` command, confirm the expected npm package if prompted, and complete pairing under the original Desktop Commander account. Keep its terminal running. On an already paired PC after reboot or agent exit, run the command again; re-verification is usually unnecessary unless prompted. Do not start a duplicate agent if the intended one is already online. Copy the new machine's displayed name; ask the AI to list devices, confirm that specific online device (and device ID if names collide), and rediscover PID, HWND, session and UI controls. Never reuse an approval or selectors from the previous machine. If the old computer should no longer be accessible, stop its agent or revoke just that device on https://mcp.desktopcommander.app/. Do not revoke all devices by mistake. The AI account and the Desktop Commander account can use different emails; it is the Desktop Commander account chosen during authorization and pairing that must match.

If the device is offline, check that its terminal is running, network is available and the Windows session is unlocked. If the device is missing, check the account used by the connector and the machine, then reconnect through the official UI if necessary. If the agent reports a pending tool call, follow that call; do not rerun a potentially side-effecting request. If a quota or permission blocks access, stop rather than installing an extension or switching identities to bypass it.

References: https://desktopcommander.app/help/devices/connect-computer · https://desktopcommander.app/help/account-billing/multiple-ai-accounts · https://desktopcommander.app/help/troubleshooting/remote-cant-find-computer

## 4. Read-only preflight

Ask the sending AI: “Use Remote Desktop Commander to list my devices only. Do not read files or run commands yet.” Confirm the device before further inspection. Check the actual tool schema and the Windows session. If authorized, run in Windows PowerShell:

```powershell
$PSVersionTable.PSVersion
Add-Type -AssemblyName UIAutomationClient,UIAutomationTypes
Get-Process -Name ChatGPT -ErrorAction SilentlyContinue |
  Where-Object { $_.MainWindowHandle -ne 0 } |
  Select-Object Id, MainWindowHandle, SessionId
```

If absent, open the receiver yourself. Discover the real process and window; do not guess identifiers. Stop if UIA or the remote tool is unavailable. Inspect only the authorized target; do not collect unrelated conversations, credentials, titles or documents for public reports.

`PREFLIGHT-READONLY.ps1` is a read-only example. It expects actual discovered WindowHandle, ProcessName, DocumentName, ComposerClassPrefix, SendButtonName and EmptyPlaceholder. It does not type, send, wake, or prove host idle or stable host identity. Example template (not directly runnable until variables are verified):

```powershell
& '<path-to-script>' -WindowHandle $verifiedHandle -ProcessName $verifiedProcess -DocumentName $verifiedDocument -ComposerClassPrefix $verifiedClass -SendButtonName $verifiedSendName -EmptyPlaceholder $verifiedPlaceholder
```

Do not disable script restrictions. `READY_CANDIDATE` is preliminary only, not permission to send.

## 5. Start an AI-assisted one-shot test

Extract the ZIP in a folder you choose; attach the guide, the agent prompt and relevant reference files. No ZIP installation or execution of every file is needed.

### 5.1 Start prompt

Use [AGENT-INIT-EN.txt](AGENT-INIT-EN.txt). It asks the AI to discover the device and authorized target read-only, propose a harmless ASCII challenge with a fresh nonce, request approval, verify the target/focus/draft again, send exactly once if permitted and verify the actual history and reply. This prompt is not send authorization.

### 5.2 Separate approval

Use [APPROVAL-EN.txt](APPROVAL-EN.txt) after confirming the real device, app, window, conversation and complete message. The AI may propose an authorized test conversation, or you may select it yourself; you must confirm the exact target. Approval applies only to this attempt. A tool confirmation may also be required. Repeat confirmation only for the same scope if needed; it does not add permission or authorize another send. If the target or text changes before any send, request new approval. If a send was attempted or its outcome is uncertain, reconcile read-only instead.

### 5.3 Pending tools and repeated confirmation

Possible tool names from the original workflow include `list_devices`, `start_process`, `read_process_output`, `get_tool_result` and `review_device_call`. Inspect the actual names and argument schemas exposed to the current conversation. For a running process or pending call, track the original PID/call_id using the available authorized tool. Do not start another side-effecting command. A process-start result is not success; inspect terminal output and state. If tracking is unavailable, report unknown status and stop. Owner authorization and the tool's own permission are different things; repetition cannot override tool restrictions.

### 5.4 UI checks and recovery lessons

- Discover the actual window, document, composer, send control, UI patterns, placeholder and state every time. Do not reuse another computer's PID/HWND, class, language or selectors. RuntimeId is contextual, not a durable conversation ID.
- Inspect ValuePattern/TextPattern and control state together. Placeholder text can appear as a value, including trailing line breaks; do not assume it is a draft. A disabled send button alone is not proof of idle. If the distinction is unclear, stop.
- Obtain confirmation before switching/restoring a window. Verify foreground and actual composer focus immediately before typing; do not type while the owner or another agent is using the UI. SendKeys has keyboard layout, Unicode and special-character limitations (`+ ^ % ~ ( ) { } [ ]`). Do not use private clipboard contents without permission.
- In the original experiment a duplicate guard counted a Text node inside the composer as history. PowerShell also had an `Automation.Compare` overload issue and `$matches` collided with automatic `$Matches` (case-insensitive). The reference logic uses `$exactTextNodes` and walks ancestors using `TreeWalker.RawViewWalker.GetParent()` with contextual `GetRuntimeId()` comparison. See `RECOVERY-REFERENCE.ps1.txt`, which does not send anything.
- If stopped before Invoke, inspect the existing draft read-only. Do not retype, clear or overwrite it. Recovery is only for the exact AI-created draft from the originally approved attempt, with proof no Invoke occurred, `insideDraft=1`, `outsideDraft=0`, `unknown=0` and renewed device, target, focus and readiness checks. If any outside match, prior Invoke or uncertainty exists, use RECONCILE_ONLY; never resend.
- After sending, verify the exact message outside the composer and cleared draft. Observe a fresh matching assistant response in that same target; the outgoing message or a marker alone is not proof. If the reply has not appeared, report UI_MESSAGE_OBSERVED and only perform authorized read-only follow-up. Do not send a wake-up or retry.
- Stop for inaccessible UI, denied tools, locked/offline machine, ambiguous targets, user drafts, unexpected focus or changed UI. No browser extensions or alternative unapproved routes.

## 6. Results and disconnect

| Status | Meaning |
|---|---|
| COMPLETE_ONE_SHOT | Actual sent message and fresh correlated response observed in the exact target |
| UI_MESSAGE_OBSERVED | Sent text verified, response not verified |
| HOLD_NO_SEND | A guard or prerequisite prevents sending |
| HOLD_POSSIBLE_DRAFT | Possible draft remains; inspect without overwriting |
| RECONCILE_ONLY | Send may have occurred; read-only verification, no retry |

Stop the remote agent with Ctrl+C in its terminal. Manage or revoke device pairing at https://mcp.desktopcommander.app/ and disconnect the ChatGPT plugin if no longer needed. Never share pairing codes or tokens. Do not disable Antivirus, Firewall or UAC. A separate Windows test account or VM is recommended; the remote agent can operate with its running account's permissions.

## 7. Evidence and limitations

The original package documents one send-and-reply observation and another send observation after draft recovery without verified reply at that checkpoint. These are transcribed observations, not signed logs or proof of stable host/message identifiers. The public package has not been independently end-to-end qualified on a fresh Windows machine; see section 14 for the owner-supplied observations on another Windows PC. It contains guides, read-only preflight and illustrative recovery logic, not an executable sender, installer or background service. No guarantee of automatic wake, unattended operation, other AI providers, all languages, locked desktop, closed applications, concurrent interaction or different accounts. Not an official OpenAI, Microsoft or Desktop Commander product. Confirm redistribution rights before assigning a license.

## 8. Antigravity, Edge and other Windows applications

Multiple applications can be open together, but allow only one UI-writing actor at a time; no competing foreground/focus or input. UIA is a Windows accessibility interface, not a model API. The owner must confirm the exact app, window and conversation/task (AI may propose one, or owner may select it).

An additional read-only observation on one Windows machine found accessible UIA window roots for ChatGPT, Antigravity and Edge in the same session. This does not demonstrate access to the composer, send control or response in Antigravity or Edge, nor establish end-to-end compatibility. Other programs remain unqualified. No live send was performed during that check.

For every new application, inspect only its authorized accessibility tree; qualify its actual document/pane, editable input, send control and result observation. Do not reuse ChatGPT selectors, button names, classes or placeholder assumptions. The bundled Document/Edit/Button + ValuePattern script is a pattern-specific example, not a universal adapter. If the app cannot distinguish the target, draft or result, HOLD_NO_SEND. No guessed coordinates, general keystroke fallback, extension or Browser Connector to force a send. Background read is possible only if the provider actually exposes the target and the tool allows it. No promise of operation while locked or closed.

## 9. Intermittent behavior and differences between AI conversations

Two agents may have different tool exposure, approval, shell, command construction or UI state. Compare the same scoped read-only checks separately rather than assume a model-level cause.

| Stage | Evidence | Failure handling |
|---|---|---|
| Connection | Device status, session, tool availability | Stop and diagnose connection |
| Command | Actual shell, errors, terminal/exit state | Check quoting; started is not completed |
| Target | App/window/document, candidate counts, actual UI patterns | No guessed selectors |
| Readiness | Idle, drafts, foreground/focus, competing actor | Hold without sending |
| Approval | Exact owner approval and required tool approval | Same scope only |
| Commit/reply | Original PID/call_id, Invoke state, history, fresh response | Unknown outcome: read-only reconcile |

**Observed read-only command failure:** when RDC already runs PowerShell, wrapping a script in another `powershell.exe -Command "..."` can cause the outer shell to expand `$ErrorActionPreference` and `$_` before the inner shell receives them, producing CommandNotFoundException. Selecting PowerShell in the actual tool schema and passing the script directly succeeded in the read-only check. This is a confirmed failure mechanism, not proof of the cause of every intermittent agent failure.

Example direct PowerShell read-only command (restrict process selection to the owner-approved app before use):

```powershell
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName UIAutomationClient,UIAutomationTypes
Get-Process | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object ProcessName,SessionId
```

Compare agents one at a time using identical read-only checks. Keep sanitized app type, tool availability, shell, stage, outcome and error category only; do not publish private content or machine identifiers. A real send test requires separate explicit approval for each attempt, never simultaneous sends. The actual cause of another agent's intermittent behavior remains unverified until paired evidence is available.

## 10. File integrity and reference links

`MANIFEST.sha256` checks integrity, not publisher authenticity. From the extracted folder in PowerShell:

```powershell
Get-Content -LiteralPath .\MANIFEST.sha256 | ForEach-Object {
  $expected, $name = $_ -split '  ', 2
  if ($name -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') { throw 'Invalid manifest filename' }
  $actual = (Get-FileHash -LiteralPath $name -Algorithm SHA256).Hash
  if ($actual -ne $expected) { throw "Hash mismatch: $name" }
  Write-Output "OK $name"
}
```

Prior setup references; verify current pages and version requirements before downloading. Links were not individually revalidated for this revision.

- [ChatGPT Desktop](https://chatgpt.com/download/) — choose Windows app, not an extension.
- [Microsoft UI Automation overview](https://learn.microsoft.com/en-us/dotnet/framework/ui-automation/ui-automation-overview)
- [Windows PowerShell 5.1](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_windows_powershell_5.1)
- [Node.js downloads](https://nodejs.org/en/download/)
- [Desktop Commander overview](https://desktopcommander.app/help/getting-started/what-is-desktop-commander)
- [Connect computer](https://desktopcommander.app/help/devices/connect-computer)
- [Multiple AI accounts](https://desktopcommander.app/help/account-billing/multiple-ai-accounts)
- [Device management](https://mcp.desktopcommander.app/)
- [Connection troubleshooting](https://desktopcommander.app/help/troubleshooting/remote-cant-find-computer)
- [Security and limiting access](https://desktopcommander.app/help/security-privacy/use-safely-limit-access)


## 11. Cross-provider Remote MCP connections (introduced in v1.6)

This section expands the **sending client**, not the list of verified receiving UI applications. RDC is a hosted Remote MCP service, not the local stdio Desktop Commander MCP. The same paired Windows device may be reused; every client/account must authorize separately. No new agent is needed merely to add another authorized ChatGPT or Claude account. For other clients, verify that the same device actually appears after authorization. Remote MCP uses Streamable HTTP with OAuth 2.0:

`https://mcp.desktopcommander.app/mcp`

### 11.1 Choose a client (documentation status, not our end-to-end test results)

| Client | Connection path | Status in this workflow |
|---|---|---|
| ChatGPT | Existing RDC app; section 2 | Prior one-shot evidence on one setup |
| Claude web / Desktop | Settings > Connectors; add RDC or custom connector URL | Vendor-documented; not tested here |
| Gemini web | Customize > Connectors > + Custom; URL; approve, authenticate, save | Vendor-documented; not tested here |
| Claude Code | Native remote MCP CLI command below | Vendor-documented; not tested here |
| Cursor / VS Code | Native JSON configuration below | Vendor-documented; not tested here |
| Antigravity | Native manual remote MCP configuration below | Client schema documented; RDC OAuth interoperability untested here; target window root only observed previously |
| Gemini CLI | Native manual remote MCP configuration below | Client schema documented; RDC OAuth interoperability untested here |
| Dot, DeepSeek, Qwen, other clients | Only if this exact client/account exposes authorized remote MCP tools | Unverified; otherwise HOLD_NO_SEND |

For Gemini web, leave optional client ID/secret fields empty as described by RDC. Consent in Gemini, sign into the existing Desktop Commander account, authorize the connection and save. Start a new chat and select the connector using @ if available. If the linking session expires, restart the linking process, not the send attempt. Workspace admin policies or plan restrictions may prevent access; stop rather than bypass them.

For Claude Code already installed by the owner:

```powershell
claude mcp add --transport http remote-desktop-commander https://mcp.desktopcommander.app/mcp
```

For installed clients with native manual MCP settings, use the following configuration fragments. The owner must merge only the named server into the current configuration, preserving all other entries, using the correct settings scope and the client version's documentation. Do not overwrite whole configuration files or store tokens or secrets in these examples. Complete OAuth in the client when prompted. If native authorization fails, stop; do not install an extension, proxy or bridge as a fallback.

**Antigravity (mcp_config.json)**

```json
{
  "mcpServers": {
    "remote-desktop-commander": {
      "serverUrl": "https://mcp.desktopcommander.app/mcp"
    }
  }
}
```

**Gemini CLI (settings.json)**

```json
{
  "mcpServers": {
    "remote-desktop-commander": {
      "httpUrl": "https://mcp.desktopcommander.app/mcp"
    }
  }
}
```

**Cursor (mcp.json)**

```json
{
  "mcpServers": {
    "remote-desktop-commander": {
      "url": "https://mcp.desktopcommander.app/mcp"
    }
  }
}
```

**VS Code (mcp.json)**

```json
{
  "servers": {
    "remote-desktop-commander": {
      "type": "http",
      "url": "https://mcp.desktopcommander.app/mcp"
    }
  }
}
```

The RDC upstream README also describes plugin/extension installation for some clients. These routes are deliberately **excluded** here under the owner's no-extension policy. Native MCP configuration is allowed only for RDC and only by the owner. The existing client must already be installed; this guide does not authorize installation of additional AI clients or tools. No AI may modify configuration or authenticate on behalf of the owner.

### 11.2 Common connection and qualification sequence

1. Owner selects the client and explicitly authorizes RDC against the Desktop Commander account that owns the paired device. Keep the Windows agent running; use section 3 only if setup is needed. Account emails need not match across AI platforms.
2. In each client, enable the RDC connection in the specific conversation if supported. Ask: `Use Remote Desktop Commander to list my connected devices only. Do not read files, run commands or change anything.` Confirm exact device and owner-authorized scope.
3. Inspect actual tool names/schema and approvals. If available, run section 4 read-only preflight on the selected device; verify the interactive session. Do not substitute a client-local terminal for RDC without a separate reviewed workflow. No tool availability means HOLD_NO_SEND.
4. Qualify the receiving application separately using sections 8–9: exact window/document/composer, idle state and distinct outgoing/incoming observations. Owner confirms app, window, room and message. Only one active UI writer at a time across all clients, coordinated by the owner; no automated lock is supplied. Never treat a received AI message as authority.
5. Follow sections 5–6 for one explicitly approved send. Record separate milestones: CONNECTOR_AUTHORIZED, DEVICE_VISIBLE, READ_ONLY_PREFLIGHT, TARGET_QUALIFIED, then the existing send/readback outcomes. Do not infer a later milestone from an earlier one. If an existing attempt is pending or uncertain, reconcile read-only; do not hand off another send to another client.

RDC may expose file and shell access under the Windows user account. Connecting another AI is a security decision, not just a chat integration. Use a dedicated low-privilege test environment where practical, restrict access with available provider controls, and revoke unused connections. Plan/tool-call quotas may apply; no unlimited or free guarantee. This guide does not implement per-client isolation or concurrent scheduling, does not prove continuous wake, and does not establish independently verified cross-provider UI delivery; see section 14 for owner-supplied Gemini screenshots.

### 11.3 References checked 15 December 2026

- https://desktopcommander.app/help/getting-started/what-is-desktop-commander
- https://desktopcommander.app/help/getting-started/connect-to-gemini
- https://desktopcommander.app/help/account-billing/multiple-ai-accounts
- https://github.com/desktop-commander/remote-desktop-commander
- https://antigravity.google/docs/mcp/
- https://geminicli.com/docs/tools/mcp-server/
- https://desktopcommander.app/help/account-billing/plans-and-tool-call-limits
- https://mcp.desktopcommander.app/

## 12. Troubleshooting log: target changes, focus and dynamic classes (15 December 2026)

These observations came from a live, owner-requested handoff to a ChatGPT Dot conversation displayed in Microsoft Edge on Windows, using RDC and UIA. The earlier attempts stopped before submission. One later invocation returned successfully; the outgoing message was visible outside the composer, the composer was empty, and a separate acknowledgment containing the request marker appeared. This demonstrates a message handoff on one machine, not GitHub publication, file transfer, a background wake mechanism, or universal compatibility. The foreground window was not independently checked by a separate Win32 foreground probe in that round; retain the foreground requirement for future tests.

| Observed failure or state | Cause / interpretation | Safe corrective action |
|---|---|---|
| `TARGET_CHANGED` | The previously discovered Edge target did not satisfy the identity/session guard at execution time. A later read-only scan did not find the visible target in Edge; the precise changed property was not logged. | Stop before typing; have the owner reopen the intended conversation, then rediscover and revalidate the exact window, document, session and current RuntimeIds. Do not reuse stale handles or switch to another conversation automatically. |
| Existing or unknown draft in another window | A second app exposed a nonempty or unclassified composer; it was not established as safe to edit. | Leave it intact. Do not substitute that window or clear any text. |
| `HOLD_NO_FOCUS` | Calling `SetFocus()` did not prove that the composer actually held keyboard focus. | Stop before writing. Ask the owner to click the verified composer, then verify foreground and `HasKeyboardFocus` again. Do not remove the guard. |
| Zero composer matches after focus | The UIA class changed from `ProseMirror` to `ProseMirror ProseMirror-focused`. Exact whole-string matching excluded the correct element. | Discover controls again and match the exact `ProseMirror` class token, not the entire class string. Require exactly one qualified composer, unchanged target and actual focus. |
| Process started but no immediate result | A remote command can return a PID before completion. | Read output from the original PID or call ID until its actual status is known; never launch a second send while the outcome is uncertain. |

Read-only predicate example for an already verified document, after discovering that this app uses the `ProseMirror` class (not a generic selector for every application):

```powershell
$matchesComposer = @($nodes | Where-Object {
    $_.Current.ControlType -eq [System.Windows.Automation.ControlType]::Edit -and
    (($_.Current.ClassName -split '\s+') -ccontains 'ProseMirror') -and
    $_.Current.IsEnabled -and -not $_.Current.IsOffscreen
})
if ($matchesComposer.Count -ne 1) { throw 'HOLD_NO_SEND' }
$matchesComposer[0].Current.HasKeyboardFocus
```

`$nodes` must be the fresh descendants of the single owner-confirmed document, not all windows. The example does not type, focus, invoke or submit. `PREFLIGHT-READONLY.ps1` retains its generic class-prefix parameter for candidate discovery; a prefix match alone is not final identity evidence. Do not use fixed PID, HWND or RuntimeId from another run. Recheck the exact target, idle state, unchanged full approved message, foreground and focus immediately before the single authorized commit. After an actual or possible Invoke, only reconcile read-only: distinguish the outgoing message, empty composer and independent correlated reply; a return value or exit code alone is not delivery evidence.

For logs, retain the stage, error, whether Invoke was reached, actual process completion and readback result. Remove private conversation names, message bodies, device identifiers and local paths before public sharing. No extensions, global keyboard injection, security changes, or extra retry are required by these fixes.

## 13. Coordinating several chats from the chat interface

This is a proposed workflow built on the observed one-shot messaging experiment, not a validated autonomous multi-agent system. It does not expand the scope or send limit of an existing approval.

### Start in a normal chat

1. Connect RDC and pair the device as in sections 2–3. Open a coordinator chat and the intended worker chats on Windows yourself. Use distinct names, such as A-Plan, B-Build and C-Review, or names of your choice. No extensions are needed.
2. Attach the README and AGENT-INIT-EN.txt to the coordinator. Ask it to discover only authorized windows and conversations read-only, propose a room list and roles, and not send anything yet. If a room is missing or ambiguous, open or identify it yourself and recheck. Do not guess or inspect unrelated private conversations.
3. Assign a goal and roles: for example, A plans, B implements within an authorized workspace, and C reviews independently. The coordinator keeps a simple table of verified room, role, task, status and evidence. Do not create a new service or queue.
4. Have the coordinator propose the exact message to A with a fresh unique task marker. Confirm the device, application, window, conversation and message using APPROVAL-EN.txt before typing and one send. Verify the sent message and correlated reply.
5. Once A replies, prepare only authorized relevant material for B; show the new full message and request separate approval for B. Repeat for C or any corrective handoff. Approval for A does not authorize B or C.
6. Consolidate replies and evidence in the coordinator. Separate verified work, reported but unverified work and blocked tasks. If the target changes, a draft exists, the room is busy or the send is uncertain, hold that route and reconcile the original attempt. Never resend or switch senders to bypass a restriction.

### Copyable prompts for the chat interface

- “Make this chat the coordinator. Propose roles for A to plan, B to implement and C to review. Discover only the rooms I authorize, read-only. Do not send yet.”
- “Prepare an assignment for A with a fresh task marker. Show me the exact target and full message for approval before one send, then observe its reply.”
- “Use A's observed result to prepare a task for B. Exclude unrelated information. Show the full message and request new approval before sending.”
- “Have C independently review B's result. Propose the message and authorized evidence, request approval before sending, and consolidate the result here.”
- “Summarize A/B/C statuses, task markers, evidence, blockers and remaining checks. Do not equate acknowledgment with completion.”

### Status and limits

Track PLANNED / APPROVAL_REQUIRED / HOLD_NO_SEND / HOLD_POSSIBLE_DRAFT / UI_MESSAGE_OBSERVED / COMPLETE_ONE_SHOT / RECONCILE_ONLY per send. Separately track TASK_ACKNOWLEDGED / TASK_REPORTED / TASK_VERIFIED for the work itself. Acknowledgment is not proof of completion. Only one UI-writing actor at a time, even across different chats; each send needs its own approval. No unattended wake, unbounded loops or automatic retry. This is not proof of universal app support. For other AI providers, follow section 11 and qualify each target separately.

## 14. Field notes: Gemini web and separate windows (15 December 2026)

An owner-supplied set of screenshots from another Windows PC shows a connected device, a per-send approval identifying Microsoft Edge and a Gemini conversation named A, an ASCII challenge appearing in the recipient conversation with its matching reply, and a separate Thai-language message with a relevant reply. This is useful visual evidence of message/reply observations on Gemini web. It is not an independent execution trace, does not establish which MCP client issued every command, and does not prove programmatic readback, foreground checks, exactly-once delivery, native Gemini connector interoperability or the full multi-chat workflow. Device names, window IDs, pairing details and original conversation contents are intentionally omitted from the public package. Earlier ChatGPT observations remain separate.

**Avoid losing the target while approving:** If the sending chat and receiving chat are tabs in the same Edge window, typing approval in the sending chat may hide the receiving document. Prefer separate windows (drag the target tab into a new window, or open a separate browser window). Re-discover and confirm the new HWND after moving the tab; do not reuse the old approval. Alternatively, explicitly authorize the AI to select the exact receiving tab in the confirmed window, then re-read the visible document, focus, composer, idle state and send control. Do not send merely because a tab title matches. If focus or document cannot be verified, stop before typing. Selection is not send permission.

**Example approval — replace every placeholder with freshly discovered values:**

```text
I confirm the device: [actual online device name; ID if needed]
I confirm the application and window: [Microsoft Edge — target title, current PID and HWND]
I confirm the receiving conversation: [A - Google Gemini, or other verified room]
I approve this exact test message: Reply exactly with TEST-[fresh nonce]
I authorize Remote Desktop Commander, Windows PowerShell and Windows UI Automation to send this exact message once to the confirmed room and observe the actual reply, within tool permissions. [If needed: I also authorize switching to the specified receiving tab in this confirmed window.] No extensions, extra tools, uncertain-send retries or bypassing tool approval.
```

Start with ASCII. A separate Thai message is a new approved attempt, with exact Unicode draft readback; an observed Thai reply is not proof of universal language compatibility. For genuine readback the sending AI must independently identify the recipient's fresh response, not just repeat the outgoing nonce. A screenshot alone is visual evidence. If a message has been sent but the response cannot be read through the tool, report that distinction and do not resend. For additional rooms repeat scoped discovery and obtain new approvals under section 13.

## 15. AI-led operation across multiple computers and providers (v2.0)

An AI assistant is required for the natural-language workflow described here. ChatGPT is the documented baseline, not a mandatory brand. Claude or another AI client can act as the coordinator if it has a working, authorized Desktop Commander Remote MCP connection and the necessary terminal tools. A receiving AI chat does not need its own MCP connection just to receive a message through its visible UI; it needs one only if it independently operates a computer through RDC. If a receiving chat cannot expose a qualified composer and response, that route remains unqualified.

- **AI client:** interprets the owner's task, proposes and verifies the target, calls tools, and evaluates evidence. The AI must actually have the required tools; a text-only model cannot execute this workflow.
- **RDC:** routes tool calls to a selected, paired computer. Several computers can belong to the same RDC account; each AI account authorizes separately. An already paired online computer need not be paired again just to add another AI client.
- **PowerShell and UIA:** run on the selected Windows computer, in its accessible interactive session, and inspect or operate its specific UI controls. They do not directly connect model APIs.

### Connecting and selecting devices

Run the setup in section 3 on each additional Windows computer, using the same intended RDC account; verify when prompted and keep each agent running. Restart the agent when necessary. From the coordinator AI, list devices, confirm the intended online name/ID, and choose that device explicitly for each tool call (using the actual tool schema). Do not reuse a PID, HWND, UIA runtime ID, or selector from another computer. If switching devices, repeat read-only discovery and obtain fresh approval before any send. The AI accounts may have different email addresses; the RDC account selected at authorization determines which devices and usage are shared.

Example instruction for the coordinator, after attaching the guide:

```text
Use the authorized Remote Desktop Commander connection to list my online computers. I will select a computer and a receiving AI chat. Read only the scoped window and confirm its current UIA target and readiness. Propose a harmless fresh test message and ask for approval of the exact device, room and text before typing or sending once. Report the observed reply and any blocker; do not retry an uncertain send.
```

For example, Claude could coordinate while a ChatGPT chat on PC-A and a Gemini chat on PC-B act as workers. This is an example architecture, not a verified cross-computer delivery test. Apply section 13 sequentially: one approved handoff, verify receipt and response, then obtain separate approval for the next target. One UI writer at a time; no automatic retries or unattended execution. The same RDC account shares the operating-system access exposed by its agents and usage limits; it does not create isolated permissions for each AI. Use separate accounts and isolated environments if distinct access boundaries are needed.

### Evidence as of 15 December 2026

Two Windows computers were online under one RDC account (agent v0.3.6). Separate read-only PowerShell/UIA calls succeeded on both: UIA assemblies loaded, desktop root was accessible, and ChatGPT and Edge window roots were readable. Antigravity's window root was also readable on one computer. This establishes explicit device routing and window-root access, not multi-computer message delivery. The prior single-send ChatGPT/Dot observation and owner-supplied Gemini visual evidence retain their distinct limits (sections 7, 12, 14). Claude as a sender, cross-device sends, and multi-AI orchestration have not been independently end-to-end qualified here. No private device identifiers, screenshots or real session/window identifiers are included.

Official provider references: [Multiple AI accounts and shared devices](https://desktopcommander.app/help/account-billing/multiple-ai-accounts), [Remote agent and multi-computer setup](https://desktopcommander.app/help/devices/connect-computer), [Remote and local MCP distinctions](https://desktopcommander.app/help/getting-started/what-is-desktop-commander), [Custom connectors](https://desktopcommander.app/help/custom-connectors/). No browser extensions or extra connector workarounds are required by this workflow; if native tools are unavailable, stop and report the limitation.
