---@meta

---@class task
task = {}

---Yields the current thread for at least 'duration' seconds (default 0). Returns the elapsed time in seconds.
---@param duration number
---@return number secondsElapsed
function task.wait(duration) end

---Spawns `toSpawn` as a new thread and resumes it immediately with the given args
---@param ... function toSpawn
---@return thread newThread
function task.spawn(...) end

---Schedules `toDelay` to run after `duration` seconds with the given args
---@param duration number
---@param ... function | thread toDelay
---@return thread newThread
function task.delay(duration, ...) end

---Cancels a thread created by task.delay or task.onFrame
---@param thread thread
function task.cancel(thread) end

---Registers a function that is called every frame with the delta time in seconds
---@param listener function -- Im gonna be honest I have no idea how to properly document this
---@return thread thread
function task.onFrame(listener) end 

return task