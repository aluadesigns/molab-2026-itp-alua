import SwiftUI
import Playgrounds

struct ContentView: View {
    @State
    private var reminders = Reminder.examples
    
//    @State var opacity = 1.0
    @State
    private var isAddReminderOptionPresented = false
    
    private func showAddReminderView(){
        isAddReminderOptionPresented.toggle()
    }
    
    var body: some View {
        List($reminders) { $reminder in
            HStack{
                Image(systemName: reminder.check
                      ? "largecircle.fill.circle"
                      : "circle")
                .imageScale(.large)
                .foregroundColor(reminder.check ? .gray : .black)
                
                .onTapGesture {
                    withAnimation{
                    reminder.check.toggle()                                            }
                }
//                .opacity(opacity)
//                .animation(.linear(duration: 1), value: opacity)
                Text(reminder.task)
                    .foregroundStyle(reminder.check ? .gray : .black)
                    
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
} //for preview

