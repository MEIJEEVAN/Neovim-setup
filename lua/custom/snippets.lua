-- lua/custom/snippets.lua
-- Load custom snippets for backend development.

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

local function load()
	-- Django model
	ls.add_snippets("python", {
		s("djmodel", {
			t("class "),
			i(1, "ModelName"),
			t("(models.Model):"),
			t({ "", "\t" }),
			i(2, "field_name"),
			t(" = models."),
			i(3, "CharField(max_length=100)"),
		}),
		-- FastAPI endpoint
		s("fapi", {
			t('@app.get("/'),
			i(1, "path"),
			t('")'),
			t({ "", "async def " }),
			i(2, "endpoint"),
			t("():", { "", '\treturn {"message": "Hello World"}' }),
		}),
	})
end

return { load = load }
