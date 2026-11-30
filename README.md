# Video Flow 0.6.9 for Windows

The first new image prepares a concrete English storyboard through the explicitly selected GPT provider. The complete script provides the shared era, people, settings and props; each shot has a self-contained still prompt and a separate physical-action prompt for image-to-video. Responses and native IDs are saved for continuation. Invalid, stale or incomplete responses do not launch images. Preparation is separately billed and disclosed before starting; no automatic provider or model substitution.

Only one first image is generated until it has been checked against its narration. Image review is separate from plan approval and bound to the exact asset, prompt, narration and continuity. New paid animation requires review of its source picture. Existing media and audio are retained during preparation; replacing a wrong existing image requires an explicit new paid take. This is prompt preparation plus human review, not automated visual fact checking. Generators may still make mistakes, especially with maps, mechanisms and identity.

Optional Elysium connection: separate local key, GET /models connection check, explicit text-provider and real GPT model selection. Script editing, translation and storyboard preparation can use Elysium /chat/completions. Images/video remain on fal.ai and voices on Lumean. Elysium responses are persisted locally; unknown paid POST outcomes are not replayed or sent to fal. Synchronous response deadline: 300 seconds.

After current tasks finish, run Apply Update.bat in the installed application and select this ZIP. Data/config and saved operation IDs are retained. For a fresh install extract and run Install Video AI Auto.bat.

Validation: 122 automated tests, lint, TypeScript/Vite and the browser workflow including automatic preparation, first-image review, fresh pending edit flushing, Elysium catalog/provider selection, recovery and local imports. GitHub Actions checks real Windows installation/rendering, update from 0.6.8 and rollback. No paid model calls were used in validation. ZIP includes no user data, keys or logs.
