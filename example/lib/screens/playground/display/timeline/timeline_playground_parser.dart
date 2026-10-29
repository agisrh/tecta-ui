import 'package:tecta_ui/tecta_ui.dart';

class TimelinePlaygroundParser {
  static TcTimelineIndicatorType parseIndicatorType(
      String code, TcTimelineIndicatorType defaultType) {
    if (code.contains('TcTimelineIndicatorType.outlined')) {
      return TcTimelineIndicatorType.outlined;
    }
    if (code.contains('TcTimelineIndicatorType.soft')) return TcTimelineIndicatorType.soft;
    return TcTimelineIndicatorType.solid;
  }

  static TcTimelineLineType parseLineType(String code, TcTimelineLineType defaultType) {
    if (code.contains('TcTimelineLineType.dashed')) return TcTimelineLineType.dashed;
    return TcTimelineLineType.solid;
  }
}
