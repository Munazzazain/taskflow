import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/presentation/widgets/common/empty_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/dashboard/daily_productivity_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/dashboard/greeting_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/dashboard/motivational_quote_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/dashboard/stats_card_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/tasks/task_list_item_widget.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';
import 'package:taskflow_pro/screens/profile/profile_screen.dart';
import 'package:taskflow_pro/screens/settings/settings_screen.dart';
import 'package:taskflow_pro/screens/task/all_tasks_screen.dart';
import 'package:taskflow_pro/screens/task/task_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const _DashboardScreen(),
    const AllTasksScreen(),
    const ProfileScreen(),
    const SettingsScreen(),
  ];

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onTabTapped(int index) {
    _pageController.jumpToPage(index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _screens,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const TaskFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
        shape: const CircleBorder(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () => _onTabTapped(0),
              color: _currentIndex == 0
                  ? Theme.of(context).primaryColor
                  : Colors.grey,
            ),
            IconButton(
              icon: const Icon(Icons.task),
              onPressed: () => _onTabTapped(1),
              color: _currentIndex == 1
                  ? Theme.of(context).primaryColor
                  : Colors.grey,
            ),
            const SizedBox(width: 40), // The space for the FAB
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () => _onTabTapped(2),
              color: _currentIndex == 2
                  ? Theme.of(context).primaryColor
                  : Colors.grey,
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () => _onTabTapped(3),
              color: _currentIndex == 3
                  ? Theme.of(context).primaryColor
                  : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardScreen extends StatelessWidget {
  const _DashboardScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GreetingWidget(),
              const SizedBox(height: 24),
              const MotivationalQuoteWidget(),
              const SizedBox(height: 24),
              const StatsCardWidget(),
              const SizedBox(height: 24),
              const DailyProductivityWidget(),
              const SizedBox(height: 24),
              Text(
                'Recent Tasks',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Consumer<TaskProvider>(
                builder: (context, taskProvider, child) {
                  return taskProvider.tasks.isEmpty
                      ? const EmptyWidget()
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: taskProvider.tasks.length > 5
                              ? 5
                              : taskProvider.tasks.length,
                          itemBuilder: (context, index) {
                            final task = taskProvider.tasks[index];
                            return TaskListItemWidget(task: task);
                          },
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
