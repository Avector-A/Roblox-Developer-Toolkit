--!strict

return function()
	describe("PlayerSort", function()
		local PlayerSort = require(game:GetService("ReplicatedStorage").RobloxDeveloperToolkit.PlayerSort)

		it("sorts a copy by name without changing the input", function()
			local players = {
				{ Name = "Zed", UserId = 3 },
				{ Name = "alpha", UserId = 2 },
				{ Name = "Alpha", UserId = 1 },
			} :: any

			local sorted = PlayerSort.Sort(players)
			expect(sorted[1].UserId).to.equal(1)
			expect(sorted[2].UserId).to.equal(2)
			expect(sorted[3].Name).to.equal("Zed")
			expect(players[1].Name).to.equal("Zed")
		end)
	end)
end
