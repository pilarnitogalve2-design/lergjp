import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PythonMenuApp());
}

class PythonMenuApp extends StatelessWidget {
  const PythonMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Python Menu App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ✅ WELCOME SCREEN
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('images/python.jpg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.4)),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.code, size: 100, color: Colors.yellowAccent),
                  const SizedBox(height: 20),
                  Text(
                    'Welcome to \nPython Apps',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Created by the:\nStudents of\n(Bachelor of Science\nin Computer Science 2)\nESU - Ipil Campus',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen()),
                      );
                    },
                    icon: const Icon(Icons.code),
                    label: const Text("Enter App"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellowAccent,
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ✅ MAIN HOME SCREEN
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedPage = 'Python Home';
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  final List<String> _pages = [
    'Python Home',
    'Python Intro',
    'Python Get Started',
    'Python Syntax',
    'Python Comments',
    'Python Variables',
    'Python Data Types',
    'Python Numbers',
    'Python Casting',
    'Python Strings',
    'Python Booleans',
    'Python Operators',
    'Python Lists',
    'Python Tuples',
    'Python Sets',
    'Python If Else',
    'Python For Loops',
    'Python Arrays',
  ];

  int get _currentPageIndex => _pages.indexOf(selectedPage);

  void _goToNextPage() {
    if (_currentPageIndex < _pages.length - 1) {
      setState(() => selectedPage = _pages[_currentPageIndex + 1]);
      _scrollController.jumpTo(0);
    }
  }

  void _goToPreviousPage() {
    if (_currentPageIndex > 0) {
      setState(() => selectedPage = _pages[_currentPageIndex - 1]);
      _scrollController.jumpTo(0);
    }
  }

  void _goHome() {
    setState(() => selectedPage = 'Python Home');
    _scrollController.jumpTo(0);
  }

  void _searchPage(String query) {
    final found = _pages.firstWhere(
          (p) => p.toLowerCase().contains(query.toLowerCase()),
      orElse: () => selectedPage,
    );
    setState(() => selectedPage = found);
    _scrollController.jumpTo(0);
  }

  // ✅ Function to get an icon per page
  IconData _getPageIcon(String page) {
    switch (page) {
      case 'Python Home':
        return Icons.home;
      case 'Python Intro':
        return Icons.info_outline;
      case 'Python Get Started':
        return Icons.play_arrow;
      case 'Python Syntax':
        return Icons.code;
      case 'Python Comments':
        return Icons.comment;
      case 'Python Variables':
        return Icons.storage;
      case 'Python Data Types':
        return Icons.category;
      case 'Python Numbers':
        return Icons.pin;
      case 'Python Casting':
        return Icons.cast;
      case 'Python Strings':
        return Icons.text_fields;
      case 'Python Booleans':
        return Icons.code;
      case 'Python Operators':
        return Icons.numbers;
      case 'Python Lists':
        return Icons.list;
      case 'Python Tuples':
        return Icons.code;
      case 'Python Sets':
        return Icons.set_meal;
      case 'Python If Else':
        return Icons.compare_arrows;
      case 'Python For Loops':
        return Icons.loop;
      case 'Python Arrays':
        return Icons.data_array_sharp;
      default:
        return Icons.code;
    }
  }

  // ✅ Page builder
  Widget _basicPage({
    required String title,
    required String boxTitle,
    required String boxText,
    List<Map<String, String>>? images,
  }) {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(_getPageIcon(title), color: Colors.blue, size: 30),
              const SizedBox(width: 10),
              Text(
                title,
                style: GoogleFonts.poppins(
                    fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.yellow.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(boxTitle,
                    style: GoogleFonts.poppins(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(boxText, style: GoogleFonts.poppins(fontSize: 14)),
              ],
            ),
          ),
          if (images != null && images.isNotEmpty) ...[
            const SizedBox(height: 20),
            for (var img in images)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (img['path'] != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(img['path']!, fit: BoxFit.cover),
                    ),
                  const SizedBox(height: 10),
                  Text(img['caption'] ?? '',
                      style: GoogleFonts.poppins(fontSize: 14)),
                  const SizedBox(height: 20),
                ],
              ),
          ],
        ],
      ),
    );
  }

  // ✅ Pages with icons & content
  Widget _pythonHomePage() => _basicPage(
    title: "Python Home",
    boxTitle: "Learn Python",
    boxText:
    "Python is a popular programming language for both beginners and professionals.\n\nIt is used in web apps, AI, data science, and automation.",
    images: [
      {
        'path': 'images/tutorial.png',
        'caption': '🧩 Try it Yourself: Test your Python code instantly.'
      },
      {
        'path': 'images/tutorial2.png',
        'caption': '📁 Learn file handling with Python.'
      },
      {
        'path': 'images/tutorial3.png',
        'caption': '🌍 Python powers the web, AI, and analytics.'
      },
    ],
  );

  Widget _pythonIntroPage() => _basicPage(
    title: "Python Intro",
    boxTitle: "Introduction to Python",
    boxText:
    "Python is a popular programming language. Python was created by Guido van Rossum in 1991. It focuses on readability and simplicity.\nIt is used for web, data science, automation, scripting, and more.\n\n"
        "•It is used for:\n\n"
        "•web development (server-side),\n"
        "•software development,\n"
        "•mathematics,\n"
        "•system scripting.\n"
        "____________________________\n"
        "What can Python do?\n\n"
        "Python can be used on a server to create web applications.\n"
        "Python can be used alongside software to create workflows.\n"
        "Python can connect to database systems. It can also read and modify files.\n"
        "Python can be used to handle big data and perform complex mathematics.\n"
        "Python can be used for rapid prototyping, or for production-ready software development.\n"
        "____________________________\n"
        "Why Python?\n\n"
        "Python works on different platforms (Windows, Mac, Linux, Raspberry Pi, etc).\n"
        "Python has a simple syntax similar to the English language.\n"
        "Python has syntax that allows developers to write programs with fewer lines than some other programming languages.\n"
        "Python runs on an interpreter system, meaning that code can be executed as soon as it is written. This means that prototyping can be very quick.\n"
        "Python can be treated in a procedural way, an object-oriented way or a functional way.\n"
        "____________________________\n"
        "Good to know\n\n"
        "The most recent major version of Python is Python 3, which we shall be using in this tutorial.\n"
        "In this tutorial Python will be written in a text editor. It is possible to write Python in an Integrated Development Environment, such as Thonny, Pycharm, Netbeans or Eclipse which are particularly useful when managing larger collections of Python files.\n"
        "____________________________\n"
        "Python Syntax compared to other programming languages\n\n"
        "Python was designed for readability, and has some similarities to the English language with influence from mathematics.\n"
        "Python uses new lines to complete a command, as opposed to other programming languages which often use semicolons or parentheses.\n"
        "Python relies on indentation, using whitespace, to define scope; such as the scope of loops, functions and classes. Other programming languages often use curly-brackets for this purpose.",
    images: [
    {'path': 'images/tutorial.png', 'caption': '•This is the most basic Python program.\n'
        '•The print() function outputs text to the screen.\n'
        '•"Hello, World!" is a string literal (text enclosed in quotes).\n'
        '•When you run it, it displays:'},
    {'path': 'images/tutorial3.png', 'caption': '•The same concept: using print() to display output.\n'
        '•When executed, the result (I like pizza!) appears in the Run terminal at the bottom.\n'},
    {'path': 'images/tutorial2.png', 'caption': 'video tutorial'},
    ]
  );

  Widget _pythonGetStartedPage() => _basicPage(
    title: "Python Get Started",
    boxTitle: "Installing Python",
    boxText:
    "Many machines come with Python preinstalled.",
    images: [
      {'caption': 'To check, open a terminal and run `python --version` or `python3 --version`.'
          '\nYou can install Python from python.org or use package managers'},
      {'path': 'images/GS1.png', 'caption': 'If you find that you do not have Python installed on your computer, then you can download it for free from the following website: https://www.python.org/\n'
          'o check if you have python installed on a Linux or Mac, then on linux open the command line or on Mac open the Terminal and type:'},
      {'path': 'images/GS2.png', 'caption':'Python Quickstart\n\n'
          'Python is an interpreted programming language, this means that as a developer you write Python (.py) files in a text editor and then put those files into the python interpreter to be executed.":\n\n'
          'Lets write our first Python file, called hello.py, which can be done in any text editor:'},
      {'path': 'images/GS3.png', 'caption':'Which will write "Hello, World!" in the command line:\n\n '
          'Whenever you are done in the python command line, you can simply type the following to quit the python command line interface:' },
      {'path': 'images/GS4.png', 'caption': 'Verify installation'},
      {'path': 'images/GS5.png', 'caption': 'The Python Command Line\n\n'
          'To test a short amount of code in python sometimes it is quickest and easiest not to write the code in a file. This is made possible because Python can be run as a command line itself.'},
      {'path': 'images/GS6.png', 'caption': 'Python Version\n\n'
          'To check the Python version of the editor, you can find it by importing the sys module:'},
      {'path': 'images/GS7.png', 'caption': '•.pp\n•.pt\n✅ .py\n'
          'Correct Answer:\n'
          '✔ .py\n'
          'Explanation:\n'
          'All Python source code files must end with the .py extension.'},
    ],
  );

  Widget _pythonSyntaxPage() => _basicPage(
    title: "Python Syntax",
    boxTitle: "Syntax",
    boxText: 'Python uses indentation to define blocks. Proper indentation is essential.\nStatements end with a newline rather than a semicolon.',
    images: [
      {'path': 'images/tax1.png', 'caption': 'As we learned in the previous page, Python syntax can be executed by writing directly in the Command Line:\n\n'
          'Or by creating a python file on the server, using the .py file extension, and running it in the Command Line:'},
      {'path': 'images/tax2.png','caption': 'Python Indentation\n\n'
          'Indentation refers to the spaces at the beginning of a code line.\n\n'
          'Where in other programming languages the indentation in code is for readability only, the indentation in Python is very important.'},
      {'path': 'images/tax2.png', 'caption': 'Indentation refers to the spaces at the beginning of a code line.\n\n'
          'Where in other programming languages the indentation in code is for readability only, the indentation in Python is very important.'
          'Where in other programming languages the indentation in code is for readability only, the indentation in Python is very important.'},
      {'path': 'images/tax3.png', 'caption': 'Python will give you an error if you skip the indentation:'},
      {'path': 'images/tax4.png', 'caption': 'The number of spaces is up to you as a programmer, the most common use is four, but it has to be at least one.'},
      {'path': 'images/tax5.png', 'caption': 'You have to use the same number of spaces in the same block of code, otherwise Python will give you an error:'},
      {'path': 'images/tax6.png', 'caption': '# This is a comment. → This line is ignored by Python.\n'
          'print("Hello, World!") → This line runs and prints text on the screen.'},
    ],
  );

  Widget _pythonCommentsPage() => _basicPage(
    title: "Python Comments",
    boxTitle: "Using Comments",
    boxText:
    "Comments start with `#` and are ignored by the interpreter. Use comments to explain code and disable lines while testing.\n\n"
        "Comments can be used to explain Python code\n\n"
        "Comments can be used to make the code more readable.\n\n"
        "Comments can be used to prevent execution when testing code",
    images: [
    {'path': 'images/comm1.png', 'caption': 'Comments starts with a #, and Python will ignore them:'},
    {'path': 'images/comm2.png', 'caption': 'Comments can be placed at the end of a line, and Python will ignore the rest of the line:'},
    {'path': 'images/comm3.png', 'caption': 'Multiline Comments\n\nPython does not really have a syntax for multiline comments.'},
    {'path': 'images/comm4.png', 'caption': 'Or, not quite as intended, you can use a multiline string.\n\n'
        'Since Python will ignore string literals that are not assigned to a variable, you can add a multiline string (triple quotes) in your code, and place your comment inside it:'},
    {'path': 'images/comm5.png', 'caption': '📝 Choices:\n'
        ' 1. (Single quote'')\n'
        ' 2. // (Double forward slash)\n'
        ' 3. # (Hash symbol) ✅\n'
        ' 4. /* (Slash-asterisk)\n'
        '--------------------------\n\n'
        '✅ Correct Answer: #\n\n'
        '--------------------------\n\n'
        '💡 Explanation:\n'
        '•In Python, comments start with the # symbol.\n'
        '•Everything written after # on the same line is ignored by the Python interpreter.\n'
        '•It’s used to add notes or explanations in your code.'
    },
    ],
  );

  Widget _pythonVariablesPage() => _basicPage(
    title: "Python Variables",
    boxTitle: "Declaring Variables",
    boxText:
    "Variables store values. Python uses dynamic typing — you don't declare types explicitly.\n\nAssign with `=` and use meaningful names.\n\n"
        "____________________________\n\n"
        "Creating Variables:\n\n"
        "Python has no command for declaring a variable."
        "\n\n"
        "A variable is created the moment you first assign a value to it:",
    images: [
      {'path': 'images/var1.png', 'caption': 'Variables do not need to be declared with any particular type, and can even change type after they have been set.'},
      {'path': 'images/var2.png', 'caption': 'Casting\n\nIf you want to specify the data type of a variable, this can be done with casting.'},
      {'path': 'images/var3.png', 'caption': 'Get the Type\n\n'
          'You can get the data type of a variable with the type() function.'},
      {'path': 'images/var4.png', 'caption': 'Single or Double Quotes?\n\n'
          'String variables can be declared either by using single or double quotes:'},
      {'path': 'images/var5.png', 'caption': 'Case-Sensitive\n\n'
          'Variable names are case-sensitive.'},
      {'path': 'images/var6.png',},
      {'path': 'images/var7.png', 'caption': 'Variable Names\n\n'
          'A variable can have a short name (like x and y) or a more descriptive name (age, carname, total_volume).\n\n'
          'Rules for Python variables:\n\n'
          '•A variable name must start with a letter or the underscore character\n'
          '•A variable name cannot start with a number\n'
          '•A variable name can only contain alpha-numeric characters and underscores (A-z, 0-9, and _ )\n'
          '•Variable names are case-sensitive (age, Age and AGE are three different variables)\n'
          '•A variable name cannot be any of the Python keywords.'},
      {'path': 'images/var8.png',},
      {'path': 'images/var9.png', 'caption': 'Remember that variable names are case-sensitive'},
      {'path': 'images/var10.png', 'caption': 'Multi Words Variable Names\n\n'
          'Variable names with more than one word can be difficult to read.\n\n'
          'There are several techniques you can use to make them more readable:\n\n'
          'Camel Case\n\n'
          'Each word, except the first, starts with a capital letter:'},
      {'path': 'images/var11.png', 'caption': 'Snake Case\n\n'
          'Each word is separated by an underscore character:'},

      {'path': 'images/var12.png', 'caption': '-----------------------------------------\n\n'
          '🧩 Exercise Question\n'
          'Which is NOT a legal variable name?\n\n'
          '-----------------------------------------\n\n'
          '📝 Choices:\n'
          '1. my-var = 20 ❌\n'
          '2. my_var = 20 ✅\n'
          '3. Myvar = 20 ✅\n'
          '2. _myvar = 20 ✅\n\n'
          '-----------------------------------------\n\n'
          '🚫 Correct Answer: my-var = 20\n\n'
          '-----------------------------------------\n\n'
          '💡 Explanation:\n'
          'In Python, variable names must follow these rules:\n'
          '✅ They can contain letters (A–Z, a–z), numbers (0–9), and underscores (_)\n'
          '🚫 They cannot contain hyphens (-), spaces, or special characters\n'
          '✅ They cannot start with a number\n'
          '✅ They are case-sensitive (e.g., myVar and Myvar are different)'},
      {'path': 'images/var13.png', 'caption': 'Many Values to Multiple Variables\n\n'
          'Python allows you to assign values to multiple variables in one line:'},
      {'path': 'images/var14.png', 'caption': 'One Value to Multiple Variables\n\n'
          'And you can assign the same value to multiple variables in one line:'},
      {'path': 'images/var15.png', 'caption': 'Unpack a Collection\n\n'
          'If you have a collection of values in a list, tuple etc. Python allows you to extract the values into variables. This is called unpacking.'},
      {'path': 'images/var16.png', },
      {'path': 'images/var17.png', 'caption': 'Output Variables\n\n'
          'The print() function is often used to output variables.\n'
          'In the print() function, you output multiple variables, separated by a comma:'},
      {'path': 'images/var18.png', 'caption': 'You can also use the + operator to output multiple variables:'},
      {'path': 'images/var19.png', 'caption': 'For numbers, the + character works as a mathematical operator:'},
      {'path': 'images/var20.png', 'caption': 'The best way to output multiple variables in the print() function is to separate them with commas, which even support different data types:'},
      {'path': 'images/var21.png',},
      {'path': 'images/var22.png', 'caption': 'Global Variables\n\n'
          'Variables that are created outside of a function (as in all of the examples in the previous pages) are known as global variables.\n\n'
          'Global variables can be used by everyone, both inside of functions and outside.'},
      {'path': 'images/var23.png', 'caption': 'If you create a variable with the same name inside a function, this variable will be local, and can only be used inside the function. The global variable with the same name will remain as it was, global and with the original value.'},
      {'path': 'images/var24.png', 'caption': 'The global Keyword\n\n'
          'Normally, when you create a variable inside a function, that variable is local, and can only be used inside that function.\n\n'
          'To create a global variable inside a function, you can use the global keyword.'},
      {'path': 'images/var25.png', 'caption': 'Also, use the global keyword if you want to change a global variable inside a function.'},
      {'path': 'images/var26.png',},
      {'path': 'images/var27.png',},
      {'path': 'images/var28.png',},
    ],
  );

  Widget _pythonDataTypesPage() => _basicPage(
    title: "Python Data Types",
    boxTitle: "Built-in Data Types",
    boxText:
    "Python includes str, int, float, complex, list, tuple, dict, set, bool and more.\nUse `type()` to check an object's data type.\n\n"
        "Getting the Data Type\n\n"
        "You can get the data type of any object by using the type() function:",
    images: [
      {'path': 'images/dat1.png', 'caption': 'Setting the Data Type\n\n'
          'In Python, the data type is set when you assign a value to a variable:' },
      {'path': 'images/dat2.png'},
      {'path': 'images/dat3.png', 'caption': 'Setting the Specific Data Type\n\n'
          'If you want to specify the data type, you can use the following constructor functions:' },
      {'path': 'images/dat4.png',},
    ],
  );

  Widget _pythonNumbersPage() => _basicPage(
    title: "Python Numbers",
    boxTitle: "Python Numbers",
    boxText:
    "There are three numeric types in Python:\n\n"
        "•int\n"
        "•float\n"
        "•complex.\n"
        " Use arithmetic operators\n"
        " (+, -, *, /, //, %, **) for calculations.",
    images: [
      {'path': 'images/num1.png', 'caption': 'Variables of numeric types are created when you assign a value to them'},
      {'path': 'images/num2.png', 'caption': 'To verify the type of any object in Python, use the type() function'},
      {'path': 'images/num3.png', 'caption': 'Int\n\n'
          'Int, or integer, is a whole number, positive or negative, without decimals, of unlimited length.'},
      {'path': 'images/num4.png', 'caption': 'Float\n\n'
          'Float, or "floating point number" is a number, positive or negative, containing one or more decimals.'},
      {'path': 'images/num5.png', 'caption': 'Float can also be scientific numbers with an "e" to indicate the power of 10.'},
      {'path': 'images/num6.png', 'caption': 'Complex\n\n'
          'Complex numbers are written with a "j" as the imaginary part:'},
      {'path': 'images/num7.png',},
      {'path': 'images/num8.png', 'caption': 'Type Conversion\n\n'
          'You can convert from one type to another with the int(), float(), and complex() methods:'},
      {'path': 'images/num9.png', 'caption': 'Random Number\n\n'
          'Python does not have a random() function to make a random number, but Python has a built-in module called random that can be used to make random numbers'}
    ],
  );
  Widget _pythonCastingPage() => _basicPage(
    title: "Python Casting",
    boxTitle: "Type Conversion",
    boxText:
    "Use int(), float(), str() to convert between types. Conversions may raise exceptions if values are incompatible.",
    images: [
      {'path': 'images/cas1.png', 'caption': 'int(), float(), str()'},
      {'path': 'images/cas2.png', 'caption': 'int(), float(), str()'},
      {'path': 'images/cas3.png', 'caption': 'int(), float(), str()'},
      {'path': 'images/cas4.png', 'caption': 'int(), float(), str()'},
    ],
  );

  Widget _pythonStringsPage() => _basicPage(
    title: "Python Strings",
    boxTitle: "String Operations",
    boxText:
    "Strings in python are surrounded by either single quotation marks, or double quotation marks.\n",
    images: [
      {'path': 'images/str1.png', 'caption': '("hello" is the same as "hello" )'},
      {'path': 'images/str2.png', 'caption': 'Quotes Inside Quotes\n\n You can use quotes inside a string, as long as they dont match the quotes surrounding the string'},
      {'path': 'images/str3.png', 'caption': 'Assign String to a Variable\n\n Assigning a string to a variable is done with the variable name followed by an equal sign and the string:'},
      {'path': 'images/str4.png', 'caption': 'Multiline Strings\n\nYou can assign a multiline string to a variable by using three quotes:'},
      {'path': 'images/str5.png', 'caption': 'Or three single quotes:\n\n\nNote: in the result, the line breaks are inserted at the same position as in the code.'},
      {'caption': 'Python - Slicing Strings\n\n\nSlicing\n\nYou can return a range of characters by using the slice syntax.\n\nSpecify the start index and the end index, separated by a colon, to return a part of the string.'},
      {'path': 'images/str6.png', 'caption': 'Note: The first character has index 0.'},
      {'path': 'images/str7.png', 'caption': 'Slice From the Start\n\nBy leaving out the start index, the range will start at the first character:.'},
      {'path': 'images/str8.png', 'caption': 'Slice To the End\n\nBy leaving out the end index, the range will go to the end:'},
      {'path': 'images/str9.png', 'caption': 'Negative Indexing\n\nUse negative indexes to start the slice from the end of the string:'},
      {'path': 'images/str10.png', 'caption': 'Note: The first character has index 0.'},
    ],
  );

  Widget _pythonBooleansPage() => _basicPage(
    title: "Python Booleans",
    boxTitle: "Boolean Values",
    boxText:
    "In programming you often need to know if an expression is True or False.",
    images: [
      {'path': 'images/bool1.png', 'caption': 'You can evaluate any expression in Python, and get one of two answers, True or False.'
          '\n\nWhen you compare two values, the expression is evaluated and Python returns the Boolean answer:'},
      {'path': 'images/bool2.png', 'caption': 'When you run a condition in an if statement, Python returns True or False:'},
      {'caption': 'Evaluate Values and Variables'},
      {'path': 'images/bool3.png'},
      {'path': 'images/bool3.png', 'caption': 'The bool() function allows you to evaluate any value, and give you True or False in return,'},
      {'caption': 'Most Values are True'},
      {'path': 'images/bool4.png', 'caption': 'Almost any value is evaluated to True if it has some sort of content.'
          '\n\nAny string is True, except empty strings.\n\nAny number is True, except 0.\n\nAny list, tuple, set, and dictionary are True, except empty ones.'},
      {'path': 'images/bool5.png', 'caption': 'Some Values are False'},
      {'path': 'images/bool6.png', 'caption': 'In fact, there are not many values that evaluate to False, except empty values, such as (), [], {}, "", \n'
          'the number 0,and the value None. And of course the value False evaluates to False.'},
      {'path': 'images/bool7.png', 'caption': 'One more value, or object in this case, evaluates to False, and that is if you have an object that is made from a class with a __len__ function that returns 0 or False:'},
      {'path': 'images/bool8.png', 'caption': 'Functions can Return a Boolean\n\nYou can create functions that returns a Boolean Value:'},
      {'path': 'images/bool9.png', 'caption': 'You can execute code based on the Boolean answer of a function:'},
      {'path': 'images/bool10.png', 'caption': 'Python also has many built-in functions that return a boolean value, like the isinstance() function, which can be used to determine if an object is of a certain data type:'},
      {'path': 'images/bool11.png'},
    ],
  );

  Widget _pythonOperatorsPage() => _basicPage(
    title: "Python Operators",
    boxTitle: "Python Operators",
    boxText:
    "Operators: arithmetic, comparison, logical, assignment, membership, identity and bitwise.",
    images: [
      {'path': 'images/op1.png', 'caption': 'Operators are used to perform operations on variables and values.\n\nIn the example above, we use the + operator to add together two values:'},
      {'caption': 'Python Arithmetic Operators'},
      {'path': 'images/op2.png', 'caption': 'Arithmetic operators are used with numeric values to perform common mathematical operations:'},
      {'caption': 'Example:'},
      {'path': 'images/op3.png', 'caption': 'Here is an example using different arithmetic operators:'},
      {'caption': 'Division in Python'},
      {'path': 'images/op4.png', 'caption': 'Python has two division operators:\n\n •/ - Division (returns a float) •// - Floor division (returns an integer)'},
      {'caption': 'Example:'},
      {'path': 'images/op5.png', 'caption': 'Floor division always returns an integer.\n\nIt rounds DOWN to the nearest integer:'},
      {'caption': 'Python Assignment Operators'},
      {'path': 'images/op6.png', 'caption': 'Assignment operators are used to assign values to variables:'},
      {'path': 'images/op7.png'},
      {'caption': 'The Walrus Operator'},
      {'path': 'images/bool8.png', 'caption': 'Python 3.8 introduced the := operator, known as the "walrus operator". It assigns values to variables as part of a larger expression:'},

    ],
  );

  Widget _pythonListsPage() => _basicPage(
    title: "Python Lists",
    boxTitle: "Python Lists",
    boxText:
    "List",
    images: [
      {'path': 'images/lst1.png', 'caption': 'Lists are used to store multiple items in a single variable.\n\nLists are one of 4 built-in data types in Python used to store collections of data, the other 3 are Tuple, Set, and Dictionary, all with different qualities and usage.\n\nLists are created using square brackets:'},
      {'caption': 'List Items\n\nList items are ordered, changeable, and allow duplicate values.\n\nList items are indexed, the first item has index [0], the second item has index [1] etc.\n____________________________________________________________________________________\nOrdered\n\nWhen we say that lists are ordered, it means that the items have a defined order, and that order will not change.\n\nIf you add new items to a list, the new items will be placed at the end of the list.'},
      {'caption': 'Note: There are some list methods that will change the order, but in general: the order of the items will not change.'},
      {'caption': 'Changeable\n\nThe list is changeable, meaning that we can change, add, and remove items in a list after it has been created.'},
      {'caption': 'Allow Duplicates'},
      {'path': 'images/lst2.png', 'caption': 'Since lists are indexed, lists can have items with the same value:'},
      {'caption': 'List Length'},
      {'path': 'images/lst3.png', 'caption': 'To determine how many items a list has, use the len() function:'},
      {'caption': 'List Items - Data Types'},
      {'path': 'images/lst4.png', 'caption': 'List items can be of any data type:'},
      {'path': 'images/lst5.png', 'caption': 'A list can contain different data types:'},
      {'caption': 'type()'},
      {'path': 'images/lst6.png', 'caption': 'From Pythons perspective, lists are defined as objects with the data type list:'},
      {'caption': '<class list>'},
      {'caption': 'The list() Constructor'},
      {'path': 'images/lst7.png', 'caption': 'It is also possible to use the list() constructor when creating a new list.'},
      {'caption': 'Python Collections (Arrays)\n\nThere are four collection data types in the Python programming language:\n\n'
          '•List is a collection which is ordered and changeable. Allows duplicate members.\n'
          '•Tuple is a collection which is ordered and unchangeable. Allows duplicate members.\n'
          '•Set is a collection which is unordered, unchangeable*, and unindexed. No duplicate members.\n'
          '•Dictionary is a collection which is ordered** and changeable. No duplicate members.'},
      {'caption': '*Set items are unchangeable, but you can remove and/or add items whenever you like.\n\n**As of Python version 3.7, dictionaries are ordered. In Python 3.6 and earlier, dictionaries are unordered.'},
      {'path': 'images/lst8.png', 'caption': 'When choosing a collection type, it is useful to understand the properties of that type. Choosing the right type for a particular data set could mean retention of meaning, and, it could mean an increase in efficiency or security.'},
    ],
  );

  Widget _pythonTuplesPage() => _basicPage(
    title: "Python Tuples",
    boxTitle: "Tuples",
    boxText:
    "Tuples are used to store multiple items in a single variable.\n\nTuple is one of 4 built-in data types in Python used to store collections of data, the other 3 are List, Set, and Dictionary, all with different qualities and usage.",
    images: [
      {'path': 'images/tup1.png', 'caption': 'A tuple is a collection which is ordered and unchangeable.\n\nTuples are written with round brackets.'},
      {'caption': 'Tuple Items\n\nTuple items are ordered, unchangeable, and allow duplicate values.\n\nTuple items are indexed, the first item has index [0], the second item has index [1] etc.'
          '\n_______________________________\n'
          'Ordered\n\n'
          'When we say that tuples are ordered, it means that the items have a defined order, and that order will not change.\n'
          '_______________________________\n'
          'Unchangeable\n\n'
          'Tuples are unchangeable, meaning that we cannot change, add or remove items after the tuple has been created.'},
      {'caption': 'Allow Duplicates'},
      {'path': 'images/tup2.png', 'caption': 'Since tuples are indexed, they can have items with the same value:'},
      {'caption': 'Tuple Length'},
      {'path': 'images/tup3.png', 'caption': 'To determine how many items a tuple has, use the len() function:'},
      {'caption': 'Create Tuple With One Item'},
      {'path': 'images/tup4.png', 'caption': 'To create a tuple with only one item, you have to add a comma after the item, otherwise Python will not recognize it as a tuple.'},
      {'caption': 'Tuple Items - Data Types'},
      {'path': 'images/tup5.png', 'caption': 'Tuple items can be of any data type:'},
      {'path': 'images/tup6.png', 'caption': 'A tuple can contain different data types:'},
      {'caption': 'type()'},
      {'path': 'images/tup7.png', 'caption': 'From Pythons perspective, tuples are defined as objects with the data type (tuple)'},
      {'caption': 'The tuple() Constructor'},
      {'path': 'images/tup8.png', 'caption': 'It is also possible to use the tuple() constructor to make a tuple.'},
      {'caption': 'Python Collections (Arrays)\n\n'
          '•List is a collection which is ordered and changeable. Allows duplicate members.\n'
          '•Tuple is a collection which is ordered and unchangeable. Allows duplicate members./n'
          '•Set is a collection which is unordered, unchangeable*, and unindexed. No duplicate members.\n'
          '•Dictionary is a collection which is ordered** and changeable. No duplicate members.'},
      {'caption': '*Set items are unchangeable, but you can remove and/or add items whenever you like.\n\n**As of Python version 3.7, dictionaries are ordered. In Python 3.6 and earlier, dictionaries are unordered.'},
      {'path': 'images/tup9.png', 'caption': 'When choosing a collection type, it is useful to understand the properties of that type. Choosing the right type for a particular data set could mean retention of meaning, and, it could mean an increase in efficiency or security.'},
      {'caption': 'Python - Access Tuple Items\n\n\n'
          'Access Tuple Items'},
      {'path': 'images/tup10.png', 'caption': 'You can access tuple items by referring to the index number, inside square brackets:'},
      {'caption': 'Note: The first item has index 0.'},
      {'path': 'images/tup11.png', 'caption': 'Negative indexing means start from the end. -1 refers to the last item, -2 refers to the second last item etc.'},
      {'caption': 'Range of Indexes'},
      {'path': 'images/tup12.png', 'caption': 'You can specify a range of indexes by specifying where to start and where to end the range. When specifying a range, the return value will be a new tuple with the specified items.'},
      {'caption': 'Note: The search will start at index 2 (included) and end at index 5 (not included).'},
      {'caption': 'Remember that the first item has index 0.'},
      {'path': 'images/tup13.png', 'caption': 'By leaving out the start value, the range will start at the first item:'},
      {'path': 'images/tup14.png', 'caption': 'By leaving out the end value, the range will go on to the end of the tuple:'},
      {'caption': 'Range of Negative Indexes'},
      {'path': 'images/tup15.png', 'caption': 'Specify negative indexes if you want to start the search from the end of the tuple:'},
      {'caption': 'Check if Item Exists'},
      {'path': 'images/tup16.png', 'caption': 'To determine if a specified item is present in a tuple use the in keyword:'},
      {'path': 'images/tup16.png'},
    ],
  );

  Widget _pythonSetsPage() => _basicPage(
    title: "Python Sets",
    boxTitle: "Sets",
    boxText:
    "Sets are used to store multiple items in a single variable.\n\n"
        "Set is one of 4 built-in data types in Python used to store collections of data, the other 3 are List, Tuple, and Dictionary, all with different qualities and usage. A set is a collection which is unordered, unchangeable*, and unindexed.",
    images: [
      {'path': 'images/set1.png', 'caption': 'Sets are written with curly brackets.'},
      {'caption': '* Note: Set items are unchangeable, but you can remove items and add new items.'},
      {'caption': '*Note: Sets are unordered, so you cannot be sure in which order the items will appear.'},
      {'caption': '* Set Items\n\nSet items are unordered, unchangeable, and do not allow duplicate values.\n\n'
          '_______________________________\n'
          'Unordered\n\n'
          'Unordered means that the items in a set do not have a defined order.\n\n'
          'Set items can appear in a different order every time you use them, and cannot be referred to by index or key.\n\n'
          ' ______________________________\n'
          'Unchangeable\n\n'
          'Set items are unchangeable, meaning that we cannot change the items after the set has been created.'},
      {'caption': 'Once a set is created, you cannot change its items, but you can remove items and add new items.'},
      {'caption': 'Duplicates Not Allowed'},
      {'path': 'images/set2.png', 'caption': 'Sets cannot have two items with the same value.'},
      {'caption': 'Note: The values True and 1 are considered the same value in sets, and are treated as duplicates:'},
      {'path': 'images/set3.png'},
      {'path': 'images/set4.png', 'caption': 'Note: The values False and 0 are considered the same value in sets, and are treated as duplicates:'},
      {'caption': 'Get the Length of a Set'},
      {'path': 'images/set5.png', 'caption': 'To determine how many items a set has, use the len() function.'},
      {'caption': 'Set Items - Data Types'},
      {'path': 'images/set6.png', 'caption': 'Set items can be of any data type:'},
      {'path': 'images/set7.png', 'caption': 'A set can contain different data types:'},
      {'caption': 'type()'},
      {'path': 'images/set8.png', 'caption': 'From Pythons perspective, sets are defined as objects with the data type (set):'},
      {'caption': 'The set() Constructor'},
      {'path': 'images/set9.png', 'caption': 'It is also possible to use the set() constructor to make a set.'},
      {'caption': 'Python Collections (Arrays)\n\n'
          'There are four collection data types in the Python programming language:\n\n'
          '•List is a collection which is ordered and changeable. Allows duplicate members.\n'
          '•Tuple is a collection which is ordered and unchangeable. Allows duplicate members.\n'
          '•Set is a collection which is unordered, unchangeable*, and unindexed. No duplicate members.\n'
          '•Dictionary is a collection which is ordered** and changeable. No duplicate members.'},
      {'caption': '*Set items are unchangeable, but you can remove items and add new items.\n\n'
          '**As of Python version 3.7, dictionaries are ordered. In Python 3.6 and earlier, dictionaries are unordered.'},
      {'path': 'images/set10.png', 'caption': 'When choosing a collection type, it is useful to understand the properties of that type. Choosing the right type for a'
          'particular data set could mean retention of meaning, and, it could mean an increase in efficiency or security.'},
    ],
  );

  Widget _pythonIfElsePage() => _basicPage(
    title: "Python If Else",
    boxTitle: 'If Else',
    boxText:
    "Python supports the usual logical conditions from mathematics:\n\n"
        "•Equals: a == b\n"
        "•Not Equals: a != b\n"
        "•Less than: a < b\n"
        "•Less than or equal to: a <= b\n"
        "•Greater than: a > b\n"
        "•Greater than or equal to: a >= b\n\n"
        "These conditions can be used in several ways, most commonly in if statements and loops.\n\n"
        "An if statement is written by using the if keyword.",
    images: [
      {'path': 'images/if1.png', 'caption': 'In this example we use two variables, a and b, which are used as part of the if statement to test whether b is greater than a. As a is 33, and b is 200, we know that 200 is greater than 33, and so we print to screen that "b is greater than a".'},
      {'caption': 'How If Statements Work'},
      {'path': 'images/if2.png', 'caption': 'The if statement evaluates a condition (an expression that results in True or False). If the condition is true, the code block inside the if statement is executed. If the condition is false, the code block is skipped.'},
      {'caption': 'Indentation'},
      {'path': 'images/if3.png', 'caption': 'Python relies on indentation (whitespace at the beginning of a line) to define scope in the code. Other programming languages often use curly-brackets for this purpose.'},
      {'caption': 'Note: You can use spaces or tabs for indentation, but you must use the same amount of indentation for all statements within the same code block.'},
      {'caption': 'Multiple Statements in If Block'},
      {'path': 'images/if4.png', 'caption': 'You can have multiple statements inside an if block. All statements must be indented at the same level.'},
      {'caption': 'Using Variables in Conditions'},
      {'path': 'images/if5.png', 'caption': 'Boolean variables can be used directly in if statements without comparison operators.'},
      {'path': 'images/if6.png', 'caption': 'Python can evaluate many types of values as True or False in an if statement.\n\n'
          'Zero (0), empty strings (""), None, and empty collections are treated as False. Everything else is treated as True.\n\n'
          'This includes positive numbers (5), negative numbers (-3), and any non-empty string (even "False" is treated as True because its a non-empty string).'},
      {'caption': 'Python Elif Statement'},
      {'path': 'images/if7.png', 'caption': 'The Elif Keyword\n\n'
          'The elif keyword is Pythons way of saying if the previous conditions were not true, then try this condition".\n\n'
          'The elif keyword allows you to check multiple expressions for True and execute a block of code as soon as one of the conditions evaluates to True.'},
      {'path': 'images/if8.png', 'caption': 'In this example a is equal to b, so the first condition is not true, but the elif condition is true, so we print to screen that "a and b are equal".'},
      {'caption': 'Multiple Elif Statements\n\n'
          'You can have as many elif statements as you need. Python will check each condition in order and execute the first one that is true.'},
      {'path': 'images/if9.png', 'caption': 'In this example, the program checks each condition in order. Since score is 75, it prints "Grade: C" (the first condition that evaluates to true).'},
      {'caption': 'How Elif Works\n\n'
          'When you use elif, Python evaluates the conditions from top to bottom. As soon as it finds a condition that is true, it executes that block and skips all remaining conditions.'},
      {'caption': 'Important: Only the first true condition will be executed. Even if multiple conditions are true, Python stops after executing the first matching block.'},
      {'path': 'images/if10.png'},
      {'caption': 'When to Use Elif'},
      {'path': 'images/10.png', 'caption': 'Use elif when you have multiple mutually exclusive conditions to check. This is more efficient than using multiple separate if statements because Python stops checking once it finds a true condition.'},
      {'path': 'images/11.png'}
    ],
  );

  Widget _pythonLoopsPage() => _basicPage(
    title: "Python For Loops",
    boxTitle: "Python For Loops",
    boxText:
    "A for loop is used for iterating over a sequence (that is either a list, a tuple, a dictionary, a set, or a string).\n\n"
        "This is less like the for keyword in other programming languages, and works more like an iterator method as"
        " found in other object-orientated programming languages.\n\n"
        "With the for loop we can execute a set of statements, once for each item in a list, tuple, set etc.",
    images: [
      {'path': 'images/for1.png', 'caption': 'The for loop does not require an indexing variable to set beforehand.'},
      {'caption': 'Looping Through a String'},
      {'path': 'images/for2.png', 'caption': 'Even strings are iterable objects, they contain a sequence of characters:'},
      {'caption': 'The break Statement'},
      {'path': 'images/for3.png', 'caption': 'With the break statement we can stop the loop before it has looped through all the items:'},
      {'path': 'images/for4.png'},
      {'caption': 'The continue Statement'},
      {'path': 'images/for5.png', 'caption': 'With the continue statement we can stop the current iteration of the loop, and continue with the next:'},
      {'caption': 'The range() Function'},
      {'path': 'images/for6.png', 'caption': 'To loop through a set of code a specified number of times, we can use the range() function,\n\n'
          'The range() function returns a sequence of numbers, starting from 0 by default, and increments by 1 (by default), and ends at a specified number.:'},
      {'caption': 'Note that range(6) is not the values of 0 to 6, but the values 0 to 5.'},
      {'path': 'images/for7.png', 'caption': 'The range() function defaults to 0 as a starting value, however it is possible to specify the starting value by adding a parameter: range(2, 6), which means values from 2 to 6 (but not including 6):'},
      {'path': 'images/for8.png', 'caption': 'The range() function defaults to increment the sequence by 1, however it is possible to specify the increment value by adding a third parameter: range(2, 30, 3):'},
      {'caption': 'Else in For Loop'},
      {'path': 'images/for9.png', 'caption': 'The else keyword in a for loop specifies a block of code to be executed when the loop is finished:'},
      {'caption': 'Note: The else block will NOT be executed if the loop is stopped by a break statement.'},
      {'path': 'images/for10.png'},
      {'caption': 'Nested Loops'},
      {'path': 'images/for11.png', 'caption': 'A nested loop is a loop inside a loop.\n\n'
          'The "inner loop" will be executed one time for each iteration of the "outer loop":'},
      {'caption': 'The pass Statement'},
      {'path': 'images/for12.png', 'caption': 'for loops cannot be empty, but if you for some reason have a for loop with no content, put in the pass statement to avoid getting an error.'},
      {'path': 'images/for13.png'},
    ],
  );

  Widget _pythonArraysPage() => _basicPage(
    title: "Arrays",
    boxTitle: "What is Arrays",
    boxText:
    "An array is a special variable, which can hold more than one value at a time.\n\n"
        "If you have a list of items (a list of car names, for example), storing the cars in single variables could look like this:\n\n"
        "car1 = Ford\n"
        "car2 = Volvo\n"
        "car3 = BMW\n\n"
        "However, what if you want to loop through the cars and find a specific one? And what if you had not 3 cars, but 300?\n\n"
        "The solution is an array!\n\n"
        "An array can hold many values under a single name, and you can access the values by referring to an index number.",
    images: [
      {'path': 'images/arr1.png', 'caption': 'Arrays are used to store multiple values in one single variable:'},
      {'caption': 'Access the Elements of an Array'},
      {'path': 'images/arr2.png', 'caption': 'You refer to an array element by referring to the index number.'},
      {'path': 'images/arr3.png'},
      {'caption': 'The Length of an Array'},
      {'path': 'images/arr4.png', 'caption': 'Use the len() method to return the length of an array (the number of elements in an array).'},
      {'caption': 'Note: The length of an array is always one more than the highest array index.'},
      {'caption': 'Looping Array Elements'},
      {'path': 'images/arr5.png', 'caption': 'You can use the for in loop to loop through all the elements of an array.'},
      {'caption': 'Adding Array Elements'},
      {'path': 'images/arr6.png', 'caption': 'You can use the append() method to add an element to an array.'},
      {'caption': 'You can also use the remove() method to remove an element from the array.'},
      {'path': 'images/arr7.png'},
      {'caption': 'Note: The lists remove() method only removes the first occurrence of the specified value.'},
      {'caption': 'Array Methods'},
      {'path': 'images/arr8.png', 'caption': 'Python has a set of built-in methods that you can use on lists/arrays.'},
      {'path': 'images/arr9.png'},
      {'caption': 'Note: Python does not have built-in support for Arrays, but Python Lists can be used instead.'},
    ],
  );

  // ✅ Switch between pages
  Widget _buildPage(String page) {
    switch (page) {
      case 'Python Home':
        return _pythonHomePage();
      case 'Python Intro':
        return _pythonIntroPage();
      case 'Python Get Started':
        return _pythonGetStartedPage();
      case 'Python Syntax':
        return _pythonSyntaxPage();
      case 'Python Comments':
        return _pythonCommentsPage();
      case 'Python Variables':
        return _pythonVariablesPage();
      case 'Python Data Types':
        return _pythonDataTypesPage();
      case 'Python Numbers':
        return _pythonNumbersPage();
      case 'Python Casting':
        return _pythonCastingPage();
      case 'Python Strings':
        return _pythonStringsPage();
      case 'Python Booleans':
        return _pythonBooleansPage();
      case 'Python Operators':
        return _pythonOperatorsPage();
      case 'Python Lists':
        return _pythonListsPage();
      case 'Python Tuples':
        return _pythonTuplesPage();
      case 'Python Sets':
        return _pythonSetsPage();
      case 'Python If Else':
        return _pythonIfElsePage();
      case 'Python For Loops':
        return _pythonLoopsPage();
      case 'Python Arrays':
        return _pythonArraysPage();
      default:
        return _pythonHomePage();
    }
  }

  // ✅ Scaffold UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(_getPageIcon(selectedPage), color: Colors.white),
            const SizedBox(width: 8),
            Text(selectedPage),
          ],
        ),
      ),
      drawer: Drawer(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Container(
          color: Colors.yellow[50],
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage('images/logo1.png'),
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Text(
                        '📘 Python Menu',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              for (final title in _pages)
                _menuItem(_getPageIcon(title), title),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.yellow[100],
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onSubmitted: _searchPage,
                  decoration: InputDecoration(
                    hintText: 'Search topic...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: () => _searchPage(_searchController.text),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed:
                      _currentPageIndex == 0 ? _goHome : _goToPreviousPage,
                      icon: Icon(
                        _currentPageIndex == 0
                            ? Icons.home
                            : Icons.arrow_back,
                        color: Colors.white,
                      ),
                      label: Text(
                        _currentPageIndex == 0 ? "Home" : "Previous",
                        style: const TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(width: 120),
                    ElevatedButton.icon(
                      onPressed: _goToNextPage,
                      icon:
                      const Icon(Icons.arrow_forward, color: Colors.white),
                      label: const Text("Next",
                          style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: KeyedSubtree(
                key: ValueKey(selectedPage),
                child: _buildPage(selectedPage),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _scrollController.animateTo(0,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut);
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.arrow_upward, color: Colors.white),
      ),
    );
  }

  // ✅ Drawer menu item
  Widget _menuItem(IconData icon, String title) {
    final bool isSelected = selectedPage == title;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Card(
        color: isSelected ? Colors.blue[700] : Colors.yellow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: isSelected ? 4 : 1,
        child: ListTile(
          leading: Icon(icon, color: isSelected ? Colors.white : Colors.black),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () {
            setState(() => selectedPage = title);
            Navigator.pop(context);
            _scrollController.jumpTo(0);
          },
        ),
      ),
    );
  }
}
