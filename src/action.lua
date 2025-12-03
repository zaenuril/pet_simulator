math.randomseed(os.clock())
action = {}
action.__index = action
setmetatable(action, Pet)


function action.new(name, level, eat, sleep, play, happiness, hungry)
    local instance = Pet.new(name, level)
    instance.eat = eat
    instance.sleep = sleep
    instance.play = play
    instance.happiness = happiness
    instance.hungry = hungry
    setmetatable(instance, action)
    return instance
end

function action:eatAction()
    local food = {"apples", "grapes", "orange"}
    local picked = food[math.random(#food)]
    print("sherina is eating: " .. picked )
    print("happiness is " .. self.happiness)
    
    if self.hungry <= 5 then
    print(self.name.. " is hungry, feed her")
    elseif self.hungry >= 15 then
        self.happiness = self.happiness + 10
        print("now she's happy")
    end
end

function action:petInfo()
    print("Pet name: " .. self.name)
    print("Pet level is: " .. self.level)
end

return action
