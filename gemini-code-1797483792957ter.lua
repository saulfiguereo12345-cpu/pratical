local nivelTiro = player:GetAttribute("Tiro") -- devuelve un número de 60 a 99
local nivelDrive = player:GetAttribute("Drive")

-- Ejemplo: probabilidad de encestar según el tiro
local probabilidadAcierto = nivelTiro / 100