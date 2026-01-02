return
{
	{
		'gen740/SmoothCursor.nvim',
		config = function()
			require('smoothcursor').setup()
		end,
		enabled = false,
	},
	{
		"j-hui/fidget.nvim",
		config = function()
			require("fidget").setup()
		end,
		tag = "legacy",
	},
	{ 'stevearc/dressing.nvim', lazy = true },
	{
		'anuvyklack/pretty-fold.nvim',
		config = function()
			require('pretty-fold').setup()
		end,
		enabled = false,
	},
	{
		"utilyre/barbecue.nvim",
		name = "barbecue",
		version = "*",
		enabled = false,
		dependencies = {
			"SmiteshP/nvim-navic",
			"nvim-tree/nvim-web-devicons", -- optional dependency
		},
		opts = {
			-- configurations go here
		},
	}
}
