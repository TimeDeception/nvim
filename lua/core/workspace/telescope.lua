local M = {}

function M.pick()
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")

	local projects = require("core.workspace.projects").get_projects()

	pickers.new({}, {
		prompt_title = "Projects",
		finder = finders.new_table({
			results = projects,
			entry_maker = function(entry)
				return {
					value = entry,
					display = entry.name,
					ordinal = entry.name,
				}
			end,
		}),
		sorter = conf.generic_sorter({}),
		attach_mappings = function(prompt_bufnr, map)
			actions.select_default:replace(function()
				actions.close(prompt_bufnr)

				local selection = action_state.get_selected_entry()
				if not selection then
					return
				end
				-- Same behaviour as the dashboard's project list.
				require("core.workspace.switch").open_project(selection.value.path)
			end)

			return true
		end,
	}):find()
end

return M
