---
name: clear-wechat-data
description: Locate, measure, explain, and safely clear local WeChat for Mac storage with UI automation, terminal-only access, or guided manual steps. Covers downloaded or sent chat documents, image attachments, videos, caches, temporary data, and account folders. Use when a user asks where WeChat files are stored, how much space WeChat occupies, how to open hidden WeChat paths in Finder, which WeChat data is safe to remove, or asks an agent to clear WeChat local attachments or caches without deleting chat databases or settings.
---

# Clear WeChat Data

Locate and clear WeChat for Mac data while protecting chat databases, account state, and unrelated files.

## Operating rules

- Start with read-only discovery and measurement.
- Detect available UI and filesystem capabilities before promising measurement or cleanup. Use computer-use when available, but never require it.
- When neither UI access nor readable filesystem access is available, switch to guided manual steps. Never claim independent measurement, cleanup, or verification from user-reported results.
- Treat macOS privacy errors such as `Operation not permitted` as incomplete access. Never report a tiny partial `du` result as the real size.
- Resolve every destructive target to an explicit absolute path. Never delete a container root, account root, unresolved variable, or glob.
- Preserve `db_storage`, `config`, `mmkv`, `app_data`, `business`, and `ConfSDK` unless the user explicitly requests a full reset and understands the consequences.
- Prefer recoverable movement to Trash. Never empty the whole Trash. Obtain a fresh confirmation immediately before deleting anything permanently.

## Select an execution mode

Establish one mode with read-only checks before taking action:

- **UI-assisted:** A computer-use capability can inspect and operate Finder or WeChat. Follow that capability's confirmation policy.
- **Terminal-only:** The shell can read the confirmed WeChat account root and the intended Trash staging location, but no UI capability is available.
- **Guided manual:** UI automation is unavailable and the shell is unavailable or blocked by macOS privacy controls. Give the user exact Finder steps and treat all returned sizes and outcomes as user-reported.

Do not test access by moving or deleting anything. If a read-only probe returns `Operation not permitted`, incomplete output, or an implausibly small result, treat the location as inaccessible.

In terminal-only mode:

1. Use shell tools for discovery and measurement with literal, quoted absolute paths.
2. Ask the user to quit WeChat, or request a normal application quit through an available non-forcing OS mechanism. Verify that no process running from `WeChat.app` remains. Do not force-terminate WeChat merely to continue.
3. Before moving approved items, create one uniquely named direct child of `~/.Trash/`, using a name such as `clear-wechat-data-<unique-id>`. Record its resolved absolute path and a manifest of the exact source paths.
4. Move only the approved literal paths into that staging directory. If the staging directory cannot be created, read, or verified, stop and switch to guided manual mode.
5. Never empty the whole Trash. Permanently remove only the verified staging directory after a fresh confirmation.

In guided manual mode:

1. Explain that the agent cannot independently access or observe the protected data.
2. Give `Shift-Command-G`, **Get Info**, quit-WeChat, and move-to-Trash instructions using the confirmed absolute paths.
3. Ask the user to report the displayed size or result before continuing. Label it as user-reported.
4. Offer granting Full Disk Access to the terminal or agent as an optional way to regain verification; do not require weakening other privacy settings.
5. Do not claim permanent deletion is verified. If the user chooses to delete manually, instruct them to select only the exact, individually identifiable WeChat items, never **Empty Trash**. If they cannot distinguish the intended items, leave them in Trash.

## Discover the storage layout

1. Confirm the installed application and version when useful:

   ```text
   /Applications/WeChat.app
   bundle ID: com.tencent.xinWeChat
   ```

2. Check the current WeChat 4.x data root:

   ```text
   /Users/<user>/Library/Containers/com.tencent.xinWeChat/Data/Documents/
   ```

   Finder may display `com.tencent.xinWeChat` as the friendly name `WeChat`.

3. Inspect:

   ```text
   Documents/xwechat_files/
   Documents/xwechat_files/wxid_*/
   ```

4. If discovery is blocked or the layout differs, use UI assistance when available. Otherwise ask the user to right-click a known chat attachment and choose **Show in Finder**, then paste the resulting path into the chat. Derive the account root from that confirmed path.

5. In Finder, open hidden locations with `Shift-Command-G`, paste the absolute path without quotes, and press Return. Include a trailing slash for hidden special folders such as `/Users/<user>/.Trash/` to avoid an incorrect autocomplete match.

