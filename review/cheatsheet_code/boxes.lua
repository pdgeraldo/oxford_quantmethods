-- Map fenced divs with box classes to LaTeX tcolorbox environments.
-- Usage in .qmd:  ::: {.keybox title="Remember"} ... :::
local envs = { keybox = true, warnbox = true, defbox = true, morebox = true }

function Div(el)
  for _, cls in ipairs(el.classes) do
    if envs[cls] and FORMAT:match("latex") then
      local title = el.attributes["title"] or ""
      local open = pandoc.RawBlock("latex",
        "\\begin{" .. cls .. "}{" .. title .. "}")
      local close = pandoc.RawBlock("latex", "\\end{" .. cls .. "}")
      local blocks = { open }
      for _, b in ipairs(el.content) do table.insert(blocks, b) end
      table.insert(blocks, close)
      return blocks
    end
  end
end
