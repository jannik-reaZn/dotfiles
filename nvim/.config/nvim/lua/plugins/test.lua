return {
  -- TypeScript / Vue tests with Vitest (the lang extras don't include an adapter)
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
