
import 'dart:async';
import 'package:characters/characters.dart';
import 'package:flutter/material.dart';
import 'package:medikeep/core/constant/text_size.dart';

class TypingText extends StatefulWidget {
  final String text;
  final Duration speed;

  const TypingText({
    super.key,
    required this.text,
    this.speed = const Duration(milliseconds: 60),
  });

  @override
  State<TypingText> createState() => _TypingTextState();
}

class _TypingTextState extends State<TypingText> {
  String displayedText = '';
  Timer? timer;
  int index = 0;

  late List<String> charactersList;

  @override
  void initState() {
    super.initState();
    charactersList = widget.text.characters.toList();
    _startTyping();
  }

  void _startTyping() {
    timer = Timer.periodic(widget.speed, (timer) {
      if (index < charactersList.length) {
        setState(() {
          displayedText += charactersList[index];
          index++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      displayedText,
      textAlign: TextAlign.center,
      style: AppTextSize.greyTextSmall(context)
          .copyWith(color: Colors.red),
    );
  }
}
