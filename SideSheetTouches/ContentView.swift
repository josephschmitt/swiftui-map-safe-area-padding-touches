import MapKit
import SwiftUI

/// Reproduces a SwiftUI `Map` ignoring touches in the part of it that `.safeAreaPadding`
/// insets, even though the map is drawn there and nothing covers it.
///
/// Here the padding keeps the map's content clear of a sheet beside it, as Apple Maps
/// does on iPad. With the sheet lowered to its 88pt detent, most of its 400pt column shows
/// the map, but the map can't be dragged there.
///
/// 1. With "Leading padding" on, drag the map above the lowered sheet, inside its column:
///    nothing happens.
/// 2. Drag the map to the right of the column: it pans.
/// 3. Turn "Leading padding" off and repeat step 1: the map pans.
///
/// The sheet isn't needed: with it hidden, the map still ignores touches in its leading
/// 400pt while the padding is on.
struct ContentView: View {
  @State private var detent = PresentationDetent.height(88)
  @State private var padsLeadingEdge = true
  @State private var showsSheet = true

  var body: some View {
    insetMap
      .overlay(alignment: .topTrailing) {
        VStack(alignment: .trailing) {
          Toggle("Leading padding", isOn: $padsLeadingEdge)
          Toggle("Sheet", isOn: $showsSheet)
        }
        .fixedSize()
        .padding()
        .background(.regularMaterial, in: .rect(cornerRadius: 16))
        .padding()
      }
      .sheet(isPresented: $showsSheet) {
        Text("Sheet")
          .presentationDetents([.height(88), .medium, .large], selection: $detent)
          .presentationPlacement(.leading)
          .presentationSizing(FixedWidth())
          .presentationBackgroundInteraction(.enabled(upThrough: .large))
          .interactiveDismissDisabled()
      }
  }
}

extension ContentView {
  private var map: some View {
    Map(initialPosition: .region(MKCoordinateRegion(
      center: CLLocationCoordinate2D(latitude: 42.3314, longitude: -83.0458),
      latitudinalMeters: 20_000,
      longitudinalMeters: 20_000
    )))
  }

  /// The map, with its content kept clear of the sheet's column, as Apple Maps does on
  /// iPad. `.safeAreaInset(edge: .leading)`, padding a container instead, and following
  /// the padding with `.ignoresSafeArea()` all behave the same way.
  private var insetMap: some View {
    map.safeAreaPadding(.leading, padsLeadingEdge ? 400 : 0)
  }
}

/// A sheet 400pt wide, as tall as its detent.
struct FixedWidth: PresentationSizing {
  func proposedSize(for root: PresentationSizingRoot, context: PresentationSizingContext) -> ProposedViewSize {
    ProposedViewSize(width: 400, height: nil)
  }
}
