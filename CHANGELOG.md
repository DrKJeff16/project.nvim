# Changelog

## [v6.7.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.7.0-1) (2026-12-19)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.6.2-1...v6.7.0-1)

**Implemented enhancements:**

- fix\(core\): avoid calling `getcwd()` with arguments \(closes \#87\) [\#88](https://github.com/DrKJeff16/project.nvim/pull/88) ([DrKJeff16](https://github.com/DrKJeff16))
- feat: add option to customize how default names are created [\#86](https://github.com/DrKJeff16/project.nvim/pull/86) ([DrKJeff16](https://github.com/DrKJeff16))

**Fixed bugs:**

- \[BUG\] E118 from `getcwd()` in `find_git_root()` when the current directory no longer exists [\#87](https://github.com/DrKJeff16/project.nvim/issues/87)

## [v6.6.2-1](https://github.com/DrKJeff16/project.nvim/tree/v6.6.2-1) (2026-12-04)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.6.1-1...v6.6.2-1)

## [v6.6.1-1](https://github.com/DrKJeff16/project.nvim/tree/v6.6.1-1) (2026-12-02)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.6.0-1...v6.6.1-1)

## [v6.6.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.6.0-1) (2026-11-29)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.5.0-1...v6.6.0-1)

**Fixed bugs:**

- \[BUG\] root\_included\(\) only honours the first configured pattern \(patterns after the first are unreachable\) [\#84](https://github.com/DrKJeff16/project.nvim/issues/84)

## [v6.5.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.5.0-1) (2026-10-30)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.4.1-1...v6.5.0-1)

**Fixed bugs:**

- \[BUG\] Iritating different owners notifications [\#82](https://github.com/DrKJeff16/project.nvim/issues/82)

## [v6.4.1-1](https://github.com/DrKJeff16/project.nvim/tree/v6.4.1-1) (2026-09-29)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.4.0-1...v6.4.1-1)

## [v6.4.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.4.0-1) (2026-09-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.3.1-1...v6.4.0-1)

## [v6.3.1-1](https://github.com/DrKJeff16/project.nvim/tree/v6.3.1-1) (2026-09-19)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.3.0-1...v6.3.1-1)

## [v6.3.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.3.0-1) (2026-09-16)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.2.1-1...v6.3.0-1)

**Implemented enhancements:**

- feat\(spinner\): add support for `xieyonn/spinner.nvim` [\#80](https://github.com/DrKJeff16/project.nvim/pull/80) ([DrKJeff16](https://github.com/DrKJeff16))

## [v6.2.1-1](https://github.com/DrKJeff16/project.nvim/tree/v6.2.1-1) (2026-09-12)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.2.0-1...v6.2.1-1)

## [v6.2.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.2.0-1) (2026-09-09)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.1.0-1...v6.2.0-1)

**Implemented enhancements:**

- feat!: add setup option to calculate the root using `git` [\#79](https://github.com/DrKJeff16/project.nvim/pull/79) ([DrKJeff16](https://github.com/DrKJeff16))

## [v6.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.1.0-1) (2026-08-30)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.0.2-1...v6.1.0-1)

## [v6.0.2-1](https://github.com/DrKJeff16/project.nvim/tree/v6.0.2-1) (2026-08-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.0.1-1...v6.0.2-1)

## [v6.0.1-1](https://github.com/DrKJeff16/project.nvim/tree/v6.0.1-1) (2026-08-10)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v6.0.0-1...v6.0.1-1)

**Implemented enhancements:**

- fix\(core\): remove `write_history()` from `refresh_project_bufs()` [\#78](https://github.com/DrKJeff16/project.nvim/pull/78) ([DrKJeff16](https://github.com/DrKJeff16))

**Fixed bugs:**

- \[BUG\] Infinite recursion crash between `write_history()` and `refresh_project_bufs()` [\#77](https://github.com/DrKJeff16/project.nvim/issues/77)

## [v6.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v6.0.0-1) (2026-07-30)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.3.0-1...v6.0.0-1)

## [v5.3.0-1](https://github.com/DrKJeff16/project.nvim/tree/v5.3.0-1) (2026-07-26)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.2.0-1...v5.3.0-1)

## [v5.2.0-1](https://github.com/DrKJeff16/project.nvim/tree/v5.2.0-1) (2026-07-20)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.1.1-1...v5.2.0-1)

## [v5.1.1-1](https://github.com/DrKJeff16/project.nvim/tree/v5.1.1-1) (2026-07-07)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.1.0-1...v5.1.1-1)

## [v5.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v5.1.0-1) (2026-07-01)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.0.1-1...v5.1.0-1)

## [v5.0.1-1](https://github.com/DrKJeff16/project.nvim/tree/v5.0.1-1) (2026-06-16)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v5.0.0-1...v5.0.1-1)

**Implemented enhancements:**

- Fix error intermitent error message due to missing arguments [\#75](https://github.com/DrKJeff16/project.nvim/pull/75) ([bltavares](https://github.com/bltavares))

## [v5.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v5.0.0-1) (2026-06-04)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v4.2.1-1...v5.0.0-1)

**Implemented enhancements:**

- refactor!: remove legacy history traces [\#73](https://github.com/DrKJeff16/project.nvim/pull/73) ([DrKJeff16](https://github.com/DrKJeff16))

## [v4.2.1-1](https://github.com/DrKJeff16/project.nvim/tree/v4.2.1-1) (2026-06-02)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v4.2.0-1...v4.2.1-1)

**Fixed bugs:**

- \[BUG\] E5560: nvim\_echo must not be called in a fast event context [\#72](https://github.com/DrKJeff16/project.nvim/issues/72)

## [v4.2.0-1](https://github.com/DrKJeff16/project.nvim/tree/v4.2.0-1) (2026-05-27)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v4.1.1-1...v4.2.0-1)

## [v4.1.1-1](https://github.com/DrKJeff16/project.nvim/tree/v4.1.1-1) (2026-05-16)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v4.1.0-1...v4.1.1-1)

## [v4.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v4.1.0-1) (2026-05-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v4.0.0-1...v4.1.0-1)

**Implemented enhancements:**

- refactor\(commands\)!: merge all user commands into `:Project` [\#69](https://github.com/DrKJeff16/project.nvim/pull/69) ([DrKJeff16](https://github.com/DrKJeff16))

## [v4.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v4.0.0-1) (2026-05-13)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.5.1-1...v4.0.0-1)

**Implemented enhancements:**

- dummy project entry in setup patterns options [\#66](https://github.com/DrKJeff16/project.nvim/issues/66)
- fix\(core\)!: only store session projects with opened buffers [\#68](https://github.com/DrKJeff16/project.nvim/pull/68) ([DrKJeff16](https://github.com/DrKJeff16))
- feat!: new `custom_projects` option \(closes \#66\) [\#67](https://github.com/DrKJeff16/project.nvim/pull/67) ([DrKJeff16](https://github.com/DrKJeff16))
- fix\(windows\): fix additional verify\_owner calls not early returning [\#64](https://github.com/DrKJeff16/project.nvim/pull/64) ([tkappedev](https://github.com/tkappedev))

**Fixed bugs:**

- Null ctx variable in commands.lua line 161 [\#65](https://github.com/DrKJeff16/project.nvim/issues/65)
- \[BUG\] Util.dedup causes null entries in historyfile [\#62](https://github.com/DrKJeff16/project.nvim/issues/62)
- \[BUG\]: nil `recent_projects` in `find_entry()` triggers errors [\#60](https://github.com/DrKJeff16/project.nvim/issues/60)
- \[BUG\] Race condition when multiple session open [\#58](https://github.com/DrKJeff16/project.nvim/issues/58)

## [v3.5.1-1](https://github.com/DrKJeff16/project.nvim/tree/v3.5.1-1) (2026-05-13)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.5.0-1...v3.5.1-1)

## [v3.5.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.5.0-1) (2026-05-10)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.4.0-1...v3.5.0-1)

## [v3.4.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.4.0-1) (2026-05-06)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.3.2-1...v3.4.0-1)

## [v3.3.2-1](https://github.com/DrKJeff16/project.nvim/tree/v3.3.2-1) (2026-05-05)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.3.1-1...v3.3.2-1)

## [v3.3.1-1](https://github.com/DrKJeff16/project.nvim/tree/v3.3.1-1) (2026-04-30)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.3.0-1...v3.3.1-1)

## [v3.3.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.3.0-1) (2026-04-28)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.2.2-1...v3.3.0-1)

## [v3.2.2-1](https://github.com/DrKJeff16/project.nvim/tree/v3.2.2-1) (2026-04-24)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.2.1-1...v3.2.2-1)

## [v3.2.1-1](https://github.com/DrKJeff16/project.nvim/tree/v3.2.1-1) (2026-04-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.2.0-1...v3.2.1-1)

## [v3.2.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.2.0-1) (2026-04-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.1.0-1...v3.2.0-1)

**Implemented enhancements:**

- fix: initialize new historyfile with empty array [\#61](https://github.com/DrKJeff16/project.nvim/pull/61) ([tkappedev](https://github.com/tkappedev))

## [v3.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.1.0-1) (2026-04-17)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.0.1-1...v3.1.0-1)

**Implemented enhancements:**

- fix\(history\): attempt to fix race condition bug \(closes \#58\) [\#59](https://github.com/DrKJeff16/project.nvim/pull/59) ([DrKJeff16](https://github.com/DrKJeff16))

## [v3.0.1-1](https://github.com/DrKJeff16/project.nvim/tree/v3.0.1-1) (2026-04-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v3.0.0-1...v3.0.1-1)

## [v3.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v3.0.0-1) (2026-04-14)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v2.0.0-1...v3.0.0-1)

**Implemented enhancements:**

- refactor!: allow projects to be named [\#57](https://github.com/DrKJeff16/project.nvim/pull/57) ([DrKJeff16](https://github.com/DrKJeff16))

## [v2.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v2.0.0-1) (2026-03-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.1.0-1...v2.0.0-1)

**Implemented enhancements:**

- feat\(lualine\): add custom lualine component [\#56](https://github.com/DrKJeff16/project.nvim/pull/56) ([DrKJeff16](https://github.com/DrKJeff16))

**Closed issues:**

- Update the readme to add picker commands   inside `cmd` when lazy loading [\#55](https://github.com/DrKJeff16/project.nvim/issues/55)

## [v1.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v1.1.0-1) (2026-03-06)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.5-1...v1.1.0-1)

**Implemented enhancements:**

- \[FEAT\] Add support for oil.nvim buffers [\#53](https://github.com/DrKJeff16/project.nvim/issues/53)
- feat\(api\): add initial `oil.nvim` support \(closes \#53\) [\#54](https://github.com/DrKJeff16/project.nvim/pull/54) ([DrKJeff16](https://github.com/DrKJeff16))

## [v1.0.5-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.5-1) (2026-03-06)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.4-1...v1.0.5-1)

## [v1.0.4-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.4-1) (2026-02-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.3-1...v1.0.4-1)

## [v1.0.3-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.3-1) (2026-02-14)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.2-1...v1.0.3-1)

## [v1.0.2-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.2-1) (2026-02-11)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.1-1...v1.0.2-1)

**Implemented enhancements:**

- feat\(snacks\): keep default prompt [\#48](https://github.com/DrKJeff16/project.nvim/pull/48) ([8LWXpg](https://github.com/8LWXpg))

**Merged pull requests:**

- docs\(contributor\): contributors readme action update [\#49](https://github.com/DrKJeff16/project.nvim/pull/49) ([github-actions[bot]](https://github.com/apps/github-actions))

## [v1.0.1-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.1-1) (2026-02-11)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v1.0.0-1...v1.0.1-1)

## [v1.0.0-1](https://github.com/DrKJeff16/project.nvim/tree/v1.0.0-1) (2026-02-10)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.7.0-1...v1.0.0-1)

## [v0.7.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.7.0-1) (2026-02-06)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.6.1-1...v0.7.0-1)

## [v0.6.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.6.1-1) (2026-02-03)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.6.0-1...v0.6.1-1)

## [v0.6.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.6.0-1) (2026-02-02)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.7-1...v0.6.0-1)

**Fixed bugs:**

- fix: remove buflisted guard [\#45](https://github.com/DrKJeff16/project.nvim/pull/45) ([perrin4869](https://github.com/perrin4869))

**Merged pull requests:**

- docs\(contributor\): contributors readme action update [\#46](https://github.com/DrKJeff16/project.nvim/pull/46) ([github-actions[bot]](https://github.com/apps/github-actions))

## [v0.5.7-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.7-1) (2026-02-01)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.6-1...v0.5.7-1)

## [v0.5.6-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.6-1) (2026-01-27)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.5-1...v0.5.6-1)

## [v0.5.5-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.5-1) (2026-01-24)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.4-1...v0.5.5-1)

**Implemented enhancements:**

- fix\(history\): account for missing file descriptor \(closes \#43\) [\#44](https://github.com/DrKJeff16/project.nvim/pull/44) ([DrKJeff16](https://github.com/DrKJeff16))

**Fixed bugs:**

- \[BUG\]: New install fails on :ProjectAdd with "File restricted!" unless project\_history.json exists [\#43](https://github.com/DrKJeff16/project.nvim/issues/43)

## [v0.5.4-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.4-1) (2026-01-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.3-1...v0.5.4-1)

## [v0.5.3-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.3-1) (2026-01-20)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.2-1...v0.5.3-1)

## [v0.5.2-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.2-1) (2026-01-19)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.1-1...v0.5.2-1)

**Implemented enhancements:**

- refactor\(history\)!: from now on store history in a JSON file instead [\#42](https://github.com/DrKJeff16/project.nvim/pull/42) ([DrKJeff16](https://github.com/DrKJeff16))

## [v0.5.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.1-1) (2026-01-19)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.5.0-1...v0.5.1-1)

## [v0.5.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.5.0-1) (2026-01-17)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.4.1-1...v0.5.0-1)

**Implemented enhancements:**

- refactor\(config\)!: options for LSP merged in table, new LSP option [\#41](https://github.com/DrKJeff16/project.nvim/pull/41) ([DrKJeff16](https://github.com/DrKJeff16))

**Fixed bugs:**

- \[BUG\]: Setting root via LSP seems not to work [\#40](https://github.com/DrKJeff16/project.nvim/issues/40)

## [v0.4.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.4.1-1) (2026-01-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.4.0-1...v0.4.1-1)

**Merged pull requests:**

- docs\(contributor\): contributors readme action update [\#39](https://github.com/DrKJeff16/project.nvim/pull/39) ([github-actions[bot]](https://github.com/apps/github-actions))

## [v0.4.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.4.0-1) (2026-01-14)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.3.1-1...v0.4.0-1)

## [v0.3.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.3.1-1) (2026-01-11)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.3.0-1...v0.3.1-1)

**Fixed bugs:**

- fix: guard against no roots found [\#37](https://github.com/DrKJeff16/project.nvim/pull/37) ([perrin4869](https://github.com/perrin4869))

**Merged pull requests:**

- docs\(contributor\): contributors readme action update [\#38](https://github.com/DrKJeff16/project.nvim/pull/38) ([github-actions[bot]](https://github.com/apps/github-actions))

## [v0.3.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.3.0-1) (2026-01-05)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.6-1...v0.3.0-1)

**Merged pull requests:**

- docs\(contributor\): contributors readme action update [\#36](https://github.com/DrKJeff16/project.nvim/pull/36) ([github-actions[bot]](https://github.com/apps/github-actions))
- docs\(contributor\): contributors readme action update [\#35](https://github.com/DrKJeff16/project.nvim/pull/35) ([github-actions[bot]](https://github.com/apps/github-actions))

## [v0.2.6-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.6-1) (2025-12-25)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.5-1...v0.2.6-1)

## [v0.2.5-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.5-1) (2025-12-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.4-1...v0.2.5-1)

## [v0.2.4-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.4-1) (2025-12-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.3-1...v0.2.4-1)

## [v0.2.3-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.3-1) (2025-12-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.2-1...v0.2.3-1)

## [v0.2.2-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.2-1) (2025-12-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.1-1...v0.2.2-1)

## [v0.2.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.1-1) (2025-12-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.2.0-1...v0.2.1-1)

## [v0.2.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.2.0-1) (2025-12-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.12-1...v0.2.0-1)

**Implemented enhancements:**

- feat: add :ProjectImportJSON to import custom history files [\#34](https://github.com/DrKJeff16/project.nvim/pull/34) ([DrKJeff16](https://github.com/DrKJeff16))
- feat: add `:ProjectExportJSON` to export project history [\#33](https://github.com/DrKJeff16/project.nvim/pull/33) ([DrKJeff16](https://github.com/DrKJeff16))

## [v0.1.12-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.12-1) (2025-12-04)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.11-1...v0.1.12-1)

## [v0.1.11-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.11-1) (2025-12-02)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.10-1...v0.1.11-1)

**Fixed bugs:**

- Force-pushed your nvim setup into this project? [\#32](https://github.com/DrKJeff16/project.nvim/issues/32)

**Closed issues:**

- \[ANNOUNCEMENT\] 2025-12-01 incident [\#31](https://github.com/DrKJeff16/project.nvim/issues/31)

## [v0.1.10-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.10-1) (2025-11-29)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.9-1...v0.1.10-1)

**Implemented enhancements:**

- fix\(api\): normalize path for windows in Api.on\_buf\_enter [\#30](https://github.com/DrKJeff16/project.nvim/pull/30) ([tkappedev](https://github.com/tkappedev))

## [v0.1.9-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.9-1) (2025-11-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.8-1...v0.1.9-1)

## [v0.1.8-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.8-1) (2025-11-17)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.7-1...v0.1.8-1)

**Fixed bugs:**

- \[BUG\]: Telescope Extension errors on loading. [\#29](https://github.com/DrKJeff16/project.nvim/issues/29)
- \[BUG\]: Directory is either excluded or does not exist [\#28](https://github.com/DrKJeff16/project.nvim/issues/28)

## [v0.1.7-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.7-1) (2025-11-12)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.6-1...v0.1.7-1)

## [v0.1.6-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.6-1) (2025-11-11)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.5-1...v0.1.6-1)

**Fixed bugs:**

- \(FIXED\) \[BUG\] `LspAttach` event is causing issues [\#24](https://github.com/DrKJeff16/project.nvim/issues/24)

## [v0.1.5-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.5-1) (2025-11-01)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.4-1...v0.1.5-1)

## [v0.1.4-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.4-1) (2025-10-25)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.3-1...v0.1.4-1)

## [v0.1.3-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.3-1) (2025-10-24)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.2-1...v0.1.3-1)

## [v0.1.2-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.2-1) (2025-10-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.1-1...v0.1.2-1)

**Fixed bugs:**

- \[BUG\]: Plugin keeps looking for parent directories [\#12](https://github.com/DrKJeff16/project.nvim/issues/12)

## [v0.1.1-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.1-1) (2025-10-20)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.1.0-1...v0.1.1-1)

## [v0.1.0-1](https://github.com/DrKJeff16/project.nvim/tree/v0.1.0-1) (2025-10-15)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.28-2...v0.1.0-1)

**Fixed bugs:**

- Your porject is not listed in luarocks' repository [\#25](https://github.com/DrKJeff16/project.nvim/issues/25)

## [v0.0.28-2](https://github.com/DrKJeff16/project.nvim/tree/v0.0.28-2) (2025-10-13)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.28-1...v0.0.28-2)

## [v0.0.28-1](https://github.com/DrKJeff16/project.nvim/tree/v0.0.28-1) (2025-10-12)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.26...v0.0.28-1)

## [v0.0.26](https://github.com/DrKJeff16/project.nvim/tree/v0.0.26) (2025-10-03)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.25...v0.0.26)

**Fixed bugs:**

- \[BUG\]: Telescope extension bug: `attempt to index field 'log' (a nil value)` [\#22](https://github.com/DrKJeff16/project.nvim/issues/22)

## [v0.0.25](https://github.com/DrKJeff16/project.nvim/tree/v0.0.25) (2025-09-30)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.24...v0.0.25)

## [v0.0.24](https://github.com/DrKJeff16/project.nvim/tree/v0.0.24) (2025-09-28)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.23-1...v0.0.24)

## [v0.0.23-1](https://github.com/DrKJeff16/project.nvim/tree/v0.0.23-1) (2025-09-27)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.23...v0.0.23-1)

## [v0.0.23](https://github.com/DrKJeff16/project.nvim/tree/v0.0.23) (2025-09-26)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.22...v0.0.23)

## [v0.0.22](https://github.com/DrKJeff16/project.nvim/tree/v0.0.22) (2025-09-25)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.21...v0.0.22)

## [v0.0.21](https://github.com/DrKJeff16/project.nvim/tree/v0.0.21) (2025-09-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.20...v0.0.21)

**Implemented enhancements:**

- fix: inconsistent bufnr while detecting project root of the active buffer [\#19](https://github.com/DrKJeff16/project.nvim/pull/19) ([xbot](https://github.com/xbot))

## [v0.0.20](https://github.com/DrKJeff16/project.nvim/tree/v0.0.20) (2025-09-22)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.19-1...v0.0.20)

**Fixed bugs:**

- \[BUG\]: Fzf-lua is loaded at startup [\#18](https://github.com/DrKJeff16/project.nvim/issues/18)

## [v0.0.19-1](https://github.com/DrKJeff16/project.nvim/tree/v0.0.19-1) (2025-09-19)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.19...v0.0.19-1)

## [v0.0.19](https://github.com/DrKJeff16/project.nvim/tree/v0.0.19) (2025-09-18)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.18...v0.0.19)

## [v0.0.18](https://github.com/DrKJeff16/project.nvim/tree/v0.0.18) (2025-09-17)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.17...v0.0.18)

**Implemented enhancements:**

- fix!: dropping most of the async IO \(\#16\) [\#17](https://github.com/DrKJeff16/project.nvim/pull/17) ([DrKJeff16](https://github.com/DrKJeff16))

**Fixed bugs:**

- \[BUG\]: Telescope project picker shows empty list on first call due to async history loading [\#16](https://github.com/DrKJeff16/project.nvim/issues/16)

## [v0.0.17](https://github.com/DrKJeff16/project.nvim/tree/v0.0.17) (2025-09-14)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.16-1...v0.0.17)

**Implemented enhancements:**

- \[FEAT\] Pass target directory as parameter to `before_attach` and `on_attach` hooks [\#14](https://github.com/DrKJeff16/project.nvim/issues/14)
- fix\(config\): use parameters in attach functions \(\#14\) [\#15](https://github.com/DrKJeff16/project.nvim/pull/15) ([DrKJeff16](https://github.com/DrKJeff16))

## [v0.0.16-1](https://github.com/DrKJeff16/project.nvim/tree/v0.0.16-1) (2025-09-12)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.16...v0.0.16-1)

## [v0.0.16](https://github.com/DrKJeff16/project.nvim/tree/v0.0.16) (2025-09-12)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.15...v0.0.16)

## [v0.0.15](https://github.com/DrKJeff16/project.nvim/tree/v0.0.15) (2025-09-08)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.14...v0.0.15)

**Implemented enhancements:**

- \[TODO\] add logging  capabilities to plugin [\#8](https://github.com/DrKJeff16/project.nvim/issues/8)

## [v0.0.14](https://github.com/DrKJeff16/project.nvim/tree/v0.0.14) (2025-09-05)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.13-1...v0.0.14)

## [v0.0.13-1](https://github.com/DrKJeff16/project.nvim/tree/v0.0.13-1) (2025-09-05)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.13...v0.0.13-1)

**Fixed bugs:**

- \[BUG\]: Automatic directory change breaks with special characters in path [\#11](https://github.com/DrKJeff16/project.nvim/issues/11)

## [v0.0.13](https://github.com/DrKJeff16/project.nvim/tree/v0.0.13) (2025-09-02)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.12...v0.0.13)

## [v0.0.12](https://github.com/DrKJeff16/project.nvim/tree/v0.0.12) (2025-08-29)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.11...v0.0.12)

**Fixed bugs:**

- \[BUG\]: Triggers multiple time even changing file withing same project [\#7](https://github.com/DrKJeff16/project.nvim/issues/7)

## [v0.0.11](https://github.com/DrKJeff16/project.nvim/tree/v0.0.11) (2025-08-23)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.10...v0.0.11)

## [v0.0.10](https://github.com/DrKJeff16/project.nvim/tree/v0.0.10) (2025-08-21)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.9...v0.0.10)

## [v0.0.9](https://github.com/DrKJeff16/project.nvim/tree/v0.0.9) (2025-08-20)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.8...v0.0.9)

## [v0.0.8](https://github.com/DrKJeff16/project.nvim/tree/v0.0.8) (2025-08-18)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/v0.0.2...v0.0.8)

## [v0.0.2](https://github.com/DrKJeff16/project.nvim/tree/v0.0.2) (2025-08-09)

[Full Changelog](https://github.com/DrKJeff16/project.nvim/compare/e0bbd8da7fa4026e6e1e39a53918356e89fd50dd...v0.0.2)

**Merged pull requests:**

- chore: `.github/ISSUE_TEMPLATE/` maintenance. [\#2](https://github.com/DrKJeff16/project.nvim/pull/2) ([DrKJeff16](https://github.com/DrKJeff16))



\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
