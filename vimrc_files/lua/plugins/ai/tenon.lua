local utils = require("common-utils")

local function setup()
	local tenon = require("tenon")
	local tenon_constant = require("mod.global_constants").tenon
	local developer = require("plugins.ai.tenon.agents.developer")
	local prompt_engineer = require("plugins.ai.tenon.agents.prompt_engineer")
	local code_reviewer = require("plugins.ai.tenon.agents.code_reviewer")
	local technical_writer = require("plugins.ai.tenon.agents.technical_writer")
	local researcher = require("plugins.ai.tenon.agents.researcher")

	tenon.setup({
		connectors = tenon_constant.connectors,
		agent = {
			definitions = vim.tbl_extend("force", {
				assistant_developer = developer.get_assistant_developer_agent(),
				developer = developer.get_developer_agent(),
				prompt_engineer = prompt_engineer.get_prompt_engineer_agent(),
				code_reviewer = code_reviewer.get_code_reviewer_agent(),
				technical_writer = technical_writer.get_technical_writer_agent(),
				researcher = researcher.get_researcher_agent(),
			}, tenon_constant.project_agents),
			default = "researcher",
		},
		tools = {
			fetch_webpage = {
				model = tenon_constant.model_type.fast,
			},
			read_image = {
				fallback_model = tenon_constant.model_type.vision,
			},
			run_command = {
				whitelist = vim.list_extend({
					{ argv = { "git", "diff" }, match = "prefix" },
					{ argv = { "git", "show" }, match = "prefix" },
					{ argv = { "git", "status" }, match = "prefix" },
				}, tenon_constant.tools.whitelist_commands),
				check_models = {
					tenon_constant.model_type.fast,
					tenon_constant.model_type.standard,
				},
			},
			web_search = tenon_constant.tools.web_search_provider,
		},
		hooks = {
			{
				name = "Send Notification",
				command = 'terminal-notifier -title "Tenon" -message "Tenon chat needs your attention: $TENON_CHAT_TITLE" -group "tenon" -sound default',
				type = "needs_attention",
			},
			{
				name = "Say Something",
				command = "say 'Hey! Can you take a look over here?' -r 200",
				type = "needs_attention",
			},
		},
		directory = ".vim/tenon",
		model = {
			definitions = tenon_constant.models,
			default = { text = tenon_constant.model_type.standard.id },
		},
		title = {
			model = tenon_constant.model_type.fast,
		},
	})
	utils.keymap({ "n", "i" }, "<c-s-a>", function()
		tenon.toggle()
	end)
end

return {
	{
		dir = "~/workspace-bootstrap/git/chunleng/tenon.nvim/",
		config = setup,
	},
}
