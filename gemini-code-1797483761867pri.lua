local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local evento = ReplicatedStorage:WaitForChild("SubirAtributo")

-- Configuración inicial
local PUNTOS_INICIALES = 20
local MAX_NIVEL = 99

Players.PlayerAdded:Connect(function(player)
	-- Creamos los atributos directamente en el jugador
	player:SetAttribute("PuntosDisponibles", PUNTOS_INICIALES)
	player:SetAttribute("Velocidad", 60)
	player:SetAttribute("Vertical", 60)
	player:SetAttribute("Tiro", 60)
	player:SetAttribute("Drive", 60)

	player.CharacterAdded:Connect(function(character)
		local humanoid = character:WaitForChild("Humanoid")
		
		-- Aplicar estadísticas físicas iniciales
		humanoid.WalkSpeed = 16 + (player:GetAttribute("Velocidad") - 60) * 0.25
		humanoid.UseJumpPower = true
		humanoid.JumpPower = 50 + (player:GetAttribute("Vertical") - 60) * 0.4
	end)
end)

-- Cuando el jugador presiona un botón en la GUI
evento.OnServerEvent:Connect(function(player, nombreAtributo)
	local atributosValidos = {
		Velocidad = true,
		Vertical = true,
		Tiro = true,
		Drive = true
	}

	if not atributosValidos[nombreAtributo] then return end

	local puntos = player:GetAttribute("PuntosDisponibles") or 0
	local valorActual = player:GetAttribute(nombreAtributo) or 60

	if puntos > 0 and valorActual < MAX_NIVEL then
		player:SetAttribute("PuntosDisponibles", puntos - 1)
		local nuevoValor = valorActual + 1
		player:SetAttribute(nombreAtributo, nuevoValor)

		-- Aplicar cambios físicos en tiempo real si el personaje existe
		local character = player.Character
		if character then
			local humanoid = character:FindFirstChild("Humanoid")
			if humanoid then
				if nombreAtributo == "Velocidad" then
					-- Sube la velocidad de caminar/correr
					humanoid.WalkSpeed = 16 + (nuevoValor - 60) * 0.25
				elseif nombreAtributo == "Vertical" then
					-- Sube la altura de salto
					humanoid.UseJumpPower = true
					humanoid.JumpPower = 50 + (nuevoValor - 60) * 0.4
				end
			end
		end
	end
end)