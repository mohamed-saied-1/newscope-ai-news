# Publish NEWSCOPE with GitHub Desktop

The final repository is a standalone folder in Downloads. The build script copies the original NEWSCOPE source into that folder, overlays the README, screenshots, documentation, GitHub workflows, and hooks, and initializes Git there. It does not modify the original source project or the older local repository.

## Recommended order

1. Run `Build-NEWSCOPE-Public-Ready.ps1` from the original NEWSCOPE project folder.
2. The script creates `Downloads\NEWSCOPE-PUBLIC-READY` and initializes a local Git repository in that folder.
3. In GitHub Desktop, select **File -> Add Local Repository**.
4. Set **Local path** to the exact `NEWSCOPE-PUBLIC-READY` folder created in Downloads. Do not select the old nested `newscope-ai-news-classifier` folder and do not select the original source folder.
5. Review the Changes tab. The README, screenshots, application source, notebook, docs, and GitHub configuration should appear as files in this one repository.
6. Commit with `feat: publish NEWSCOPE AI news classification studio`.
7. Select **Publish repository**, choose the GitHub account `mohamed-saied-1`, set repository name to `newscope-ai-news-classifier`, and make it **Public**.
8. Run `scripts/Install-GitHooks.ps1` from the repository root if you want to enable the local hooks.

## Important

- The old local repository under the original project folder is intentionally left untouched. Do not copy its `.git` directory into this final folder.
- The build script excludes common virtual environments, `node_modules`, raw dataset folders, archives, model-weight files, and common secret files. This reduces accidental uploads but cannot detect every hard-coded secret inside source code. Check for `.env`, passwords, API keys, and private data before publishing publicly.
- The ZIP created beside the final folder is only a backup. Add the folder itself to GitHub Desktop, not the ZIP.
