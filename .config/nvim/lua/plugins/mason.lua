return {
  {
    "mason-org/mason.nvim",
    opts = {
      registries = {
        "github:mason-org/mason-registry",
      },
      ensure_installed = {
        "typescript-language-server",
        "some-sass-language-server",
        "prettier",
        "roslyn-language-server",
      },
    },
  },
}
