# 🧠 desmume-ram-dump

![Lua 5.1](https://img.shields.io/badge/Lua-5.1-2C2D72?logo=lua&logoColor=white)
![DeSmuME](https://img.shields.io/badge/DeSmuME-Windows-0078D4)
![Nintendo DS](https://img.shields.io/badge/Nintendo-DS-E60012)
![License: MIT](https://img.shields.io/badge/license-MIT-green)

Lua script for **DeSmuME** that dumps the Nintendo DS main RAM (4 MB from `0x02000000`) to a `.bin` file.

Some games store their data at **dynamic addresses** that change between saves, so a cheat with a fixed address only works on your own save. With two RAM dumps from different saves you can find a **pointer** with TempAR and create **Action Replay cheats that work on any save**.

Made by  me (**Scontra**) for [Inazuma Life](https://inazumalife.com/en/cheats/), where you can see the full process we use to create cheats.

---

## 📋 Requirements

- 🪟 **DeSmuME for Windows** (Lua scripting isn't available on the Mac/Linux versions).
- 📦 **Lua 5.1 DLLs** from [LuaBinaries](https://sourceforge.net/projects/luabinaries/files/5.1.5/Windows%20Libraries/Dynamic/). Download the package that matches your DeSmuME version: **Win32** for 32-bit, **Win64** for 64-bit.

> [!IMPORTANT]
> It must be **Lua 5.1**. DeSmuME looks for `lua51.dll` specifically, so newer versions (5.2, 5.3, 5.4) won't work.

## ⚙️ Installation

1. Extract the LuaBinaries package and copy `lua5.1.dll` and `lua51.dll` into the **same folder as the DeSmuME executable**.
2. Put `ram_dump.lua` in that same folder.

> [!CAUTION]
> **If your package only includes `lua5.1.dll`** (common with the 64-bit version), make a copy of it and **rename the copy to `lua51.dll`**. Without this file, DeSmuME will say it can't find Lua and the script won't run.

## 🚀 Usage

1. 🎮 Open DeSmuME and load your game and save.
2. 🔎 Find the address of the value (e.g. money) with RAM Search and write it down.
3. 🛠️ Go to **Tools → Lua Scripting → New Lua Script Window**.
4. 📂 Click **Browse**, select `ram_dump.lua` and run it. The script creates a file like `dump_20261127_213015.bin` (date and time of the dump) in the DeSmuME folder.
5. 🔁 Load a different save (or restart the game), find the value's address again (it should be different) and run the script again to get the second dump.
6. 🔍 Load both dumps with their addresses into **TempAR** (Mode: *Nintendo DS*, format: *AR*) to find the pointer and generate the Action Replay code.

<!-- Optional screenshot: upload it to a docs/ folder and uncomment this line
![DeSmuME Lua Script Window](docs/lua-script-window.png)
-->

## 📖 Full guide

The complete step-by-step process (including TempAR settings) is available at **[inazumalife.com/en/cheats](https://inazumalife.com/en/cheats/#como-creamos-nuestros-cheats)**.

🇪🇸 Guía en español: [inazumalife.com/cheats](https://inazumalife.com/cheats/#como-creamos-nuestros-cheats)

## 📄 License

MIT © Scontra
