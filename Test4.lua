local Players = game:GetService("Players")

-- Функция для нейтрализации внешнего вида персонажа
local function neutralizeCharacter(character)
    -- Ожидание полной загрузки персонажа
    task.wait(0.5) 
    
    for _, obj in pairs(character:GetDescendants()) do
        -- Удаляем элементы одежды и аксессуаров
        if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("Accessory") or 
           obj:IsA("ShirtGraphic") or obj:IsA("CharacterMesh") or 
           obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then
            obj:Destroy()
        end
        
        -- Красим части тела в серый цвет и меняем материал
        if obj:IsA("BasePart") then
            obj.Color = Color3.fromRGB(160, 160, 160)
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
        end
    end
end

-- Обработка уже существующих игроков
for _, player in pairs(Players:GetPlayers()) do
    if player.Character then
        neutralizeCharacter(player.Character)
    end
    player.CharacterAdded:Connect(neutralizeCharacter)
end

-- Обработка новых игроков
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(neutralizeCharacter)
end)
