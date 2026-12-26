# Editing the site in the browser

The site has a login-protected editor at **https://gitnharamati.github.io/admin/** (Sveltia CMS, free, no server).
It edits blog posts, projects, the MSc research log, the About page, the MSc page data, the top menu, PhD research files, and other pages such as PhD (under **Other pages**, where you can also add a new page).
Each save is a commit to `main`, and the deploy workflow republishes the site in about 3 minutes.

## One-time setup: make your sign-in token

The editor signs in with a GitHub token. Only a token with write access to this repository can save, so nobody else can edit.

1. Open https://github.com/settings/personal-access-tokens/new (fine-grained token).
2. Name it `site editor`, pick an expiry (up to a year), and under **Repository access** choose **Only select repositories** → `gitnharamati.github.io`.
3. Under **Permissions → Repository permissions**, set **Contents** to **Read and write**. Leave everything else as is.
4. Click **Generate token** and copy it into your password manager.
5. Open `/admin/`, click **Sign In Using Access Token**, and paste it. The browser remembers it until you sign out.

If the token leaks or expires, delete it on the same GitHub page and make a new one.

## Adding a page

1. In the editor, open **Other pages** and click **New Page**.
2. Fill in the title, the web address (for example `/papers/`) and the text, then save.
3. Open **Pages and settings → Top menu** and add an entry that links to that web address.

Other pages lists only pages marked `editor: true` in their front matter. The About, MSc, Projects and blog pages are not in it, because they are templates; edit those through their own entries or on GitHub. Pages can't be deleted from the editor, so the PhD page can't be removed by accident; hide one from the menu instead, or delete its file on GitHub.

## PhD research files (PDFs and bibliography)

The PhD page has a **Research library** with two tabs, PDFs and Bibliography. They list whatever is in two folders, so there is no list to keep up to date:

- `assets/pdf/phd/`: every `.pdf` becomes a link. The file name is the link text, with `_` and `-` shown as spaces, so name files like `Floridi 2018 AI4People.pdf`.
- `assets/bibliography/phd/`: every entry in every `.bib` file is listed, sorted by first author: authors, year, title, journal or publisher. The title links to the entry's `url`, or to its `doi` if it has no `url`. A `note` or `annote` field shows as a line under the entry. Each `.bib` file is also linked as a raw file. For a web article, use `@misc{key, title={...}, author={...}, year={...}, howpublished={Site name}, url={https://...}}`.

All links open in a new browser tab. To add files:

- **Site editor:** open **PhD research files → PDFs** (or **Bibliography**), click **Add**, upload the file, and save. The upload goes into the right folder; the list saved alongside it is only a record and is not used by the page.
- **GitHub or local git:** drop the file into the folder and commit to `main`.

Either way the site rebuilds in about 3 minutes, and again every morning at 6 AM. To remove a file, delete it from the folder on GitHub. Files over about 10 MB are more reliable to add with git than through the editor.

**Rights check.** On every build, each PDF's first and last pages are read (with `pdftotext`). A PDF that says "all rights reserved", "exclusively licensed" or "under exclusive licence to" and has no Creative Commons or open-access notice is left out of the published site and listed in the Bibliography tab instead, linked by the DOI printed in it. The build log names each file it held back. A PDF with no readable text (a scan) is listed as usual, so check those yourself. The repository is public, so a held-back PDF can still be downloaded from GitHub; keep restricted PDFs out of the repository if that matters. For a better entry than the automatic one, add the work to a `.bib` file; a `.bib` entry with the same DOI replaces the automatic one. A `.bib` entry that can't be parsed is skipped, and its file is marked "(some entries couldn't be read)" instead of breaking the build. The code is in `_plugins/phd_research.rb` and `_includes/phd_research.liquid`.

## PhD notes

Below the library, the PhD page shows the Markdown files in `assets/MD/phd/`, one at a time, in a scrolling frame with numbered links above it. Start each file name with its number, for example `07 New note.md`: the number sets the order and is the link's text, and the rest of the name appears when you point at it. A file without a number comes last. Every `.md` file in that folder is public, and a link such as `/phd/#phd-note-3` opens that note directly. The code is in `_plugins/phd_notes.rb` and `_includes/phd_notes.liquid`.

## Papers page and About page

- **Papers** (`/papers/`) lists your own papers, posters and reports from `_bibliography/papers.bib`, one BibTeX entry each. Until that file has an entry, the page shows a short placeholder.
- The **About** page's "On this site you'll find" list is built from the top menu, with each page's short description. Change the menu (Pages and settings → Top menu) and the list follows. Keep the `{% include site_map.liquid %}` line in the About text, or the list disappears.

## Notes

- Images go to `assets/img`. Use the Assets tab to upload a new profile photo, then put its file name in About → Profile.
- Saving a page through the editor rewrites its front matter, so `# comments` inside it are dropped. The rich-text mode may also restyle Markdown punctuation (for example `_italic_` to `*italic*`) without changing the text; switch the Text field to plain Markdown if you'd rather edit the source as is.
- `_config.yml` (site name, social links) is not in the editor on purpose: it is long, full of comments, and one typo stops the site from building. Edit it on GitHub.
- Editor settings live in `admin/config.yml`.

## Tests

`bundle exec ruby test/run.rb` checks the PhD research page and notes, the menu, the MSc table and the site editor's settings. GitHub runs it on every push (Actions → **Site tests**). A failure there doesn't stop the site from publishing; it tells you that something, such as a menu link to a page that doesn't exist, needs a look.
