import 'package:flutter/material.dart';

class BorderRadiusProvider extends ChangeNotifier {

  double rightTop = 0;
  double bheight = 20;
  double bwidth = 20;
  double red = 0;
  double green = 0;
  double blue =0;

  void sred(double value){
    red = value;
    notifyListeners();
  }
  void sgreen(double value){
    green = value;
    notifyListeners();
  }
  void sblue(double value){
    blue = value;
    notifyListeners();
  }

  void height(double value) {
    bheight = value;
    notifyListeners();
  }

  void width(double value) {
    bwidth = value;
    notifyListeners();
  }

  void setRightTop(double value) {
    rightTop = value;
    notifyListeners();
  }
}
