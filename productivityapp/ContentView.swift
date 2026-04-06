import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    @State private var showAddTask = false
    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(items) { item in
                            TaskCardView(item: item)
                        }
                    }
                    .padding()
                }
                VStack {
                    Spacer()

                    Button {
                        showAddTask = true
                    } label: {
                        Text("+ Tambah Task")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .padding()
                    }
                }
            }
            .navigationTitle("My Tasks")
        }
        .sheet(isPresented: $showAddTask) {
            NavigationStack {
                VStack {
                    TextField("Masukkan task...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                        .padding()

                    Spacer()
                }
                .navigationTitle("Tambah Task")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Batal") {
                            showAddTask = false
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Simpan") {
                            addItem()
                            showAddTask = false
                        }
                    }
                }
            }
        }
    }

    private func addItem() {
        guard !newTaskTitle.isEmpty else { return }

        withAnimation {
            let newItem = Item(title: newTaskTitle, timestamp: Date())
            modelContext.insert(newItem)
            newTaskTitle = ""
        }
    }
}

#Preview {
    ContentView()
}
