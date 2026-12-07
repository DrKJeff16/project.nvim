---For newcommers, in the original `project.nvim` this file was `project.lua`.
---I decided to make this an API file instead to avoid any confusions with naming,
---e.g. `require('project_nvim.project')`.

---@module 'project._meta'

local Util = require('project.util')

local per_project_bufs = {} ---@type table<string, table<string, integer[]>>
local current_method = nil ---@type string|nil|?
local current_project = nil ---@type string|nil|?
local last_project = nil ---@type string|nil|?

---@generic T: table, F
---@param t T
---@param k any
---@param fallback F
---@return F fallback
local function get(t, k, fallback)
  return Util.get(t, k, function()
    return Util.rawset(t, k, fallback)
  end, true)
end

---The `project.nvim` API module.
--- ---
---@class Project.Core
---@field get_current_method fun(): current_method: string|nil|?
---@field get_current_project fun(): current_project: string|nil|?
---@field get_last_project fun(): last_project: string|nil|?
---@field get_per_project_bufs fun(): per_project_bufs: table<string, table<string, integer[]>>
local M = {}

setmetatable(M, {
  __index = function(self, k)
    local raw = Util.get(self, k)
    if raw ~= nil then
      return raw
    end

    if type(k) ~= 'string' then
      return
    end

    ---@cast k string
    if k == 'get_current_project' then
      return get(self, k, function()
        return current_project
      end)
    end
    if k == 'get_current_method' then
      return get(self, k, function()
        return current_method
      end)
    end
    if k == 'get_last_project' then
      return get(self, k, function()
        return last_project
      end)
    end
    if k == 'get_per_project_bufs' then
      return get(self, k, function()
        return per_project_bufs
      end)
    end
  end,
})

