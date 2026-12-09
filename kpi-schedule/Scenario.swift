//
//  Scenario.swift
//  kpi-schedule
//
//  Edited by Maksym on 09.12.2026.
//

import Foundation

func printItems(_ items: [any ScheduleItem]) {
    for (index, item) in items.enumerated() {
        print("  \(index + 1). \(item.getDetails())")
    }
}

// перегляд розкладу > зміна параметрів > фільтрація > optional
func runScenario(_ week: [DailySchedule]) {
    print("=== Scenario: weekly schedule ===")

    // Вивід розкладу по днях
    week.forEach { $0.printDailySchedule() }
    
    // додавання уроку і зміна його властивостей
    print("\n--- Add and update lesson ---")
    if let thursday = week.first(where: {$0.dayOfWeek == "Thursday"}) {
        thursday.addLesson(Lesson(subjectName: "AMO", teacher: "Popov A. I.", type: .practice, room: "18-110"))
        thursday.printDailySchedule()
        thursday.lessons[0].room = "18-120" // замінили аудиторію
        thursday.printDailySchedule()
    }

    // Фільтрація за типом пари
    print("\n--- Only lectures ---")
    let lectures = week.flatMap { $0.getLessons(by: .lecture) }
    printItems(lectures)

    // Безпечне розгортання optional
    print("\n--- Links ---")
    for day in week {
        if let lesson = day.firstLessonWithLink(),
           let link = lesson.link,
           let url = URL(string: link) {
            print("  \(day.dayOfWeek): \(lesson.subjectName) -> \(url)")
        } else {
            print("  \(day.dayOfWeek): no link")
        }
    }
}
