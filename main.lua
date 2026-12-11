
local WIDTH, HEIGHT = 800, 600
local player =  {x = 150, y = 150, w = 35, h = 35, speed = 220}
local walls = {
  {x = 0, y = 0, w = WIDTH, h = 40},
  {x = 0, y = HEIGHT - 40, w = WIDTH, h = 40},
  {x = 0, y = 0, w = 40, h = HEIGHT},
  {x = WIDTH - 40, y = 0, w = 40, h = HEIGHT},


}

local images = {}

function love.load()
  love.graphics.setDefaultFilter("nearest", "nearest") -- defatult settings

  images.player = love.graphics.newImage("sprites/player.png")
end

local function draw_sprite(image, box)
  local scalex = box.w / image:getWidth()
  local scaley = box.h / image:getHeight()
  love.graphics.draw(image, box.x, box.y, 0, scalex, scaley)
end

local function hits_wall(box)
  for _, wall in ipairs(walls) do
     if box.x < wall.x + wall.w and wall.x < box.x + box.w
         and box.y < wall.y + wall.h and wall.y < box.y + box.h then
       return true
    end
  end
  return false
end

function love.update(dt)
  local dx, dy = 0, 0

  if love.keyboard.isDown("left") then dx = -player.speed * dt end
  if love.keyboard.isDown("right") then dx = player.speed * dt end
  if love.keyboard.isDown("up") then dy = -player.speed * dt end
  if love.keyboard.isDown("down") then dy = player.speed * dt end

  player.x = player.x + dx
  if hits_wall(player) then
    player.x = player.x - dx
  end

  player.y = player.y + dy
  if hits_wall(player) then
    player.y = player.y - dy
  end

end


function love.draw()
  love.graphics.clear(0.55, 0.5, 0.7) -- background

  love.graphics.setColor(0.25, 0.2, 0.35)
  for _, wall in ipairs(walls) do
    love.graphics.rectangle("fill", wall.x, wall.y, wall.w, wall.h)
  end

  love.graphics.setColor(1, 1, 1)
  draw_sprite(images.player, player)
end

-- function love.draw()
--   -- Runs every frame after update. Draw everything here.
--   love.graphics.setColor(0.2, 0, 0.6)
--   love.graphics.circle("fill", x, y, 24)
--   love.graphics.setColor(1, 1, 1)
--   love.graphics.print("Use the arrow keys to move", 10, 10)
-- end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
