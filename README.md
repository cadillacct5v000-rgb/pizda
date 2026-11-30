# Video Flow 0.6.11 for Windows

Lumean API requests on Windows use a system .NET HTTPS client through Windows PowerShell, with Windows certificate validation and DefaultWebProxy/PAC. Explicit HTTP(S)_PROXY and NO_PROXY take precedence. No certificate bypass, registry write or global network-setting change is performed.

The transport is chosen before sending. Billable POSTs are sent once, never replayed through another HTTP client after an unknown outcome. Credentials, narration and proxy data arrive over stdin, never process arguments. Raw stderr/exceptions are not surfaced. Native response size, cancellation and time limits are bounded. Completed paid job IDs remain reusable across this update.

The Lumean card includes an unauthenticated network comparison: Windows and Node issue GET /templates?type=tts without an API key. HTTP 401 means reachable, not authenticated. This creates no voice order. A Chrome-only VPN extension is not automatically usable by a desktop HTTP client.

Sonnet/Elysium and direct Gemini text/image/Omni video from 0.6.10 remain available. No provider/model changes or media deletion occur on update.

Validation: 136 server tests, lint, TypeScript/Vite, browser UI diagnostics and existing provider flows. Native Windows acceptance parses/runs the system HTTP helper, verifies it does not echo credential input, checks unauthenticated Lumean GET, installs/renders MP4 and tests upgrade from 0.6.10 plus rollback. No paid model calls in acceptance.

After current tasks finish, run Apply Update.bat in your installed app and select this ZIP. Fresh install: extract and run Install Video AI Auto.bat. ZIP includes no user data, keys or logs.
