//
//  reminder.swift
//  Make-it-so
//
//  Created by Alua Amangeldikyzy on 11/11/26.
//
import Foundation

struct Reminder: Identifiable {
    var id = UUID()
    var task: String
    var check: Bool = false
}

extension Reminder {
    static let examples = [ //static variables are set and initiaized befire it runs the view
        Reminder(task: "feed my dog", check: true ),
        Reminder(task: "document my project"),
        Reminder(task: "get groceries"),
        Reminder(task: "plan my week")
    ]
}

