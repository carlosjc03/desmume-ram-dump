-- desmume-ram-dump
-- Dumps the Nintendo DS main RAM (4 MB from 0x02000000) to a .bin file.
-- Author: Scontra - https://inazumalife.com
-- License: MIT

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
