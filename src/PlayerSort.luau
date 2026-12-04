--!strict

local PlayerSort = {}

-- Returns a new array sorted by case-insensitive player name, then UserId.
-- The input array is not modified.
function PlayerSort.Sort(players: { Player }): { Player }
	local sorted = table.clone(players)
	table.sort(sorted, function(left: Player, right: Player): boolean
		local leftName = string.lower(left.Name)
		local rightName = string.lower(right.Name)

		if leftName == rightName then
			return left.UserId < right.UserId
		end

		return leftName < rightName
	end)
	return sorted
end

return PlayerSort
