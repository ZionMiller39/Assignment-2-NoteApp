import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = NotesViewModel()
    
    var body: some View {
        NavigationStack {
            
            ZStack {
                
                // Gradient Background (Customization #1)
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.2), Color.purple.opacity(0.2)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                List {
                    ForEach(viewModel.notes) { note in
                        NavigationLink(
                            destination: NoteDetailView(
                                viewModel: viewModel,
                                note: note
                            )
                        ) {
                            
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(note.title)
                                        .font(.headline)
                                        .strikethrough(note.isCompleted)
                                    
                                    Text(note.content)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                        .strikethrough(note.isCompleted)
                                }
                                
                                Spacer()
                                
                                if note.isCompleted {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                        }
                    }
                    .onDelete(perform: viewModel.deleteNote)
                }
            }
            .navigationTitle("My Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(
                        destination: AddEditNoteView(viewModel: viewModel)
                    ) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}
