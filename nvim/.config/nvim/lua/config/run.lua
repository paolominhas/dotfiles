-- Build and run, the vim way:
--   <leader>m  builds. Errors land in the quickfix list: ]q / [q to jump, :copen to see all.
--   <leader>r  runs in a terminal split at the bottom (Esc Esc to leave terminal mode, :q to close).
--
-- C / C++:
--   * Inside a CMake project (CMakeLists.txt in the working dir): cmake --build build, runs build/app
--   * Single file (DSA practice, scratch): clang++ -std=c++20 with sanitizers, runs the binary
-- Python:  uv run <file>   (uses the project's .venv if there is one)
-- JS/TS:   node / npx tsx <file>
local M = {}

local function is_cmake_project()
  return vim.fn.filereadable(vim.fn.getcwd() .. "/CMakeLists.txt") == 1
end

local function single_file_cmd()
  local ft = vim.bo.filetype
  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  local out = vim.fn.shellescape("/tmp/" .. vim.fn.expand("%:t:r"))
  local flags = "-g -Wall -Wextra -Wpedantic -fsanitize=address,undefined"
  if ft == "cpp" then
    return "clang++ -std=c++20 " .. flags .. " " .. file .. " -o " .. out, out
  elseif ft == "c" then
    return "clang -std=c17 " .. flags .. " " .. file .. " -o " .. out, out
  end
end

local function term(cmd)
  vim.cmd("botright 15split | terminal " .. cmd)
  vim.cmd("startinsert")
end

function M.build()
  vim.cmd("silent! write")
  local ft = vim.bo.filetype
  if (ft == "c" or ft == "cpp") and not is_cmake_project() then
    local compile = single_file_cmd()
    vim.opt_local.makeprg = compile
  elseif is_cmake_project() then
    vim.opt_local.makeprg = "cmake --build build"
  else
    vim.notify("Nothing to build for '" .. ft .. "'", vim.log.levels.INFO)
    return
  end
  vim.cmd("make")
  vim.cmd("cwindow") -- opens quickfix only if there are errors
end

function M.run()
  vim.cmd("silent! write")
  local ft = vim.bo.filetype
  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  if ft == "c" or ft == "cpp" then
    if is_cmake_project() then
      term("cmake --build build && ./build/app")
    else
      local compile, out = single_file_cmd()
      term(compile .. " && " .. out)
    end
  elseif ft == "python" then
    term("uv run " .. file)
  elseif ft == "javascript" then
    term("node " .. file)
  elseif ft == "typescript" then
    term("npx tsx " .. file)
  elseif ft == "sh" or ft == "zsh" then
    term("zsh " .. file)
  else
    vim.notify("No runner for '" .. ft .. "'", vim.log.levels.INFO)
  end
end

return M
