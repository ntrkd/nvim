return {
	{
		"mason-org/mason.nvim",
		"mason-org/mason-lspconfig.nvim",
	},
	{
		"neovim/nvim-lspconfig",
		-- dependencies = {
		-- 	-- main one
		-- 	{ "ms-jpq/coq_nvim",       branch = "coq" },
		--
		-- 	-- 9000+ Snippets
		-- 	{ "ms-jpq/coq.artifacts",  branch = "artifacts" },
		--
		-- 	-- lua & third party sources -- See https://github.com/ms-jpq/coq.thirdparty
		-- 	-- Need to **configure separately**
		-- 	{ 'ms-jpq/coq.thirdparty', branch = "3p" }
		-- 	-- - shell repl
		-- 	-- - nvim lua api
		-- 	-- - scientific calculator
		-- 	-- - comment banner
		-- 	-- - etc
		-- },
		-- init = function()
		-- 	vim.g.coq_settings = {
		-- 		auto_start = true, -- if you want to start COQ at startup
		-- 		-- Your COQ settings here
		-- 	}
		-- end,
		-- config = function()
		-- 	-- Your LSP settings here
		-- end,
	},
	{
		"ray-x/go.nvim",
		dependencies = { -- optional packages
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			"nvim-treesitter/nvim-treesitter",
		},
		config = function()
			require("go").setup()
		end,
		event = { "CmdlineEnter" },
		ft = { "go", 'gomod' },
		build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
	}
}
