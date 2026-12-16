return {
	"yetone/avante.nvim",
	enabled = true, -- Enable for VS Code-like AI experience
	event = "VeryLazy",
	lazy = false,
	version = false,
	opts = {
		-- Provider configuration - Use Copilot for VS Code compatibility
		provider = "copilot",
		dual_boost = {
			enabled = true, -- Enable for enhanced responses
			first_provider = "copilot",
			second_provider = "claude",
			prompt = "Based on the two reference outputs below, generate a response that incorporates the best elements from both for cloud security engineering.",
			timeout = 45000, -- Reduced timeout for faster response
		},
		-- NOTE: these belong only under `behaviour` in the current avante.nvim schema.
		-- Older configs duplicated several of them at the top level, which avante
		-- silently ignores (they're not real Config fields there).
		behaviour = {
			auto_suggestions = true, -- Enable for VS Code-like auto suggestions (experimental upstream)
			auto_set_highlight_group = true,
			auto_set_keymaps = true, -- Installs avante's own <leader>a* scheme; see mappings below
			auto_apply_diff_after_generation = false,
			support_paste_from_clipboard = true, -- Enable clipboard support
		},
		-- Disable the inline "press <key> to ..." hints; current schema moved this
		-- from the old top-level `hints = { enabled = false }` to `selection.hint_display`.
		selection = {
			hint_display = "none",
		},
		windows = {
			position = "right", -- VS Code-like sidebar position
			-- `windows.wrap` is deprecated upstream — Avante wraps by default for the
			-- 'Avante' filetype now; see after/ftplugin/Avante.lua if you need to change it.
			width = 40, -- Optimal width for VS Code-like panel
			sidebar_header = {
				enabled = true,
				align = "center", -- Center aligned title like VS Code
				rounded = false, -- Clean borders like VS Code
			},
			input = {
				prefix = "> ",
				height = 6, -- Compact input height
			},
			edit = {
				border = "solid", -- VS Code-like clean borders
				start_insert = true,
			},
			ask = {
				floating = false, -- Use sidebar like VS Code Copilot panel
				start_insert = true,
				border = "solid", -- Clean VS Code-like borders
				focus_on_apply = "ours",
			},
		},
		highlights = {
			diff = {
				current = "DiffText",
				incoming = "DiffAdd",
			},
		},
		diff = {
			autojump = true,
			-- Override the 'timeoutlen' setting while hovering over a diff (see :help timeoutlen).
			-- Helps to avoid entering operator-pending mode with diff mappings.
			override_timeoutlen = 500,
		},
		repo_map = {
			ignore_patterns = { "%.git", "%.worktree", "__pycache__", "node_modules", "%.next" },
		},
		system_prompt = [[
You are an expert programming assistant specialized in cloud security engineering and modern development practices.

Key guidelines:
- Provide production-ready, secure code solutions
- Focus on cloud security best practices (AWS, Azure, GCP)
- Use modern frameworks and follow industry standards
- Explain security implications of code suggestions
- Be concise but thorough, similar to VS Code Copilot Chat
- Consider Infrastructure as Code, containerization, and DevSecOps practices
- Prioritize performance, security, and maintainability
]],
		-- Only override what should deviate from avante's own current defaults
		-- (model/endpoint/context_window/use_response_api etc. are already sane
		-- and tracked by the plugin itself; pinning them here just goes stale).
		providers = {
			copilot = {
				-- Run `:Avante copilot login` once to authenticate (device-code flow,
				-- stored under stdpath("data")/avante/copilot/). No copilot.lua/vim
				-- plugin or API key is required for this provider.
				extra_request_body = {
					max_tokens = 4096, -- Balanced token limit for snappy responses
				},
			},
			claude = {
				extra_request_body = {
					max_tokens = 4096,
				},
			},
		},
	},
	-- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
	build = "make",
	dependencies = {
		"stevearc/dressing.nvim",
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		{ "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
		--- The below dependencies are optional,
		"nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
		{
			-- support for image pasting
			"HakonHarnes/img-clip.nvim",
			event = "VeryLazy",
			opts = {
				-- recommended settings
				default = {
					embed_image_as_base64 = false,
					prompt_for_file_name = false,
					drag_and_drop = {
						insert_mode = true,
					},
					-- required for Windows users
					use_absolute_path = true,
				},
			},
		},
		{
			-- Make sure to set this up properly if you have lazy=true
			'MeanderingProgrammer/render-markdown.nvim',
			opts = {
				file_types = { "markdown", "Avante" },
			},
			ft = { "markdown", "Avante" },
		},
	},
	-- NOTE: no hand-rolled `keys` table here on purpose. With `auto_set_keymaps = true`,
	-- avante installs its own comprehensive <leader>a* scheme (ask/new_ask/edit/refresh/
	-- focus/stop/toggle.*/files.*/select_model/select_history/...), which previously
	-- partially clashed with hand-rolled duplicates here, and whose <C-k><C-i>/<C-k><C-e>
	-- VS Code-style bindings directly collided with copilotchat.lua's own <C-k> scheme
	-- (CopilotChatToggle / CopilotChatExplain). CopilotChat already has its own non-
	-- colliding <leader>cc* namespace, so avante now owns <leader>a* cleanly. Run
	-- `:Avante` or `:checkhealth avante` to see/verify the active keymaps.
	config = function(_, opts)
		-- Ensure proper encoding for sign text
		vim.o.encoding = "utf-8"

		local ok, avante = pcall(require, "avante")
		if not ok then
			vim.notify("Failed to load avante", vim.log.levels.ERROR)
			return
		end

		avante.setup(opts)

		-- Auto-format on apply (like VS Code)
		vim.api.nvim_create_autocmd("User", {
			pattern = "AvanteApplied",
			callback = function()
				vim.defer_fn(function()
					if vim.bo.filetype ~= "" then
						pcall(vim.lsp.buf.format, { async = false })
					end
				end, 100)
			end,
		})
	end,
}
