return {
    "famiu/bufdelete.nvim",
    cmd = { "Bdelete", "Bwipeout" },
    keys = { { "<space>x", "<cmd>Bdelete<CR>", silent = true, desc = "Delete current buffer safely" } },
}
