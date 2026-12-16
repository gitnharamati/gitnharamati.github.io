# Editing the site in the browser

The site has a login-protected editor at **https://gitnharamati.github.io/admin/** (Sveltia CMS, free, no server).
It edits blog posts, projects, the MSc research log, the About page, the MSc page data and the top menu.
Each save is a commit to `main`, and the deploy workflow republishes the site in about 3 minutes.

## One-time setup: make your sign-in token

The editor signs in with a GitHub token. Only a token with write access to this repository can save, so nobody else can edit.

1. Open https://github.com/settings/personal-access-tokens/new (fine-grained token).
2. Name it `site editor`, pick an expiry (up to a year), and under **Repository access** choose **Only select repositories** → `gitnharamati.github.io`.
3. Under **Permissions → Repository permissions**, set **Contents** to **Read and write**. Leave everything else as is.
4. Click **Generate token** and copy it into your password manager.
5. Open `/admin/`, click **Sign In Using Access Token**, and paste it. The browser remembers it until you sign out.

If the token leaks or expires, delete it on the same GitHub page and make a new one.

## Notes

- Images go to `assets/img`. Use the Assets tab to upload a new profile photo, then put its file name in About → Profile.
- Saving a page through the editor rewrites its front matter, so `# comments` inside it are dropped. The text itself is untouched.
- `_config.yml` (site name, social links) is not in the editor on purpose: it is long, full of comments, and one typo stops the site from building. Edit it on GitHub.
- Editor settings live in `admin/config.yml`.
