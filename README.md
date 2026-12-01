# Video Flow 0.6.17 for Windows

A voice ID alone now works without manually selecting a Lumean template. Apply ID prepares compatible settings automatically: it reuses an existing compatible private template or creates a project-specific private template using the documented multilingual-v2 schema and project language. Preparation creates no paid voice order. A migrated saved ID with no template is also prepared automatically when the first preview is requested.

If the account has no compatible settings, its Lumean key needs templates.write to create them; an existing compatible template works with the previous read/order permissions. Lost creation replies are discovered through the catalog without duplicate POSTs. Stopping preparation prevents later paid narration. Completed media remains attached when changing settings. The catalog handles both the documented data array and the legacy data.items shape.

Update using Repair Update.bat from this ZIP: select the existing app folder, then the new ZIP. Enter/apply the voice ID and create a first preview; the template selector is optional. Includes verified bundled Windows FFmpeg/FFprobe, the Unicode narration fix and explicit single-block paid preview replacement.

Validation covers ID-only migration with an empty template, real HTTP preparation/first generation, compatible template reuse, empty-account creation, missing permissions, lost-reply recovery, cancellation before billing, browser persistence, native Windows/media checks, installation/upgrade/rollback and MP4 rendering. Test APIs are mocked; no paid synthesis in acceptance. No user media, data, keys or logs are included.
