import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banners Sheets Snackbars')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: () => ScaffoldMessenger.of(context).showMaterialBanner(
                  MaterialBanner(
                    padding: EdgeInsets.all(20),
                    content: Text('Hello, I am a Material Banner'),
                    leading: Icon(Icons.agriculture_outlined),
                    backgroundColor: Colors.orange.shade200,
                    actions: <Widget>[
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                        },
                        child: Text('DISMISS'),
                      ),
                      TextButton(
                        onPressed: () {
                          debugPrint('Doing nothing.');
                        },
                        child: Text('DO NOTHING'),
                      ),
                    ],
                  ),
                ),
                child: const Text('Show MaterialBanner'),
              ),
              Builder(
                builder: (context) {
                  return FilledButton(
                    onPressed: () {
                      //Scaffold not in current context so FilledButton needs to be wrapped in a Builder
                      // Scaffold.of(context).showBottomSheet((context){}) //static BottomSheet
                      showModalBottomSheet(
                        //one that can be dismissed
                        context: context,
                        enableDrag: true,
                        isDismissible: true,
                        useSafeArea: true,
                        showDragHandle: true,
                        builder: (context) {
                          return Container(
                            color: Colors.amberAccent,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                            child: const Text('The Dynamic Modal BottomSheet'),
                          );
                        },
                      );
                    },
                    child: Text('Open Modal BottomSheet'),
                  );
                },
              ),
              FilledButton(
                // style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.lightBlue)),
                // style: ButtonStyle(
                //   backgroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
                //     if (states.contains(WidgetState.pressed)) {
                //       return Colors.lightBlue;
                //     }
                //     return Colors.purple;
                //   }),
                // ),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.fromMap(<WidgetState, Color>{
                    WidgetState.pressed: Colors.lightBlue,
                    WidgetState.disabled: Colors.grey,
                    //list all the states that you will need
                  }),
                ),
                onPressed: () {
                  //SnackBar uses ScaffoldMessenger and its State
                  //should check if this exists
                  if (!context.mounted) return;
                  //get to here then context is still good
                  //ScaffoldMessager.maybeOf(context) checks too would use ?.showSnackBar()
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text('Self-removing Snackbar Message'),
                      showCloseIcon: true,
                      duration: Duration(seconds: 5),
                    ),
                  );
                },
                child: Text('Show a SnackBar'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        // shape: CircleBorder(),
        //with no shape the FAB will be
        // RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
        child: Icon(
          Icons.add,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      //or FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.only(top: 10),
        color: Colors.indigoAccent,
        notchMargin: 10, //gap between FAB and edge of BottomAppBar notch
        // shape: CircularNotchedRectangle(),
        // match the Shape of the FAB
        // with no shape, there will be no notch just overlap
        shape: AutomaticNotchedShape(
          RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Column(
          children: [
            Text(
              'BottomAppBar will be notched if FAB touches it.',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              label: Text('Nothing', style: TextStyle(color: Colors.white, fontSize: 12)),
              icon: Icon(Icons.train, size: 12, color: Colors.white),
            ),
          ],
        ),
      ),
      // alternative to BottomAppBar for just Navigation
      // bottomNavigationBar: NavigationBar(
      //   selectedIndex: 1,
      //   destinations: [
      //     NavigationDestination(icon: Icon(Icons.holiday_village), label: 'Village'),
      //     NavigationDestination(icon: Icon(Icons.agriculture), label: 'Tractor'),
      //   ],
      // ),
      bottomSheet: BottomSheet(
        showDragHandle: true, //remove or set to false
        enableDrag: true, //remove or set to false
        builder: (context) {
          return Container(
            color: Colors.lightGreen,
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
            child: Text('The STATIC BottomSheet which cannot be dragged.'),
          );
        },
        onClosing: () {
          //cannot be dragged to dismiss despite properties
          //would need to use a state variable boolean as a trigger
          //of whether or not to show the bottom sheet.
          //so this onClosing function, while required will never be called.
        },
      ),
    );
  }
}
