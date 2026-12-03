//Created by Alua Amangeldikyzy
//

import SwiftUI
import CalendarView

struct ContentView: View {
    @State private var isSheetPresented = false
//    CalendarView(selection: $selectedDates)

    
    var body: some View {
        VStack {
            
            CalendarView()
                .padding(50)

                .fontDesign(.monospaced)
            Button("Show Sheet") {
                isSheetPresented.toggle()
            }
            .sheet(isPresented: $isSheetPresented) {
                SheetView()
            }
            
        }
    }
    
    struct SheetView: View {
        @Environment(\.dismiss) var dismiss
        var body: some View {
            VStack {
                Text("This is a sheet view")
                    .font(.title)
                
                Button("Dismiss") {
                    dismiss()
                }
            }
        }
    }
}

// Define a calendar view delegate.
//class CalendarViewDelegate: NSObject, UICalendarViewDelegate {
//    
//    var calendarView: UICalendarView? = nil
//    var decorations: [Date?: UICalendarView.Decoration]
//    
//    override init() {
//        // Create the date components for Valentine's day that
//        // contain the calendar, year, month, and day.
//        let valentinesDay = DateComponents(
//            calendar: Calendar(identifier: .gregorian),
//            year: 2024,
//            month: 2,
//            day: 14
//        )
//        
//        // Create a calendar decoration for Valentine's day.
//        let heart = UICalendarView.Decoration.image(
//            UIImage(systemName: "heart.fill"),
//            color: UIColor.red,
//            size: .large
//        )
//        
//        decorations = [valentinesDay.date: heart]
//    }
//    
//    // Return a decoration (if any) for the specified day.
//    func calendarView(_ calendarView: UICalendarView, decorationFor dateComponents: DateComponents) -> UICalendarView.Decoration? {
//        // Get a copy of the date components that only contain
//        // the calendar, year, month, and day.
//        let day = DateComponents(
//            calendar: dateComponents.calendar,
//            year: dateComponents.year,
//            month: dateComponents.month,
//            day: dateComponents.day
//        )
//        
//        // Return any decoration saved for that date.
//        return decorations[day.date]
//    }
//}



    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    } //for preview

