# Nir's personal site

Built on the [al-folio](https://github.com/alshedivat/al-folio) Jekyll template (v1, Dec 2026). Hosted free on GitHub Pages.
The theme's own guides are in `docs/` (start with `docs/QUICKSTART.md` and `docs/CUSTOMIZE.md`).

## Put it online (free)

1. Create a **public** GitHub repository named `YOUR-GITHUB-USERNAME.github.io` and upload the contents of this folder to it (or `git init`, commit, and push to `main`).
2. In the repo: **Settings → Actions → General → Workflow permissions → Read and write permissions → Save**.
3. In `_config.yml`, set `url: https://YOUR-GITHUB-USERNAME.github.io` (keep `baseurl:` empty). In `_data/socials.yml`, fill in your email and usernames. Commit.
4. Wait for the **Deploy site** action to finish (Actions tab, about 4 minutes).
5. **Settings → Pages → Build and deployment**: Source = _Deploy from a branch_, Branch = **gh-pages**. Your site appears at `https://YOUR-GITHUB-USERNAME.github.io` a minute later.

Optional custom domain (about $10–20/year): add it under Settings → Pages and set `url:` to it.

## Where things live

| To change                                    | Edit                                                                                                                                                    |
| -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Top menu** (order, names, dropdowns)       | `_data/navigation.json` (see below)                                                                                                                     |
| Name, description, footer, site URL          | `_config.yml` (top section)                                                                                                                             |
| Home page bio and photo                      | `_pages/about.md`, `assets/img/prof_pic.jpg`                                                                                                            |
| Social / contact links                       | `_data/socials.yml`                                                                                                                                     |
| Blog posts                                   | add `_posts/YYYY-MM-DD-title.md` (copy an existing one). `categories: politics` puts it in Politics & policy, `categories: musings` in Personal musings |
| Show your Blogger posts in the politics blog | uncomment the Blogger lines under `external_sources` in `_config.yml` and add your blog address                                                         |
| Blog topic links                             | `display_tags` / `display_categories` in `_config.yml`                                                                                                  |
| Projects                                     | one file per project in `_projects/` (`category:` must be data, research or web, or edit `_pages/projects.md`)                                          |
| MSc page numbers, milestones, courses        | `_data/msc.yml`                                                                                                                                         |
| MSc research log / home-page news            | add a file to `_news/`; start the text with `MSc:` to also show it on the MSc page                                                                      |
| Accent colour                                | see `docs/CUSTOMIZE.md` → "Changing theme color"                                                                                                        |

## The top menu

Every item in the top bar comes from `_data/navigation.json`; page front matter (`nav: true`) is ignored. Example:

```json
{
  "menu": [
    { "title": "about", "url": "/" },
    {
      "title": "blog",
      "items": [
        { "title": "politics & policy", "url": "/blog/politics/" },
        { "title": "personal musings", "url": "/blog/musings/" },
        { "title": "divider" },
        { "title": "all posts", "url": "/blog/" }
      ]
    },
    { "title": "projects", "url": "/projects/" }
  ]
}
```

- An entry with **2 or more items becomes a dropdown**. With exactly 1 item it is a plain link. This works for any menu word, not just blog.
- `{ "title": "divider" }` draws a line inside a dropdown.
- `"hidden": true` hides an entry without deleting it.
- A URL with `://` (e.g. your Blogger blog) opens in a new tab.

This is done with one local override of the theme's header, `_includes/header.liquid`, registered in `.al-folio-overrides.yml`. When you update al-folio, run `bundle exec al-folio upgrade overrides audit` to see if the upstream header changed.

To add a new blog (say, "book notes"): copy `_pages/blog-musings.md` to `_pages/blog-books.md`, change `permalink`, `title` and every `musings` to `books`, then add it to the blog's `items` in `navigation.json`.

## Preview on your computer (optional)

Needs Ruby 3.3+ and Bundler: `bundle install`, then `bundle exec jekyll serve`, then open http://localhost:4000.
(Or with Docker: `docker compose up`.)

## What I changed from the template

- Removed demo pages (publications, CV, teaching, books, repositories, profiles, dropdown, plugins), demo posts, projects, news, media and the template's maintainer-only GitHub workflows. Kept `deploy.yml` and the broken-link checker.
- Added `_pages/msc.md` + `_data/msc.yml` (MSc progress page).
- Added `_data/navigation.json` + `_includes/header.liquid` override (menu from JSON, automatic dropdowns).
- Added two blogs, `_pages/blog-politics.md` (/blog/politics/) and `_pages/blog-musings.md` (/blog/musings/), selected by post category.
- Turned off math rendering and the demo external blog feeds.

## Still placeholders (search for `GUESS`, `TODO`, `Placeholder`)

All posts, projects, MSc dates/courses, the bio, and the "N" profile picture are invented placeholders.
