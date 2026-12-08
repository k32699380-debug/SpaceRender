
-- SpaceRender Universe 🌌

local folder = Instance.new("Folder")
folder.Name = "SpaceRender"
folder.Parent = workspace

local function createPlanet(name, size, position, color)
    local planet = Instance.new("Part")
    planet.Name = name
    planet.Shape = Enum.PartType.Ball
    planet.Size = Vector3.new(size, size, size)
    planet.Position = position
    planet.Color = color
    planet.Anchored = true
    planet.Material = Enum.Material.Neon
    planet.Parent = folder
    return planet
end

-- ☀️ Sun
createPlanet("Sun", 18, Vector3.new(0, 0, 0),
    Color3.fromRGB(255, 200, 30))

-- 🌍 Earth
createPlanet("Earth", 7, Vector3.new(30, 0, 0),
    Color3.fromRGB(30, 100, 255))

-- 🔴 Mars
createPlanet("Mars", 5, Vector3.new(50, 0, 0),
    Color3.fromRGB(220, 70, 40))

-- 🪐 Saturn
local saturn = createPlanet("Saturn", 9,
    Vector3.new(75, 0, 0), Color3.fromRGB(220, 180, 100))

-- Saturn rings
local ring = Instance.new("Part")
ring.Name = "SaturnRing"
ring.Shape = Enum.PartType.Cylinder
ring.Size = Vector3.new(1, 18, 18)
ring.Position = saturn.Position
ring.Orientation = Vector3.new(0, 0, 90)
ring.Color = Color3.fromRGB(180, 150, 100)
ring.Anchored = true
ring.Parent = folder

-- ⚫ Black Hole
createPlanet("BlackHole", 12, Vector3.new(110, 0, 0),
    Color3.fromRGB(5, 5, 5))

print("SpaceRender Universe loaded!")
