--!strict

local ViewportScale = {}

-- Calculates a uniform scale that fits a viewport relative to a reference size.
-- This function does not create or update any UI instances.
function ViewportScale.Calculate(
	viewportSize: Vector2,
	referenceSize: Vector2,
	minimumScale: number?,
	maximumScale: number?
 ): number
	local minimum = minimumScale or 0.75
	local maximum = maximumScale or 1.5

	assert(viewportSize.X > 0 and viewportSize.Y > 0, "viewportSize dimensions must be positive")
	assert(referenceSize.X > 0 and referenceSize.Y > 0, "referenceSize dimensions must be positive")
	assert(minimum > 0, "minimumScale must be positive")
	assert(maximum >= minimum, "maximumScale must be greater than or equal to minimumScale")

	local widthScale = viewportSize.X / referenceSize.X
	local heightScale = viewportSize.Y / referenceSize.Y
	return math.clamp(math.min(widthScale, heightScale), minimum, maximum)
end

return ViewportScale
