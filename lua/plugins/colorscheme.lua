return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- load before other plugins
    lazy = false,    -- load immediately at startup
    opts = {
        no_italic = true,
        transparent_background = true,
        custom_highlights = function(colors)
            return {
                CursorLine = {bg = colors.crust},
            }
        end
    },
    config = function(_, opts)
        require("catppuccin").setup(opts)
        vim.cmd.colorscheme("catppuccin-mocha")
    end,
}
