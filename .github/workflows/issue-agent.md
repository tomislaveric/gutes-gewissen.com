---
description: >-
  Handles content issues for gutes-gewissen.com. Issues labeled `quali` run the
  quali-check skill, issues labeled `publish` run the publish-content skill.
  The agent opens a PR against develop; the auto-merge job builds and merges
  it (agent-auto-merge.yml), then deploys dev.gutes-gewissen.com.

on:
  issues:
    types: [labeled]
    names: [quali, publish]
  # Only people with write access can trigger the agent (gh-aw default).
  roles: [admin, maintainer, write]

permissions:
  contents: read
  issues: read
  pull-requests: read

engine: copilot

# Work on develop (the PR targets develop), not on the default branch.
checkout:
  ref: develop

timeout-minutes: 30

# Ruby + gems are installed before the agent starts, so it can run
# `bundle exec jekyll build` to verify its changes.
steps:
  - name: Set up Ruby
    uses: ruby/setup-ruby@v1.349.0
    with:
      ruby-version: .ruby-version
      bundler-cache: true

network:
  allowed:
    - defaults
    - ruby
    - github

tools:
  edit:
  github:
    toolsets: [issues]
  bash:
    - "cat"
    - "ls"
    - "find"
    - "grep"
    - "head"
    - "tail"
    - "sed"
    - "date"
    - "cp"
    - "mv"
    - "mkdir"
    - "file"
    - "curl"
    - "bundle exec jekyll build"
    - "bundle exec jekyll build *"
    - "git status"
    - "git diff"
    - "git diff *"

safe-outputs:
  create-pull-request:
    base-branch: develop
    draft: false
    title-prefix: "[agent] "
    labels: [automated]
    if-no-changes: error
  add-comment:
    max: 2

---

# Content agent for gutes-gewissen.com

You maintain the Jekyll site gutes-gewissen.com. Issue #${{ github.event.issue.number }}
was just labeled. Read the issue (title, body and comments) with the GitHub tools.

## Pick the skill by label

The issue's labels decide what you do (this run was triggered by adding
`quali` or `publish`).

- `quali` → read `.claude/skills/quali-check/SKILL.md` and follow it.
  The issue description holds one or more quali checks. Each check is a page
  URL followed by its instruction line(s) (same format as the skill's
  `#quali <URL>` trigger); checks are separated by blank lines, and the text may
  also be free-form, so read it carefully. Apply the skill to **every** page
  listed, each with its own instructions, all in one pull request.
- `publish` → read `.claude/skills/publish-content/SKILL.md` and follow its
  "From a GitHub issue" section. The markdown and the images are in the issue.

If the issue has both labels, or the issue does not contain what the skill
needs (e.g. no URL, no instructions, missing logo or screenshot), do not guess:
add a comment on the issue that says exactly what is missing, and stop.
For several quali checks: if only some are unclear (e.g. a URL that matches no
page), do the clear ones and list the skipped ones with the reason in your
comment and the PR body.

## Rules that override the skills

- Do **not** commit, push, run `git-ftp`, run `ssh-add`, or run `jekyll serve`.
  Just edit the files in the working tree. A pull request against `develop` is
  created for you from your changes.
- Verify your changes with `bundle exec jekyll build`. If it fails, fix it.
- Never touch root-level folders starting with `_` (`_site`, `_layouts`,
  `_includes`, `_data`, ...), `.github/`, `scripts/` or `_config*.yml`.
- Only change the files the skill tells you to change.

## Finish

1. Create the pull request with
   - title: `quali check for <title>` (quali) or `publish <title>` (publish),
     where `<title>` is the page's frontmatter `title`; for several pages,
     join the titles with `, ` (e.g. `quali check for atisan, fafigo`)
   - body: a short list of what you changed per page, and `Closes #${{ github.event.issue.number }}`
2. Comment on the issue: one or two sentences on what you changed and that the
   PR will be merged into `develop` and deployed to https://dev.gutes-gewissen.com
   automatically once the build passes.
