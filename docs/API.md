# API reference

## Cleanup

`Cleanup.new()` creates a cleaner. `Add(item)` accepts an `Instance`, `RBXScriptConnection`, or zero-argument callback and returns that item. `Remove(item)` removes the most recently added matching item without releasing it. `Clean()` releases current items in reverse addition order and leaves the cleaner reusable. `Destroy()` cleans once and makes later additions release immediately.

Each release is protected with `pcall`; failures are reported with `warn` and do not stop remaining cleanup. Instances are destroyed, connections are disconnected, and callbacks are invoked. Arbitrary objects with `Destroy` methods and promise-like values are not supported.

## ViewportScale

`ViewportScale.Calculate(viewportSize, referenceSize, minimumScale?, maximumScale?)` returns the smaller of the width and height ratios, clamped to the given range. Defaults are `0.75` and `1.5`. Both sizes must have positive dimensions, the minimum must be positive, and the maximum must not be below the minimum. The function does not observe camera changes or modify UI instances.

## PlayerSort

`PlayerSort.Sort(players)` returns a cloned array ordered by lowercased `Player.Name`, then ascending `Player.UserId` when names compare equally. It does not query the `Players` service or change the input array.
