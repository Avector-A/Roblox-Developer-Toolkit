--!strict

return function()
	describe("ViewportScale", function()
		local ViewportScale = require(game:GetService("ReplicatedStorage").RobloxDeveloperToolkit.ViewportScale)

		it("fits both dimensions and clamps the result", function()
			local scale = ViewportScale.Calculate(Vector2.new(800, 600), Vector2.new(1600, 900), 0.5, 2)
			expect(scale).to.equal(0.5)
		end)

		it("uses the default maximum on a larger viewport", function()
			local scale = ViewportScale.Calculate(Vector2.new(4000, 3000), Vector2.new(1000, 750))
			expect(scale).to.equal(1.5)
		end)
	end)
end
