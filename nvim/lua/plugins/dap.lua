return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"theHamsta/nvim-dap-virtual-text",
			"jay-babu/mason-nvim-dap.nvim",
			"mason-org/mason.nvim",
		},
		keys = {
			{ "<F5>",       function() require("dap").continue() end,                                             desc = "Debug: Start/Continue" },
			{ "<F9>",       function() require("dap").toggle_breakpoint() end,                                    desc = "Debug: Toggle Breakpoint" },
			{ "<F10>",      function() require("dap").step_over() end,                                            desc = "Debug: Step Over" },
			{ "<F11>",      function() require("dap").step_into() end,                                            desc = "Debug: Step Into" },
			{ "<S-F11>",    function() require("dap").step_out() end,                                             desc = "Debug: Step Out" },
			{ "<leader>db", function() require("dap").toggle_breakpoint() end,                                    desc = "Toggle Breakpoint" },
			{ "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, desc = "Conditional Breakpoint" },
			{ "<leader>dc", function() require("dap").continue() end,                                             desc = "Start/Continue Debug" },
			{ "<leader>dr", function() require("dap").repl.open() end,                                            desc = "Open Debug REPL" },
			{ "<leader>dl", function() require("dap").run_last() end,                                             desc = "Run Last Debug Session" },
			{ "<leader>dt", function() require("dapui").toggle() end,                                             desc = "Toggle Debug UI" },
			{ "<leader>dx", function() require("dap").terminate() end,                                            desc = "Terminate Debug Session" },
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			require("mason-nvim-dap").setup({
				ensure_installed = { "codelldb" },
				automatic_installation = true,
				handlers = {},
			})

			dapui.setup()
			require("nvim-dap-virtual-text").setup({})

			-- Auto open/close dap-ui with debug sessions
			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			-- C / C++ debug configurations using codelldb
			dap.configurations.cpp = {
				{
					name = "Launch file (codelldb)",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/",
							"file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = {},
				},
				{
					name = "Launch with arguments (codelldb)",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/",
							"file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = function()
						local args_str = vim.fn.input("Arguments: ")
						return vim.split(args_str, " +", { trimempty = true })
					end,
				},
			}
			dap.configurations.c = dap.configurations.cpp
		end,
	},
}
