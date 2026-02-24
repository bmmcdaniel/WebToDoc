-- pagebreak.lua
-- Converts <div style="page-break-before: always"> to a Word page break.
function Div(el)
    if el.attributes.style and el.attributes.style:find("page%-break%-before%s*:%s*always") then
        return pandoc.RawBlock("openxml", '<w:p><w:r><w:br w:type="page"/></w:r></w:p>')
    end
end
