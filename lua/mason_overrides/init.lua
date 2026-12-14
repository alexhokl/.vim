--- Local Mason registry ------------------------------------------------------
-- Package specs here take precedence over the GitHub registries (this
-- registry is listed first in lua/plugin/lsp.lua). Each spec pins a version,
-- so remove an override once the upstream registry is fixed.
return {
  netcoredbg = "mason_overrides.netcoredbg",
}
