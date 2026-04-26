---@meta

---@class file
---A class containing functions for interacting with the file system.
file = {}

---@param path string The path to the file to read
---@return string content The content of the file at the specified path
function file.read(path) end

---@param path string The path to the file to write to
---@param content string The content to write to the file
function file.write(path, content) end

---@param path string The path to the file to append to
---@param content string The content to append to the file
function file.append(path, content) end

---@param path string The path to the folder to list the contents of
---@return table contents A table of the names of the files and folders in the specified folder
function file.list(path) end

---@param path string The path to the file to check
---@return boolean True if the path points to a file, false otherwise
function file.isFile(path) end

---@param path string The path to the folder to check
---@return boolean True if the path points to a folder, false otherwise
function file.isFolder(path) end

---@param path string The path to the folder to create
function file.makeFolder(path) end

---@param path string The path to the folder to delete
function file.deleteFolder(path) end

---@param path string The path to the file to delete
function file.deleteFile(path) end

return file