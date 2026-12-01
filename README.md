# Video Flow 0.6.12 for Windows

Lumean's Windows HTTPS client reads current Windows proxy settings via GetSystemWebProxy. A proxy snapshot imported by the launcher for Node compatibility no longer overrides that native system selection. User-supplied HTTP(S)_PROXY and NO_PROXY remain authoritative. Certificates are verified; no global network settings are changed.

Unauthenticated diagnostics report DOMException timeouts as ETIMEDOUT. They issue GET requests only and do not create voice orders. Billable POSTs remain single-send, without automatic transport fallback. Credentials remain private on stdin.

Windows acceptance verifies the actual native client with an intentionally unusable launcher proxy: the system route must still reach Lumean, while an explicit unusable proxy must fail. It also checks installation, browser flows, MP4 rendering and upgrade from 0.6.11 with data retention and rollback. This does not establish connectivity on the user's own computer.

Update: finish active tasks, run Apply Update.bat in your installed app and select this ZIP. Fresh install: extract and run Install Video AI Auto.bat. ZIP includes no user data, keys or logs.

Upgrade acceptance supplies the identical official FFmpeg b6.1.1 binary and its license/readme through the supported FFMPEG_BIN setting, with SHA256 verification. This avoids stale signed redirects in the dependency installer; fresh-install acceptance uses the ordinary package installation.
