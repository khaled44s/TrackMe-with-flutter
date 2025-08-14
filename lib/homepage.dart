
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:track_me/habit.dart';
import 'package:track_me/habit_database.dart';
import 'package:track_me/habit_tile.dart';
import 'package:track_me/habit_util.dart';
import 'package:track_me/my_drawer.dart';
import 'package:track_me/my_heat_map.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    Provider.of<HabitDatabase>(context, listen: false).readHabits();

    super.initState();
  }

  final TextEditingController textController = TextEditingController();

  void checkHabitOnOff(bool? value, Habit habit) {
    if (value != null) {
      context.read<HabitDatabase>().updateHabitCompletion(habit.id, value);
    }
  }

  void createNewHabit() {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textController,
          decoration: InputDecoration(
            hintText: "Add new habit",
          ),
        ),
        
        actions: [
          MaterialButton(
            onPressed: () {
              String newHabitName = textController.text;

              context.read<HabitDatabase>().addHabit(newHabitName);

              Navigator.pop(context);

              textController.clear();
            },
            child: Text('SAVE'),
          ),

          MaterialButton(
            onPressed: () {
              Navigator.pop(context);

              textController.clear();
            },
            child: Text('CANCEL'),
          ),
        ],
      )
    );
  }


  void editHabitBox(Habit habit) {
    textController.text = habit.name;

    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textController,
        ),
        actions: [
          MaterialButton(
            onPressed: () {
              String newHabitName = textController.text;
              context.read<HabitDatabase>().updateHabitName(habit.id, newHabitName);
              Navigator.pop(context);
              textController.clear();
            },
            child: Text('SAVE'),
          ),

          MaterialButton(
            onPressed: () {
              Navigator.pop(context);
              textController.clear();
            },
            child: Text('CANCEL'),
          ),
        ],
      ),
    );
  }


  void deleteHabitBox(Habit habit) {

    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text('Want to delete?'),
        actions: [
          MaterialButton(
            onPressed: () {
              context.read<HabitDatabase>().deleteHabit(habit.id);
              Navigator.pop(context);
              textController.clear();
            },
            child: Text('DELETE'),
          ),

          MaterialButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('CANCEL'),
          ),
          
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: MyDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewHabit,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.tertiary,
        child: const Icon(Icons.add),
      ),

      body: ListView(
        children: [
          _buildHeatMap(),

          _buildHabitList(),
        ],
      ),
    );
  }


  Widget _buildHeatMap() {
    final habitDatabase = context.watch<HabitDatabase>();
    List<Habit>currentHabits = habitDatabase.currentHabits;

    return FutureBuilder<DateTime?>(
      future: habitDatabase.getFirstLaunchDate(),
      builder: (context, snapshot) {
        if(snapshot.hasData) {
          return MyHeatMap(
            datasets: prepHeatMapDataset(currentHabits), 
            startDate: snapshot.data!,
          );
        }
        else{
          return Container();
        }
      }
    );
  }

  
  Widget _buildHabitList() {
    final habitDatabase = context.watch<HabitDatabase>();
    List<Habit> currentHabits = habitDatabase.currentHabits;
    return ListView.builder(
      itemCount: currentHabits.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final habit = currentHabits[index];
        bool isCompletedToday = isHabitCompletedToday(habit.completeDays);

        return HabitTile(
          isCompleted: isCompletedToday, 
          text: habit.name, 
          onChanged: (value)=> checkHabitOnOff(value, habit),
          editHabit: (context) => editHabitBox(habit),
          deleteHabit: (context) => deleteHabitBox(habit),
        );
      },
    );
  }

}



