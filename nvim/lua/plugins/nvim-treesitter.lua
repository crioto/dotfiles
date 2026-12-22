return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false, -- lazy-loading not supported
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			ts.setup({})
			local parsers = {
				"lua",
				"vim",
				"vimdoc",
				"c",
				"cpp",
				"go",
				"python",
				"javascript",
				"typescript",
				"json",
				"yaml",
				"toml",
				"markdown",
				"markdown_inline",
				"bash",
				"gdscript",
			}
			ts.install(parsers)

			-- Highlighting, folds, and experimental indentation
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					-- Highlighting (pcall prevents errors on filetypes without a parser)
					pcall(vim.treesitter.start, args.buf)

					-- Folding
					-- vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					-- vim.wo[0][0].foldmethod = "expr"

					-- Indentation
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
}
