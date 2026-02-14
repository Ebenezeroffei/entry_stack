import 'package:flutter/material.dart';

extension WidgetExtension on Widget {
  Widget toCenterScroll() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: this),
          ),
        );
      },
    );
  }

  /// Wraps the widget with Center.
  Widget centered() {
    return Center(child: this);
  }
}

extension PadddingExtension on Widget {
  Widget pad(double value) {
    return Padding(padding: EdgeInsets.all(value), child: this);
  }

  Widget padX(double value) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: value),
      child: this,
    );
  }

  Widget padY(double value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: value),
      child: this,
    );
  }

  Widget padT(double value) {
    return Padding(
      padding: EdgeInsets.only(top: value),
      child: this,
    );
  }

  Widget padB(double value) {
    return Padding(
      padding: EdgeInsets.only(bottom: value),
      child: this,
    );
  }

  Widget padL(double value) {
    return Padding(
      padding: EdgeInsets.only(left: value),
      child: this,
    );
  }

  Widget padR(double value) {
    return Padding(
      padding: EdgeInsets.only(right: value),
      child: this,
    );
  }
}

extension AlignExtension on Widget {
  Widget alignCenter() {
    return Align(alignment: Alignment.center, child: this);
  }

  Widget alignLeft() {
    return Align(alignment: Alignment.centerLeft, child: this);
  }

  Widget alignRight() {
    return Align(alignment: Alignment.centerRight, child: this);
  }
}
