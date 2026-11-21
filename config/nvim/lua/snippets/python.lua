local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s("main", {
    t({ 'def main():', '\t' }),
    i(1, "pass"),
    t({ '', '', '', 'if __name__ == "__main__":', '\tmain()' }),
  }),
  s("def", {
    t("def "), i(1, "name"), t("("), i(2), t({ "):", "\t" }), i(0, "pass"),
  }),
  s("cls", {
    t("class "), i(1, "Name"), t({ ":", "\tdef __init__(self" }), i(2), t({ "):", "\t\t" }), i(0, "pass"),
  }),
}
