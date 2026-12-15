vim.api.nvim_create_autocmd("FileType", {
  callback = function(details)
    local bufnr = details.buf
    if not pcall(vim.treesitter.start, bufnr) then -- try to start treesitter which enables syntax highlighting
      return                                       -- Exit if treesitter was unable to start
    end
    vim.bo[bufnr].syntax =
    "on" -- Use regex based syntax-highlighting as fallback as some plugins might need it
  end
})

-- Making sure terminals don't open with line numbers or relative numbers
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
  callback = function()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "zdiff",
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }

    -- Open the source location with gitsigns line highlighting on.
    vim.keymap.set("n", "<CR>", function()
      vim.cmd("ZdiffOpen")
      require("gitsigns").toggle_linehl(true)
    end, opts)
    vim.keymap.set("n", "<Tab>", "<cmd>ZdiffToggle<cr>", opts)
    vim.keymap.set("n", "R", "<cmd>ZdiffRefresh<cr>", opts)
    vim.keymap.set("n", "q", "<cmd>bdelete<cr>", opts)

    -- Switch between uncommitted changes and comparison against main.
    vim.keymap.set("n", "m", function()
      if vim.b.zdiff.base == "" then
        vim.cmd("Zdiff main")
      else
        vim.cmd("Zdiff")
      end
    end, opts)
  end,
})
