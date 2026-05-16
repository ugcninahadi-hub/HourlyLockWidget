import WidgetKit
import SwiftUI

struct HourlyTextEntry: TimelineEntry {
  let date: Date
  let text: String
}

struct HourlyLockWidgetExtension: Widget {
  let kind: String = "HourlyLockWidgetExtension"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: HourlyTextProvider()) { entry in
      HourlyLockWidgetExtensionEntryView(entry: entry)
    }
    .configurationDisplayName("Hourly Text")
    .description("Shows abcd and 1234, alternating each hour.")
    .supportedFamilies([
      .accessoryInline,
      .accessoryRectangular,
      .accessoryCircular,
    ])
  }
}

struct HourlyTextProvider: TimelineProvider {
  func placeholder(in context: Context) -> HourlyTextEntry {
    HourlyTextEntry(date: Date(), text: "abcd")
  }

  func getSnapshot(in context: Context, completion: @escaping (HourlyTextEntry) -> Void) {
    completion(currentEntry())
  }

  func getTimeline(
    in context: Context,
    completion: @escaping (Timeline<HourlyTextEntry>) -> Void
  ) {
    let calendar = Calendar.current
    let now = Date()
    var entries: [HourlyTextEntry] = [currentEntry(at: now)]

    if let nextHour = calendar.date(
      byAdding: .hour,
      value: 1,
      to: calendar.dateInterval(of: .hour, for: now)?.start ?? now
    ) {
      entries.append(currentEntry(at: nextHour))
    }

    completion(Timeline(entries: entries, policy: .atEnd))
  }

  private func currentEntry(at date: Date = Date()) -> HourlyTextEntry {
    HourlyTextEntry(date: date, text: text(for: date))
  }

  private func text(for date: Date) -> String {
    let hour = Calendar.current.component(.hour, from: date)
    return hour.isMultiple(of: 2) ? "abcd" : "1234"
  }
}

struct HourlyLockWidgetExtensionEntryView: View {
  var entry: HourlyTextEntry

  var body: some View {
    Text(entry.text)
  }
}
