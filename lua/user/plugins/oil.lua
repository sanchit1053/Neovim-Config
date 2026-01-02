return
{
	"stevearc/oil.nvim",
	--@module 'oil'
	--@type oil.SetupOpts
	opts = {
		watch_for_changes = true,
		columns = {
			"icon",
			"permissions",
			"size",
			"mtime",
		},
	},
	dependencies = { 'nvim-tree/nvim-web-devicons' },
}
