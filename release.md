---
runpage:
  required: [version]
  dependencies: [git, gem, curl]
  workdir: self
---

# RSpec Approvals release checklist

Release verification for RSpec Approvals. Run this document with
[runpage](https://github.com/DannyBen/runpage):

```console :noop
runpage release.md version:0.9.4
```

## Baseline

```bash Verify git is on master and clean
test "$(git branch --show-current)" = master && test -z "$(git status --porcelain)"
```

```bash Verify version in version.rb
grep -Fq "VERSION = '{{ version }}'" lib/rspec_approvals/version.rb
```

```bash Verify local gem is installed
gem list --local --exact rspec_approvals --installed --version "{{ version }}" >/dev/null
```

## RubyGems

```bash Verify published gem version
curl -fsS -o /dev/null "https://rubygems.org/gems/rspec_approvals/versions/{{ version }}"
```

## Git release

```bash Verify local Git tag
git rev-parse --quiet --verify "refs/tags/v{{ version }}" >/dev/null
```

```bash Verify changelog
grep -Fq "v{{ version }} - " CHANGELOG.md
```

```bash Verify GitHub tag
curl -fsS -o /dev/null "https://github.com/DannyBen/rspec_approvals/tree/v{{ version }}"
```

```bash Verify GitHub release
location=$(curl -fsSL -o /dev/null -w '%{url_effective}' \
  "https://github.com/DannyBen/rspec_approvals/releases/latest") &&
  test "$location" = "https://github.com/DannyBen/rspec_approvals/releases/tag/v{{ version }}"
```
