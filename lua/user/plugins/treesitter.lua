-- TREESITTER
return
{
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		lazy = false,
		enabled = true,
		config = function()
			local status_ok, configs = pcall(require, "nvim-treesitter.configs")
			if not status_ok then
				print("treesitter not found")
				return
			end
			require("nvim-treesitter.install").prefer_git = false
			require("nvim-treesitter.install").compilers = { "zig" }


			configs.setup {
				ensure_installed = {},
				sync_install = false,
				ignore_install = { "" },
				highlight = {
					enable = true,
					disable = { "" },
					additional_vim_regex_highlighting = true,
				},

				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "<CR>", -- set to `false` to disable one of the mappings
						node_incremental = "<CR>",
						scope_incremental = "<Tab>",
						node_decremental = "<S-Tab>",
					},
				},
			}
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	}
}
