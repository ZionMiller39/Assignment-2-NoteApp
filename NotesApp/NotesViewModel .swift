import Foundation
import SwiftUI
import Combine


class NotesViewModel: ObservableObject {
    
    @AppStorage("SavedNotes") private var savedNotesData: Data = Data()
    
    @Published var notes: [Note] = [] {
        didSet {
            saveNotes()
        }
    }
    
    init() {
        loadNotes()
    }
    
    // MARK: - Add Note
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    // MARK: - Update Note
    func updateNote(note: Note, newTitle: String, newContent: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].title = newTitle
            notes[index].content = newContent
        }
    }
    
    // MARK: - Toggle Completion
    func toggleCompletion(for note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isCompleted.toggle()
        }
    }
    
    // MARK: - Delete Note
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    // MARK: - Save Notes
    private func saveNotes() {
        if let encoded = try? JSONEncoder().encode(notes) {
            savedNotesData = encoded
        }
    }
    
    // MARK: - Load Notes
    private func loadNotes() {
        if let decoded = try? JSONDecoder().decode([Note].self, from: savedNotesData) {
            notes = decoded
        }
    }
}
