-- Slides de divisão (títulos de nível 1 com a classe .divisor):
-- fundo Azul Profundo com o símbolo do Lab MESTRE como marca-d'água
-- (Manual da Marca v1.2, p. 13) e conteúdo centralizado na vertical.
function Header(el)
  if el.level == 1 and el.classes:includes("divisor") then
    el.attributes["background-color"] = "#0B1F3A"
    el.attributes["background-image"] = "_tema/img/marca-dagua.svg"
    el.attributes["background-size"] = "auto 135%"
    el.attributes["background-position"] = "112% 35%"
    if not el.classes:includes("center") then
      el.classes:insert("center")
    end
  end
  return el
end
