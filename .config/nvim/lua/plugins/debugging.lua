return {
	"rcarriga/nvim-dap-ui",
	dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	keys = {
		{ "<leader>k", function() require("dapui").toggle() end, desc = "Debug UI toggle" },
	},
	opts = {},
}
