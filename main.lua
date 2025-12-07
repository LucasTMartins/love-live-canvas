local lurker = require("lurker")

local x = 100
local y = 100
local velocidade = 300
local height = 400
local width = 300

function love.update(dt)
    lurker.update()
end
function love.draw()
	love.graphics.setBackgroundColor(0.5, 0.5, 0.5)
    local meio_horizontal = (width / 2)

    local vertices = {0,height, meio_horizontal,(height * 0.7), width,height, meio_horizontal,0}
    local triangles = love.math.triangulate(vertices)

	love.graphics.setColor(1,1,1)
    for i, triangle in ipairs(triangles) do
        love.graphics.polygon("fill", triangle)
    end
end
