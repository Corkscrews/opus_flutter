import 'package:flutter/widgets.dart';

import '../presentation/screens/record_and_playback_screen.dart';

const opusampBlack = Color(0xFF1E1E1E);
const opusampDarkGray = Color(0xFF2B2B2B);
const opusampMidGray = Color(0xFF3A3A3A);
const opusampLightGray = Color(0xFF4A4A4A);
const opusampGreen = Color(0xFF00E000);
const opusampGreenDim = Color(0xFF007800);
const opusampAmber = Color(0xFFE8A317);
const opusampRed = Color(0xFFE03030);

class RecordAndPlaybackAppWidget extends StatelessWidget {
  const RecordAndPlaybackAppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: opusampGreen,
      debugShowCheckedModeBanner: false,
      builder: (context, _) => const DefaultTextStyle(
        style: TextStyle(fontFamily: 'Courier', color: opusampGreen),
        child: ColoredBox(
          color: opusampBlack,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Header(),
              Expanded(child: SafeArea(child: RecordAndPlaybackScreenWidget())),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF3A3A3A), Color(0xFF1A1A1A)],
        ),
        border: Border(bottom: BorderSide(color: Color(0xFF555555), width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'OPUS_FLUTTER',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
