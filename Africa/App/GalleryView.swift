import SwiftUI

struct GalleryView: View {
    var animals: [AnimalModel] = load("animals")
    @State private var sliderValue: Double = 0.0
    @State var columns: [GridItem] = [
        GridItem(.flexible()), GridItem(.flexible()),
    ]
    @State private var selectedAnimal: String = "lion"

    var body: some View {
        NavigationStack {
            ScrollView {
                Image(selectedAnimal).resizable().scaledToFit().clipShape(
                    Circle()
                ).overlay {
                    Circle().stroke(Color.accent, lineWidth: 5)
                }
                Slider(value: $sliderValue, in: 0...3, step: 1).onChange(
                    of: sliderValue
                ) {
                    columns = Array(
                        repeating: GridItem(.adaptive(minimum: 120)),
                        count: Int(sliderValue) + 1
                    )
                }
                .padding()
                LazyVGrid(
                    columns: columns,
                    spacing: 10
                ) {
                    ForEach(animals.shuffled()) { animal in
                        Image(animal.image)
                            .resizable()
                            .scaledToFit()
                            .clipShape(
                                Circle()
                            ).overlay {
                                Circle().stroke(Color.accent, lineWidth: 2)
                            }.onTapGesture {
                                selectedAnimal = animal.image
                            }
                    }
                    .padding(.horizontal)

                }.padding()
            }.navigationBarTitle("Photos", displayMode: .inline)
        }
    }
}
#Preview {
    GalleryView()
}
