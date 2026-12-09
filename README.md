# KPI Schedule App (Practical 1)

Мобільний iOS-застосунок для перегляду розкладу в КПІ. Показує пари на тиждень по днях, розрізняє їх за типами, відображає викладачів та аудиторії, а для онлайн-пар дозволяє одразу відкрити посилання.

---

* **Xcode:** 15.3
* **Мінімальна версія iOS:** 17.4
* **Тег для перевірки:** `practical-1-fix`

---

## Користувач і сценарії
**Користувачем є студент КПІ**, якому потрібно швидко бачити розклад і переходити на онлайн-пару.

**Сценарії:**
1. Переглянути розклад на тиждень по днях.
2. Додати пару в день і змінити її аудиторію.
3. Відфільтрувати пари за типом (лекція / практика / лаб).
4. Показати посилання на онлайн-пари (якщо вони є).

**Сутності:** `Lesson` (заняття), `DailySchedule` (розклад на день).

## Реалізація
| Конструкція | Файл | Де |
|---|---|---|
| `protocol` | `Models.swift` | `ScheduleItem`; використовується у `printItems(_:)` (`Scenario.swift`) |
| `enum` | `Models.swift` | `LessonType`, `WeekType` |
| `struct` | `Models.swift` | `Lesson` |
| `class` | `Models.swift` | `DailySchedule` |
| `let` / `var` | `Models.swift` | `let id`, `var room` та ін. |
| Властивості, методи | `Models.swift` | `getLocation()`, `getDetails()`, `addLesson(_:)`, `getLessons(by:)` |
| `init` | `Models.swift` | `Lesson.init`, `DailySchedule.init` |
| Колекції, цикли | `Scenario.swift`, `Models.swift` | `runScenario`, `printDailySchedule` |
| Optional, `if let`, `??` | `Models.swift`, `Scenario.swift`, `ContentView.swift` | `room`, `link`, `firstLessonWithLink()` |
| Умовні конструкції | `Models.swift` | `printDailySchedule` (порожній день) |

## Інтерфейс (`ContentView.swift`)
- `NavigationView` + `List`, дні розбиті на `Section`.
- Окрема картка пари `LessonRowView`; уся картка клікабельна, а якщо є посилання, спрацьовує `@Environment(\.openURL)`.
- Порожній день показує `Chill!!`.

## Чому struct / class
- `Lesson` - **struct**: це дані, які копіюються незалежно. 
- `DailySchedule` - **class**: контейнер, який змінюється й може мати кілька посилань на себе (семантика посилання). `addLesson` змінює об'єкт без `mutating`.
- `LessonType`, `WeekType` — **enum**: скінченна множина варіантів без «магічних» рядків.
- `ScheduleItem` — **protocol**: `printItems` залежить від можливостей типу, а не від конкретного типу.

## Як перевірити сценарій
1. Запустіть застосунок (`Cmd + R`).
2. Відкрийте консоль Xcode (`Cmd + Shift + Y`). Має з'явитися `=== Scenario: weekly schedule ===`, розклад по днях (Tuesday: `Chill!!`), список лише лекцій і посилання по днях.
3. На екрані: розклад по днях; клік по парі з іконкою посилання відкриває URL.

## Інструкція з запуску
1. Клонуйте репозиторій і перейдіть на тег `practical-1-fix`.
2. Відкрийте `kpi-schedule.xcodeproj` у Xcode.
3. Оберіть симулятор (наприклад, iPhone 15).
4. Натисніть **Run** (`Cmd + R`).
