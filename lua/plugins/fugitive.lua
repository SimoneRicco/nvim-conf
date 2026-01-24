return {
    {
        "tpope/vim-fugitive",
        config = function()
            -- Set custom keymaps for Git commands
            -- vim.keymap.set("n", "gs", ":Gstatus<CR>", { noremap = true, silent = true, desc = "Git status" })
            -- vim.keymap.set("n", "gb", ":Gblame<CR>", { noremap = true, silent = true, desc = "Git blame" })
            -- vim.keymap.set("n", "gd", ":Gdiffsplit<CR>", { noremap = true, silent = true, desc = "Git diff split" })
        end
    }
}
