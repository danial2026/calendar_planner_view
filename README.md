# Calendar Planner View

A customizable daily calendar planner view with time-based events and Material 3 design

[![Live Demo](https://img.shields.io/badge/Live%20Demo-View%20Online-blue?logo=flutter)](https://calendar-planner-view.pages.dev/)

## Live Demo

<div align="center">

✨ **Try the Interactive Demo!** ✨  
Explore all features and customization options:

[![Open Live Demo](https://img.shields.io/badge/Open%20Live%20Demo-Click%20Here-blue?style=for-the-badge&logo=flutter)](https://calendar-planner-view.pages.dev/)

</div>

## Screenshots

| ![View Toggle Demo](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/view-toggle-demo.jpg) | ![Custom List Builder Demo](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/custom-list-builder-demo.jpg) |
|------------------------------------|------------------------------------|

| ![Dropdown All View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/jp-dropdown-all-view.jpg) | ![Dropdown Meeting View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/jp-dropdown-meeting-view.jpg) |
|------------------------------------|------------------------------------|

| ![Dropdown Select View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/jp-dropdown-select-view.jpg) | ![Select Date](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/jp-select-date.jpg) |
|------------------------------------|------------------------------------|

| ![Month View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/basic-month-view.jpg) | ![Week View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/basic-week-view.jpg) |
|------------------------------------|------------------------------------|

| ![Select Date](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/select-date.jpg) | ![Multi Theme](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/select-theme.jpg) |
|------------------------------------|------------------------------------|

| ![Multi Column Month View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/multi-column-month-view.jpg) | ![Multi Column Week View](https://raw.githubusercontent.com/danial2026/calendar_planner_view/main/assets/multi-column-week-view.jpg) |
|------------------------------------|------------------------------------|

## Features

* Time-based daily calendar view
* Month and week view modes
* Customizable event display
* Custom list builder for complete event layout control
* Material 3 design support
* Customizable theme support
* Customizable date picker
* Dropdown styling customization
* Sticky time labels
* Event dot indicators, with customizable default, selected and today dot colors
* Multi-column layout support
* Responsive design
* Theme-aware styling
* Event loading overlay
* Customizable modal date picker header (icons, icon sizes, icon colors, title)
* Jalali (Solar Hijri) calendar support with correct month lengths, leap years and Persian digits
* Localization support (custom month/weekday names, RTL layouts)

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  calendar_planner_view: any
```

## Usage

```dart
import 'package:calendar_planner_view/calendar_planner_view.dart';

// Basic usage
CalendarPlannerView(
  events: myEvents,
  onEventTap: (event) => print('Event tapped: $event'),
  datePickerPosition: DatePickerPosition.top,
  showCurrentTimeIndicator: true,
)

// Advanced usage with customization
CalendarPlannerView(
  events: myEvents,
  onEventTap: (event) => print('Event tapped: $event'),
  datePickerPosition: DatePickerPosition.modal,
  showCurrentTimeIndicator: true,
  startHour: 8,
  endHour: 20,
  showDayTitle: true,
  enableViewToggle: true,
  initialView: CalendarViewType.week,
  dotColor: Colors.blue,
  modalBackgroundColor: Colors.white,
  modalTitleStyle: TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
  ),
)

// Toggle between list view (default) and timeline view modes
CalendarPlannerView(
  events: myEvents,
  selectedDate: DateTime.now(),
  datePickerPosition: DatePickerPosition.top,
  enableViewToggle: true,
  showListView: false, // Toggle to timeline view mode
  listBuilder: (context, events, selectedDate) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Events for ${selectedDate.day}/${selectedDate.month}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final event = events[index];
              return Card(
                child: ListTile(
                  title: Text(event.title),
                  subtitle: Text('${event.startTime.hour}:${event.startTime.minute.toString().padLeft(2, '0')}'),
                  leading: CircleAvatar(backgroundColor: event.color),
                  onTap: () => print('Custom event tap: ${event.title}'),
                ),
              );
            },
            childCount: events.length,
          ),
        ),
      ],
    );
  },
)

// Use default list view without custom builder (default behavior)
CalendarPlannerView(
  events: myEvents,
  // showListView: true is default, no need to specify
  datePickerPosition: DatePickerPosition.top,
  onEventTap: (event) => print('Event tapped: ${event.title}'),
)

// Use timeline view (opt-in)
CalendarPlannerView(
  events: myEvents,
  showListView: false, // Switch to traditional timeline view
  datePickerPosition: DatePickerPosition.top,
  startHour: 8,
  endHour: 18,
  onEventTap: (event) => print('Event tapped: ${event.title}'),
)

// Jalali (Persian) calendar with RTL layout
CalendarPlannerView(
  events: myEvents,
  isJalali: true, // Real Jalali month grid; defaults to Persian names
  datePickerPosition: DatePickerPosition.top,
  todayLabel: 'امروز',
  tomorrowLabel: 'فردا',
  yesterdayLabel: 'دیروز',
  onEventTap: (event) => print('Event tapped: ${event.title}'),
  onDateChanged: (date) => print('Selected: $date'),
)

// Jalali utilities are exported for custom formatting
final (year, month, day) = JalaliUtils.fromDate(DateTime.now());
print('${JalaliUtils.monthNames[month - 1]} ${JalaliUtils.toPersianDigits(year)}');
```

### Modal Customization

When `datePickerPosition: DatePickerPosition.modal` is used, the modal header can be customized:

```dart
CalendarPlannerView(
  events: myEvents,
  datePickerPosition: DatePickerPosition.modal,
  modalTitle: 'Select Date',
  modalTitleIcon: Icons.calendar_today,        // Title logo icon
  modalTitleIconWidget: null,                  // Or supply a custom widget
  modalTitleIconSize: 18,                      // Defaults to modalIconSize
  modalIconSize: 18,                           // Base icon size for header icons
  modalTodayIcon: Icons.today,                 // Today button icon
  modalTodayIconWidget: null,                  // Or supply a custom widget
  modalTodayIconSize: 18,
  modalTodayIconColor: Colors.blue,
  modalTitleStyle: TextStyle(fontWeight: FontWeight.bold),
  modalTodayButtonStyle: ButtonStyle(),
  modalTodayButtonTextStyle: TextStyle(),
  modalShowCloseButton: true,
)

// Customize event dot colors
CalendarPlannerView(
  events: myEvents,
  dotColor: Colors.blue,          // Regular day dots
  selectedDotColor: Colors.white, // Dots on the selected day (defaults to white)
  todayDotColor: Colors.blue,     // Dots on today
  dotSize: 5.0,
  eventDotShape: EventDotShape.circle,
)
```

## Live Demo

Check out the [live demo](https://calendar-planner-view.pages.dev/) to see the calendar planner view in action.

## Dependencies

* Flutter SDK
* intl: ^0.20.2
* table_calendar: ^3.2.0
* flutter_hooks: ^0.21.2

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License - see the LICENSE file for details
