-- Keymaps
local on_key = xplr.config.modes.builtin.default.key_bindings.on_key

-- e: open in the tmux session's nvim (via $NVIM_SOCK) if one is running,
-- otherwise open nvim in the foreground. Never background a real nvim:
-- it would stay attached to this pane's tty and tmux's is_vim check
-- would then swallow M-hjkl pane navigation.
xplr.fn.custom.open_in_nvim = function(app)
  local path = app.focused_node and app.focused_node.absolute_path or ""
  local sock = os.getenv("NVIM_SOCK")
  local has_sock = false
  if sock and sock ~= "" then
    local ok = os.execute('[ -S "' .. sock .. '" ]')
    has_sock = ok == true or ok == 0
  end

  if has_sock then
    return {
      {
        BashExecSilently0 = [===[
          nvim --server "$NVIM_SOCK" --remote "${XPLR_FOCUS_PATH:?}" >/dev/null 2>&1
        ]===],
      },
      { LogSuccess = "opening in nvim: " .. path },
    }
  end
  return {
    { BashExec0 = [===[ nvim "${XPLR_FOCUS_PATH:?}" ]===] },
  }
end

on_key["e"] = {
  help = "open in nvim",
  messages = {
    { CallLuaSilently = "custom.open_in_nvim" },
  },
}

-- Enter: enter directories, open files in the default program
xplr.fn.custom.open_smart = function(app)
  local node = app.focused_node
  if node == nil then
    return {}
  end
  if node.is_dir then
    return { "Enter" }
  end
  return {
    {
      BashExecSilently0 = [===[
        nohup xdg-open "${XPLR_FOCUS_PATH:?}" >/dev/null 2>&1 &
      ]===],
    },
  }
end

on_key["enter"] = {
  help = "enter dir / open file",
  messages = {
    { CallLuaSilently = "custom.open_smart" },
  },
}
