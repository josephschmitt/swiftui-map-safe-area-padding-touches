# SwiftUI Map ignores touches where safeAreaPadding insets it

A SwiftUI `Map` with `.safeAreaPadding(.leading, 400)` draws the map across its whole frame, but doesn't respond to touches in the 400pt strip the padding insets. Nothing covers that strip.

The padding is there to keep the map's content (its centering, logo, and controls) clear of a panel beside it, as Apple Maps does on iPad. Here the panel is a sheet placed at the leading edge, 400pt wide, lowered to an 88pt detent with background interaction enabled. Most of its column shows the map, but the map can't be dragged there.

## Steps

Run the app on an iPad, or in the iPad simulator (seen on iPadOS 27.2).

1. With **Leading padding** on, drag the map above the lowered sheet, inside its 400pt column. **The map doesn't move.**
2. Drag the map to the right of the column. It pans.
3. Turn **Leading padding** off, and repeat step 1. The map pans.
4. Turn **Leading padding** back on and **Sheet** off, and drag in the leading 400pt. **The map doesn't move.** The sheet plays no part.

## Expected

The map responds to touches everywhere it's drawn. The padding should move the map's content, not change where it can be touched.

## Also tried

All of these behave the same way:

- `.safeAreaInset(edge: .leading) { Color.clear.frame(width: 400) }`
- `.safeAreaPadding(.leading, 400)` on a container around the `Map`
- `.safeAreaPadding(.leading, 400).ignoresSafeArea()`

Built with Xcode 27.2 and the iOS 27.2 SDK.
