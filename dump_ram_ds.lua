-- desmume-ram-dump
-- Dumps the Nintendo DS main RAM (4 MB from 0x02000000) to a .bin file.
-- Author: Scontra - https://inazumalife.com
-- License: MIT

local filename = "dump1.bin"  -- change to "dump2.bin" for the second save

local f = io.open(filename, "wb")
local base, size, chunk = 0x02000000, 0x400000, 0x1000
for off = 0, size - 1, chunk do
  local t = {}
  for i = 0, chunk - 1 do
    t[#t + 1] = string.char(memory.readbyte(base + off + i))
  end
  f:write(table.concat(t))
end
f:close()
print("Dump done: " .. filename)
