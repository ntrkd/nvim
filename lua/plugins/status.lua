return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		config = function()
			-- Custom Lualine component to show attached language server
			local clients_lsp = function()
				local bufnr = vim.api.nvim_get_current_buf()

				local clients = vim.lsp.get_clients()
				if next(clients) == nil then
					return ""
				end

				local c = {}
				for _, client in pairs(clients) do
					table.insert(c, client.name)
				end
				return " " .. table.concat(c, "|")
			end

			require("lualine").setup({
				options = {
					component_separators = "",
					section_separators = { left = "", right = "" },
					disabled_filetypes = { "alpha", "Outline" },
					globalstatus = true,
				},
				sections = {
					lualine_a = {
						{ "mode", separator = { left = " ", right = "" } },
					},
					lualine_b = {
						{
							"filetype",
							icon_only = true,
							padding = { left = 2, right = 0 },
						},
						{
							"filename",
							symbols = {
								modified = " ●",
								readonly = " ",
								unnamed = "[No Name]",
							},
						},

					},
					lualine_c = {
						{
							"branch",
							icon = "",
						},
						{
							"diff",
							symbols = { added = " ", modified = " ", removed = " " },
							colored = false,
						},
					},
					lualine_x = {
						{
							"diagnostics",
							symbols = { error = " ", warn = " ", info = " ", hint = " " },
							update_in_insert = true,
						},
					},
					lualine_y = {
						{

							clients_lsp,
							separator = { left = "", right = "" },
							padding = { left = 2, right = 2 },
						},
					},
					lualine_z = {
						{
							function()
								return ""
							end,
							padding = { left = 0, right = 1 },
							separator = { left = "", right = "" },
						},
						{
							"location",
							padding = { left = 0, right = 0 },
							separator = { left = "", right = "" },
						},
						{
							"progress",
							padding = { left = 1, right = 1 },
							separator = { left = "", right = " " },
						},
					}
				},
				inactive_sections = {
					lualine_a = { "filename" },
					lualine_b = {},
					lualine_c = {},
					lualine_x = {},
					lualine_y = {},
					lualine_z = { "location" },
				},
				extensions = { "toggleterm", "trouble" },
			})
		end,
	},
}
