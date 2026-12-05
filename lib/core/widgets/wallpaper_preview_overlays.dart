import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Duvar kağıdı önizlemesinde görselin üstüne çizilen katman türü.
enum PreviewMode { lockScreen, homeScreen, none }

const List<Shadow> _shadow = [Shadow(color: Colors.black45, blurRadius: 12)];

/// Kilit ekranı katmanı: tarih + büyük saat + kilit ikonu.
///
/// Gerçek bir kilit ekranının ölçekli resmi gibi davranır: tüm ölçüler
/// verilen alanın genişliğine oranlıdır ve erişilebilirlik yazı büyütmesinden
/// etkilenmez (yoksa küçük çerçevede saat taşar). Hem tam ekran önizlemede
/// hem de AI sonuç ekranındaki telefon çerçevesinde kullanılır.
class LockScreenOverlay extends StatelessWidget {
  const LockScreenOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toString();
    String date;
    try {
      date = DateFormat.MMMMEEEEd(locale).format(now);
    } catch (_) {
      date = MaterialLocalizations.of(context).formatMediumDate(now);
    }

    return _NoTextScaling(
      child: LayoutBuilder(builder: (context, constraints) {
        final w = constraints.maxWidth;
        return DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [Color(0x66000000), Colors.transparent],
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: w * 0.16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                child: Text(
                  date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: w * 0.058,
                    fontWeight: FontWeight.w500,
                    shadows: _shadow,
                  ),
                ),
              ),
              FittedBox(
                child: Text(
                  DateFormat('HH:mm').format(now),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: w * 0.28,
                    fontWeight: FontWeight.w300,
                    height: 1.1,
                    shadows: _shadow,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: w * 0.08),
                child: Icon(Icons.lock_open_rounded,
                    color: Colors.white70, size: w * 0.09, shadows: _shadow),
              ),
            ],
          ),
        );
      }),
    );
  }
}

/// Ana ekran katmanı: kullanıcının uygulama simgelerini temsil eden yarı
/// saydam kutular, arama çubuğu ve dock. Gerçek simgeler çizilmez; amaç
/// duvar kağıdının simgelerin arkasında nasıl duracağını göstermek.
class HomeScreenOverlay extends StatelessWidget {
  const HomeScreenOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return _NoTextScaling(
      child: LayoutBuilder(builder: (context, constraints) {
        final w = constraints.maxWidth;
        final icon = w * 0.15;
        final gap = (w - icon * 4) / 5;

        Widget appIcon() => Container(
              width: icon,
              height: icon,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.28),
                borderRadius: BorderRadius.circular(icon * 0.3),
                border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
              ),
            );

        Widget row() => Padding(
              padding: EdgeInsets.symmetric(horizontal: gap / 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (_) => appIcon()),
              ),
            );

        return Column(
          children: [
            // Onizleme ekranindaki kapat dugmesinin altinda kalmasin.
            SizedBox(height: w * 0.24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.07),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  DateFormat('HH:mm').format(DateTime.now()),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: w * 0.09,
                    fontWeight: FontWeight.w400,
                    shadows: _shadow,
                  ),
                ),
              ),
            ),
            const Spacer(),
            row(),
            SizedBox(height: gap),
            row(),
            SizedBox(height: gap * 1.4),
            Container(
              margin: EdgeInsets.symmetric(horizontal: w * 0.07),
              height: w * 0.12,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(w * 0.06),
              ),
              child: Row(
                children: [
                  SizedBox(width: w * 0.04),
                  Icon(Icons.search_rounded,
                      color: Colors.black45, size: w * 0.06),
                ],
              ),
            ),
            SizedBox(height: gap),
            Container(
              margin: EdgeInsets.fromLTRB(w * 0.04, 0, w * 0.04, w * 0.06),
              padding: EdgeInsets.symmetric(vertical: w * 0.025),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(w * 0.08),
              ),
              child: row(),
            ),
          ],
        );
      }),
    );
  }
}

class _NoTextScaling extends StatelessWidget {
  final Widget child;
  const _NoTextScaling({required this.child});

  @override
  Widget build(BuildContext context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
        child: child,
      );
}
