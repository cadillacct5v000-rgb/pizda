# Video Flow 0.6.6 for Windows

Customer ZIP with ready frontend and verified Node runtime. No keys or user projects included.

New image model: fal-ai/flux/schnell, one 1280x720 PNG, four steps, text-only style direction. New video models: Seedance 1 Pro Fast (1080p, 2-12 seconds) and Seedance 2.0 Image-to-Video (720p, 4-15 seconds). New projects default to Schnell and Fast; existing selections and ready media are retained.

Batch size defaults to five images or one video. UI shows tariff estimates separately from actual usage. Expected-model checks reject stale selection before sending a paid request; old style previews cannot silently run another image model.

After current tasks finish, run Apply Update.bat in the existing installation and select this ZIP. Existing data/config are retained. Fresh install: extract and run Install Video AI Auto.bat.

Validation: 98 automated tests, TypeScript, lint and browser workflow including two-of-three image batch and new selectors. GitHub Actions verifies real Windows installation, Edge MP4 rendering, upgrade from 0.6.5 and rollback. No real paid generation is performed; image quality, voice quality and account access require real preview evaluation. Published pricing is an estimate, not a billing receipt.
