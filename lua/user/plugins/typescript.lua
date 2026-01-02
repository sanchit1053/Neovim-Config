return
{
	"pmizio/typescript-tools.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
	enabled = false,
	opts = {
		on_attach = require("user.lsp.handlers").on_attach,
	},
}
