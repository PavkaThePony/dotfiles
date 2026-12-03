return {
  "ej-shafran/compile-mode.nvim",
  version = "*",
  -- you can just use the latest version:
  -- branch = "latest",
  -- or the most up-to-date updates:
  -- branch = "nightly",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- if you want to enable ANSI escape code support (colors && highlighting)
    -- in compilation output, add:
    { "m00qek/baleia.nvim" },
  },
  keys = {
    { "<leader>cc", "<cmd>Compile<cr>", desc = "Compile" },
    { "<leader>rc", "<cmd>Recompile<cr>", desc = "Recompile" },
  },
  config = function()
    ---@type CompileModeOpts
    vim.g.compile_mode = {
        default_command = function ()
          return ""
        end,
        -- if you use something like `nvim-cmp` or `blink.cmp` for completion,
        -- set this to fix tab completion in command mode:
        input_word_completion = true,

        -- to add ANSI escape code support (requires baleia.nvim):
        -- `baleia_options = {}` uses baleia's defaults, or pass a table to customize:
        ansi_color = { kind = "render", baleia_options = {} },

        -- to enable OSC sequence handling (titles, hyperlinks, notifications):
        -- built-in handlers for OSC 0/1/2/8/9 are injected when `kind` is "render";
        -- `handlers = {}` uses them, or pass a table to override:
        ansi_osc = { kind = "render", handlers = {} },

        -- to make `:Compile` replace special characters (e.g. `%`) in
        -- the command (and behave more like `:!`), add:
        bang_expansion = true,
    }
  end
}
