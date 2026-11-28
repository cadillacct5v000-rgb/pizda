# Video Flow 0.6.7 for Windows

Customer ZIP with ready frontend and verified Node runtime. No keys or user projects included.

Ordinary scenario DOCX files now import without storyboard shot IDs. Nonempty paragraphs (including one-column tables) create fresh scenes and shot IDs, with local starter visual descriptions from the new script. Existing multi-column storyboard and prompt-document ID matching remain supported. Creating a project performs no paid generation and never inherits prior project media.

MiniMax H3 Max image-to-video: minimax/h3-max/image-to-video, 768P, numeric 0.92-15 second duration, disabled prompt expansion. Generated audio is stripped locally. Tariff estimates use the standard rate effective November 16, not expired promotions. Default model remains Seedance 1 Pro Fast.

Fixed visual-model switching to retain completed image/video assets and their real model provenance; only future jobs change model. Ready files are replaced only on explicit generation. Existing job ID and uncertain-submission protections remain.

After current tasks finish, run Apply Update.bat in the existing installation and select this ZIP. Existing data/config are retained. Fresh install: extract and run Install Video AI Auto.bat.

Validation: 103 automated tests, TypeScript, lint and browser workflow, including ordinary DOCX creation, fresh project isolation, no paid requests on import, model switching preserving ready images and MiniMax selection. GitHub Actions verifies real Windows installation, MP4 rendering, upgrade from 0.6.6 and rollback. No real paid generation is performed. Published pricing is an estimate, not a billing receipt.
