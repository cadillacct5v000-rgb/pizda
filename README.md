# Video Flow 0.6.13 for Windows

Automatically discovered Windows loopback proxies are checked before use. If the port is closed, npm/Node and Lumean use the normal VPN/network route instead of sending requests to an inactive local proxy. Explicit user proxy environment settings remain authoritative. No registry or global network changes occur.

If an older Apply Update fails with ECONNREFUSED 127.0.0.1:10809, run Repair Update.bat. Select your EXISTING VideoFlow installation folder and the new 0.6.13 ZIP. It verifies the new updater scripts against the package manifest and runs the new updater directly against your installation, retaining full archive integrity checks, data/config backup and rollback. It does not invoke the old launcher's proxy import.

Windows acceptance covers closed/live local proxies, inherited snapshots, explicit proxy preservation, actual Lumean HTTP reachability, the real Repair Update batch with an inherited dead proxy, project/key retention, rollback, fresh install, browser flows and MP4 rendering. No paid API calls.

Upgrade acceptance supplies identical official FFmpeg b6.1.1 bytes and license/readme with pinned SHA256 through FFMPEG_BIN; fresh installation uses the ordinary package installer. This avoids stale signed dependency redirects in the upgrade fixture. ZIP includes no user data, keys or logs.
