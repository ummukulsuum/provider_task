import 'package:flutter/material.dart';

class TextController extends ChangeNotifier {


List <String> items =[];
void addText(String text){
items.add(text);
notifyListeners();
}
}

