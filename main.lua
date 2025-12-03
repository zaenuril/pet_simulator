local Pet = require("src.pet")
local Action = require("src.action")


function main()
    
    local myPet1 = Action.new("sherina", 30, 30, 20, 20, 10, 16)
    myPet1:petInfo()
    -- myPet1:eatAction()
    
end

main()