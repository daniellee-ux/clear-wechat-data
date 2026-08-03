---
name: clear-wechat-data
description: Locate, measure, explain, and safely clear local WeChat for Mac storage, including downloaded or sent chat documents, image attachments, videos, caches, temporary data, and account folders. Use when a user asks where WeChat files are stored, how much space WeChat occupies, how to open hidden WeChat paths in Finder, which WeChat data is safe to remove, or asks an agent to clear WeChat local attachments or caches without deleting chat databases or settings.
---

# Clear WeChat Data

Locate and clear WeChat for Mac data while protecting chat databases, account state, and unrelated files.

## Operating rules

- Start with read-only discovery and measurement.
- Use the available computer-use capability for Finder or WeChat UI actions, and follow its confirmation policy.
- Treat macOS privacy errors such as `Operation not permitted` as incomplete access. Never report a tiny partial `du` result as the real size.
- Resolve every destructive target to an explicit absolute path. Never delete a container root, account root, unresolved variable, or glob.
- Preserve `db_storage`, `config`, `mmkv`, `app_data`, `business`, and `ConfSDK` unless the user explicitly requests a full reset and understands the consequences.
- Prefer recoverable movement to Trash. Obtain a fresh confirmation immediately before emptying Trash or otherwise deleting permanently.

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

4. If discovery is blocked or the layout differs, ask the user to right-click a known chat attachment and choose **Show in Finder**. Derive the account root from that confirmed path.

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

3. If Terminal is blocked by macOS privacy controls, use Finder:
   - Navigate to the parent folder.
   - Select the target.
   - Press `Command-I`.
   - Wait for **Size** to finish calculating.
   - Record logical bytes, size on disk, and item count.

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
2. Quit WeChat through its UI. Verify the main process is no longer running before moving data.
3. Reconfirm the resolved account path and verify `db_storage` exists.
4. Move only the approved targets to Trash. Prefer moving the single verified `msg` folder when it contains only the three media subfolders.
5. Verify the targets disappeared from the account root and protected folders remain.
6. Open Trash and inspect its top-level contents. Ensure the intended WeChat folders are identifiable.
7. If unrelated Trash items exist, do not empty all of Trash. Select only the intended WeChat items and use the targeted permanent-delete action.
8. Stop at the final irreversible confirmation dialog and ask the user to confirm permanent deletion. Explain the exact items, approximate size, and that recovery will be impossible.
9. After confirmation, perform the final action.
10. Verify:
    - the intended target paths are absent;
    - `db_storage` still exists;
    - Trash no longer contains the targeted items;
    - available disk space increased.

Do not restart WeChat unless asked. On its next launch, WeChat normally recreates empty `msg`, `cache`, or `temp` directories.

## Report completion

Summarize:

- what was permanently removed;
- what protected data remains;
- available space before and after;
- approximate space reclaimed;
- whether WeChat remains closed;
- the consequence that deleted local attachments can no longer be opened from old chats.
