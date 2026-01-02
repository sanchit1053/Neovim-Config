return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { 'nvim-lua/plenary.nvim',
			"gbrlsnchs/telescope-lsp-handlers.nvim",
			"nvim-telescope/telescope-fzy-native.nvim" },
		cmd = { "Telescope" },
		config = function()
			local status_ok, telescope = pcall(require, 'telescope')
			if not status_ok then
				print("Telescope not found")
			end

			telescope.setup({
				defaults = {
					mappings = {
						n = {
							['<C-d>'] = require('telescope.actions').delete_buffer
						},
						i = {
							["<C-h>"] = "which_key"
						}
					},
					file_ignore_patterns = {
						".git/",
						".git\\",
						".config\\",
						".config/",
						".cache",
						"%.o",
						"%.a",
					},
					git_status = false,
				},

				pickers = {
					buffers = {
						theme = "dropdown",
					},
					colorscheme = {
						enable_preview = true,
					}
				},

				extensions = {
					lsp_handlers = {
						code_action = {
							telescope = require('telescope.themes').get_dropdown({}),
						},
					},
					fzy_native = {
						override_generic_sorter = false,
						override_file_sorter = true
					}
				},
			})

			telescope.load_extension('lsp_handlers')
			telescope.load_extension('fzy_native')
		end
	},
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			files = {
				previewer = false,
				git_icons = false,
				file_icons = false,
			}
		}
	}
}
