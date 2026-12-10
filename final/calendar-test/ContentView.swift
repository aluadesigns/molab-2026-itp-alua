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
//            .fontDesign(.monospaced)
            .padding(50)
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


    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    } //for preview

