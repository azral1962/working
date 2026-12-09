-- ieee.lua: Quarto Lua filter for IEEEtran PDF output

local dropcap_enabled = true
local dropcap_applied = false
local seen_first_heading = false

function Meta(meta)
  if meta["ieee-dropcap"] ~= nil then
    dropcap_enabled = pandoc.utils.stringify(meta["ieee-dropcap"]) ~= "false"
  end
  -- Detect conference mode automatically from classoption if not explicitly set
  if meta["ieee-conference"] == nil and meta["classoption"] ~= nil then
    local opts = meta["classoption"]
    if type(opts) == "table" then
      for _, opt in ipairs(opts) do
        if pandoc.utils.stringify(opt) == "conference" then
          meta["ieee-conference"] = true
          break
        end
      end
    elseif pandoc.utils.stringify(opts) == "conference" then
      meta["ieee-conference"] = true
    end
  end
  return meta
end

function Header(el)
  if el.level == 1 then
    if not seen_first_heading then
      seen_first_heading = true
    end
  end
  return el
end

function Para(el)
  if not FORMAT:match("latex") then
    return el
  end
  if dropcap_enabled and seen_first_heading and not dropcap_applied then
    if #el.content > 0 and el.content[1].t == "Str" then
      local first_word = el.content[1].text
      local first_char = first_word:sub(1, 1)
      local rest = first_word:sub(2)
      if first_char:match("%a") then
        local raw = pandoc.RawInline("latex", "\\IEEEPARstart{" .. first_char .. "}{" .. rest .. "}")
        el.content[1] = raw
        dropcap_applied = true
        return el
      end
    end
  end
  return el
end

return {
  { Meta = Meta },
  { Header = Header, Para = Para }
}
