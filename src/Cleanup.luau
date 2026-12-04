--!strict

local Cleanup = {}
Cleanup.__index = Cleanup

type CleanupTask = () -> ()
type CleanupItem = Instance | RBXScriptConnection | CleanupTask

export type Cleaner = typeof(setmetatable({
	_items = {} :: { CleanupItem },
	_destroyed = false,
}, Cleanup))

local function release(item: CleanupItem)
	local itemType = typeof(item)
	if itemType == "RBXScriptConnection" then
		(item :: RBXScriptConnection):Disconnect()
	elseif itemType == "Instance" then
		(item :: Instance):Destroy()
	else
		(item :: CleanupTask)()
	end
end

function Cleanup.new(): Cleaner
	return setmetatable({
		_items = {},
		_destroyed = false,
	}, Cleanup) :: Cleaner
end

-- Adds an Instance, connection, or zero-argument cleanup callback.
-- If this cleaner has already been destroyed, the item is released immediately.
function Cleanup.Add(self: Cleaner, item: CleanupItem): CleanupItem
	if self._destroyed then
		local ok, err = pcall(release, item)
		if not ok then
			warn("Cleanup item failed: " .. tostring(err))
		end
		return item
	end

	table.insert(self._items, item)
	return item
end

-- Removes the most recently added matching item without releasing it.
function Cleanup.Remove(self: Cleaner, item: CleanupItem): boolean
	for index = #self._items, 1, -1 do
		if self._items[index] == item then
			table.remove(self._items, index)
			return true
		end
	end
	return false
end

-- Releases current items in reverse addition order. The cleaner remains reusable.
function Cleanup.Clean(self: Cleaner)
	local items = self._items
	self._items = {}

	for index = #items, 1, -1 do
		local ok, err = pcall(release, items[index])
		if not ok then
			warn("Cleanup item failed: " .. tostring(err))
		end
	end
end

-- Releases current items and prevents future items from being retained.
function Cleanup.Destroy(self: Cleaner)
	if self._destroyed then
		return
	end

	self._destroyed = true
	self:Clean()
end

return Cleanup