---@param bufnr integer
---@return string|nil|? dir
---@return string|nil|? name
---@overload fun(): dir: string|nil|?, name: string|nil|?
---@nodiscard
function M.find_git_root(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })

  if Util.executable('git') then
    local obj = vim
      .system({ 'git', 'rev-parse', '--show-toplevel' }, {
        cwd = vim.uv.cwd() or vim.fn.getcwd(
          nil,
          nil,
          (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()
        ),
        text = true,
      })
      :wait()
    local root = (obj.code == 0 and obj.stdout)
        and Util.strip_slash(vim.split(obj.stdout, '\n', { trimempty = true })[1])
      or nil

    if root and root ~= '' and Util.path.exists(root) then
      return Util.strip_slash(root), 'git'
    end
  end
end

---@class ProjectRootSwitch
local SWITCH = {}

---@param bufnr integer
---@return boolean success
---@return string|nil|? root
---@return string|nil|? method
---@overload fun(): success: boolean, root: string|nil|?, method: string|nil|?
---@nodiscard
function SWITCH.git(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })

  local root, method =
    M.find_git_root((bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf())

  if root and method then
    return true, root, method
  end
  return false
end

---@param bufnr integer
---@return boolean success
---@return string|nil|? root
---@return string|nil|? method
---@overload fun(): success: boolean, root: string|nil|?, method: string|nil|?
---@nodiscard
function SWITCH.lsp(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })

  local root, lsp_name =
    M.find_lsp_root((bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf())

  if root and lsp_name then
    vim.g.project_switch_root = root
    return true, root, ('"%s" lsp'):format(lsp_name)
  end
  return false
end

---@param bufnr integer
---@return boolean success
---@return string|nil|? root
---@return string|nil|? method
---@overload fun(): success: boolean, root: string|nil|?, method: string|nil|?
---@nodiscard
function SWITCH.pattern(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })

  local root, method =
    M.find_pattern_root((bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf())

  if root and method then
    vim.g.project_switch_root = root
    return true, root, method
  end
  return false
end

---@param bufnr integer
---@param directory string
---@return string|nil|? dir
---@overload fun(): dir: string|nil|?
---@overload fun(bufnr: integer): dir: string|nil|?
---@overload fun(bufnr: nil, directory: string): dir: string|nil|?
---@nodiscard
function M.check_oil(bufnr, directory)
  Util.validate({
    bufnr = { bufnr, { 'number', 'nil' }, true },
    directory = { directory, { 'string', 'nil' }, true },
  })

  local ok, oil = pcall(require, 'oil')
  if not (ok and oil) then
    return bufnr and vim.api.nvim_buf_get_name(bufnr) or (directory or nil)
  end

  local dir = nil ---@type string|nil|?
  if bufnr then
    bufnr = Util.is_int(bufnr, bufnr >= 0) and bufnr or vim.api.nvim_get_current_buf()
    ---SOURCE: https://github.com/cosmicbuffalo/root_swapper.nvim/blob/main/lua/root_swapper.lua
    dir = (ok and oil and oil.get_current_dir) and oil.get_current_dir(bufnr)
      or vim.api.nvim_buf_get_name(bufnr):gsub('^oil://', '')
  elseif directory then
    dir = directory:gsub('^oil://', '')
  end

  if dir then
    return Util.strip_slash(dir)
  end
end

---@overload fun(): last: string|nil|?
---@overload fun(full_entry: false): last: string|nil|?
---@overload fun(full_entry: true): last: ProjectHistoryEntry|nil|?
---@nodiscard
function M.get_last(full_entry)
  Util.validate({ full_entry = { full_entry, { 'boolean', 'nil' }, true } })
  if full_entry == nil then
    full_entry = false
  end

  if current_project then
    local session = Util.history.get_session_projects()
    local recent = Util.reverse(Util.history.get_recent_projects())
    local tbl = #session >= 2 and session or (#recent >= 2 and recent or nil) ---@type ProjectHistoryEntry[]|nil|?
    if tbl then
      local idx = nil ---@type integer|nil|?
      for i = 1, #tbl do
        if current_project ~= tbl[i].path then
          idx = i
          break
        end
      end
      if idx then
        last_project = tbl[idx].path
        return full_entry and tbl[idx] or tbl[idx].path
      end
    end
  end
end

---@overload fun(): history_paths: ProjectHistoryPath
---@overload fun(path: ProjectPaths): history_paths: string
---@overload fun(path: nil, tilde: boolean): history_paths: ProjectHistoryPath
---@overload fun(path: ProjectPaths, tilde: boolean): history_paths: string
---@nodiscard
function M.get_history_paths(path, tilde)
  Util.validate({
    path = { path, { 'string', 'nil' }, true },
    tilde = { tilde, { 'boolean', 'nil' }, true },
  })
  if tilde == nil then
    tilde = false
  end

  local res = { ---@type ProjectHistoryPath
    datapath = Util.path.datapath,
    projectpath = Util.path.projectpath,
    historyfile = Util.path.historyfile,
  }
  if tilde then
    res = vim.tbl_map(function(item)
      return Util.strip_slash(item, ':~')
    end, vim.deepcopy(res)) --[[@as ProjectHistoryPath]]
  end
  return (path and vim.list_contains(vim.tbl_keys(res), path)) and Util.path[path] or res
end

---Get the LSP client for current buffer.
---
---If successful, returns a tuple of two `string` results.
---Otherwise, nothing is returned.
--- ---
---@param bufnr integer
---@return string|nil|? dir
---@return string|nil|? name
---@overload fun(): dir: string|nil|?, name: string|nil|?
---@nodiscard
function M.find_lsp_root(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()

  local lsp_config = require('project.config').get().lsp
  local ft = Util.optget('filetype', 'buf', bufnr)
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
    local valid = (
      type(client.config.filetypes) == 'table'
      and vim.list_contains(client.config.filetypes, ft)
      and not vim.list_contains(lsp_config.ignore, client.name)
      and client.config.root_dir
    )
    if valid and lsp_config.use_pattern_matching and not Util.path.root_included(client.config.root_dir) then
      return
    end
    if valid and (not lsp_config.use_pattern_matching or Util.path.root_included(client.config.root_dir)) then
      return client.config.root_dir, client.name
    end
  end
end

---@param bufnr_or_dir integer|string
---@return string|nil|? dir_res
---@return string|nil|? method
---@overload fun(): dir_res: string|nil|?, method: string|nil|?
---@nodiscard
function M.find_pattern_root(bufnr_or_dir)
  Util.validate({ bufnr_or_dir = { bufnr_or_dir, { 'number', 'string', 'nil' }, true } })

  local dir = '' ---@type string
  if not bufnr_or_dir or type(bufnr_or_dir) == 'number' then
    bufnr_or_dir = (bufnr_or_dir and Util.is_int(bufnr_or_dir, bufnr_or_dir >= 0)) and bufnr_or_dir
      or vim.api.nvim_get_current_buf() --[[@as integer]]

    dir = M.check_oil(bufnr_or_dir) or vim.api.nvim_buf_get_name(bufnr_or_dir)
  elseif bufnr_or_dir and type(bufnr_or_dir) == 'string' then
    dir = M.check_oil(nil, bufnr_or_dir) or bufnr_or_dir
  end
  dir = vim.fn.isdirectory(dir) ~= 1 and Util.strip_slash(dir, ':h') or dir
  return Util.path.root_included(Util.is_windows() and (dir:gsub('\\', '/')) or dir)
end

---@param bufnr integer
---@return boolean valid
---@overload fun(): valid: boolean
---@nodiscard
function M.valid_bt(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()

  return Util.buffer_valid(bufnr)
    and not vim.list_contains(require('project.config').get().disable_on.bt, Util.optget('buftype', 'buf', bufnr))
end

function M.refresh_project_bufs()
  for dir, bufs in pairs(per_project_bufs) do
    local bufnrs = {} ---@type table<string, integer[]>
    for name, buf in pairs(bufs) do
      bufnrs[name] = bufnrs[name] or {}
      for _, v in ipairs(buf) do
        if vim.api.nvim_buf_is_valid(v) and vim.api.nvim_buf_is_loaded(v) then
          table.insert(bufnrs[name], v)
        end
      end
      bufnrs[name] = #bufnrs[name] > 0 and bufnrs[name] or nil
    end
    per_project_bufs[dir] = vim.tbl_isempty(bufnrs) and nil or vim.deepcopy(bufnrs)
  end

  local sessions = {} ---@type ProjectHistoryEntry[]
  for _, session in ipairs(Util.history.get_session_projects()) do
    if per_project_bufs[session.path] and #per_project_bufs[session.path] > 0 then
      table.insert(sessions, session)
    end
  end

  Util.history.set_session_projects(sessions)
end

---@param opts { dir: string, method: string, bufnr?: integer, dry_run?: boolean }
---@return boolean success
function M.set_pwd(opts)
  Util.validate({ opts = { opts, { 'table' } } })
  opts = opts or {}

  Util.validate({
    ['opts.dir'] = { opts.dir, { 'string', 'nil' }, true },
    ['opts.method'] = { opts.method, { 'string', 'nil' }, true },
    ['opts.bufnr'] = { opts.bufnr, { 'number', 'nil' }, true },
    ['opts.dry_run'] = { opts.dry_run, { 'boolean', 'nil' }, true },
  })

  local dir, method, bufnr, dry_run = opts.dir, opts.method, opts.bufnr, opts.dry_run
  if dry_run == nil then
    dry_run = false
  end

  if not (dir and method) then
    return false
  end

  dir = Util.strip_slash(dir)
  if not Util.path.exists(dir) or Util.path.is_excluded(dir) then
    return false
  end

  local config = require('project.config').get()
  local spinner = nil ---@type Project.Util.SpinnerObj|nil|?
  if config.spinner and vim.g.project_spinner_loaded == 1 then
    spinner = Util.spinner.new()
  end
  if spinner then
    spinner:start()
  end

  if not Util.path.verify_owner(dir) then
    Util.log.warn('(project.core.set_pwd): Project is owned by a different user')
    if config.different_owners.notify then
      Util.log.notify_error('(project.core.set_pwd): Project is owned by a different user')
    end
    if spinner then
      spinner:stop()
    end
    return config.different_owners.allow
  end

  local custom_name = nil ---@type string|nil|?
  for _, v in ipairs(config.custom_projects) do
    if Util.strip_slash(v.path) == dir and v.name then
      custom_name = v.name
    end
  end

  local session_projects = Util.history.get_session_projects()
  local unexpand_dir = Util.strip_slash(dir, ':~')
  if not dry_run then
    if
      not vim.tbl_contains(session_projects, function(val)
        return val.path == dir
      end, { predicate = true })
    then
      custom_name = custom_name or Util.history.find_entry('recent', dir, 'name')
      vim.print(custom_name)
      if not custom_name then
        local parent, basename = Util.strip_slash(dir, ':h:t'), Util.strip_slash(dir, ':t')
        custom_name = type(config.default_naming) == 'string'
            and (config.default_naming == 'parent/dir' and Util.path.join(parent, basename) or basename)
          or assert(config.default_naming(dir), '`default_naming(dir)` does not return a value')
      end
      vim.print(custom_name)
      table.insert(session_projects, 1, { name = custom_name, path = dir })
      Util.log.debug(('(project.core.set_pwd): Added project `%s` to the top of session list'):format(unexpand_dir))
    elseif #session_projects >= 1 then
      local idx = Util.history.find_entry('session', dir, 'index')
      if idx then
        local proj = vim.deepcopy(session_projects[idx])
        table.remove(session_projects, idx)
        table.insert(session_projects, 1, proj)
        Util.log.debug(
          ('(project.core.set_pwd): Moved project `%s` from `%d` to the top of session list'):format(
            Util.strip_slash(unexpand_dir, ':~'),
            idx
          )
        )
      end
    end
    Util.history.set_session_projects(session_projects)
  end

  if not dry_run and bufnr and vim.api.nvim_buf_is_valid(bufnr) and vim.api.nvim_buf_is_loaded(bufnr) then
    local buf_name = Util.strip_slash(vim.api.nvim_buf_get_name(bufnr))
    if not per_project_bufs[dir] then
      per_project_bufs[dir] = { [buf_name] = { bufnr } }
    elseif not per_project_bufs[dir][buf_name] then
      per_project_bufs[dir][buf_name] = { bufnr }
    elseif not vim.list_contains(per_project_bufs[dir][buf_name], bufnr) then
      table.insert(per_project_bufs[dir][buf_name], bufnr)
    end
    M.refresh_project_bufs()
  end

  local group = vim.api.nvim_create_augroup('project.nvim-attach', { clear = false })
  if
    not dry_run
    and #vim.api.nvim_get_autocmds({ event = 'User', group = group, pattern = { 'ProjectAttachPre' } }) > 0
  then
    vim.api.nvim_exec_autocmds('User', {
      data = { dir = dir, method = method, bufnr = bufnr },
      group = group,
      pattern = 'ProjectAttachPre',
    })
  end

  local old_cwd = Util.strip_slash(vim.uv.cwd() or vim.fn.getcwd())
  if dir == Util.strip_slash(old_cwd) then
    if not dry_run then
      current_project, current_method = dir, method
    end
    if vim.g.project_cwd_log ~= 1 then
      Util.log.info('(project.core.set_pwd): Current directory is selected project.')
      vim.g.project_cwd_log = 1
    end

    if spinner then
      spinner:stop()
    end
    return true
  end

  local scope_chdir, msg = config.scope_chdir, '(project.core.set_pwd):'
  if not vim.list_contains({ 'global', 'tab', 'win' }, scope_chdir) then
    if spinner then
      spinner:stop()
    end

    Util.log.notify_error(('%s INVALID value for `scope_chdir`: `%s`'):format(msg, vim.inspect(scope_chdir)))
    return false
  end

  vim.g.project_cwd_log = 0
  local chdir = scope_chdir == 'global' and vim.api.nvim_set_current_dir
    or (scope_chdir == 'tab' and vim.cmd.tchdir or (scope_chdir == 'win' and vim.cmd.lchdir))
  local ok = pcall(chdir, dir)
  if dry_run then
    pcall(chdir, old_cwd)
  end

  msg = ('%s chdir: `%s`, method: `%s`, status: `%s`'):format(msg, dir, method, (ok and 'SUCCESS' or 'FAILED'))

  if ok then
    if not dry_run then
      current_project, current_method = dir, method
    end

    Util.log.info(msg)

    if
      not dry_run
      and #vim.api.nvim_get_autocmds({ event = 'User', group = group, pattern = { 'ProjectAttachPost' } }) > 0
    then
      vim.api.nvim_exec_autocmds('User', {
        data = { dir = dir, method = method, bufnr = bufnr },
        group = group,
        pattern = 'ProjectAttachPost',
      })
    end

    Util.log.debug(
      ('(project.core.set_pwd): Changed directory to `%s` using method `%s`'):format(
        Util.strip_slash(dir, ':~'),
        method
      )
    )

    if not dry_run then
      Util.history.write_history()
    end
  else
    Util.log.error(msg)
  end

  if not config.silent_chdir then
    (ok and Util.log.notify_info or Util.log.notify_error)(msg)
  end
  if spinner then
    spinner:stop()
  end
  return ok
end

---Returns the project root, as well as the method used.
---
---If no project root is found, nothing will be returned.
--- ---
---@param bufnr integer
---@return string|nil|? root
---@return string|nil|? method
---@overload fun(): root: string|nil|?, method: string|nil|?
---@nodiscard
function M.get_project_root(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()
  local Config = require('project.config')
  local detection_methods = Config.get_detection_methods()
  if not Util.buffer_valid(bufnr) or #detection_methods == 0 then
    return
  end

  local config = Config.get()
  local root, method, roots = nil, nil, {} ---@type string|nil|?, string|nil|?, { root: string, method_msg: string, method: string }[]
  local success = false
  for _, m in ipairs(detection_methods) do
    if vim.list_contains(vim.tbl_keys(SWITCH), m) then
      success, root, method = SWITCH[m](bufnr) ---@type boolean, string|nil|?, string|nil|?
      if success and root and method then
        table.insert(roots, { root = root, method_msg = method, method = m })
      end
    end
  end

  if #roots == 0 then
    return
  end

  if (#roots == 1 or config.lsp.no_fallback) or (#roots > 1 and roots[1].root == roots[2].root) then
    return roots[1].root, roots[1].method_msg
  end
  for _, tbl in ipairs(roots) do
    if tbl.method == 'pattern' then
      return tbl.root, tbl.method_msg
    end
  end
end

---CREDITS: https://github.com/ahmedkhalf/project.nvim/pull/149
--- ---
---@param bufnr integer
---@return string|nil|? curr
---@return string|nil|? method
---@return string|nil|? last
---@overload fun(): curr: string|nil|?, method: string|nil|?, last: string|nil|?
---@nodiscard
function M.get_current(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()

  if Util.buffer_valid(bufnr) then
    local curr, method = M.get_project_root(bufnr)
    return curr, method, M.get_last()
  end
end

---@param bufnr integer
---@return string|nil|? name
---@overload fun(): name: string|nil|?
---@nodiscard
function M.get_current_project_name(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()

  if Util.buffer_valid(bufnr) then
    return Util.history.find_entry('recent', M.get_project_root(bufnr), 'name')
  end
end

---@param bufnr integer
---@overload fun()
function M.on_buf_enter(bufnr)
  Util.validate({ bufnr = { bufnr, { 'number', 'nil' }, true } })
  bufnr = (bufnr and Util.is_int(bufnr, bufnr >= 0)) and bufnr or vim.api.nvim_get_current_buf()
  if not (Util.buffer_valid(bufnr) and M.valid_bt(bufnr)) then
    return
  end

  local config = require('project.config').get()
  local bufname = vim.api.nvim_buf_get_name(bufnr)
  local dir = M.check_oil(bufnr) or ''

  dir = dir == '' and Util.strip_slash(bufname, ':h') or Util.strip_slash(dir)
  dir = Util.is_windows() and dir:gsub('\\', '/') or dir
  if
    Util.path.exists(dir)
    and Util.path.root_included(dir)
    and not (
      Util.path.is_excluded(dir)
      or vim.list_contains(config.disable_on.ft, Util.optget('filetype', 'buf', bufnr))
      or vim.list_contains(config.disable_on.bt, Util.optget('buftype', 'buf', bufnr))
    )
  then
    current_project, current_method = M.get_current(bufnr)
    if M.set_pwd({ dir = current_project, method = current_method, bufnr = bufnr }) then
      current_project, current_method, last_project = M.get_current(bufnr)
    end
  end
end

---@param scan_what Project.Core.ScanRoot
---@param path string
---@param prefix string
---@return string[]|nil|? files_list
---@overload fun(): files_list: string[]|nil|?
---@overload fun(scan_what: Project.Core.ScanRoot): files_list: string[]|nil|?
---@overload fun(scan_what: Project.Core.ScanRoot, path: string): files_list: string[]|nil|?
---@overload fun(scan_what: nil, path: string): files_list: string[]|nil|?
---@overload fun(scan_what: nil, path: string, prefix: string): files_list: string[]|nil|?
---@overload fun(scan_what: nil, path: nil, prefix: string): files_list: string[]|nil|?
---@overload fun(scan_what: Project.Core.ScanRoot, path: nil, prefix: string): files_list: string[]|nil|?
---@nodiscard
function M.root_files(scan_what, path, prefix)
  assert(vim.g.project_setup == 1, 'project.nvim has not been configured')

  Util.validate({
    scan_what = { scan_what, { 'string', 'nil' }, true },
    path = { path, { 'string', 'nil' }, true },
    prefix = { prefix, { 'string', 'nil' }, true },
  })
  if not scan_what then
    scan_what = require('project.config').get().show_hidden and 'all' or 'all_visible'
  end
  path = (not path or path == '') and (M.get_current() or M.get_project_root()) or path
  if not path then
    return
  end
  assert(
    vim.list_contains({
      'all',
      'all_directories',
      'all_files',
      'all_hidden',
      'all_visible',
      'hidden_directories',
      'hidden_files',
      'visible_directories',
      'visible_files',
    }, scan_what),
    ('Invalid parameter: `%s`'):format(scan_what)
  )
  assert(Util.path.exists(path) and vim.fn.isdirectory(path) == 1, ('Invalid path: `%s`'):format(path))

  local dir = vim.uv.fs_scandir(path)
  if dir then
    local files = {} ---@type string[]
    local next, ftype = vim.uv.fs_scandir_next(dir)
    while next do
      local is_hidden = Util.path.is_hidden(next)
      local is_type ---@type boolean
      if scan_what == 'all_files' then
        is_type = ftype == 'file'
      elseif scan_what == 'visible_files' then
        is_type = ftype == 'file' and not is_hidden
      elseif scan_what == 'hidden_files' then
        is_type = ftype == 'file' and is_hidden
      elseif scan_what == 'all_directories' then
        is_type = ftype == 'directory'
      elseif scan_what == 'visible_directories' then
        is_type = ftype == 'directory' and not is_hidden
      elseif scan_what == 'hidden_directories' then
        is_type = ftype == 'directory' and is_hidden
      elseif scan_what == 'all_visible' then
        is_type = vim.list_contains({ 'file', 'directory' }, ftype) and not is_hidden
      elseif scan_what == 'all_hidden' then
        is_type = vim.list_contains({ 'file', 'directory' }, ftype) and is_hidden
      elseif scan_what == 'all' then
        is_type = vim.list_contains({ 'file', 'directory' }, ftype)
      end
      if is_type and next ~= '.git' then
        table.insert(files, prefix and Util.path.join(prefix, next) or next)
      end
      next, ftype = vim.uv.fs_scandir_next(dir)
    end
    return #files == 0 and nil or files
  end
end

function M.setup()
  local group = vim.api.nvim_create_augroup('project.nvim', { clear = true })
  vim.api.nvim_create_autocmd('VimLeavePre', {
    group = group,
    once = true,
    callback = function()
      pcall(Util.history.write_history)
    end,
  })
  vim.api.nvim_create_autocmd({ 'BufDelete', 'BufWipeout' }, {
    group = group,
    callback = function()
      M.refresh_project_bufs()
    end,
  })

  local Config = require('project.config')
  if not Config.get().manual_mode then
    local detection_methods = Config.get_detection_methods()
    if vim.list_contains(detection_methods, 'pattern') or vim.list_contains(detection_methods, 'git') then
      vim.api.nvim_create_autocmd('BufEnter', {
        group = group,
        callback = function(ev)
          if vim.api.nvim_buf_is_valid(ev.buf) and vim.api.nvim_buf_is_loaded(ev.buf) then
            M.on_buf_enter(ev.buf)
          end
        end,
      })
      vim.g.project_pattern_attach = 1
    end
    if vim.list_contains(detection_methods, 'lsp') then
      vim.api.nvim_create_autocmd('LspAttach', {
        group = group,
        callback = function(ev)
          if vim.api.nvim_buf_is_valid(ev.buf) and vim.api.nvim_buf_is_loaded(ev.buf) then
            M.on_buf_enter(ev.buf)
          end
        end,
      })
      vim.g.project_lsp_attach = 1
    end
  end
  Util.history.read_history()
end

return M
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
