return {
  -- Run TypeScript / Vue tests with Vitest. The language extras bring no Vitest adapter.
  {
    "nvim-neotest/neotest",
    dependencies = { "marilari88/neotest-vitest" },
    opts = {
      adapters = {
        ["neotest-vitest"] = {},
      },
    },
  },
}
