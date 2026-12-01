# Video Flow 0.6.16 for Windows

Fixes installation/update checks failing with spawn EFTYPE when a media executable cannot run on Windows. The ZIP now includes official Windows x64 FFmpeg and FFprobe b6.1.1, their license and build README. Compressed and executable SHA256 digests are pinned and verified. The installer extracts them outside node_modules into runtime/media-b6.1.1 and probes real execution before npm tests. Incorrect ELF/HTML/corrupt runtime files are repaired from the package. The app process uses these verified paths; no global settings are changed and npm does not download FFmpeg again.

Use Repair Update.bat from THIS new ZIP: select the existing app folder, then this ZIP. Existing projects and keys remain outside app and are backed up. Versioned media runtime directories preserve rollback compatibility. Existing paid jobs are not resubmitted.

The voice field is now labeled ID голоса в Lumean. Voice ID is still applied through your Lumean key using the per-order override; no separate ElevenLabs connection/key is used. Includes Unicode narration preservation and explicit single-block paid preview replacement from 0.6.15.

Windows acceptance deliberately places ELF/HTML files where the media executables belong, restores both from the verified package and runs them. Upgrade acceptance repeats this with incorrect media environment paths, checks project/key retention and rollback. Fresh installation, native Unicode, browser Voice ID controls and real MP4 are also checked. No paid API calls; no user data, media, keys or logs in the ZIP.
