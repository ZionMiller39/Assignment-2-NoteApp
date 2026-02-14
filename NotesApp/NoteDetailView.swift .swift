import SwiftUI

struct NoteDetailView: View {
    
    @ObservedObject var viewModel: NotesViewModel
    var note: Note
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text(note.title)
                .font(.largeTitle)
                .bold()
                .strikethrough(note.isCompleted)
            
            Text(note.content)
                .font(.body)
                .strikethrough(note.isCompleted)
            
            Spacer()
            
            Button(action: {
                viewModel.toggleCompletion(for: note)
            }) {
                HStack {
                    Image(systemName: note.isCompleted ? "arrow.uturn.backward.circle.fill" : "checkmark.circle.fill")
                    Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Completed")
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(note.isCompleted ? Color.orange : Color.green)
                .cornerRadius(15)
                .shadow(radius: 5)
            }
        }
        .padding()
        .navigationTitle("Note Details")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(
                    destination: AddEditNoteView(
                        viewModel: viewModel,
                        noteToEdit: note
                    )
                ) {
                    Text("Edit")
                }
            }
        }
    }
}
