local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep

return {
  s("beg", {
    t("\\begin{"), i(1, "env"), t({ "}", "\t" }),
    i(0),
    t({ "", "\\end{" }), rep(1), t("}"),
  }),
  s("eq", {
    t({ "\\begin{equation}", "\t" }),
    i(1),
    t({ "", "\\end{equation}" }),
  }),
  s("ali", {
    t({ "\\begin{align}", "\t" }),
    i(1),
    t({ "", "\\end{align}" }),
  }),
  s("thm", {
    t({ "\\begin{theorem}", "\t" }),
    i(1),
    t({ "", "\\end{theorem}" }),
  }),
  s("prf", {
    t({ "\\begin{proof}", "\t" }),
    i(1),
    t({ "", "\\end{proof}" }),
  }),
  s("sec", {
    t("\\section{"), i(1), t({ "}", "" }), i(0),
  }),
  s("ssec", {
    t("\\subsection{"), i(1), t({ "}", "" }), i(0),
  }),
  s("frac", {
    t("\\frac{"), i(1), t("}{"), i(2), t("}"), i(0),
  }),
  s("fig", {
    t({ "\\begin{figure}[htbp]", "\t\\centering", "\t\\includegraphics[width=0.8\\linewidth]{" }),
    i(1, "image"),
    t({ "}", "\t\\caption{" }), i(2, "caption"), t({ "}", "\t\\label{fig:" }), i(3, "label"), t({ "}", "\\end{figure}" }),
  }),
}
