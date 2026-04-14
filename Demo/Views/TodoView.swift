import SwiftUI
import AVFoundation

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool = false
}

struct TodoView: View {
    @State private var todos: [TodoItem] = []
    @State private var newTitle: String = ""
    @State private var editMode: EditMode = .inactive
    @StateObject private var recognizer = SpeechRecognizer()
    @State private var showPermissionAlert = false

    var body: some View {
        NavigationView {
            List {
                Section {
                    HStack {
                        TextField("New todo", text: $newTitle)
                        Button(action: addTodo) {
                            Image(systemName: "plus.circle.fill")
                                .imageScale(.large)
                        }
                        .disabled(newTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .buttonStyle(.borderless)

                        // Microphone button
                        Button(action: toggleRecording) {
                            Image(systemName: recognizer.isRecording ? "mic.fill" : "mic")
                                .foregroundColor(recognizer.isRecording ? .red : .primary)
                                .imageScale(.large)
                        }
                        .buttonStyle(.borderless)
                        .padding(.leading, 8)
                    }
                    // Live transcript preview
                    if !recognizer.transcript.isEmpty {
                        Text(recognizer.transcript)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }
                }

                ForEach(todos) { todo in
                    HStack {
                        Button(action: { toggle(todo) }) {
                            Image(systemName: todo.isDone ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(todo.isDone ? .green : .primary)
                        }
                        .buttonStyle(.borderless)

                        Text(todo.title)
                            .strikethrough(todo.isDone)

                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
                .onDelete(perform: delete)
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Todos")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
            }
            .environment(\.editMode, $editMode)
            .alert(isPresented: $showPermissionAlert) {
                Alert(title: Text("Permissions required"), message: Text("Please enable Microphone and Speech Recognition in Settings"), dismissButton: .default(Text("OK")))
            }
            .onChange(of: recognizer.transcript) { new in
                // If not recording (meaning final), and transcript is non-empty, add as todo
                if !recognizer.isRecording {
                    let trimmed = new.trimmingCharacters(in: .whitespacesAndNewlines)
                    if !trimmed.isEmpty {
                        addTodo(title: trimmed)
                    }
                }
            }
        }
        .onAppear {
            // Optionally pre-request permissions so the first recording is smooth
            recognizer.requestAuthorization { granted in
                if !granted {
                    showPermissionAlert = true
                }
            }
        }
    }

    // MARK: - Actions
    private func addTodo() {
        addTodo(title: newTitle)
    }

    private func addTodo(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let item = TodoItem(title: trimmed)
        todos.insert(item, at: 0)
        newTitle = ""
    }

    private func toggle(_ todo: TodoItem) {
        guard let idx = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[idx].isDone.toggle()
    }

    private func delete(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }

    private func toggleRecording() {
        if recognizer.isRecording {
            recognizer.stopRecording()
        } else {
            recognizer.requestAuthorization { granted in
                DispatchQueue.main.async {
                    if granted {
                        do {
                            try recognizer.startRecording()
                        } catch {
                            print("Failed to start recording: \(error)")
                        }
                    } else {
                        showPermissionAlert = true
                    }
                }
            }
        }
    }
}

struct TodoView_Previews: PreviewProvider {
    static var previews: some View {
        TodoView()
    }
}
