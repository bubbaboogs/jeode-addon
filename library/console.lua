---@meta

---@class console
---A class containing functions for interacting with the console window.
console = {}

---Shows the console window.
function console.show() end

---Hides the console window.
function console.hide() end

---Sets the title of the console window.
---@param title string The title to set for the console window
function console.setTitle(title) end

---Writes a message to the console without a newline.
---@param message string The message to write to the console
function console.write(message) end

---Writes a message to the console with a newline.
---@param message string The message to write to the console
function console.writeLine(message) end

---Clears the console window.
function console.clear() end

---Reads a line of input from the console. Note that this will block the main thread until input is received, so use with caution.
---@return string The line of input read from the console
function console.read() end

return console