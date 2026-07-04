-- lua/plugins/init.lua
-- Aggregates all plugin spec modules.
return {
  require("plugins.ui"),
  require("plugins.editor"),
  require("plugins.navigation"),
  require("plugins.git"),
  require("plugins.lsp"),
  require("plugins.tools"),
  require("plugins.lang"),
}
