import 'package:flutter/material.dart';

class AppTextStyle {
  static TextStyle afacad({
    Color? color,
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.normal,
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration? decoration,
    Color? decorationColor,
    TextOverflow? overflow,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontFamily: 'Afacad',
      fontStyle: fontStyle,
      decoration: decoration,
      decorationColor: decorationColor,
      overflow: overflow,
    );
  }

  static TextStyle poppins({
    Color? color,
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.normal,
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontFamily: 'Poppins',
      fontStyle: fontStyle,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }

  static TextStyle afacad100({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w100,
    fontStyle: fontStyle,
  );

  static TextStyle afacad200({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w200,
    fontStyle: fontStyle,
  );

  static TextStyle afacad300({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w300,
    fontStyle: fontStyle,
  );

  static TextStyle afacad400({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w400,
    fontStyle: fontStyle,
  );

  static TextStyle afacad500({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w500,
    fontStyle: fontStyle,
  );

  static TextStyle afacad600({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w600,
    fontStyle: fontStyle,
  );

  static TextStyle afacad700({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
    TextOverflow? overflow,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    fontStyle: fontStyle,
    overflow: overflow,
  );

  static TextStyle afacad800({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w800,
    fontStyle: fontStyle,
  );

  static TextStyle afacad900({
    Color? color,
    double fontSize = 12,
    FontStyle fontStyle = FontStyle.normal,
  }) => afacad(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w900,
    fontStyle: fontStyle,
  );

  // Italic styles can be easily achieved with the italic fontStyle.
  static TextStyle afacad100Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w100,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad200Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w200,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad300Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w300,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad400Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad500Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad600Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad700Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad800Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w800,
        fontStyle: FontStyle.italic,
      );

  static TextStyle afacad900Italic({Color? color, double fontSize = 12}) =>
      afacad(
        color: color,
        fontSize: fontSize,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
      );
}
