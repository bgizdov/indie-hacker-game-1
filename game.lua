-- title:  Indie Hacker Simulator
-- author: Antigravity
-- desc:   Build a startup to $10k MRR
-- script: lua

-- Game Constants
local GOAL_MRR = 10000
local START_CASH = 1000
local DAILY_BURN = 50
local MAX_ENERGY = 100

-- Game State
local state = {
    day = 1,
    mrr = 0,
    cash = START_CASH,
    energy = MAX_ENERGY,
    product = 0,    -- 0 to 100%
    hype = 0,       -- Multiplier
    launched = false,
    game_over = false,
    win = false,
    message = "Welcome! Build your startup."
}

-- Colors (TIC-80 Palette)
local C_BLACK = 0
local C_WHITE = 12
local C_RED = 2
local C_GREEN = 5
local C_BLUE = 10
local C_GREY = 14

function init()
    state.day = 1
    state.mrr = 0
    state.cash = START_CASH
    state.energy = MAX_ENERGY
    state.product = 0
    state.hype = 0
    state.launched = false
    state.game_over = false
    state.win = false
    state.message = "Welcome! Build your startup."
end

function TIC()
    update()
    draw()
end

-- Input
local mx, my, md = 0, 0, false
local last_md = false

-- Buttons
local buttons = {
    {label="Code", x=10, y=85, w=50, h=12, action=function() action_code() end},
    {label="X/Twit", x=70, y=85, w=50, h=12, action=function() action_x() end},
    {label="LinkdIn", x=130, y=85, w=50, h=12, action=function() action_linkedin() end},
    {label="Reddit", x=10, y=100, w=50, h=12, action=function() action_reddit() end},
    {label="Launch", x=70, y=100, w=50, h=12, action=function() action_ph() end},
    {label="Sleep", x=180, y=100, w=50, h=12, action=function() action_sleep() end}
}

function update()
    mx, my, md = mouse()
    
    if md and not last_md then
        check_click(mx, my)
    end
    last_md = md
    
    -- Win/Loss Check
    if state.mrr >= GOAL_MRR then
        state.win = true
        state.message = "YOU WON! $10k MRR!"
    elseif state.cash <= 0 then
        state.game_over = true
        state.message = "GAME OVER. Bankrupt."
    end
end

function draw()
    cls(C_BLACK)
    
    -- Header
    rect(0, 0, 240, 10, C_GREY)
    print("Day: " .. state.day, 2, 2, C_BLACK, true)
    print("Cash: $" .. state.cash, 60, 2, C_BLACK, true)
    print("MRR: $" .. state.mrr, 140, 2, C_BLACK, true)
    
    -- Main View
    print("Indie Hacker Simulator", 60, 25, C_WHITE)
    
    -- Stats
    print("Energy: " .. state.energy .. "/" .. MAX_ENERGY, 10, 40, C_WHITE)
    print("Product: " .. math.floor(state.product) .. "%", 10, 50, C_WHITE)
    print("Hype: " .. state.hype, 10, 60, C_WHITE)
    
    -- Message Log
    print(state.message, 10, 120, C_GREEN)
    
    -- Draw Buttons
    for i, btn in ipairs(buttons) do
        rect(btn.x, btn.y, btn.w, btn.h, C_BLUE)
        print(btn.label, btn.x + 2, btn.y + 3, C_WHITE, true)
    end
    
    -- Mouse Cursor
    spr(0, mx, my, 0) -- Assuming sprite 0 is a cursor or just use a pixel
    pix(mx, my, C_WHITE)
end

function check_click(x, y)
    if state.game_over or state.win then return end

    for i, btn in ipairs(buttons) do
        if x >= btn.x and x <= btn.x + btn.w and
           y >= btn.y and y <= btn.y + btn.h then
            btn.action()
            return
        end
    end
end

function action_code()
    if state.energy >= 30 then
        state.energy = state.energy - 30
        state.product = math.min(100, state.product + math.random(5, 10))
        state.message = "You wrote some spaghetti code. Product up!"
    else
        state.message = "Too tired to code. Sleep first."
    end
end

function action_x()
    if state.energy >= 10 then
        state.energy = state.energy - 10
        local roll = math.random(1, 10)
        if roll == 10 then
            state.hype = state.hype + 50
            state.message = "Viral thread! Hype +50!"
        elseif roll == 1 then
            state.hype = math.max(0, state.hype - 20)
            state.message = "Cancelled! Hype -20."
        else
            state.hype = state.hype + 5
            state.message = "Posted a hot take. Hype +5."
        end
    else
        state.message = "Too tired to tweet."
    end
end

function action_linkedin()
    if state.energy >= 20 then
        state.energy = state.energy - 20
        state.hype = state.hype + 10
        state.message = "Wrote a thought leadership piece. Hype +10."
    else
        state.message = "Too tired for LinkedIn."
    end
end

function action_reddit()
    if state.energy >= 15 then
        state.energy = state.energy - 15
        local roll = math.random(1, 5)
        if roll > 3 then
            state.hype = state.hype + 25
            state.message = "Front page of r/startups! Hype +25."
        else
            state.hype = math.max(0, state.hype - 5)
            state.message = "Downvoted to oblivion. Hype -5."
        end
    else
        state.message = "Too tired for Reddit."
    end
end

function action_ph()
    if state.launched then
        state.message = "Already launched! Focus on updates."
        return
    end
    
    if state.product < 50 then
        state.message = "Product too buggy to launch! Need 50%."
        return
    end

    if state.energy >= 50 then
        state.energy = state.energy - 50
        state.launched = true
        
        -- Launch calculation
        local success = (state.product * 0.5) + (state.hype * 0.5) + math.random(0, 50)
        local new_mrr = math.floor(success * 10)
        state.mrr = state.mrr + new_mrr
        state.message = "LAUNCHED! Got $" .. new_mrr .. " MRR!"
    else
        state.message = "Need 50 energy to launch!"
    end
end

function action_sleep()
    state.day = state.day + 1
    state.energy = MAX_ENERGY
    state.cash = state.cash - DAILY_BURN
    
    -- Passive MRR Churn/Growth
    if state.mrr > 0 then
        local churn = math.floor(state.mrr * 0.05)
        state.mrr = state.mrr - churn
        state.cash = state.cash + math.floor(state.mrr / 30) -- Daily revenue
    end
    
    state.message = "Slept. Rent -$50. MRR Churn -$" .. math.floor(state.mrr * 0.05)
end

init()
