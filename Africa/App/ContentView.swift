import SwiftUI

struct ContentView: View {
    @State private var originalView = true
    private var gridImages = [
        "rectangle.grid.1x2", "circle.grid.2x2.fill", "circle.grid.3x3.fill",
    ]
    @State private var index = 0

    @State private var columns: [GridItem] = []

    var body: some View {
        NavigationStack {

            ScrollView(.vertical, showsIndicators: false) {
                if originalView {
                    // a carsoul slider
                    CoverImageView()
                    Spacer()
                    //list of the animals
                    AnimalListView()
                } else {
                    HomeGridView(columns: columns)
                }

            }.navigationBarTitle("Africa", displayMode: .large)
                .toolbar {

                    ToolbarItem {
                        Image(systemName: "checklist").foregroundStyle(
                            !originalView ? .black : .accent
                        )
                        .onTapGesture {
                            originalView = true
                        }

                    }
                    ToolbarItem {
                        Image(systemName: gridImages[index]).foregroundStyle(
                            originalView ? .black : .accent
                        ).onTapGesture {
                            originalView = false

                            index = (index + 1) % 3
                            columns = Array(
                                repeating: GridItem(
                                    .flexible()
                                ),
                                count: index + 1
                            )
                        }
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
