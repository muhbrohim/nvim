-- lua/plugins/slicer.lua
-- Local plugin: lives at ~/personal/slicer/nvim
---@type LazySpec
return {
    "slicer.nvim",
    dir  = vim.fn.expand("~/personal/slicer/nvim"),
    name = "slicer",
    cmd = {
        "SliceLine",     "SliceLineOffsets",     "SliceLineJson",     "SliceLineRaw",
        "SliceSelection","SliceSelectionOffsets","SliceSelectionJson","SliceSelectionRaw",
        "SliceOpenSpec",
    },
    keys = {
        { "<leader>ss", mode = { "n", "x" }, desc = "Slicer: slice (table)" },
        { "<leader>sb", mode = { "n", "x" }, desc = "Slicer: slice (table+offsets)" },
        { "<leader>sj", mode = { "n", "x" }, desc = "Slicer: slice (json)" },
        { "<leader>sr", mode = { "n", "x" }, desc = "Slicer: slice (raw)" },
        { "<leader>sS", desc = "Slicer: open spec under cursor" },
    },
    init = function()
        vim.env.SLICER_HOME = vim.fn.expand("~/personal/slicer")
    end,
    config = function()
        require("slicer").setup({
            slice_cmd = vim.fn.expand("~/personal/slicer/.venv/Scripts/slice.exe"),
        })
    end,
}
