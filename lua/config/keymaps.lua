-- Set leader key to Space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })

-- Clear search highlighting
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Save and quit
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit Neovim" })
-- Format code using the attached LSP
vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format()
end, { desc = "Format code" })


-- Build and run C++ in a separate Kitty terminal
vim.keymap.set("n", "<C-M-b>", function()
    -- Save current file
    vim.cmd("write")

    -- Get current problem directory
    local file_dir = vim.fn.expand("%:p:h")

    -- Run cfrun and wait for Enter before closing
    local command = "cfrun; "
        .. "status=$?; "
        .. "echo; "
        .. "read -r -p 'Press Enter to return to Neovim...' unused; "
        .. "exit $status"

    -- Open Kitty using your existing terminal configuration
    vim.fn.jobstart({
        "kitty",
        "--directory", file_dir,
        "bash", "-c", command
    }, {
        detach = true
    })
end, { desc = "Run C++ in Kitty terminal" })

-- Navigate between Neovim split windows
vim.keymap.set("n", "<C-Left>", "<C-w>h", {
    desc = "Move to left split"
})

vim.keymap.set("n", "<C-Right>", "<C-w>l", {
    desc = "Move to right split"
})
