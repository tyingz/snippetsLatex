local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

return {

-- ======================
-- BASIC
-- ======================

s("df", {
  t("\\frac{d "), i(1), t("}{d "), i(2), t("}")
}),

s("mk", { t("$"), i(1), t("$") }),

s("dm", {
  t({"$$", ""}),
  i(1),
  t({"", "$$"})
}),

s("beg", {
  t("\\begin{"), i(1), t({"}", ""}),
  i(2),
  t({"", "\\end{"}), f(function(args) return args[1][1] end, {1}), t("}")
}),

-- ======================
-- GREEK
-- ======================

s("@a", t("\\alpha")),
s("@b", t("\\beta")),
s("@g", t("\\gamma")),
s("@G", t("\\Gamma")),
s("@d", t("\\delta")),
s("@D", t("\\Delta")),
s("@e", t("\\epsilon")),
s(":e", t("\\varepsilon")),
s("@t", t("\\theta")),
s("@T", t("\\Theta")),
s(":t", t("\\vartheta")),
s("@l", t("\\lambda")),
s("@L", t("\\Lambda")),
s("@s", t("\\sigma")),
s("@S", t("\\Sigma")),
s("@o", t("\\omega")),
s("@O", t("\\Omega")),

-- ======================
-- TEXT
-- ======================

s("text", {
  t("\\text{"), i(1), t("}")
}),

s('"', {
  t("\\text{"), i(1), t("}")
}),

-- ======================
-- OPERATIONS
-- ======================

s("sr", t("^{2}")),
s("cb", t("^{3}")),

s({ trig = "([a-zA-Z0-9])rd", regTrig = true }, {
  f(function(_, snip) return snip.captures[1] end),
  t("^{"), i(1), t("}")
}),

s("_", {
  t("_{"), i(1), t("}")
}),

s("sq", {
  t("\\sqrt{ "), i(1), t(" }")
}),

s("//", {
  t("\\frac{"), i(1), t("}{"), i(2), t("}")
}),

s("ee", {
  t("e^{ "), i(1), t(" }")
}),

-- auto subscript
s({ trig = "([A-Za-z])(%d)", regTrig = true }, {
  f(function(_, snip) return snip.captures[1] end),
  t("_{"),
  f(function(_, snip) return snip.captures[2] end),
  t("}")
}),

-- ======================
-- ACCENTS
-- ======================

s({ trig = "([a-zA-Z])hat", regTrig = true }, {
  t("\\hat{"),
  f(function(_, snip) return snip.captures[1] end),
  t("}")
}),

s({ trig = "([a-zA-Z])bar", regTrig = true }, {
  t("\\bar{"),
  f(function(_, snip) return snip.captures[1] end),
  t("}")
}),

s({ trig = "([a-zA-Z])vec", regTrig = true }, {
  t("\\vec{"),
  f(function(_, snip) return snip.captures[1] end),
  t("}")
}),

-- ======================
-- SYMBOLS
-- ======================

s("ooo", t("\\infty")),

s("sum", {
  t("\\sum_{"), i(1), t("}^{"), i(2), t("}")
}),

s("lim", {
  t("\\lim_{ "), i(1, "n"), t(" \\to "), i(2, "\\infty"), t(" }")
}),

s("+-", t("\\pm")),
s("!=", t("\\neq")),
s(">=", t("\\geq")),
s("<=", t("\\leq")),

s("->", t("\\to")),
s("=>", t("\\implies")),

-- ======================
-- SETS
-- ======================

s("RR", t("\\mathbb{R}")),
s("ZZ", t("\\mathbb{Z}")),
s("NN", t("\\mathbb{N}")),
s("CC", t("\\mathbb{C}")),

-- ======================
-- DERIVATIVES
-- ======================

s("par", {
  t("\\frac{ \\partial "),
  i(1, "y"),
  t(" }{ \\partial "),
  i(2, "x"),
  t(" }")
}),

s("ddt", t("\\frac{d}{dt} ")),

-- ======================
-- INTEGRALS
-- ======================

s("int", {
  t("\\int "), i(1), t(" \\, d"), i(2, "x")
}),

s("dint", {
  t("\\int_{"), i(1, "0"), t("}^{"), i(2, "1"), t("} "),
  i(3),
  t(" \\, d"),
  i(4, "x")
}),

-- ======================
-- MATRICES
-- ======================

s("pmat", {
  t({"\\begin{pmatrix}", ""}),
  i(1),
  t({"", "\\end{pmatrix}"})
}),

s("bmat", {
  t({"\\begin{bmatrix}", ""}),
  i(1),
  t({"", "\\end{bmatrix}"})
}),

-- ======================
-- BRACKETS
-- ======================

s("lr(", {
  t("\\left( "), i(1), t(" \\right)")
}),

s("lr[", {
  t("\\left[ "), i(1), t(" \\right]")
}),

s("lr{", {
  t("\\left\\{ "), i(1), t(" \\right\\}")
}),

-- ======================
-- PHYSICS / QM
-- ======================

s("bra", {
  t("\\bra{"), i(1), t("}")
}),

s("ket", {
  t("\\ket{"), i(1), t("}")
}),

s("brk", {
  t("\\braket{ "), i(1), t(" | "), i(2), t(" }")
}),

-- ======================
-- CHEMISTRY
-- ======================

s("cee", {
  t("\\ce{ "), i(1), t(" }")
}),

-- ======================
-- TAYLOR
-- ======================

s("tayl", {
  i(1, "f"), t("("), i(2, "x"), t(" + "), i(3, "h"), t(") = "),
  f(function(args) return args[1][1] end, {1}),
  t("("), f(function(args) return args[1][1] end, {2}), t(") + "),
  f(function(args) return args[1][1] end, {1}),
  t("'("), f(function(args) return args[1][1] end, {2}), t(")"),
  f(function(args) return args[1][1] end, {3}),
  t(" + \\dots")
}),

}

