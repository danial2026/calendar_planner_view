import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'blocs/theme_bloc.dart';
import 'demos/basic_demo.dart';
import 'demos/multi_column_demo.dart';
import 'demos/custom_turkish_events_demo.dart';
import 'demos/custom_japanese_events_demo.dart';
import 'demos/custom_persian_events_demo.dart';
import 'demos/theme_demo.dart';
import 'demos/compact_demo.dart';
import 'demos/minimal_demo.dart';
import 'demos/custom_list_builder_demo.dart';
import 'demos/calendar_view_only_demo.dart';
import 'demos/minimal_calendar_list_demo.dart';
import 'demos/view_toggle_demo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc(),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Calendar Planner View Demo',
            theme: _buildTheme(state.theme, false),
            darkTheme: _buildTheme(state.theme, true),
            themeMode: state.theme.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const HomePage(),
          );
        },
      ),
    );
  }

  ThemeData _buildTheme(AppTheme theme, bool isDark) {
    final seedColor = theme.seedColor;
    final brightness = isDark ? Brightness.dark : Brightness.light;

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
        primary: seedColor,
        secondary: seedColor.withAlpha(204),
        tertiary: seedColor.withAlpha(153),
        surface: isDark ? Colors.grey[900]! : Colors.grey[50]!,
        error: Colors.red,
      ),
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? Colors.grey[900] : Colors.white,
        foregroundColor: isDark ? Colors.white : Colors.black,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        backgroundColor: isDark ? Colors.grey[900] : Colors.white,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;

    final listView = MediaQuery.of(context).size.width > 760 ||
        MediaQuery.of(context).size.width < 470;

    if (width < 320) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Calendar Planner View Demo'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 48,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  'Device Not Supported',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.error,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'This app requires a minimum screen width of 320 pixels.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final demos = [
      (
        title: 'View Toggle Demo',
        description: 'Switch between timeline and list view modes',
        icon: Icons.swap_horiz,
        route: const ViewToggleDemo(),
      ),
      (
        title: 'Minimal Calendar List Demo',
        description: 'Simple calendar with basic event list',
        icon: Icons.event_note,
        route: const MinimalCalendarListDemo(),
      ),
      (
        title: 'Calendar View Only Demo',
        description: 'Clean calendar view with custom event cards',
        icon: Icons.view_agenda,
        route: const CalendarViewOnlyDemo(),
      ),
      (
        title: 'Custom List Builder Demo',
        description: 'Calendar with custom list builder for events display',
        icon: Icons.list,
        route: const CustomListBuilderDemo(),
      ),
      (
        title: 'Custom Turkish Events Demo',
        description: 'Calendar with custom event styling and interactions',
        icon: Icons.event,
        route: const CustomTurkishEventsDemo(),
      ),
      (
        title: 'Custom Japanese Events Demo',
        description: 'Calendar with custom event styling and interactions',
        icon: Icons.event,
        route: const CustomJapaneseEventsDemo(),
      ),
      (
        title: 'Custom Persian Events Demo',
        description:
            'Jalali (Solar Hijri) calendar with Farsi UI and RTL layout',
        icon: Icons.calendar_month,
        route: const CustomPersianEventsDemo(),
      ),
      (
        title: 'Basic Demo',
        description: 'Simple calendar view with basic events',
        icon: Icons.calendar_today,
        route: const BasicDemo(),
      ),
      (
        title: 'Multi-Column Demo',
        description: 'Calendar with multiple columns for different event types',
        icon: Icons.view_column,
        route: const MultiColumnDemo(),
      ),
      (
        title: 'Theme Demo',
        description: 'Calendar with different theme variations',
        icon: Icons.palette,
        route: const ThemeDemo(),
      ),
      (
        title: 'Compact Demo',
        description: 'Compact calendar view with rounded events',
        icon: Icons.view_compact,
        route: const CompactDemo(),
      ),
      (
        title: 'Minimal Demo',
        description: 'Minimal design with custom time slots',
        icon: Icons.format_list_bulleted,
        route: const MinimalDemo(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar Planner View Demo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Package info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calendar Planner View',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A customizable daily calendar planner view with time-based events and Material 3 design.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        FilledButton.icon(
                          onPressed: () => _launchUrl(
                              'https://pub.dev/packages/calendar_planner_view'),
                          icon: const Icon(Icons.public),
                          label: const Text('pub.dev'),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          onPressed: () => _launchUrl(
                              'https://github.com/danial2026/calendar_planner_view'),
                          icon: const Icon(Icons.code),
                          label: const Text('GitHub'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Demo pages
            Text(
              'Demo Pages',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            listView
                ? ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: demos.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final demo = demos[index];
                      return _DemoCard(
                        title: demo.title,
                        description: demo.description,
                        icon: demo.icon,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => demo.route),
                        ),
                      );
                    },
                  )
                : GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                    childAspectRatio: 0.75,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    children: [
                      _DemoCard(
                        title: 'View Toggle Demo',
                        description:
                            'Switch between timeline and list view modes',
                        icon: Icons.swap_horiz,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ViewToggleDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Minimal Calendar List Demo',
                        description: 'Simple calendar with basic event list',
                        icon: Icons.event_note,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const MinimalCalendarListDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Calendar View Only Demo',
                        description:
                            'Clean calendar view with custom event cards',
                        icon: Icons.view_agenda,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CalendarViewOnlyDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Custom List Builder Demo',
                        description:
                            'Calendar with custom list builder for events display',
                        icon: Icons.list,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CustomListBuilderDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Custom Turkish Events Demo',
                        description:
                            'Calendar with custom event styling and interactions',
                        icon: Icons.event,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CustomTurkishEventsDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Custom Japanese Events Demo',
                        description:
                            'Calendar with custom event styling and interactions',
                        icon: Icons.event,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CustomJapaneseEventsDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Custom Persian Events Demo',
                        description:
                            'Jalali (Solar Hijri) calendar with Farsi UI and RTL layout',
                        icon: Icons.calendar_month,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CustomPersianEventsDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Basic Demo',
                        description: 'Simple calendar view with basic events',
                        icon: Icons.calendar_today,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const BasicDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Multi-Column Demo',
                        description:
                            'Calendar with multiple columns for different event types',
                        icon: Icons.view_column,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const MultiColumnDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Theme Demo',
                        description: 'Calendar with different theme variations',
                        icon: Icons.palette,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ThemeDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Compact Demo',
                        description:
                            'Compact calendar view with rounded events',
                        icon: Icons.view_compact,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CompactDemo()),
                        ),
                      ),
                      _DemoCard(
                        title: 'Minimal Demo',
                        description: 'Minimal design with custom time slots',
                        icon: Icons.format_list_bulleted,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const MinimalDemo()),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  const _DemoCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final listView = MediaQuery.of(context).size.width > 760 ||
        MediaQuery.of(context).size.width < 470;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(
            minHeight: listView ? 120 : 280,
          ),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                theme.colorScheme.surface,
                theme.colorScheme.surface.withAlpha(26),
              ],
            ),
          ),
          child: listView
              ? Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        size: 28,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            description,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      size: 24,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        size: 28,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'View Demo',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
