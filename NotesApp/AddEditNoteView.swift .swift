import SwiftUI

struct AddEditNoteView: View {
    
    @ObservedObject var viewModel: NotesViewModel
    @Environment(\.dismiss) var dismiss
    
    var noteToEdit: Note? = nil
    
    @State private var title: String = ""
    @State private var content: String = ""
    
    var body: some View {
        Form {
            
            Section(header: Text("Title")) {
                TextField("Enter title", text: $title)
            }
            
            Section(header: Text("Content")) {
                TextEditor(text: $content)
                    .frame(height: 200)
            }
        }
        .navigationTitle(noteToEdit == nil ? "Add Note" : "Edit Note")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    
                    if let existingNote = noteToEdit {
                        viewModel.updateNote(
                            note: existingNote,
                            newTitle: title,
                            newContent: content
                        )
                    } else {
                        viewModel.addNote(title: title, content: content)
                    }
                    
                    dismiss()
                }
            }
        }
        .onAppear {
            if let existingNote = noteToEdit {
                title = existingNote.title
                content = existingNote.content
            }
        }
    }
}
