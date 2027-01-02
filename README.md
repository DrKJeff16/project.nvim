# project.nvim

[![Mentioned in Awesome Neovim](https://awesome.re/mentioned-badge.svg)](https://github.com/rockerBOO/awesome-neovim#project)
[![Maintenance](https://img.shields.io/maintenance/yes/2090?style=flat-square)](#)
[![Neovim >=0.11](https://img.shields.io/badge/Neovim-%3E%3D0.11-supported?logo=neovim&logoColor=white&style=flat-square&color=47782F&labelColor=0D5186&logoColor=0D5186)](https://neovim.io)
[![Last GitHub Release](https://img.shields.io/github/v/release/DrKJeff16/project.nvim?sort=date&display_name=release&logo=github)](https://github.com/DrKJeff16/project.nvim/releases/latest)
[![Last LuaRocks Release](https://img.shields.io/luarocks/v/drkjeff16/project.nvim?style=flat-square&logo=lua&logoColor=white&labelColor=000080)](https://luarocks.org/modules/drkjeff16/project.nvim)

> [!IMPORTANT]
> _**This plugin does not use AI for its development.**_

`project.nvim` is a [Neovim](https://neovim.io/) plugin to automatically set your current working directory (`cwd`)
to the current project root. It allows users to navigate through, rename, _"bookmark"_ and/or discard
their projects, all stored in a JSON history file, stored wherever you choose.

This plugin is an improved, actively maintained, [up-to-date fork](https://github.com/ahmedkhalf/project.nvim/pull/158) of [ahmedkhalf/project.nvim](https://github.com/ahmedkhalf/project.nvim).

You can check some sample videos in [`EXAMPLES.md`](https://github.com/DrKJeff16/project.nvim/blob/main/EXAMPLES.md).

https://github.com/user-attachments/assets/0e10c4e8-f930-47a0-9058-956622e8f547

---

## Features

- Integration with [xieyonn/spinner.nvim](https://github.com/xieyonn/spinner.nvim)
- Supports project root detection using `git`
- Automatically sets the current working directory to the project root directory using pattern matching (LSP optionally)
- Projects can be assigned a name ([`:Project history rename [...]`](#project-history-clearrename-pathtoproject-pathtoproject))
- Users can define custom project roots, see [Custom Projects](#custom-projects)
- Users can control whether to run this or not by filetype/buftype
- Functional `checkhealth` hook (`:checkhealth project`)
- Vim help documentation ([`:h project.txt`](https://github.com/DrKJeff16/project.nvim/blob/main/doc/project.txt))
- Logging capabilities
- Natively supports `.nvim.lua` files, and more
- `vim.ui` menu support (`:Project`)

### Integrations

This plugin supports the following plugins:

- [`oil.nvim`](https://github.com/stevearc/oil.nvim)
- `fzf-lua` ([Read More](#project-fzf-lua))
- `lualine.nvim` ([Read More](#lualine))
- `mini.starter` ([Read More](#ministarter))
- `neo-tree` ([Read More](#neo-tree))
- `nvim-tree.lua` ([Read More](#nvim-tree))
- `picker.nvim` ([Read More](#pickernvim))
- `snacks.nvim` ([Read More](#snacksnvim))
- `telescope.nvim` ([Read More](#telescope))

---

## Table of Contents

- [Installation](#installation)
- [Configuration](#configuration)
  - [Custom Projects](#custom-projects)
  - [Pattern Matching](#pattern-matching)
  - [Lualine](#lualine)
  - [Nvim Tree](#nvim-tree)
  - [Neo Tree](#neo-tree)
  - [Telescope](#telescope)
    - [Telescope Mappings](#telescope-mappings)
  - [`mini.starter`](#ministarter)
  - [`picker.nvim`](#pickernvim)
  - [`snacks.nvim`](#snacksnvim)
- [Usage](#usage)
  - [Extra Operations](#extra-operations)
- [API](#api)
- [Utils](#utils)
- [Troubleshooting](#troubleshooting)
  - [History File Not Created](#history-file-not-created)
- [Alternatives](#alternatives)
- [License](#license)

---

## Installation

**Requirements**

- Neovim `>=v0.11`
- [fd](https://github.com/sharkdp/fd) **(REQUIRED FOR SESSION MANAGEMENT)**

**Optional Dependencies**

- [xieyonn/spinner.nvim](https://github.com/xieyonn/spinner.nvim) **(NEEDED FOR SPINNER INTEGRATION)**
- [ibhagwan/fzf-lua](https://github.com/ibhagwan/fzf-lua) **(RECOMMENDED)**
- [wsdjeg/picker.nvim](https://github.com/wsdjeg/picker.nvim) **(RECOMMENDED)**
- [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) **(RECOMMENDED)**
  - [nvim-telescope/telescope-file-browser.nvim](https://github.com/nvim-telescope/telescope-file-browser.nvim) **(OPTIONAL DEPENDENCY)**

Use any plugin manager of your choosing.

> [!IMPORTANT]
> If you want to add instructions for your plugin manager of preference please raise a [blank issue](https://github.com/DrKJeff16/project.nvim/issues/new?template=BLANK_ISSUE).

<details>
<summary><a href="https://github.com/junegunn/vim-plug">vim-plug</a></summary>

```vim
if has('nvim-0.11')
  Plug 'DrKJeff16/project.nvim'

  " OPTIONAL
  Plug 'nvim-telescope/telescope.nvim' | Plug 'nvim-telescope/telescope-file-browser.nvim'
  Plug 'wsdjeg/picker.nvim'
  Plug 'ibhagwan/fzf-lua'
  Plug 'xieyonn/spinner.nvim'

  lua << EOF
  require('project').setup()
  EOF
endif
```

</details>
<details>
<summary><a href="https://github.com/folke/lazy.nvim">lazy.nvim</a></summary>

```lua
{
  'DrKJeff16/project.nvim',
  cond = vim.fn.executable('fd') == 1 or vim.fn.executable('fdfind') == 1,
  dependencies = { -- OPTIONAL. Choose any of the following
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-file-browser.nvim',
    'wsdjeg/picker.nvim',
    'folke/snacks.nvim',
    'ibhagwan/fzf-lua',
    'xieyonn/spinner.nvim',
  },
  opts = {},
}
```

If you wish to lazy-load this plugin:

```lua
{
  'DrKJeff16/project.nvim',
  cmd = 'Project', -- Lazy-load by user command
  cond = vim.fn.executable('fd') == 1 or vim.fn.executable('fdfind') == 1,
  dependencies = { -- OPTIONAL. Choose any of the following
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-file-browser.nvim',
    'wsdjeg/picker.nvim',
    'folke/snacks.nvim',
    'ibhagwan/fzf-lua',
    'xieyonn/spinner.nvim',
  },
  opts = {},
}
```

</details>
<details>
<summary><a href="https://github.com/lewis6991/pckr.nvim">pckr.nvim</a></summary>

```lua
require('pckr').add({
  {
    'DrKJeff16/project.nvim',
    requires = { -- OPTIONAL. Choose any of the following
      'nvim-telescope/telescope.nvim',
      'nvim-telescope/telescope-file-browser.nvim',
      'wsdjeg/picker.nvim',
      'folke/snacks.nvim',
      'ibhagwan/fzf-lua',
      'xieyonn/spinner.nvim',
    },
    config = function()
      require('project').setup()
    end,
  },
})
```

</details>
<details>
<summary><a href="https://github.com/wsdjeg/nvim-plug">nvim-plug</a></summary>

```lua
require('plug').add({
  {
    'DrKJeff16/project.nvim',
    depends = { -- OPTIONAL
      'nvim-telescope/telescope.nvim',
      'nvim-telescope/telescope-file-browser.nvim',
      'wsdjeg/picker.nvim',
      'folke/snacks.nvim',
      'ibhagwan/fzf-lua',
      'xieyonn/spinner.nvim',
    },
    config = function()
      require('project').setup()
    end,
  },
})
```

</details>
<details>
<summary><a href="https://github.com/savq/paq-nvim">paq-nvim</a></summary>

```lua
require('paq')({
  'DrKJeff16/project.nvim',

  -- OPTIONAL. Choose any of the following
  'nvim-telescope/telescope.nvim',
  'nvim-telescope/telescope-file-browser.nvim',
  'wsdjeg/picker.nvim',
  'folke/snacks.nvim',
  'ibhagwan/fzf-lua',
  'xieyonn/spinner.nvim',
})
```

</details>
<details>
<summary><a href = "https://github.com/zuqini/zpack.nvim">zpack.nvim</a></summary>

```lua
return {
  'DrKJeff16/project.nvim',
  version = 'main',
  dependencies = { -- OPTIONAL
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-file-browser.nvim',
    'wsdjeg/picker.nvim',
    'folke/snacks.nvim',
    'ibhagwan/fzf-lua',
    'xieyonn/spinner.nvim',
  },
  opts = {},
  config = function(_, opts)
    require('project').setup(opts)
  end,
}
```

</details>
<details>
<summary><code>vim.pack</code></summary>

```lua
vim.pack.add({
  { src = 'https://github.com/DrKJeff16/project.nvim' },

  -- OPTIONAL
  { src = 'https://github.com/nvim-telescope/telescope.nvim' },
  { src = 'https://github.com/nvim-telescope/telescope-file-browser.nvim' },
  { src = 'https://github.com/wsdjeg/picker.nvim' },
  { src = 'https://github.com/folke/snacks.nvim' },
  { src = 'https://github.com/ibhagwan/fzf-lua' },
  { src = 'https://github.com/xieyonn/spinner.nvim' },
})

require('project').setup()
```

</details>
<details>
<summary>LuaRocks</summary>

The package can be found [in the LuaRocks webpage](https://luarocks.org/modules/drkjeff16/project.nvim).

```bash
luarocks install project.nvim # Global install
luarocks install --local project.nvim # Local install
```

</details>

---

## Configuration

To enable the plugin you must call `setup()`:

```lua
require('project').setup()
```

<details>
<summary><b><ins>Click here to view the setup defaults</ins></b></summary>

You can find these in [`config/defaults.lua`](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/config/defaults.lua). By default, `setup()` loads with the following options:

```lua
{
  -- If `false` then `git` will not be used to retrieve the current project's root.
  -- If `git` is not found, this will be ignored if enabled!
  use_git = true,

  -- Options for integration with `xieyonn/spinner.nvim`.
  -- Needs https://github.com/xieyonn/spinner.nvim or this will be ignored!
  spinner = { enabled = false, kind = 'cursor' },

  -- Runs before right before changing the project directory
  ---@type nil|fun(target_dir: string, method: string, bufnr?: integer)
  before_attach = nil,

  on_attach = nil,
  -- OR
  ---@param dir string
  ---@param method string
  ---@param bufnr? integer
  ---@param map
  ---|fun(mode_or_maps: 'n'|'i'|'v'|'V'|'t'|'o'|'x', lhs: string, rhs: string|function, opts: vim.keymap.set.Opts)
  ---|fun(mode_or_maps: table<'n'|'i'|'v'|'V'|'t'|'o'|'x', { [1]: string, [2]: string|function, [3]: vim.keymap.set.Opts }[]>)
  on_attach = function(dir, method, bufnr, map)
    -- You can map a single key (ALWAYS BUFFER LOCAL AUTOMATICALLY):
    map('n', '<leader>pS', '<CMD>Project session<CR>', { desc = 'Project Session' })

    -- Or multiple keys, in multiple modes (ALWAYS BUFFER LOCAL AUTOMATICALLY):
    map({
      -- Normal mode
      n = {
        ['<leader>pR'] = { '<CMD>Project recents<CR>', { desc = 'Recent Projects' } },
        ['<leader>pS'] = { '<CMD>Project session<CR>', { desc = 'Project Session' } },
      },

      -- Insert mode
      i = {
        ['<A-p>'] = { '<Esc>:Project<CR>', { desc = 'Project UI' } },
      }
    })
  end,

  lsp = {
    -- Whether to enable LSP-based detection
    enabled = true,

    -- LSP clients to ignore
    ignore = {},

    -- If `true`, no pattern matching will be used as a backup.
    -- WARNING: ENABLE AT YOUR OWN DISCRETION!!!!
    no_fallback = false,

    -- Whether to double-check the LSP root with the pattern matching method.
    use_pattern_matching = false,
  },

  -- Read the `Custom Projects` section below
  custom_projects = {},

  -- When an unknown project is added, indicate how should that directory be named.
  --
  -- Possible options are:
  --
  -- - `'parent/dir'`: The default name will be `'parent_dir/project_dir'`
  -- - `'dir'`: The default name will be `'project_dir'`
  -- - A custom function in which the directory name is passed as an argument. Must return a string.
  default_naming = 'parent/dir',

  -- If enabled, projects will ONLY change manually
  manual_mode = false,

  -- Files and directories to look for to detect a root directory.
  -- These patterns will not affect LSP-based detection unless `lsp.use_pattern_matching`
  -- is set to `true`
  --
  -- This list is permanent, and any new entries are appended. You can leave this empty
  patterns = {
    '.git',
    '.github',
    '_darcs',
    '.hg',
    '.bzr',
    '.svn',
    'Pipfile',
    'pyproject.toml',
    '.pre-commit-config.yaml',
    '.pre-commit-config.yml',
    '.csproj',
    '.sln',
    '.nvim.lua',
    '.neoconf.json',
    'neoconf.json',
  },

  different_owners = {
    -- Allow adding projects with a different owner to the project session
    allow = false,

    -- Notify the user when a project with a different owner is found
    notify = true,
  },

  -- Set this to `true` if you prefer having `vim.o.autochdir` set to `true`
  enable_autochdir = false,

  -- Show projects by their name instead of their full path
  show_by_name = false,

  -- Show hidden files (global)
  show_hidden = false,

  -- Add any directory to exclude (absolute path). Keep in mind that this is recursive
  exclude_dirs = {},

  -- If disabled, you'll be notified each time the project root directory is changed
  silent_chdir = true,

  -- Whether the CWD is changed globally (`'global'`), per-tab (`'tab'`) or per-window (`'win'`)
  ---@type 'global'|'tab'|'win'
  scope_chdir = 'global',

  history = {
    -- The directory in which the history will be stored at.
    -- NOTE: A subdirectory will be created called `project_nvim`, where the history file resides
    save_dir = vim.fn.stdpath('data'),

    -- The file name for the JSON project history
    save_file = 'project_history.json',

    -- The maximum number of history entries to write in your history file
    size = 100,
  },

  log = {
    -- Whether to enable logging
    enabled = false,

    -- The maximum file size allowed for the log file before it gets cleaned
    -- This size is in Mebibytes (MiB), A.K.A. 1MiB -> 1024KiB
    max_size = 1.1,

    -- The directory where the log file will be written to
    logpath = vim.fn.stdpath('state'),
  },

  snacks = {
    -- Enable snacks.nvim picker integration
    enabled = false,

    -- Snacks project picker options
    opts = {
      -- path_icons = {},
      -- icon = {},

      -- Show hidden files
      hidden = false,

      layout = 'select',

      -- Sort directories by the newest or oldest
      ---@type 'newest'|'oldest'
      sort = 'newest',

      -- Snacks picker title prompt
      title = 'Select Project',

      -- Show project entries either by their path (`'paths'`) or their custom name (`'names'`)
      ---@type 'paths'|'names'
      show = 'paths',
    },
  },

  fzf_lua = {
    -- Enables fzf-lua picker integration
    enabled = false,

    -- Sort directories by the newest or oldest
    ---@type 'newest'|'oldest'
    sort = 'newest',

    -- Show project entries either by their path (`'paths'`) or their custom name (`'names'`)
    ---@type 'paths'|'names'
    show = 'paths',
  },

  picker = {
    -- Enables picker.nvim picker integration
    enabled = false,

    -- Show hidden files
    hidden = false,

    -- Sort directories by the newest or oldest
    ---@type 'newest'|'oldest'
    sort = 'newest',

    -- Show project entries either by their path (`'paths'`) or their custom name (`'names'`)
    ---@type 'paths'|'names'
    show = 'paths',
  },

  disable_on = {
    -- The filetypes that this plugin should ignore.
    -- This list is permanent, and any new entries are appended. You can leave this empty
    ft = {
      '',
      'NvimTree',
      'TelescopePrompt',
      'TelescopeResults',
      'alpha',
      'checkhealth',
      'lazy',
      'log',
      'ministarter',
      'neo-tree',
      'notify',
      'nvim-pack',
      'packer',
      'qf',
    },

    -- The buftypes that this plugin should ignore.
    -- This list is permanent, and any new entries are appended. You can leave this empty
    bt = { 'help', 'nofile', 'nowrite', 'terminal' },
  },

  telescope = {
    -- Whether to disable the built-in Telescope file-picker
    disable_file_picker = false,

    -- Telescope picker mappings.
    -- The operations can be:
    --   - `rename_project`
    --   - `browse_project_files`
    --   - `delete_project`
    --   - `find_project_files`
    --   - `recent_project_files`
    --   - `search_in_project_files`
    --   - `change_cwd`
    mappings = {
      -- Normal mode
      n = {
        R = 'rename_project',
        b = 'browse_project_files',
        d = 'delete_project',
        f = 'find_project_files',
        r = 'recent_project_files',
        s = 'search_in_project_files',
        w = 'change_cwd',
      },

      -- Insert mode
      i = {
        ['<C-b>'] = 'browse_project_files',
        ['<C-d>'] = 'delete_project',
        ['<C-f>'] = 'find_project_files',
        ['<C-n>'] = 'rename_project',
        ['<C-r>'] = 'recent_project_files',
        ['<C-s>'] = 'search_in_project_files',
        ['<C-w>'] = 'change_cwd',
      },
    },

    -- Whether to use `telescope-file-browser.nvim` instead
    -- (if enabled, will set `disable_file_picker` to `false`)
    prefer_file_browser = false,

    -- Sort directories by the newest or oldest
    ---@type 'oldest'|'newest'
    sort = 'newest',

    -- If `true`, project paths like `'/home/foo/...'` will become `'~/...'`
    tilde = false,
  },
}
```

</details>

### Custom Projects

You can pre-define custom project roots in your setup. This is particularly useful for directories
that don't have `.git` or any other patterns in them.

> [!CAUTION]
> The `path` field has to be an absolute path!

For example:

```lua
local expand = require('project.util').strip_slash -- WRAPPER FOR `vim.fn.fnamemodify()`, EXPANDS PATHS
require('project').setup({
  custom_projects = {
    { path = expand('~/Projects') }, -- The `name` field is optional
    { path = expand('~/Documents'), name = 'Documents' },
  },
})
```

### Pattern Matching

`project.nvim` comes with a `vim-rooter`-inspired pattern matching expression engine
to give you better handling of your projects.

For your convenience here come some use cases:

<ul>
<li>
<details>
<summary>To specify the root is a certain directory, prefix it with <code>=</code>:</summary>

```lua
patterns = { '=src' }
```

</details>
</li>
<li>
<details>
<summary>To specify the root has a certain directory or file (which may be a glob), just
add it to the pattern list:</summary>

```lua
patterns = { '.git', '.github', '*.sln', 'build/env.sh' }
```

</details>
</li>
<li>
<details>
<summary>To specify the root has a certain directory as an ancestor (useful for excluding directories),
prefix it with <code>^</code>:</summary>

```lua
patterns = { '^fixtures' }
```

</details>
</li>
<li>
<details>
<summary>To specify the root has a certain directory as its direct ancestor/parent
(useful when you put working projects in a common directory), prefix it with <code>></code>:</summary>

```lua
patterns = { '>Latex' }
```

</details>
</li>
<li>
<details>
<summary>To exclude a pattern, prefix it with <code>!</code>:</summary>

```lua
patterns = { '!.git/worktrees', '!=extras', '!^fixtures', '!build/env.sh' }
```

</details>
</li>
</ul>

> [!IMPORTANT]
> Make sure to put your pattern exclusions first, and then the patterns you DO want included.
>
> Also if you have `lsp.use_pattern_matching` enabled, it will also work somewhat for your LSP clients.

### Lualine

You can add the `project.nvim` component to your statusline using `lualine.nvim`:

```lua
lualine_b = {
  {
    'project',

    -- Can be:
    -- - `'short'`         - Only shows the basename of the project root directory
    -- - `'full'`          - Shows the full path but without expanding the home directory
    -- - `'full_expanded'` - Shows the full, expanded path
    -- - `'name'`          - (default) Will show the current project's name. ONLY WORKS IF HISTORY
    --                       HAS BEEN MIGRATED, OTHERWISE `'short'` WILL BE USED
    format = 'name',

    -- Text to display when no project root is found (set to `nil` or empty string to disable)
    no_project = 'N/A',

    -- The separator
    separator = ' ',

    -- Optional table of two strings set as enclosing characters.
    -- Set to `nil` to disable it
    --
    -- e.g. `enclose_pair = { '(', ')' }` ==> `(<YOUR_PROJECT>)`
    --      `enclose_pair = { '<', ']' }` ==> `<<YOUR_PROJECT>]`
    --      `enclose_pair = { nil, 'a' }` ==> `<YOUR_PROJECT>a`
    enclose_pair = nil,
  },
}
```

### Nvim Tree

Make sure these flags are enabled to support [`nvim-tree.lua`](https://github.com/nvim-tree/nvim-tree.lua):

```lua
require('nvim-tree').setup({
  sync_root_with_cwd = true,
  respect_buf_cwd = true,
  update_focused_file = {
    enable = true,
    update_root = true,
  },
})
```

### Neo Tree

You can use `:Neotree filesystem ...` when changing a project:

```lua
vim.keymap.set('n', '<YOUR-TOGGLE-MAP>', ':Neotree filesystem toggle reveal_force_cwd<CR>', opts)
vim.keymap.set('n', '<YOUR-SHOW-MAP>', ':Neotree filesystem show reveal_force_cwd<CR>', opts)
vim.keymap.set('n', '<YOUR-FLOAT-MAP>', ':Neotree filesystem float reveal_force_cwd<CR>', opts)
-- ... and so on
```

### Telescope

To enable [`telescope.nvim`](https://github.com/nvim-telescope/telescope.nvim) integration use the following
code in your config:

```lua
require('telescope').setup()
require('telescope').load_extension('projects')
```

After that you can now call it from the command line:

```vim
:Telescope projects
```

You can also configure the picker when calling `require('telescope').setup()`. **CREDITS**: [@ldfwbebp](https://github.com/ahmedkhalf/project.nvim/pull/160)

```lua
require('telescope').setup({
  extensions = {
    projects = {
      prompt_prefix = '󱎸  ',
      layout_strategy = 'horizontal',
      layout_config = {
        anchor = 'N',
        height = 0.25,
        width = 0.6,
        prompt_position = 'bottom',
      },
    },
  },
})
```

#### Telescope Mappings

`project.nvim` comes with the following mappings for Telescope:

| Normal Mode | Insert Mode | Action                     |
|-------------|-------------|----------------------------|
| `b`         | `<C-b>`     | `browse_project_files`     |
| `d`         | `<C-d>`     | `delete_project`           |
| `f`         | `<C-f>`     | `find_project_files`       |
| `n`         | `<C-n>`     | `rename_project`           |
| `r`         | `<C-r>`     | `recent_project_files`     |
| `s`         | `<C-s>`     | `search_in_project_files`  |
| `w`         | `<C-w>`     | `change_cwd`               |

_You can find the Actions in [`telescope/_extensions/projects/actions.lua`](https://github.com/DrKJeff16/project.nvim/blob/main/lua/telescope/_extensions/projects/actions.lua)_.

---

### `mini.starter`

If you use [`nvim-mini/mini.starter`](https://github.com/nvim-mini/mini.starter) you can include the following snippet in your `MiniStarter` setup:

```lua
require('mini.starter').setup({
  evaluate_single = true,
  items = {
    { name = 'Project Menu', action = 'Project', section = 'project.nvim' },
    { name = 'Recent Projects', action = 'Project recents', section = 'project.nvim' },
    { name = 'New Project', action = 'Project add', section = 'project.nvim' },
    { name = 'View Historyfile', action = 'Project history', section = 'project.nvim' },
    -- Other items...
  },
})
```

### `picker.nvim`

This plugin has a custom integration with [@wsdjeg](https://github.com/wsdjeg)'s [`picker.nvim`](https://github.com/wsdjeg/picker.nvim).
If enabled, the `:Project picker` command will be available to you.

To enable it you'll need the plugin installed, then in your setup:

```lua
require('project').setup({
  picker = {
    enabled = true,

    -- 'newest' or 'oldest'
    sort = 'newest',

    -- Show hidden files
    hidden = false,
  },
})
```

Mappings:

| Normal Mode | Description                                           |
| ----------- | ----------------------------------------------------- |
| `<C-d>`     | Delete selected project(s) (`<Tab>` to mark multiple) |
| `<C-r>`     | Rename the selected project                           |
| `<C-w>`     | Changes the cwd to the selected project               |

You can find the integration in:

- [_`picker/sources/project.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/picker/sources/project.lua).
- [_`extensions/picker.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/extensions/picker.lua)

### `snacks.nvim`

This plugin has a custom integration with [`snacks.nvim`](https://github.com/folke/snacks.nvim).
If enabled, the `:Project snacks` command will be available to you.

```lua
require('project.extensions.snacks').pick()
```

To enable and configure it you'll need the plugin installed, then in your setup:

```lua
require('project').setup({
  snacks = {
    -- Will enable the `:Project snacks` command
    enabled = true,
    opts = {
      sort = 'newest',
      hidden = false,
      title = 'Select Project',
      layout = 'select',
      -- icon = {},
      -- path_icons = {},
    },
  },
})
```

Mappings:

| Normal Mode | Description                                           |
| ----------- | ----------------------------------------------------- |
| `<C-d>`     | Delete selected project(s) (`<Tab>` to mark multiple) |
| `<C-r>`     | Rename the selected project                           |
| `<C-w>`     | Changes the cwd to the selected project               |

You can find the integration in [_`extensions/snacks.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/extensions/snacks.lua).

---

## Usage

You may use the `:Project` user command in your cmdline to manage your experience.

Without any arguments being passed, a UI selection window with all the important operations will be opened.

See [_`commands.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/commands.lua) for more info.

### Extra Operations

You also have the following subcommands:

#### `:Project[!] add [/path/to/project [/path/to/project [...]]]`

If no other args are passed, you'll be prompted to input any directory to be saved
to your project history (adding a `!` will set the prompt to your cwd).

If one or more args are passed, you will not be prompted (the arguments must be valid paths).

#### `:Project[!] config`:

Will toggle a floating window with your current config.
To exit the window you can either press `q` in normal mode or by runnning `:Project config` again.

You can also print the output instead by running `:Project! config`.

#### `:Project[!] delete [/path/to/project [...]]`

If no arguments are given, a popup with a list of your current projects will be opened.

If one or more arguments are passed, it will expect directories separated by a space.
The arguments have to be directories that are returned by `Core.get_recent_projects()`
and can be relative, absolute or un-expanded (`~/path/to/project`).

The command will attemptto parse the args and, unless a `!` is passed (`:Project! delete`).
In that case, invalid args will be ignored.

If there's a successful deletion, you'll recieve a notification denoting success.

#### `:Project[!] export [/path/to/file[.json] [<INT>]\]`

> [!WARNING]
> **_Use this subcommand with caution, as you may overwrite your files if doing something reckless!_**

Allows you to save your project history in a portable JSON format, and with a custom indent level if desired.
If the target file already exists and is not empty then a confirmation prompt will appear.

Example usage:

```vim
:Project export " Will open a prompt
:Project export a " The output file will be `a.json`
:Project! export b 12 " The output file will be `b`, with a tab size of 12
```

#### `:Project fzf-lua`

> [!IMPORTANT]
> **This command works ONLY if you have `fzf-lua` installed and loaded
> and `fzf_lua.enabled` set to `true`.**

If the `fzf-lua` integration is enabled in your setup, it will open a `fzf-lua` picker for `project.nvim`.

Mappings:

| Mapping | Description                                           |
| ------- | ----------------------------------------------------- |
| `<C-d>` | Delete selected project(s) (`<Tab>` to mark multiple) |
| `<C-r>` | Rename the selected project                           |

See [_`extensions/fzf-lua.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/extensions/fzf-lua.lua)
for more info.

#### `:Project health`

Simply runs `:checkhealth project`.

#### `:Project[!] history [clear|rename [/path/to/project [/path/to/project] [...]\]\]`

If the command is called without any extra arguments it'll toggle the `project.nvim` history file
in a new tab, which can be exited by pressing `q` in Normal Mode.

If you wish to rename a project you can call `:Project history rename`, with or without
any arguments passed to it.
If no arguments are passed, a custom UI list will open, showing you your projects to be renamed.
If one or more arguments are passed, these must be the paths to your projects (absolute or relative).

> [!CAUTION]
> If called with the `clear` argument (`:Project[!] history clear`) your project history will be cleared.
> If you want to avoid a "Yes/No" prompt you can call the command with a bang (`!`) to force it.

Usage:

```vim
:Project history
:Project[!] history clear
:Project history rename [/path/to/project [...]] " (NEEDS MIGRATION) Will rename the specified projects
```

#### `:Project[!] import [/path/to/file[.json]\]`

Allows you to retrieve any previously exported project history (through `:Project export`).

Example usage:

```vim
:Project import " Will open a prompt

:Project export a " Will be treated as `a.json`
:Project import a " Will be treated as `a.json`

:Project! export b " Will be treated as `b`
:Project! import b " Will be treated as `b`
```

#### `:Project log [clear|close|open|toggle]`

> [!IMPORTANT]
> This command will not be available unless you set `log.enabled = true` in your setup.

Handles the `project.nvim` log file. The valid arguments are:

```vim
:Project log           " Toggles the window
:Project log clear     " Clears the current log file. Will close any opened log window
:Project log close     " Closes the Log Window
:Project log open      " Opens the Log Window
:Project log toggle    " Toggles the Log Window
```

#### `:Project[!] picker`

> [!IMPORTANT]
> **This command works ONLY if you have `picker.nvim` installed and `picker.enabled` set to `true`.**

Runs `project.nvim` through `picker.nvim`.

If a bang is passed (`:Project! picker`) and you don't already have `picker.hidden` set to `true`,
then a selected project will show hidden files.

#### `:Project recents`

Will open a UI window showing you the list of your recently used projects.

#### `:Project[!] root`

> [!NOTE]
> Useful if you have set `manual_mode` to `true` in your setup.

A manual hook to set the working directory to the current file's root, using the available
detection methods set by the user.

If a bang is passed (`:Project! root`) and your cwd is already in the project history, then
the command will not fail and will execute as if your cwd is not in the history already.

If successful, the command will execute the following code:

```vim
:lua require('project.core').on_buf_enter()
```

#### `:Project[!] session`

> [!IMPORTANT]
> **This command requires `fd` to be installed for it to work!**

Will open a custom picker with a selection of your current session projects (stored in `History.session_projects`).

If you select a session project, your `cwd` will be changed to what you selected.

If a bang is passed (`:Project! session`), then the UI will close if it's open. Otherwise,
another custom UI picker will appear for you to select the files/dirs.

Selecting a directory will open another UI picker with the project's contents, and so on.

### `:Project snacks`

> [!IMPORTANT]
> **This command works ONLY if you have `snacks.nvim` installed and `snacks.enabled` set to `true`.**

A dynamically enabled user command that runs `project.nvim` through `snacks.nvim`.

This is an alias for:

```lua
require('project.extensions.snacks').pick()
```

#### `:Project telescope`

> [!IMPORTANT]
> **This command works ONLY if you have `telescope.nvim` installed and loaded**

A dynamically enabled user command that runs the Telescope `projects` picker.
This is a shortcut for `:Telescope projects`.

---

## API

The API can be found in [_`core.lua`_](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/core.lua).

<ul>
<li>
<details>
<summary><code>get_project_root()</code></summary>

`get_project_root()` is an API utility for finding out about the current project's root, if any:

```lua
---@type string|nil, string|nil
local root, lsp_or_method = require('project').get_project_root()
```

</details>
</li>
<li>
<details>
<summary><code>get_recent_projects()</code></summary>

You can get a list of recent projects by running the code below:

```lua
local recent_projects = require('project').get_recent_projects() ---@type string[]
vim.notify(vim.inspect(recent_projects))
```

Where `get_recent_projects()` returns either an empty table `{}`
or a string array `{ '/path/to/project1', ... }`.

</details>
</li>
<li>
<details>
<summary><code>get_config()</code></summary>

**If** `setup()` **has been called**, it returns a table containing the currently set options.
Otherwise it will return `nil`.

```lua
local config = require('project').get_config()

-- Using `vim.notify()`
vim.notify(vim.inspect(config))

-- Using `vim.print()`
vim.print(config)
```

</details>
</li>
<li>
<details>
<summary><code>get_history_paths()</code></summary>

If no valid args are passed to this function, it will return the following dictionary:

```lua
local get_history_paths = require('project').get_history_paths

-- A dictionary table containing all return values below
vim.print(get_history_paths())
--- { datapath = <datapath>, projectpath = <projectpath>, historyfile = <historyfile> }
```

Otherwise, if either `'datapath'`, `'projectpath'` or `'historyfile'` are passed,
it will return the string value of said arg:

```lua
-- The directory where `project` sets its `datapath`
vim.print(get_history_paths('datapath'))

-- The directory where `project` saves the project history
vim.print(get_history_paths('projectpath'))

-- The path to where `project` saves its recent projects history
vim.print(get_history_paths('historyfile'))
```

</details>
</li>
</ul>

---

## Utils

A set of utilities that get repeated across the board.
You can import them as shown below:

```lua
local ProjUtil = require('project.util')
```

_These utilities are in part inspired by my own utilities found in my Neovim config,
[**`Jnvim`**](https://github.com/DrKJeff16/nvim)_.

See [`util.lua`](https://github.com/DrKJeff16/project.nvim/blob/main/lua/project/util.lua) for further reference.

---

## Troubleshooting

### History File Not Created

If you're in a UNIX environment, make sure you have _**read, write and access permissions**_
(`rwx`) for the `projectpath` directory.

> [!IMPORTANT]
> The **default** value is `vim.fn.stdpath('data')/project_nvim.json`.
> See `:h stdpath()` for more info.

You can get the value of `projectpath` by running the following in the cmdline:

```vim
:lua vim.print(require('project').get_history_paths('projectpath'))
```

If you lack the required permissions for that directory, you can either:

- Delete that directory **(RECOMMENDED)**
- Run `chmod 755 <project/path>` (`755` ==> `rwxr-xr-x` for UNIX users)

---

## Alternatives

Show these much love!

- [`nvim-telescope/telescope-project.nvim`](https://github.com/nvim-telescope/telescope-project.nvim)
- [`folke/snacks.nvim`](https://github.com/folke/snacks.nvim/blob/main/docs/picker.md#projects)
- [`coffebar/neovim-project`](https://github.com/coffebar/neovim-project)
- [`LintaoAmons/cd-project.nvim`](https://github.com/LintaoAmons/cd-project.nvim)
- [`wsdjeg/rooter.nvim`](https://github.com/wsdjeg/rooter.nvim)

---

## License

[GNU GPLv2](https://github.com/DrKJeff16/project.nvim/blob/main/LICENSE)

<!-- vim: set ts=2 sts=2 sw=2 et ai si sta: -->
