# Video Flow 0.6.10 for Windows

Explicit provider selection for each stage:
- Text editing, translation and storyboard: Sonnet through Elysium, Gemini directly through Google AI Studio, or GPT through fal.ai.
- Images/video: fal.ai, Elysium or direct Google. Lumean remains voiceover.

Elysium uses its native media catalog, synchronous images/generations, asynchronous videos IDs and Sonnet chat/completions. Source images for Elysium are temporarily uploaded to Uguu for three hours and verified byte-for-byte, with a pre-submit disclosure. Credentials are never sent to Uguu or result CDNs.

Direct Google uses x-goog-api-key, generateContent for text/images, and Gemini Omni Flash Interactions API for video with saved background job IDs. Source images/references go inline directly to Google, without other providers or public image hosts. The current REST steps.model_output response is decoded. Retired Veo 3.1 Preview is not offered (Google shutdown: 2026-10-22).

Native model IDs are selected from catalogs. Sonnet/Gemini aliases resolve against the catalog and the resolved text model is pinned for the rest of a batch operation. Paid POSTs are not automatically replayed on unknown outcomes. Complete image responses and video IDs persist for recovery. No provider/model fallback is performed.

The 0.6.9 whole-script visual preparation, continuity bible and separate image review remain. Changing a provider preserves existing media/audio. New media generation and text work are separately billed by the chosen service. Validation uses mocks, not paid live generations.

Validation: 132 server tests, lint, TypeScript/Vite, browser flows for separate providers, Elysium images, direct Google images, Sonnet editing and direct Gemini translation. Native Windows CI checks install/MP4 rendering, update from 0.6.9 and rollback. See app/docs/USER_GUIDE.md for current configuration and limitations.

After tasks finish, run Apply Update.bat in your installed app and select this ZIP. Fresh install: extract and run Install Video AI Auto.bat. ZIP includes no user data, keys or logs.

Lumean template retrieval is independent of wallet retrieval, has a 45-second bound and safe DNS/TLS/timeout diagnostics. Temporary same-key refresh failures retain the previous catalog; changing credentials does not carry cached templates to the new account. No paid voice generation occurs during connection checks.

Windows launch uses system certificate trust and the user static HTTP(S) proxy when no explicit proxy environment is configured. TLS validation stays enabled; no global system settings or certificate stores are modified. Native Windows acceptance checks systemCA in the running backend.
