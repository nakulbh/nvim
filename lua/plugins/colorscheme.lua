local persist_file = vim.fn.stdpath("state") .. "/colorscheme"
local previewing = false

local function read_saved()
  local ok, lines = pcall(vim.fn.readfile, persist_file)
  if ok and lines[1] and lines[1] ~= "" then
    return lines[1]
  end
  return "railscasts"
end

local function save_colorscheme(name)
  if previewing or not name or name == "" then
    return
  end
  vim.fn.mkdir(vim.fn.stdpath("state"), "p")
  vim.fn.writefile({ name }, persist_file)
end

-- Load a theme plugin so `require()` works during picker preview.
local function load_theme_plugin(name)
  local ok, Config = pcall(require, "lazy.core.config")
  if not ok or not name then
    return
  end
  local loader = require("lazy.core.loader")
  for _, plugin in pairs(Config.plugins) do
    for _, ext in ipairs({ "lua", "vim" }) do
      if vim.uv.fs_stat(plugin.dir .. "/colors/" .. name .. "." .. ext) then
        if not plugin._.loaded then
          loader.load(plugin, { colorscheme = name })
        end
        pcall(vim.loader.reset, plugin.dir)
        return
      end
    end
  end
end

local function apply_colorscheme(name, opts)
  opts = opts or {}
  if not name or name == "" then
    return
  end
  load_theme_plugin(name)
  local prev = previewing
  previewing = opts.preview == true
  pcall(vim.cmd.colorscheme, name)
  previewing = prev
  if opts.persist then
    save_colorscheme(name)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("persist_colorscheme", { clear = true }),
  callback = function(ev)
    save_colorscheme(ev.match)
  end,
})

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        apply_colorscheme(read_saved())
      end,
    },
  },

  {
    "vimcolorschemes/olive-crt.nvim",
    name = "olive-crt",
    main = "olive_crt",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "ilof2/posterpole.nvim",
    name = "posterpole",
    main = "posterpole",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "jpo/vim-railscasts-theme",
    name = "railscasts",
    main = "railscasts",
    lazy = false,
    priority = 1000,
    opts = {},
  },

  -- Picker preview sources colors/*.lua before vim.loader sees the plugin.
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          colorschemes = {
            preview = function(ctx)
              if not ctx.preview.state.colorscheme then
                ctx.preview.state.colorscheme = vim.g.colors_name or "default"
                ctx.preview.state.background = vim.o.background
                ctx.preview.win:on("WinClosed", function()
                  vim.schedule(function()
                    if not ctx.preview.state.colorscheme then
                      return
                    end
                    apply_colorscheme(ctx.preview.state.colorscheme, { preview = true })
                    vim.o.background = ctx.preview.state.background
                  end)
                end, { win = true })
              end
              vim.schedule(function()
                apply_colorscheme(ctx.item.text, { preview = true })
              end)
              Snacks.picker.preview.file(ctx)
            end,
            confirm = function(picker, item)
              picker:close()
              if item then
                picker.preview.state.colorscheme = nil
                vim.schedule(function()
                  apply_colorscheme(item.text, { persist = true })
                end)
              end
            end,
          },
        },
      },
    },
  },
}
