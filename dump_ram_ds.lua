-- Volcado de la RAM principal de la DS (0x02000000 - 0x023FFFFF, 4 MB)
-- No hace falta tocar nada: cada vez que lo ejecutas crea un archivo nuevo
-- en la carpeta de DeSmuME, con la fecha y hora en el nombre.

local base  = 0x02000000
local size  = 0x400000
local chunk = 0x1000

local nombre = "dump_" .. os.date("%Y%m%d_%H%M%S") .. ".bin"
local f = io.open(nombre, "wb")

for off = 0, size - 1, chunk do
  local t = {}
  for i = 0, chunk - 1 do
    t[#t + 1] = string.char(memory.readbyte(base + off + i))
  end
  f:write(table.concat(t))
end

f:close()
print("Volcado hecho: " .. nombre)
