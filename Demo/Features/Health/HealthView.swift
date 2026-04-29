import SwiftUI

struct CalorieEntry: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let calories: Int
    let description: String
}

struct HealthView: View {
    @State private var entries: [CalorieEntry] = []
    @State private var showingImagePicker = false
    @State private var inputImage: UIImage?
    @State private var showingCalorieInput = false
    @State private var tempCalories = ""
    @State private var tempDescription = ""

    var totalCaloriesToday: Int {
        let today = Calendar.current.startOfDay(for: Date())
        return entries.filter { Calendar.current.isDate($0.date, inSameDayAs: today) }.reduce(0) { $0 + $1.calories }
    }

    var body: some View {
        NavigationView {
            VStack {
                Text("Daily Calories: \(totalCaloriesToday)")
                    .font(.largeTitle)
                    .padding()

                List {
                    ForEach(entries.filter { Calendar.current.isDate($0.date, inSameDayAs: Date()) }) { entry in
                        HStack {
                            Text(entry.description)
                            Spacer()
                            Text("\(entry.calories) cal")
                        }
                    }
                    .onDelete(perform: deleteEntry)
                }

                Button(action: { showingImagePicker = true }) {
                    Label("Take Photo of Food", systemImage: "camera")
                        .font(.title2)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding()
            }
            .navigationTitle("Health")
            .sheet(isPresented: $showingImagePicker, onDismiss: {
                if inputImage != nil {
                    showingCalorieInput = true
                }
            }) {
                ImagePicker(image: $inputImage)
            }
            .alert("Enter Calories", isPresented: $showingCalorieInput, actions: {
                TextField("Calories", text: $tempCalories)
                    .keyboardType(.numberPad)
                TextField("Description", text: $tempDescription)
                Button("Add") {
                    if let cal = Int(tempCalories), !tempDescription.isEmpty {
                        let entry = CalorieEntry(date: Date(), calories: cal, description: tempDescription)
                        entries.append(entry)
                        saveEntries()
                    }
                    tempCalories = ""
                    tempDescription = ""
                    inputImage = nil
                }
                Button("Cancel", role: .cancel) {
                    tempCalories = ""
                    tempDescription = ""
                    inputImage = nil
                }
            }, message: {
                Text("Photo taken! Enter the estimated calories.")
            })
            .onAppear {
                loadEntries()
            }
        }
    }

    private func deleteEntry(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
        saveEntries()
    }

    private func saveEntries() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: "calorieEntries")
        }
    }

    private func loadEntries() {
        if let data = UserDefaults.standard.data(forKey: "calorieEntries"),
           let decoded = try? JSONDecoder().decode([CalorieEntry].self, from: data) {
            entries = decoded
        }
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.presentationMode) var presentationMode

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .camera
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                parent.image = uiImage
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

struct HealthView_Previews: PreviewProvider {
    static var previews: some View {
        HealthView()
    }
}