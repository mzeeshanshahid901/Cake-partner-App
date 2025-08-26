import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DescriptionText extends StatefulWidget {
  final String text;
  const DescriptionText({super.key, required this.text});

  @override
  State<DescriptionText> createState() => _DescriptionTextState();
}

class _DescriptionTextState extends State<DescriptionText> {
  bool _isExpanded = false;
  bool _showReadMore = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkTextOverflow());
  }

  void _checkTextOverflow() {
    final textStyle = TextStyle(
    fontFamily: 'Montserrat',
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: Colors.black,
    );

    final span = TextSpan(text: widget.text, style: textStyle);
    final tp = TextPainter(
      maxLines: 2,
      textAlign: TextAlign.left,
      textDirection: TextDirection.ltr,
      text: span,
    );

    tp.layout(maxWidth: MediaQuery.of(context).size.width - 32); // adjust padding

    if (tp.didExceedMaxLines != _showReadMore) {
      setState(() {
        _showReadMore = tp.didExceedMaxLines;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
    fontFamily: 'Montserrat',
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: Colors.black,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _isExpanded ? null : 2,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: textStyle,
        ),
        if (_showReadMore)
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Text(
              _isExpanded ? 'Read less' : 'Read more',
              style: textStyle.copyWith(
                color: Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
