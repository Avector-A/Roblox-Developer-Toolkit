--!strict

return function()
	describe("Cleanup", function()
		local Cleanup = require(game:GetService("ReplicatedStorage").RobloxDeveloperToolkit.Cleanup)

		it("releases callbacks in reverse order and can be reused", function()
			local cleaner = Cleanup.new()
			local calls = {}

			cleaner:Add(function()
				table.insert(calls, "first")
			end)
			cleaner:Add(function()
				table.insert(calls, "second")
			end)
			cleaner:Clean()

			expect(calls[1]).to.equal("second")
			expect(calls[2]).to.equal("first")
			cleaner:Add(function()
				table.insert(calls, "third")
			end)
			cleaner:Destroy()
			expect(calls[3]).to.equal("third")
		end)

		it("removes an item without releasing it", function()
			local cleaner = Cleanup.new()
			local released = false
			local callback = function()
				released = true
			end

			cleaner:Add(callback)
			expect(cleaner:Remove(callback)).to.equal(true)
			cleaner:Clean()
			expect(released).to.equal(false)
		end)
	end)
end
