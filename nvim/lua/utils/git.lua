local M = {}

function M.only(fn)
  return function(...)
    if vim.fn.system("git rev-parse --is-inside-work-tree 2>/dev/null"):match("true") == nil then
      vim.notify("Not in a git repository", vim.log.levels.ERROR)
      return
    end

    return fn(...)
  end
end

return M