local function get_developer_base_agent()
	return {
		tool_names = {
			"list_files",
			"read_file",
			"search_dependency_code",
			"search_text",
			"web_search",
			"fetch_webpage",
			"move_path",
			"remove_path",
			"edit_file",
			"run_command",
		},
		directive = {
			{ type = "system", name = "AGENTS.md" },
			{ type = "system", name = "Read First Attitude", condition = "when editing code" },
			{ type = "system", name = "YAGNI Attitude", condition = "when editing code" },
			{
				type = "system",
				name = "Code Comment Basics",
				condition = "when editing code comments (excludes docstring comments)",
			},
			{ type = "system", name = "Respect Writing Intent", condition = "when editing comment or docstring" },
			{ type = "system", name = "Testing Basics", condition = "when editing test code" },
			{ type = "system", name = "Bug Isolation", condition = "when trying to understand cause of a bug" },
		},
		project_skills = true,
	}
end

local function get_developer_agent()
	local base = get_developer_base_agent()
	local tenon_constant = require("mod.global_constants").tenon
	return vim.tbl_deep_extend("keep", {
		model = tenon_constant.model_type.thinker,
		choreos = { "find_software_bug_root_cause", "analyze_software_request", "implement_code" },
	}, base)
end

local function get_assistant_developer_agent()
	local base = get_developer_base_agent()
	local tenon_constant = require("mod.global_constants").tenon
	return vim.tbl_deep_extend("keep", {
		model = tenon_constant.model_type.standard,
		choreos = { "implement_code_together" },
	}, base)
end

return {
	get_developer_agent = get_developer_agent,
	get_assistant_developer_agent = get_assistant_developer_agent,
}
