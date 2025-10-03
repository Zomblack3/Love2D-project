local playerX = 400
local playerY = 550
local playerWidth = 50
local playerHeight  = playerWidth / 2
local playerSpeed = 25

local dt = love.timer.getDelta()

function love.update()
    if love.keyboard.isDown('d') then
        if playerX < 800 - playerWidth then
           playerX = playerX + (playerSpeed * dt)
        end
    end

    if love.keyboard.isDown('a') then
        if playerX > 0 then
           playerX = playerX - (playerSpeed * dt)
        end
    end
end

function love.draw()
    love.graphics.setColor(0, 0, 1, 100)
    love.graphics.rectangle("fill", playerX, playerY, playerWidth, playerHeight)
end