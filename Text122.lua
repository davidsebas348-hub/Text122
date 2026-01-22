--// TOGGLE INVISIBLE + NOCOLLIDE "Union"
--// LocalScript

local Workspace = game:GetService("Workspace")

-- Toggle global
if _G.UNION_TOGGLE == nil then
    _G.UNION_TOGGLE = true
else
    _G.UNION_TOGGLE = not _G.UNION_TOGGLE
end

print("TOGGLE UNION:", _G.UNION_TOGGLE and "ACTIVADO ✅" or "DESACTIVADO ❌")

-- Tabla para guardar originales
if _G.UNION_PARTS == nil then
    _G.UNION_PARTS = {}
end
local unionParts = _G.UNION_PARTS

-- Función para actualizar estado de un objeto
local function updateUnion(obj)
    if not obj or not obj.Parent then return end
    if obj:IsA("BasePart") and obj.Name == "Union" then
        if _G.UNION_TOGGLE then
            -- Guardar propiedades originales si no están guardadas
            if not unionParts[obj] then
                unionParts[obj] = {Transparency = obj.Transparency, CanCollide = obj.CanCollide}
            end
            -- Desactivar: invisible + sin colisiones
            obj.Transparency = 1
            obj.CanCollide = false
        else
            -- Restaurar propiedades originales
            local orig = unionParts[obj]
            if orig then
                obj.Transparency = orig.Transparency
                obj.CanCollide = orig.CanCollide
                unionParts[obj] = nil
            else
                -- fallback por si no estaba guardado
                obj.Transparency = 0
                obj.CanCollide = true
            end
        end
    end
end

-- Procesar existentes
for _, obj in ipairs(Workspace:GetDescendants()) do
    updateUnion(obj)
end

-- Detectar nuevos objetos
Workspace.DescendantAdded:Connect(function(obj)
    task.wait()
    updateUnion(obj)
end)
