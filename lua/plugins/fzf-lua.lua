--==========================================
-- Fzf lua
--==========================================

local config = function()
    local fzflua = require('fzf-lua')
    local actions = require('fzf-lua.actions')

    local change_directory = function()
        fzflua.fzf_exec("fd -t d --hidden --exclude .git", {
            prompt = "Change Directory > ",
            actions = {
                ['default'] = function(selected)
                    local new_dir = selected[1]
                    vim.api.nvim_set_current_dir(new_dir)
                    vim.notify("Changed directory into" .. new_dir)
                end
            }
        })
    end

    local reset_root = function()
        local root_dir = vim.fs.root(0, ".git")
        if root_dir then
            vim.cmd.cd(root_dir)
            vim.notify("Root reset")
        else
            vim.notify("Couldn't find root")
        end
    end

    vim.keymap.set('n', '<leader>pp', fzflua.builtin, {})
    vim.keymap.set('n', '<leader>pf', fzflua.files, {})
    vim.keymap.set('n', '<leader>pF', fzflua.git_files, {})
    vim.keymap.set('n', '<leader>ph', fzflua.helptags, {})
    vim.keymap.set('n', '<leader>po', fzflua.oldfiles, {})
    vim.keymap.set('n', '<leader>pj', fzflua.jumps, {})
    vim.keymap.set('n', '<leader>pq', fzflua.quickfix, {})
    vim.keymap.set('n', '<leader>pm', fzflua.manpages, {})
    vim.keymap.set('n', '<leader>ps', fzflua.live_grep, {})
    vim.keymap.set('v', '<leader>ps', fzflua.grep_visual, {})
    vim.keymap.set('n', '<leader>pd', fzflua.diagnostics_workspace, {})
    vim.keymap.set('n', '<leader>pD', fzflua.diagnostics_document, {})
    vim.keymap.set('n', '<leader>pk', fzflua.keymaps, {})
    vim.keymap.set('n', '<leader>pc', change_directory, {})
    vim.keymap.set('n', '<leader>pr', reset_root, {})


    vim.keymap.set({ "n", "v", "i" }, "<C-x><C-f>",
        function() require("fzf-lua").complete_path() end,
        { silent = true, desc = "Fuzzy complete path" })

    fzflua.setup({
        winopts = {
            backdrop = 100,
        },
        fzf_colors = {
            true, -- inherit fzf colors that aren't specified below from
        },

        fzf_args = "--bind=change:first",

        keymap = {
            fzf = {
                true,
                -- Use <c-q> to select all items and add them to the quickfix list
                ["ctrl-q"] = "select-all+accept",
            },
        },

        -- Pickers
        files = {
            multiprocess = true,
            file_icons = true,
            color_icons = true,
            find_opts = [[-type f \! -path '*/.git/*']],
            cwd_prompt = false,
            toggle_ignore_flag = "--no-ignore",
            toggle_hidden_flag = "--hidden",
            toggle_follow_flag = "-L",
            hidden = true,
            follow = false,
            no_ignore = false,
        },

        helptags = {
            actions = {
                ["default"] = actions.help_vert
            }
        },
        manpages = {
            actions = {
                ["default"] = actions.man_vert
            }
        },
    })
end

return {
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            "<leader>pp",
            "<leader>pf",
            "<leader>pF",
            "<leader>ph",
            "<leader>po",
            "<leader>pj",
            "<leader>pq",
            "<leader>pm",
            "<leader>ps",
            "<leader>ps",
            "<leader>pd",
            "<leader>pD",
            "<leader>pk",
            "<leader>pc",
            "<leader>pr",
        },
        config = config
    }
}
