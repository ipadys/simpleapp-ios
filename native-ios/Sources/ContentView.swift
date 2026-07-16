import SwiftUI

struct ContentView: View {
    @State private var count = 0
    @State private var notes: [String] = []
    @State private var newNote = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                counterSection
                Divider()
                notesSection
            }
            .padding()
            .navigationTitle("SimpleApp")
        }
    }

    private var counterSection: some View {
        VStack(spacing: 16) {
            Text("\(count)")
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .foregroundStyle(.tint)
                .contentTransition(.numericText())
                .animation(.snappy, value: count)

            HStack(spacing: 16) {
                Button {
                    count -= 1
                } label: {
                    Label("Меньше", systemImage: "minus.circle.fill")
                }
                .buttonStyle(.bordered)

                Button {
                    count = 0
                } label: {
                    Label("Сброс", systemImage: "arrow.counterclockwise")
                }
                .buttonStyle(.bordered)
                .tint(.gray)

                Button {
                    count += 1
                } label: {
                    Label("Больше", systemImage: "plus.circle.fill")
                }
                .buttonStyle(.borderedProminent)
            }
            .labelStyle(.iconOnly)
            .font(.title2)
        }
        .padding(.top, 16)
    }

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Заметки")
                .font(.headline)

            HStack {
                TextField("Новая заметка", text: $newNote)
                    .textFieldStyle(.roundedBorder)
                Button("Добавить") {
                    let trimmed = newNote.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard !trimmed.isEmpty else { return }
                    notes.insert(trimmed, at: 0)
                    newNote = ""
                }
                .buttonStyle(.borderedProminent)
                .disabled(newNote.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }

            if notes.isEmpty {
                Text("Пока пусто — добавьте первую заметку")
                    .foregroundStyle(.secondary)
                    .font(.footnote)
            } else {
                List {
                    ForEach(notes, id: \.self) { note in
                        Text(note)
                    }
                    .onDelete { indexSet in
                        notes.remove(atOffsets: indexSet)
                    }
                }
                .listStyle(.plain)
            }
        }
    }
}

#Preview {
    ContentView()
}
