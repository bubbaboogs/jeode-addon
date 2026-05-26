--- @meta

---@class jeode
---A class containing functions for interacting with the Jeode mod framework.
jeode = {}

---@return string version The currently installed version of Jeode
---Returns the currently installed version of Jeode
function jeode.getVersion() end

---@return string[] An array of all mod ids
---Returns an array of all currently loaded mods' ids
function jeode.getMods() end

---@param modId string The ID of the mod to get the info of
---@return {id: string, name: string, author: string, version: string, gameVersion: string, root: string} | nil modInfo The mod info for the specified mod ID, or nil if not found
---Returns the mod info for the specified mod ID, or nil if not found
function jeode.getModInfo(modId) end

---@param name string The name of the global to register
---@param value any The class of the global to register
---Registers globals accessible by scripts ran in MSM’s Lua environment
function jeode.registerGlobal(name, value) end

---@param modId string The ID of the mod to run the function as
---@param func function() The function to run as the mod
---Runs the specified function as if it were ran by the specified mod. Useful when writing lua in xml or original lua files and you need access to mod specific functions. Currently the only real use case is detecting your mods folder, but more will come later.
function jeode.runAsMod(modId, func) end

---Sandboxed to the mods directory, e.g. require("json") loads mods/x/json.lua
---@param modulePath string The path to the module to load relative to this mod's directory
---@return any
function require(modulePath) end

---Accessible by all mods
---@class shared<any, any>: { [any]: any }
shared = {}

return jeode