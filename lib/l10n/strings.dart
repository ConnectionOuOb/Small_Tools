import 'package:flutter/material.dart';

class AppStrings {
  AppStrings(this.locale);

  final Locale locale;

  bool get _zh => locale.languageCode == 'zh';

  String get appTitle => _zh ? '工具箱' : 'ToolBox';
  String get dayCounter => _zh ? '日數計算' : 'Day Counter';
  String get dayDuration => _zh ? '日期區間' : 'Day Duration';
  String get language => _zh ? '語言' : 'Language';
  String get pickStart => _zh ? '選擇起始日' : 'Pick start date';
  String get pickEnd => _zh ? '選擇結束日' : 'Pick end date';
  String get startDate => _zh ? '起始日' : 'Start date';
  String get endDate => _zh ? '結束日' : 'End date';
  String get today => _zh ? '今天' : 'Today';
  String get daysSince => _zh ? '距今天數' : 'Days since start';
  String get daysBetween => _zh ? '相隔天數' : 'Days between';
  String get inclusiveDays => _zh ? '含起迄日' : 'Inclusive days';
  String get emptyHint =>
      _zh ? '請先選擇日期，結果會顯示在這裡。' : 'Pick a date to see the result here.';
  String get invalidRange =>
      _zh ? '結束日不可早於起始日。' : 'The end date cannot be earlier than the start date.';
  String get cancel => _zh ? '取消' : 'Cancel';
}
