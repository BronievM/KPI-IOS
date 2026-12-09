//
//  Models.swift
//  kpi-schedule
//
//  Edited by Maksym on 09.12.2026.
//

import Foundation

protocol ScheduleItem {
    var id: UUID { get }
    func getDetails() -> String
}


enum LessonType: String {
    case lecture = "Lecture"
    case practice = "Practice"
    case lab = "Lab work"
}

enum WeekType: String {
    case first = "First week"
    case second = "Second week"
}

struct Lesson: ScheduleItem {
    let id: UUID
    var subjectName: String
    var teacher: String
    var type: LessonType
    var room: String?
    var isOnline: Bool
    var link: String?

    init(subjectName: String, teacher: String, type: LessonType,
         room: String? = nil, isOnline: Bool = false, link: String? = nil) {
        self.id = UUID()
        self.subjectName = subjectName
        self.teacher = teacher
        self.type = type
        self.room = room
        self.isOnline = isOnline
        self.link = link
    }

    func getLocation() -> String {
        room ?? (isOnline ? "Online" : "Unknown")
    }

    func getDetails() -> String {
        "[\(type.rawValue)] \(subjectName) | Teacher: \(teacher) | Location: \(getLocation())"
    }
}

class DailySchedule {
    let dayOfWeek: String
    let weekType: WeekType
    var lessons: [Lesson]

    init(dayOfWeek: String, weekType: WeekType) {
        self.dayOfWeek = dayOfWeek
        self.weekType = weekType
        self.lessons = []
    }

    func addLesson(_ lesson: Lesson) {
        lessons.append(lesson)
    }

    func getLessons(by type: LessonType) -> [Lesson] {
        lessons.filter { $0.type == type }
    }

    func firstLessonWithLink() -> Lesson? {
        lessons.first { $0.link != nil }
    }

    func printDailySchedule() {
        print("\n\(dayOfWeek) (\(weekType.rawValue))")

        if lessons.isEmpty {
            print("  Chill!!")
        } else {
            printItems(lessons)
        }
    }
}
