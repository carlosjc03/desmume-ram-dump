-- desmume-ram-dump
-- Dumps the Nintendo DS main RAM (4 MB from 0x02000000) to a .bin file.
-- Each dump is saved with the current date and time, e.g. dump_20261127_213015.bin
-- Author: Scontra - https://inazumalife.com
-- License: MIT

-- Build the file name from the current date and time so dumps never overwrite each other
local filename = "dump_" .. os.date("%Y%m%d_%H%M%S") .. ".bin"

-- Open the output file in binary mode; stop with a clear message if it can't be created
-- (for example, if the DeSmuME folder is read-only or the disk is full)
local f, err = io.open(filename, "wb")
if not f then
  print("Error: could not create " .. filename .. " (" .. tostring(err) .. ")")
  return
end

-- Read the 4 MB of main RAM in 4 KB chunks and write each chunk to the file
local base, size, chunk = 0x02000000, 0x400000, 0x1000
for off = 0, size - 1, chunk do
  local t = {}
  for i = 0, chunk - 1 do
    t[#t + 1] = string.char(memory.readbyte(base + off + i))
  end
  f:write(table.concat(t))
end
f:close()
print("Dump done: " .. filename .. " | Created by Scontra (inazumalife.com)")
