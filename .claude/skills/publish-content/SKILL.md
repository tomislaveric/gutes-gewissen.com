---
name: publish-content
description: Publish content from todo/ folders to the correct category
---

# publish-content SKILL

## Trigger

```
#publish <todo-folder-name>
```

### Examples

```
#publish "eat Performance"
```

```
#publish "CentralRösterei"
```

### From a GitHub issue

New content arrives as a GitHub issue labeled `publish` (template "Neuen Shop veröffentlichen"). The issue contains:

- **Markdown**: the complete page (frontmatter + text), usually in a ```` ```markdown ```` code block
- **Logo**: one attached image
- **Screenshot**: one attached image

When working from an issue, do **step 0** first, then continue with steps 2–7 using the files in `todo/<slug>/`.

#### 0. Recreate the todo folder from the issue

1. Determine `<slug>` from the page's `title` in the frontmatter: lowercase, spaces and `&` → `-`, umlauts `ä/ö/ü/ß` → `ae/oe/ue/ss`, drop all other non `a-z0-9-` characters (e.g. `eat Performance` → `eat-performance`).
2. Write the markdown (without the code fence) to `todo/<slug>/<slug>.md`.
3. Download each attachment. Attachments are links like `https://github.com/user-attachments/assets/<id>` (in markdown `![…](…)` or `<img src="…">`):
   ```bash
   curl -sSL -o "todo/<slug>/<slug>_logo.download" "<logo-url>"
   curl -sSL -o "todo/<slug>/<slug>_screenshot.download" "<screenshot-url>"
   file "todo/<slug>/<slug>_logo.download"
   ```
   Use `file` to find the real type and rename to the right extension (`.png`, `.jpg`, `.gif`, `.webp`, `.svg`), e.g. `todo/<slug>/<slug>_logo.png`.
4. If the markdown, the logo or the screenshot is missing, or a download is not an image, stop and report what is missing instead of guessing.

The rest is identical; `todo/` itself is never committed (it is gitignored), only the copied files in `assets/` and `<category>/_posts/`.

---

## Steps

### 1. Find the files in the todo folder

Locate the subfolder at `todo/<folder-name>/`. Inside it, find:

- The **markdown file**: the single `.md` file present (e.g. `eat-performance.md`)
- The **logo image**: typically named `*_logo.png` but extension may vary (`.jpg`, `.gif`, etc.)
- The **screenshot image**: typically named `*_screenshot.jpg` but extension may vary

### 2. Update image paths in the markdown frontmatter

Open the markdown file. In the frontmatter, update `image` and `screenshot` to use the correct asset paths:

```yaml
image: /assets/images/<logo-filename>
screenshot: /assets/images/screenshots/<screenshot-filename>
```

**Before:**
```yaml
image: 
screenshot: 
```

**After (example for eat Performance):**
```yaml
image: /assets/images/eat-performance_logo.png
screenshot: /assets/images/screenshots/eat-performance_screenshot.jpg
```

### 3. Copy the logo to `/assets/images/`

```bash
cp "todo/<folder-name>/<logo-filename>" "assets/images/<logo-filename>"
```

### 4. Copy the screenshot to `/assets/images/screenshots/`

```bash
cp "todo/<folder-name>/<screenshot-filename>" "assets/images/screenshots/<screenshot-filename>"
```

### 5. Determine the target category folder from `rubric:`

Read the `rubric:` value from the markdown frontmatter and map it to the correct root-level folder:

| rubric value                | target folder               |
|-----------------------------|-----------------------------|
| Computer & Technik          | `computer-und-technik`      |
| Drogerie & Kosmetik         | `drogerie-und-kosmetik`     |
| Ernährung & Lebensmittel    | `ernaehrung-und-lebensmittel` |
| Geschenke & Erlebnisse      | `geschenke-und-erlebnisse`  |
| Haus & Garten               | `haus-und-garten`           |
| Mode & Kleidung             | `mode-und-kleidung`         |
| Ökostrom & Ökogas           | `oekostrom-und-oekogas`     |
| Secondhand & Upcycling      | `secondhand-und-upcycling`  |
| Spielzeug & Hobby           | `spielzeug-und-hobby`       |
| Tierfutter & Tierbedarf     | `tierfutter-und-tierbedarf` |

### 6. Copy the markdown file to the category `_posts` folder

Rename the file by prepending today's date in `YYYY-MM-DD` format:

```bash
cp "todo/<folder-name>/<original-filename>.md" "<target-folder>/_posts/YYYY-MM-DD-<original-filename>.md"
```

**Example:**
```bash
cp "todo/eat Performance/eat-performance.md" "ernaehrung-und-lebensmittel/_posts/2026-04-02-eat-performance.md"
```

> Note: root-level folders starting with `_` (e.g. `_site`, `_includes`, `_layouts`, `_data`) are Jekyll build artifacts — never touch them. The `_posts` folders inside category folders (e.g. `ernaehrung-und-lebensmittel/_posts/`) are the correct publishing destinations.

### 7. Jekyll serve

Run a Jekyll serve to build the site and preview it locally:

```bash
bundle exec jekyll serve
```

If the build fails, investigate and fix the issue before finishing.

---

## Complete Example

For `#publish "eat Performance"`:

1. Files found in `todo/eat Performance/`:
   - `eat-performance.md`
   - `eat-performance_logo.png`
   - `eat-performance_screenshot.jpg`

2. Frontmatter updated:
   ```yaml
   image: /assets/images/eat-performance_logo.png
   screenshot: /assets/images/screenshots/eat-performance_screenshot.jpg
   ```

3. Logo copied: `assets/images/eat-performance_logo.png`

4. Screenshot copied: `assets/images/screenshots/eat-performance_screenshot.jpg`

5. `rubric: Ernährung & Lebensmittel` → target folder: `ernaehrung-und-lebensmittel`

6. Markdown copied to: `ernaehrung-und-lebensmittel/_posts/2026-04-02-eat-performance.md`

7. `bundle exec jekyll serve` — builds and serves without errors
