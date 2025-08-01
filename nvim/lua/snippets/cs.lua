-- lua/snippets/cs.lua
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

-- Export the snippets table
return {
  cs = {
    s("arr.for", {
      t("for (int i = 0; i < "), i(1, "arr"), t(".Length; i++) {"),
      t({ "", "  " }), i(0),
      t({ "", "}" }),
    }),
  },
}

