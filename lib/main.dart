import 'dart:math';

import 'package:batman_bloc/bloc/batman_bloc.dart';
import 'package:batman_bloc/bloc/batman_bloc_event.dart';
import 'package:batman_bloc/bloc/batman_bloc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batman_bloc/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => BatmanBloc())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Batman Bloc',
        theme: AppTheme.lightTheme,
        home: const MyBlocPage(title: 'Batman Bloc'),
      ),
    );
  }
}

class MyBlocPage extends StatefulWidget {
  const MyBlocPage({super.key, required this.title});
  final String title;

  @override
  State<MyBlocPage> createState() => _MyBlocPageState();
}

class _MyBlocPageState extends State<MyBlocPage> {
  @override
  Widget build(BuildContext context) {
    final batmanBloc = BlocProvider.of<BatmanBloc>(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: BlocBuilder<BatmanBloc, BatmanBlocState>(
        bloc: batmanBloc,
        builder: (context, state) {
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              for (int i = 0; i < state.count; i++)
                Positioned(
                  top: Random().nextInt(380).toDouble(),
                  left: Random().nextInt(250).toDouble(),
                  child: Image.asset('images/batman_image.png'),
                ),
            ],
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              batmanBloc.add(IncrementCounter());
            },
            child: Icon(Icons.add),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              batmanBloc.add(DecrementCounter());
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              batmanBloc.add(ZeroCounter());
            },
            child: Icon(Icons.exposure_zero),
          ),
        ],
      ),
    );
  }
}
