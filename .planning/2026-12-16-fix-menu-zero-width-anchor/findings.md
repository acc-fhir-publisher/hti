# Findings & Decisions

## Requirements
- Remove the visual spacing introduced by the generated zero-width line anchor in the Support menu.
- Identify the source/template behavior producing `<a name="l...">​</a>` and fix it without manually editing generated output.

## Research Findings
- The running Docker site reproduces the issue at `http://localhost:8080/en/`.
- The source `input/includes/menu.xml` has the Support dropdown opening tag on one line and its first `<a>` on the next line.
- The generated DOM is `<li class="dropdown"><a name="l199">​</a><a data-toggle="dropdown" ...>Support...`; the Publisher inserts a line anchor before the first child anchor.
- Because the generated line anchor is itself the first anchor under a navigation list item, Bootstrap/navigation CSS styles it as a menu anchor and creates the extra vertical spacing.
- The anchor is Publisher-generated line-location markup, not authored in `menu.xml`; generated output should not be edited directly.
- A custom `input/assets/css/project.css` is not used as the active `project.css` by this local template build; the generated stylesheet remains the template stylesheet. The reliable source-level hook is an inline rule in the menu include.

## Technical Decisions
| Decision | Rationale |
|----------|-----------|

## Issues Encountered
| Issue | Resolution |
|-------|------------|

## Resources
-
