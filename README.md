# Video Flow 0.6.15 for Windows

Adds project-specific ElevenLabs Voice ID beside the Lumean template selector. Apply Voice ID saves locally without generation. New orders use config_override.tts_settings.voice_id as documented in Lumean API section 8.0. The template supplies model and delivery settings and remains unchanged. Empty ID uses the template voice. Unsaved IDs block narration until applied. Existing audio is retained; use an explicit new paid take to replace a block. Voice ID is included in the generation cache fingerprint.

Includes the Unicode stdin fix: native Windows tests reproduced corruption with the old raw UTF-8 envelope, while ASCII JSON preserved exact narration bytes. Network ConnectFailure classification also reports the underlying socket error accurately.

Update using Repair Update.bat: select the EXISTING app folder, then the new ZIP. After updating, enter Voice ID and apply it. To replace a corrupted preview, use New preview (paid) beside the player; only the first block is generated.

Validation covers native Windows Unicode, proxy behavior, Voice ID order contract and cache separation, browser apply/persist/preview/clear behavior, installation, repair update, project/key retention, rollback and MP4 rendering. No paid API calls. Upgrade acceptance uses hash-verified official FFmpeg fixture; fresh install uses the normal dependency installer. Package contains no user media, keys, data or logs.