## Interpret account folders

Use this mapping only after confirming the folders exist:

| Path | Meaning | Default action |
|---|---|---|
| `msg/file/YYYY-MM/` | Local copies of sent or received documents | Remove only with user-selected scope |
| `msg/attach/` | Local image and attachment data | Remove only with user-selected scope |
| `msg/video/` | Local chat videos | Remove only with user-selected scope |
| `cache/` | Regenerable account cache | Usually safe to clear |
| `temp/` | Temporary data | Usually safe to clear after quitting WeChat |
| `db_storage/` | Chat databases and indexes | Preserve |
| `config/` | Account configuration | Preserve |
| `resource/` | Downloaded resources with mixed value | Do not remove by default |
| `business/` | Feature or business data | Do not remove by default |
| `xwechat_files/Backup/` | Local backups | Measure and ask separately |

Before removing the whole `msg` folder, verify that it contains only `attach`, `file`, and `video`. Otherwise target those three subfolders individually.

## Measure usage

1. Record volume capacity before cleanup:

   ```text
   df -h /System/Volumes/Data
   ```

2. Try read-only filesystem measurement when access permits.

3. If Terminal is blocked by macOS privacy controls, use Finder through UI assistance or guide the user manually:
   - Navigate to the parent folder.
   - Select the target.
   - Press `Command-I`.
   - Wait for **Size** to finish calculating.
   - Record logical bytes, size on disk, and item count.
   - Mark values as user-reported when the agent cannot observe Finder.

4. Measure at least:
   - `msg/file`
   - `msg/attach`
   - `msg/video`
   - account `cache` and `temp`
   - the full `wxid_*` account folder
   - `xwechat_files`
   - the enclosing WeChat `Documents` folder when a comprehensive figure is requested

5. Report which categories dominate and compare reclaimable space with current available space. Distinguish decimal Finder GB from binary `df` GiB when making percentages.

## Choose a cleanup scope

Classify targets before acting:

- **Low risk:** `cache`, `temp`, and confirmed empty or disposable cache directories. These may be recreated.
- **User-content risk:** `msg/file`, `msg/attach`, and `msg/video`. Removing these normally leaves chat records in `db_storage`, but local attachments stop opening. Older files may not be downloadable again.
- **High risk:** databases, configuration, the entire account folder, or the entire container. Do not remove by default.

If the user says “clear local chat attachments,” interpret it as `msg/file`, `msg/attach`, and `msg/video`, but state the measured size and consequence before deletion. Ask for a date range only when the request does not clearly authorize all local attachments.

## Execute safely

1. State the exact folders and estimated reclaimable size.
2. Quit WeChat according to the selected execution mode. Verify that it is no longer running when capability permits; otherwise obtain the user's explicit confirmation and mark the result as user-reported.
3. Reconfirm the resolved account path and verify `db_storage` exists. In guided manual mode, have the user confirm it in Finder and label that check as user-reported; stop if its presence cannot be established.
4. Move only the approved targets to Trash. In terminal-only mode, move them into the dedicated staging directory and record the manifest. Prefer moving the single verified `msg` folder when it contains only the three media subfolders.
5. Verify the targets disappeared from the account root and protected folders remain.
6. Inspect the intended Trash items through UI or shell. In terminal-only mode, confirm the dedicated staging directory contains only the manifest items and no symlink or mount-point surprises. In other modes, confirm each intended item is individually identifiable.
7. If unrelated or unexpected items exist, stop. Never empty all of Trash.
8. Stop immediately before the first irreversible command or confirmation dialog. Ask the user to confirm permanent deletion and explain the exact staging path or selected items, manifest, approximate size, and that recovery will be impossible.
9. After confirmation, permanently remove only the verified staging directory or individually selected intended items. In guided manual mode, mark the outcome as user-reported.
10. Verify:
    - the intended target paths are absent;
    - `db_storage` still exists;
    - Trash no longer contains the targeted items;
    - available disk space increased.

If capability prevents any verification step, state exactly which check is unverified. Do not upgrade a user-reported outcome into an independently verified result.

Do not restart WeChat unless asked. On its next launch, WeChat normally recreates empty `msg`, `cache`, or `temp` directories.

## Report completion

Summarize:

- what was permanently removed;
- what protected data remains;
- available space before and after;
- approximate space reclaimed;
- whether WeChat remains closed;
- the consequence that deleted local attachments can no longer be opened from old chats.
