local M = {}

vim.o.laststatus = 3

local palette = {
  red = "#f4005f",
  green = "#98e024",
  orange = "#fd971f",
  yellow = "#e0d561",
  purple = "#9d65ff",
  cyan = "#58d1eb",
  white = "#c4c5b5",
  gray = "#625e4c",
}

local modes = {
  n = { icon = "\u{f121}", name = "NORMAL", color = "cyan" },
  i = { icon = "\u{f11c}", name = "INSERT", color = "green" },
  v = { icon = "\u{f06e}", name = "VISUAL", color = "orange" },
  V = { icon = "\u{f06e}", name = "V-LINE", color = "orange" },
  ["\22"] = { icon = "\u{f06e}", name = "V-BLOCK", color = "orange" },
  s = { icon = "\u{f245}", name = "SELECT", color = "yellow" },
  S = { icon = "\u{f245}", name = "S-LINE", color = "yellow" },
  ["\19"] = { icon = "\u{f245}", name = "S-BLOCK", color = "yellow" },
  R = { icon = "\u{f0ec}", name = "REPLACE", color = "red" },
  c = { icon = "\u{f054}", name = "COMMAND", color = "purple" },
  r = { icon = "\u{f128}", name = "PROMPT", color = "purple" },
  ["!"] = { icon = "\u{f120}", name = "SHELL", color = "purple" },
  t = { icon = "\u{f489}", name = "TERMINAL", color = "white" },
}

local file_icon = "\u{f15b}"
local icons = {
  lua = "\u{e620}",
  python = "\u{e606}",
  javascript = "\u{e74e}",
  typescript = "\u{e628}",
  json = "\u{e60b}",
  markdown = "\u{e73e}",
  sh = "\u{e795}",
  zsh = "\u{e795}",
  vim = "\u{e62b}",
  html = "\u{e736}",
  css = "\u{e749}",
  rust = "\u{e7a8}",
  c = "\u{e61e}",
  cpp = "\u{e61d}",
}

local function color(name, text)
  return "%#Stl_" .. name .. "#" .. text .. "%*"
end

local sep = color("gray", " | ")

local function mode()
  local code = vim.api.nvim_get_mode().mode:sub(1, 1)
  local m = modes[code] or { icon = "?", name = code, color = "white" }
  return color(m.color, m.icon .. "  " .. m.name)
end

local function file()
  return "%<" .. color("purple", "%f %m")
end

local function branch()
  local name = vim.b.gitsigns_head or vim.g.gitsigns_head
  if not name or name == "" then return "" end
  return " " .. color("green", "\u{e0a0} " .. name:gsub("%%", "%%%%"))
end

local function diff()
  local d = vim.b.gitsigns_status_dict
  if not d then return "" end
  local parts = {}
  for _, k in ipairs({ { "added", "+", "green" }, { "changed", "~", "orange" }, { "removed", "-", "red" } }) do
    local n = d[k[1]] or 0
    if n > 0 then table.insert(parts, color(k[3], k[2] .. n)) end
  end
  return #parts > 0 and " " .. table.concat(parts, " ") or ""
end

local function filetype()
  local ft = vim.bo.filetype
  if ft == "" then return "" end
  return color("red", (icons[ft] or file_icon) .. " " .. ft)
end

local function filesize()
  local size = vim.fn.getfsize(vim.fn.expand("%:p"))
  if size < 0 then return "" end
  local units, i = { "B", "K", "M", "G" }, 1
  while size >= 1024 and i < #units do
    size, i = size / 1024, i + 1
  end
  return color("cyan", file_icon .. " " .. string.format(i == 1 and "%d%s" or "%.1f%s", size, units[i]))
end

function M.render()
  local left = vim.tbl_filter(function(part) return part ~= "" end, {
    mode(),
    file() .. branch() .. diff(),
    filetype(),
    filesize(),
  })
  return " " .. table.concat(left, sep)
end

local group = vim.api.nvim_create_augroup("naaskel_statusline", { clear = true })

local function set_colors()
  local bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
  vim.api.nvim_set_hl(0, "StatusLine", { fg = "#d9d9d9", bg = bg })
  for name, hex in pairs(palette) do
    vim.api.nvim_set_hl(0, "Stl_" .. name, { fg = hex, bg = bg })
  end
end

set_colors()
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_colors })

vim.api.nvim_create_autocmd("User", { group = group, pattern = "GitSignsUpdate", command = "redrawstatus" })

vim.api.nvim_create_autocmd("ModeChanged", { group = group, command = "redrawstatus" })

vim.o.statusline = "%!v:lua.require'naaskel.core.statusline'.render()"

return M
