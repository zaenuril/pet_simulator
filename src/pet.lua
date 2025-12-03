Pet = {}
Pet.__index = Pet

function Pet.new(name, level)

    local selesai = false

    while not selesai do

        local instance = {}
        setmetatable(instance, Pet)
        instance.name = name or 'unknown'
        instance.level = level or 'unknown'
        return instance
    end
    selesai = true
end

return Pet