import 'package:flutter/material.dart';

// 1 Understanding the Concept of State in Flutter
// Task 1 -> done
// Task 2
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({super.key, required this.productName, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(productName),
        subtitle: Text('\$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}


// Task 3
class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Icon(_isLiked ? Icons.favorite : Icons.favorite_border);
  }
}


// Task 4
class InteractiveLikeButton extends StatefulWidget {
  const InteractiveLikeButton({super.key});

  @override
  State<InteractiveLikeButton> createState() => _InteractiveLikeButtonState();
}

class _InteractiveLikeButtonState extends State<InteractiveLikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
      child: Icon(_isLiked ? Icons.favorite : Icons.favorite_border),
    );
  }
}


// Task 5
class UsernameForm extends StatefulWidget {
  const UsernameForm({super.key});

  @override
  State<UsernameForm> createState() => _UsernameFormState();
}

class _UsernameFormState extends State<UsernameForm> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          onChanged: (value) {
            setState(() {
              _userName = value;
            });
          },
        ),
        SizedBox(height: 10),
        Text('Username: $_userName'),
      ],
    );
  }
}



// 2 Utilizing setState for Simple State Management
// Task 1 -> done
// Task 2
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(child: Text('$_counter', style: const TextStyle(fontSize: 40))),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _incrementCounter, child: const Icon(Icons.add)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: _decrementCounter, child: const Icon(Icons.remove)),
        ],
      ),
    );
  }
}


// Task 3
class VisibilityPage extends StatefulWidget {
  const VisibilityPage({super.key});
  @override
  State<VisibilityPage> createState() => _VisibilityPageState();
}

class _VisibilityPageState extends State<VisibilityPage> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toggle Visibility')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isVisible) const Text('Hello World', style: TextStyle(fontSize: 30)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _toggleVisibility, child: const Text('Toggle')),
          ],
        ),
      ),
    );
  }
}


// Task 4
class ListPage extends StatefulWidget {
  const ListPage({super.key});
  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    setState(() {
      _items.add(_controller.text);
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _controller),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _addItem, child: const Text('Add')),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) => ListTile(title: Text(_items[index])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// Task 5
class ColorBoxPage extends StatefulWidget {
  const ColorBoxPage({super.key});
  @override
  State<ColorBoxPage> createState() => _ColorBoxPageState();
}

class _ColorBoxPageState extends State<ColorBoxPage> {
  Color _boxColor = Colors.grey;

  void _changeColor(Color color) {
    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Box')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 200, height: 200, color: _boxColor),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () => _changeColor(Colors.red), child: const Text('Red')),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: () => _changeColor(Colors.green), child: const Text('Green')),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: () => _changeColor(Colors.blue), child: const Text('Blue')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



// 3 Lifting State Up (choose only 1 task; the remaining is optional)
// Task 1 -> done
// Task 2
class NameManager extends StatefulWidget {
  const NameManager({super.key});
  @override
  State<NameManager> createState() => _NameManagerState();
}

class _NameManagerState extends State<NameManager> {
  String _name = "Guest";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Greeting')),
      body: Center(child: Greeting(name: _name)),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({required this.name, super.key});

  @override
  Widget build(BuildContext context) {
    return Text('Hello, $name', style: const TextStyle(fontSize: 30));
  }
}


// Task 3
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});
  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;

  void _updateCelsius(String value) {
    setState(() {
      _celsius = double.tryParse(value) ?? 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CelsiusInput(onChanged: _updateCelsius),
            const SizedBox(height: 20),
            FahrenheitDisplay(celsius: _celsius),
          ],
        ),
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const CelsiusInput({required this.onChanged, super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(labelText: 'Celsius'),
      onChanged: onChanged,
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;
  const FahrenheitDisplay({required this.celsius, super.key});

  @override
  Widget build(BuildContext context) {
    final fahrenheit = celsius * 9 / 5 + 32;
    return Text('Fahrenheit: ${fahrenheit.toStringAsFixed(2)}', style: const TextStyle(fontSize: 24));
  }
}


// Task 4
class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});
  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  double _satisfaction = 5.0;

  String get _message {
    if (_satisfaction < 3) return 'Awful';
    if (_satisfaction < 7) return 'Okay';
    return 'Great!';
  }

  void _updateSatisfaction(double value) {
    setState(() {
      _satisfaction = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Survey')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Slider(
              value: _satisfaction,
              min: 0,
              max: 10,
              onChanged: _updateSatisfaction,
            ),
            Text(_message, style: const TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}


// Task 5
class Grandparent extends StatefulWidget {
  const Grandparent({super.key});
  @override
  State<Grandparent> createState() => _GrandparentState();
}

class _GrandparentState extends State<Grandparent> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prop Drilling')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Counter: $_counter', style: const TextStyle(fontSize: 30)),
          Parent(counter: _counter, onIncrement: _increment),
        ],
      ),
    );
  }
}

class Parent extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  const Parent({required this.counter, required this.onIncrement, super.key});

  @override
  Widget build(BuildContext context) {
    return Child(onIncrement: onIncrement);
  }
}

class Child extends StatelessWidget {
  final VoidCallback onIncrement;
  const Child({required this.onIncrement, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onIncrement, child: const Text('Increment'));
  }
}




// 4 Advanced State Management with Provider
// Task 1 -> done
// Task 2
import 'package:provider/provider.dart';

class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;

  void promoteToAdmin() {
    _username = "Admin";
    notifyListeners();
  }
}

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      body: Center(
        child: Consumer<UserModel>(
          builder: (context, user, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Username: ${user.username}', style: const TextStyle(fontSize: 24)),
              ElevatedButton(onPressed: user.promoteToAdmin, child: const Text('Make Admin')),
            ],
          ),
        ),
      ),
    );
  }
}


// Task 3
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterModel>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: Text('${counter.count}', style: const TextStyle(fontSize: 40)),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: counter.increment, child: const Icon(Icons.add)),
          const SizedBox(height: 10),
          FloatingActionButton(onPressed: counter.decrement, child: const Icon(Icons.remove)),
          const SizedBox(height: 10),
          FloatingActionButton(onPressed: counter.reset, child: const Icon(Icons.refresh)),
        ],
      ),
    );
  }
}


// Task 4
class ThemeModel extends ChangeNotifier {
  bool isDarkMode = false;

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }
}

class ThemeSwitcherApp extends StatelessWidget {
  const ThemeSwitcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, _) => MaterialApp(
        theme: themeModel.isDarkMode ? ThemeData.dark() : ThemeData.light(),
        home: ThemeScreen(),
      ),
    );
  }
}

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Switcher')),
      body: Center(
        child: Switch(
          value: themeModel.isDarkMode,
          onChanged: (_) => themeModel.toggleTheme(),
        ),
      ),
    );
  }
}


// Task 5
class TodoListModel extends ChangeNotifier {
  final List<String> tasks = [];

  void addTask(String task) {
    tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: controller),
            ElevatedButton(
              onPressed: () {
                Provider.of<TodoListModel>(context, listen: false).addTask(controller.text);
                controller.clear();
              },
              child: const Text('Add Task'),
            ),
            Expanded(
              child: Consumer<TodoListModel>(
                builder: (context, todo, _) => ListView.builder(
                  itemCount: todo.tasks.length,
                  itemBuilder: (context, index) => ListTile(
                    title: Text(todo.tasks[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => todo.removeTask(index),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}