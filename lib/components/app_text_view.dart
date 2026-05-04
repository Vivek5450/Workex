import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/text_styles.dart';

class AppRegularTextView extends StatefulWidget {
  const AppRegularTextView({
    super.key,
    required this.text,
    this.topMargin,
    this.bottomMargin,
    this.textColor,
    this.textAlign,
    this.fontWeight,
    this.fontSize,
    this.fontStyle,
    this.maxLine,
    this.allowEllipsis=true,
    this.softWrap=true
  });

  final String text;
  final double? topMargin;
  final double? fontSize;
  final Color? textColor;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final double? bottomMargin;
  final FontStyle? fontStyle;
  final int? maxLine;
  final bool allowEllipsis;
  final bool softWrap;



  @override
  State<AppRegularTextView> createState() => _AppRegularTextViewState();
}

class _AppRegularTextViewState extends State<AppRegularTextView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: widget.topMargin ?? 0,bottom: widget.bottomMargin ?? 0),
      child: Text(
        maxLines: widget.maxLine,
        softWrap: widget.softWrap ? false : null,
        overflow: widget.allowEllipsis ? TextOverflow.ellipsis : null,
        widget.text,
        textAlign: widget.textAlign ?? TextAlign.start,
        style: AppTextStyles.ubuntuRegularTextStyle(
          color: widget.textColor,
          fontWeight: widget.fontWeight,
          fontSize: widget.fontSize,
          fontStyle: widget.fontStyle
        ),
      ),
    );
  }
}
