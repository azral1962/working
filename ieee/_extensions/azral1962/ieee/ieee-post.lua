-- ieee-post.lua: Post-Quarto Lua filter for IEEEtran LaTeX refinements
-- 1. Convert Pandoc longtables to IEEE-compatible tabular (safe in two-column IEEEtran)
-- 2. Format equation cross-references (\ref{eq-...}) as IEEE parenthesized \eqref{eq-...}

function Table(el)
  if not FORMAT:match("latex") then
    return el
  end
  local latex = pandoc.write(pandoc.Pandoc({ el }), "latex")
  if not latex:match("\\begin{longtable}") then
    return el
  end

  local colspec_braced = latex:match("\\begin{longtable}%b[](%b{})")
    or latex:match("\\begin{longtable}(%b{})")
  if not colspec_braced then
    return el
  end

  local lt_inner = latex:match("\\begin{longtable}%b[]%b{}(.-)\\end{longtable}")
    or latex:match("\\begin{longtable}%b{}(.-)\\end{longtable}")
  if not lt_inner then
    return el
  end

  local caption_block = lt_inner:match("(\\caption.-)\\tabularnewline") or ""
  if caption_block ~= "" then
    lt_inner = lt_inner:gsub("\\caption.-\\tabularnewline%s*", "", 1)
  end

  local head_part, body_part
  if lt_inner:find("\\endfirsthead", 1, true) then
    head_part = lt_inner:match("^(.-)\\endfirsthead") or ""
    body_part = lt_inner:match("\\endlastfoot%s*(.*)$")
      or lt_inner:match("\\endhead%s*(.*)$")
      or ""
  elseif lt_inner:find("\\endhead", 1, true) then
    head_part = lt_inner:match("^(.-)\\endhead") or ""
    body_part = lt_inner:match("\\endlastfoot%s*(.*)$")
      or lt_inner:match("\\endhead%s*(.*)$")
      or ""
  else
    head_part = ""
    body_part = lt_inner
  end

  head_part = head_part:gsub("^%s+", ""):gsub("%s+$", "")
  body_part = body_part:gsub("^%s+", ""):gsub("%s+$", "")

  local parts = pandoc.List()
  if head_part ~= "" then
    parts:insert(head_part)
  end
  if body_part ~= "" then
    parts:insert(body_part)
  end
  if not body_part:find("\\bottomrule", 1, true) then
    parts:insert("\\bottomrule")
  end

  local tabular = "\\begin{tabular}" .. colspec_braced .. "\n"
    .. table.concat(parts, "\n") .. "\n\\end{tabular}"

  return pandoc.RawBlock(
    "latex",
    "\\ieeetablewrap{" .. caption_block .. "}{\n" .. tabular .. "\n}"
  )
end

function RawInline(el)
  if el.format == "latex" then
    local text = el.text:gsub("\\ref{(eq%-[^}]+)}", "\\eqref{%1}")
    if text ~= el.text then
      return pandoc.RawInline("latex", text)
    end
  end
  return el
end
