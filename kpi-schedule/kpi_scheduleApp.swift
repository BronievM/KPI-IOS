//
//  kpi_scheduleApp.swift
//  kpi-schedule
//
//  Created by Maksym Broniev on 21.09.2026.
//

import SwiftUI

@main
struct kpi_scheduleApp: App {
    private let weeklySchedule: [DailySchedule]

    init() {
        let schedule = Self.createSchedule()
        weeklySchedule = schedule
        runScenario(schedule)             // сценарій виконується при запуску
    }

    var body: some Scene {
        WindowGroup {
            ContentView(weeklySchedule: weeklySchedule)
        }
    }

    private static func createSchedule() -> [DailySchedule] {
        let monday = DailySchedule(dayOfWeek: "Monday", weekType: .first)
        monday.addLesson(Lesson(subjectName: "IOS programming", teacher: "Halytskiy D. V.",
                                type: .lecture, isOnline: true))
        monday.addLesson(Lesson(subjectName: "Databases", teacher: "Ivanenko O. P.",
                                type: .lecture, room: "18-201"))

        let tuesday = DailySchedule(dayOfWeek: "Tuesday", weekType: .first)   // порожній день

        let wednesday = DailySchedule(dayOfWeek: "Wednesday", weekType: .first)
        wednesday.addLesson(Lesson(subjectName: "IOS programming", teacher: "Halytskiy D. V.",
                                   type: .lab, isOnline: true,
                                   link: "https://github.com/BronievM/KPI-IOS"))
        let thursday = DailySchedule(dayOfWeek: "Thursday", weekType: .second)
        return [monday, tuesday, wednesday, thursday]
    }
}
