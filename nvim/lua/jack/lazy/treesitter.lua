return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    -- Some parsers (or highlight queries) fail to attach even when installed
    -- (e.g. toml). Without this, that error is thrown uncaught and telescope's
    -- preview never falls back to regex highlighting.
    local ts_start = vim.treesitter.start
    vim.treesitter.start = function(bufnr, lang, ...)
      local ok, result = pcall(ts_start, bufnr, lang, ...)
      if ok then
        return result
      end
      vim.notify_once(
        ("treesitter: failed to start highlighter for %q (%s)"):format(lang or "?", result),
        vim.log.levels.WARN
      )
      return false
    end

    local configs = require("nvim-treesitter.configs")

    configs.setup({
      ensure_installed = {
        "c", "cpp", "lua", "vim", "vimdoc", "javascript", "html", "python", "typescript", "rust", "dockerfile", "toml",
      },
      sync_install = false,
      highlight = {
        enable = true,
        disable = function(lang, buf)
          local max_filesize = 300 * 1024 -- 300 KB
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > max_filesize then
            return true
          end
        end,
      },
    })
  end,
}
