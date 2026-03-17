return {
	"pewpewnor/pilot.nvim",
	lazy = false,
	config = function()
		local pilot = require("pilot")
		pilot.setup({
			project_run_config_path = "/home/networky/.config/nvim/pilot.json",
			custom_locations = {},
		})
		vim.keymap.set("n", "<Leader>xp", pilot.run_project, { desc = "Pilot: Run project" })
		vim.keymap.set("n", "<Leader>xf", pilot.run_file_type, { desc = "Pilot: Run file type" })
		vim.keymap.set("n", "<Leader>xl", pilot.run_previous_task, { desc = "Pilot: Run last task" })
		vim.keymap.set("n", "<Leader>xep", pilot.edit_project_run_config, { desc = "Pilot: Edit project config" })
		vim.keymap.set("n", "<Leader>xef", pilot.edit_file_type_run_config,
			{ desc = "Pilot: Edit file type config" })
	end,
}
