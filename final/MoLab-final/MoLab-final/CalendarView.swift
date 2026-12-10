//
//  Calendar.swift
//  Created by Alua Amangeldikyzy on 12/5/26.
//

import SwiftUI
import Playgrounds
import Foundation

struct CalendarView: View {
    let columns = Array(repeating: GridItem( .flexible()), count: 7)
    let calendar = Calendar.current
    let today = Date()
    @State var currentMonth = Date()
    @State var periodDays: Set<Date> = []
    
    let accentColor = Color(red: 255/255, green: 0/255, blue: 247/255)
    let backgroundColor = Color(red: 245/255, green: 245/255, blue: 245/255)
    
    //////////////////////////////////////////////////////
    
    var body: some View {
        VStack{
            HStack{
                Button{
                changeMonth(by: -1)
                    
                }label: {
                    Image(systemName: "chevron.left")
                        .accentColor(accentColor)
                        .fontWeight(.semibold)

                }
                VStack{
                    Text(currentMonth, format: .dateTime.month(.wide))
                        .font(.system(size: 30))
                    Text(currentMonth, format: .dateTime.year())
                }
                .padding()
                Button{
                    changeMonth(by: 1)
                    
                }label: {
                    Image(systemName: "chevron.right")
                        .accentColor(accentColor)
                        .fontWeight(.semibold)
                        
                }
                    
            }
            .padding(60)
            
            LazyVGrid(columns: columns){
                ForEach(["Mon", "Tue", "Wed", "Thr", "Fri", "Sat", "Sun"], id: \.self){ dayofweek in
                    Text(dayofweek)
                        .font(.system(size: 15, weight: .semibold))
                }
            }
            
            
            LazyVGrid(columns: columns){
            
                let monthDays = calDays(for: currentMonth)
                ForEach(monthDays.indices, id: \.self) { i in
                    if let date = monthDays[i] {
                        let today = calendar.isDateInToday(date)
                        Text("\(calendar.component(.day, from: date))")
                            .frame(height: 70)
                            .font(.system(size: 30))
                            .background{
                                if periodDays.contains(date) {
                                    Circle()
                                        .fill(accentColor.opacity(0.6))
                                        .frame(width: 50, height: 50)
                                }
                                
                                if today {
                                    Circle()
                                        .stroke(lineWidth: 2)
                                        .frame(width: 50, height: 50)
                                }
                            
                            }
                            .onTapGesture {
                                periodMark(on: date)
                            }
                    } else {
                        Color.clear
                    }
                }
            }
        Spacer()
        }
        .padding(30)
        .background(backgroundColor)
        
    }
    
    //////////////////////////////////////////////////////
    
    //calendar days (where to start and end)
    func calDays(for month: Date) -> [Date?]{
        guard let monthStartandEnd = calendar.dateInterval(of: .month, for: month), //get the interval between each month
              let dayRange = calendar.range(of: .day, in: .month, for: month) //get the range of dates in each month
                else {
            return []
        }
        let weekday = calendar.component(.weekday, from: monthStartandEnd.start) //get what weekday it is for the first day of the month
//        print(weekday)
//        print(monthStartandEnd.start)
        let nilN = (weekday + 5) % 7
        var days: [Date?] = Array(repeating: nil, count: nilN)
        for dayN in dayRange{
            let date = calendar.date(byAdding: .day, value: dayN - 1, to: monthStartandEnd.start) //getting each day
            days.append(date)
        }
        
        return days
    }
    
    
    //for the chevron buttons
    func changeMonth(by amount: Int) {
        currentMonth = calendar.date(byAdding: .month, value: amount, to: currentMonth) ?? currentMonth
    }
    
    //period days add and remove
    func periodMark(on date: Date) {
        let day = calendar.startOfDay(for: date)

        if periodDays.contains(day) {
            periodDays.remove(day)
        } else {
            periodDays.insert(day)
        }
    }
    
}

#Preview {
    CalendarView()
}
