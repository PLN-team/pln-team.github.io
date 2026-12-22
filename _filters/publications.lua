-- Fill each div `::: {.pub-list keyword="xxx"}` with the entries of publications.bib
-- carrying this keyword, most recent first.
local function year(ref)
  local i = ref.issued
  return tonumber((pandoc.utils.stringify(i or ""):match("%d%d%d%d"))) or 0
end
local function has(ref, key)
  for k in pandoc.utils.stringify(ref.keyword or ""):gmatch("[^,%s]+") do
    if k == key then return true end
  end
  return false
end
function Pandoc(doc)
  local f = assert(io.open("publications.bib", "r"))
  local refs = pandoc.read(f:read("a"), "biblatex").meta.references
  f:close()
  doc.blocks = doc.blocks:walk({ Div = function(div)
    if not div.classes:includes("pub-list") then return nil end
    local sel, pos = {}, {}
    for _, r in ipairs(refs) do
      if has(r, div.attributes.keyword) then sel[#sel + 1] = r end
    end
    assert(#sel > 0, "no publication for keyword " .. tostring(div.attributes.keyword))
    table.sort(sel, function(a, b)
      if year(a) ~= year(b) then return year(a) > year(b) end
      return pandoc.utils.stringify(a.id) < pandoc.utils.stringify(b.id)
    end)
    local cites = {}
    for i, r in ipairs(sel) do
      local id = pandoc.utils.stringify(r.id)
      pos["ref-" .. id] = i
      cites[i] = pandoc.Citation(id, "NormalCitation")
    end
    local out = pandoc.utils.citeproc(pandoc.Pandoc(
      { pandoc.Para({ pandoc.Cite({}, cites) }) }, { references = sel }))
    local entries = {}
    out.blocks:walk({ Div = function(d)
      if pos[d.identifier] then entries[pos[d.identifier]] = d end
    end })
    assert(#entries == #sel, "bibliography entries lost")
    div.content = entries
    return div
  end })
  return doc
end
