# Portfolio Page Title Fix

## Problem
The portfolio page (`/portfolio/`) shows the note "NOTE This is my CV. You may want to view my resume instead." before the page title. This happens because:
1. The portfolio page uses `layouts/_default/list.html` (it's a section page at `content/portfolio/_index.md`)
2. The `list.html` template doesn't render `.Title` as an `<h1>` - the `{{ with .Title }}{{ end }}` block does nothing
3. The content starts with the note shortcode, so it renders first

## Solution
Modify `layouts/_default/list.html` to render the page title as an `<h1>` before the content, similar to how `single.html` does it.

## Changes
1. Edit `layouts/_default/list.html`:
   - Render `.Title` as `<h1>` before `.Content`
   - Keep existing behavior for section pages that have child pages (the list of posts)

## Files to Modify
- `layouts/_default/list.html`

## Testing
- Build the site with `hugo`
- Visit `/portfolio/` and verify the title appears before the note