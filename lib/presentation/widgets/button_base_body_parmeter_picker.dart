import 'dart:async';

import 'package:bmi_calculator/core/theme/colors.dart';
import 'package:bmi_calculator/gen/assets.gen.dart';
import 'package:bmi_calculator/presentation/widgets/base_body_prameter_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

abstract class BaseButtonBodyParmeterPicker extends BaseBodyPrameterPicker {
  const BaseButtonBodyParmeterPicker({super.key});
  final int someVar = 0;
}

abstract class BaseButtonBodyParmeterPickerState
    extends BaseBodyPrameterPickerState {
  BaseButtonBodyParmeterPickerState({
    super.measurementUnit,
    required super.title,
    required super.updateParent,
    required super.widgetWeight,
  });

  Timer? _timer;

  static final ColorFilter _colorFilter = ColorFilter.mode(
    appColors.textPrimary,
    BlendMode.srcIn,
  );
  final Widget _minusIcon = SvgPicture.asset(
    Assets.images.minus,
    colorFilter: _colorFilter,
  );
  final Widget _plusIcon = SvgPicture.asset(
    Assets.images.plus,
    colorFilter: _colorFilter,
  );
  static final DarkAppColors appColors = DarkAppColors();

  void _decreaseValue() {
    if (parameterValue > 0) super.onValueChanged(--parameterValue);
  }

  void _increaseValue() {
    super.onValueChanged(++parameterValue);
  }

  void _startIncrementing() {
    _timer = Timer.periodic(
      Duration(milliseconds: 100),
      (_) => _increaseValue(),
    );
  }

  void _startDecrementing() {
    _timer = Timer.periodic(
      Duration(milliseconds: 100),
      (_) => _decreaseValue(),
    );
  }

  void _stopChanging() {
    _timer?.cancel();
  }

  @override
  Widget get valueChangeWidget => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    // spacing: ,
    children: [
      GestureDetector(
        // onTapDown: (_) => _decreaseValue(),
        onLongPressStart: (_) => _startDecrementing(),
        onLongPressUp: () => _stopChanging(),
        // onLongPressCancel: () => _stopChanging(),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.onSurface,
            shape: CircleBorder(),
          ),
          onPressed: () => {_decreaseValue()},
          child: _minusIcon,
        ),
      ),
      GestureDetector(
        onTap: () => _increaseValue(),
        onTapDown: (_) => _startIncrementing(),
        onTapUp: (_) => _stopChanging(),
        onTapCancel: () => _stopChanging(),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.onSurface,
            shape: CircleBorder(),
          ),
          onPressed: () => {_increaseValue()},
          child: _plusIcon,
        ),
      ),
    ],
  );
}
