-- Tabs on every host, not just the one you're looking at. On a remote session Rex sends an action's calls to that
-- host and gives it no handle on this Mac, so this Mac is then reached through the CLI.
local M = {}

local cli_script = [[
  local args = rex.args
  local function views()
    local list = {}
    for _, session in ipairs(assert(rex.call("session.list")).sessions or {}) do
      local attached = rex.session.attach({ session_id = session.session_id })
      list[#list + 1] = attached and attached.view
    end
    return { views = list }
  end
  if not args.method then return views() end
  assert(rex.session.attach({ session_id = args.params.session_id }))
  return assert(rex.call(args.method, args.params))
]]

local function cli(args)
  local result, err = rex.exec({
    "/bin/sh",
    "-c",
    -- The parent is the running rex, which may not be on PATH
    [[rex="$(ps -o comm= -p "$PPID")"
      case "$rex" in */rex) ;; *) rex=rex ;; esac
      exec "$rex" --autostart=false do -e "$1" --args "$2" --json]],
    "rex-hosts",
    cli_script,
    assert(rex.json.encode(args)),
  }, { env = { REX_SERVER = false, REX_SESSION = false, REX_BLOCK = false, REX_CLIENT = false } })
  if not result or not result.ok then
    return nil, err or result.stderr
  end
  return rex.json.decode(result.stdout)
end

local function this_mac()
  return {
    call = function(method, params)
      return cli({ method = method, params = params })
    end,
    -- rex.client always goes to this Mac's server, even from a remote session
    show = function(params)
      return rex.client.perform({ action = "session.select", args = params })
    end,
    views = function()
      local result, err = cli({})
      if not result then
        rex.log("warn", "hosts: cannot list this Mac's sessions: " .. tostring(err))
      end
      return result and result.views or {}
    end,
  }
end

local function local_show(params)
  rex.client.queue("session.select", params)
  return true
end

-- The app only finds a remote session when asked over its connection to that host, where it has its own client ID
local function remote_show(call)
  return function(params)
    local attached, err = call("session.attach", { session_id = params.session_id })
    if not attached then
      return nil, err
    end
    return call("client.perform", { client_id = attached.client_id, action = "session.select", args = params })
  end
end

local function server(call, show)
  return {
    call = call,
    show = show or remote_show(call),
    views = function(seen)
      local views = {}
      local list = call("session.list", {})
      for _, session in ipairs(list and list.sessions or {}) do
        local id = session.session_id
        if not seen[id] then
          local view = call("session.view", { session_id = id })
          if not view then
            local attached = call("session.attach", { session_id = id })
            view = attached and attached.view
          end
          views[#views + 1] = view
        end
      end
      return views
    end,
  }
end

-- This Mac first, so its tabs keep the numbers extensions/tab-numbers gives them
local function all(ctx)
  local hosts = { ctx.server and this_mac() or server(rex.call, local_show) }
  local current_listed = not ctx.server
  for _, name in ipairs(rex.servers()) do
    current_listed = current_listed or name == ctx.server
    hosts[#hosts + 1] = server(name == ctx.server and rex.call or rex.server(name).call)
  end
  if not current_listed then
    hosts[#hosts + 1] = server(rex.call)
  end
  return hosts
end

-- Every tab in every session on every connected host. `call` reaches the host a tab lives on, `show` brings it up.
function M.windows(ctx)
  local windows, seen = {}, {}
  for _, host in ipairs(all(ctx)) do
    for _, view in ipairs(host.views(seen)) do
      -- One machine can be saved under two labels
      if not seen[view.session_id] then
        seen[view.session_id] = true
        for _, window in ipairs(view.windows or {}) do
          window.session_id = view.session_id
          window.active = window.window_id == view.active_window_id
          window.call = host.call
          window.show = function()
            assert(host.show({ session_id = window.session_id, window_id = window.window_id }))
          end
          windows[#windows + 1] = window
        end
      end
    end
  end
  return windows
end

return M
