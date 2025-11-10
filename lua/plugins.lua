return {

    "seblyng/roslyn.nvim",
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = 
    {
        --filewatching = "auto",
        --choose_target = nil,
        --ignore_target = nil,
        --broad_search = false,
        --lock_target = false,
        --silent = false,
    },


    "toppair/peek.nvim",
    event = { "VeryLazy" },
    build = "deno task --quiet build:fast",
    config = function()
        require("peek").setup(
        {
            auto_load = true,         
            close_on_bdelete = true,  
            syntax = true,
            -- theme = 'dark',
            update_on_change = true,
            app = 
            --'webview',
            'browser', 
            --{
            --    'browser', 
            --    '--new-window'
            --},
            filetype = { 'markdown' },
            throttle_at = 200000,
            throttle_time = 'auto',
        })
        --vim.api.nvim_create_user_command(
        --"PeekOpen", 
        --require("peek").open, {})

        --vim.api.nvim_create_user_command(
        --"PeekClose", 
        --require("peek").close, {})

        local peek = require("peek")
        vim.api.nvim_create_user_command(
            "Po", 
            function()
                if not 
                    peek.is_open() and 
                    vim.bo[vim.api.nvim_get_current_buf()]
                    .filetype == 'markdown' 
                    then
                    vim.fn.system('i3-msg split horizontal')
                    peek.open()
              end
            end, {})

        vim.api.nvim_create_user_command(
        "Pc", 
        function()
          if peek.is_open() then
            peek.close()
            vim.fn.system('i3-msg move left')
          end
        end, {})
            end,
        }

-- install without yarn or npm
--return {
--    "iamcco/markdown-preview.nvim",
--    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
--    ft = { "markdown" },
--    build = function() vim.fn["mkdp#util#install"]() end,
--}



-- For `plugins.lua` users.
--{
--    "OXY2DEV/markview.nvim",
--    lazy = false,
--
--    -- For blink.cmp's completion
--    -- source
--    -- dependencies = {
--    --     "saghen/blink.cmp"
--    -- },
--},
