import SwiftUI

struct AddReminderView: View {
    @State
    private var reminder = Reminder(task: "")
    
    @Environment(\.dismiss)
    private var dismiss
    
    var onCommit: (_ reminder: Reminder) -> Void
    
    private func commit(){
        onCommit(reminder)
        dismiss()
    }
    
    var body: some View {
        NavigationStack{
            Form {
                TextField("Title", text: $reminder.task)
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(action: {}){
                        Text("Add")
                    }
                }
            }
        }
    }
    
    struct AddReminderView_Previews: PreviewProvider {
        static var previews: some View {
            AddReminderView { reminder in
                print("You added a new reminder titled \(reminder.task)")
            }
        }
    } //preview allow
    //
}
