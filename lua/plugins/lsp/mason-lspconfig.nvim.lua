return {
	"mason-org/mason-lspconfig.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {},
	dependencies = {
		"mason-org/mason.nvim",
		"neovim/nvim-lspconfig",
	},
	config = function()
		vim.lsp.config("gopls", {
			--settings = { gopls = { staticcheck = true } },
			--root_markers = { "go.work", "go.mod", ".git" },
		})

		vim.lsp.config("jdtls", {
			-- JDTLS needs Java 25+, independently of the project's JAVA_HOME.
			cmd_env = {
				JAVA_HOME = vim.env.JDTLS_JAVA_HOME
					or (vim.trim(vim.fn.system({ "brew", "--prefix", "openjdk" })) .. "/libexec/openjdk.jdk/Contents/Home"),
			},
			init_options = { extendedClientCapabilities = require("jdtls").extendedClientCapabilities },
			settings = {
				java = {
					configuration = {
						updateBuildConfiguration = "automatic",
					},
				},
			},
			root_dir = vim.fs.root(0, { "gradlew", ".git", "mvnw" }),
		})

		vim.lsp.config("rust_analyzer", {
			settings = {
				["rust-analyzer"] = {},
			},
			root_markers = { ".git", "Cargo.toml" },
		})

		vim.lsp.config("ty", {
			init_options = {
				experimental = {
					useUv = "scripts",
				},
			},
		})

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						-- Tell the language server which version of Lua you're using (most likely LuaJIT in Neovim)
						version = "LuaJIT",
					},
					diagnostics = {
						-- Get the language server to recognize the `vim` global and other Neovim globals
						globals = { "vim", "use", "Plug", "before_each", "after_each", "describe", "it" },
					},
					workspace = {
						-- Make the server aware of Neovim runtime files
						library = { vim.env.VIMRUNTIME },
						checkThirdParty = false, -- Disable checking of third-party libraries by default for performance
					},
					telemetry = {
						enable = false,
					},
				},
			},
		})

		-- kotlin (kotlin.nvim) is configured via plugin
		-- java (jdtls) is configured via plugin
		-- scala (metals) is configured via plugin
		-- typescript (typescript-tools) is configured via plugin
		-- rust - install locally: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
		require("mason-lspconfig").setup({
			ensure_installed = {
				"gopls",
				--"roslyn", # should be installed manually
				"jsonls",
				"marksman",
				"rust_analyzer",
				"lua_ls",
				"buf_ls",
				"ty",
			},
			automatic_enable = {
				-- list disabled language servers
				exclude = {
					"gopls",
					"kotlin_lsp",
				},
			},
		})

		vim.lsp.enable("gopls")
	end,
}
