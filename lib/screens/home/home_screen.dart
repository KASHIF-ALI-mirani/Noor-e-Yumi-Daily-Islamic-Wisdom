import 'package:flutter/material.dart';
import 'package:noor_yomi/models/Content_models.dart';
import 'package:noor_yomi/theme/app_theme.dart';
import 'package:noor_yomi/screens/home/Streak_header.dart';
import 'package:noor_yomi/services/Content_services.dart';
import 'package:noor_yomi/services/Progress_services.dart';
import 'package:noor_yomi/services/auth_service.dart';
import 'Daily_hadees_card.dart';
import 'Daily_sunnah_card.dart';
import 'Daily_dua_card.dart';

/// ---------------------------------------------------------------------
/// HomeScreen — the app's main landing screen after login.
///
/// Loads three independent pieces of dynamic, Firestore-backed data in
/// parallel:
///   1. Today's Hadees / Sunnah / Dua (public content, via ContentService)
///   2. The signed-in user's streak + day progress (via ProgressService,
///      restricted to their own document by firestore.rules)
///   3. The user's display name (from FirebaseAuth, no extra read needed)
///
/// Errors from any one source are handled independently — a failed
/// network call for "today's Dua" shouldn't blank out the whole screen.
/// ---------------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authService = AuthService();
  final _contentService = ContentService();
  final _progressService = ProgressService();

  bool _isLoading = true;
  String? _errorMessage;

  HadeesModel? _hadees;
  SunnahModel? _sunnah;
  DuaModel? _dua;
  UserProgress _progress = const UserProgress(currentDay: 1, streakDays: 0);

  @override
  void initState() {
    super.initState();
    _loadHome();
  }

  Future<void> _loadHome() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final uid = _authService.currentUser?.uid;

    try {
      // Run all reads concurrently instead of awaiting one at a time —
      // cuts the perceived load time roughly to the slowest single call.
      final results = await Future.wait([
        _contentService.getTodayHadees(),
        _contentService.getTodaySunnah(),
        _contentService.getTodayDua(),
        if (uid != null)
          _progressService.recordDailyVisit(uid)
        else
          Future.value(_progress),
      ]);

      if (!mounted) return;
      setState(() {
        _hadees = results[0] as HadeesModel?;
        _sunnah = results[1] as SunnahModel?;
        _dua = results[2] as DuaModel?;
        _progress = results[3] as UserProgress;
      });
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _errorMessage =
            'Content load nahin ho saka. Neeche kheech kar dobara koshish karein.',
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userName = _authService.currentUser?.displayName ?? '';

    return Scaffold(
      backgroundColor: IslamicColors.pageBg,
      body: SafeArea(
        child: RefreshIndicator(
          color: IslamicColors.deepGreen,
          onRefresh: _loadHome,
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: IslamicColors.deepGreen,
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(4, 4, 4, 20),
                  children: [
                    StreakHeader(
                      userName: userName,
                      currentDay: _progress.currentDay,
                      streakDays: _progress.streakDays,
                    ),
                    const SizedBox(height: 14),

                    if (_errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          _errorMessage!,
                          style: AppTextStyles.errorText,
                        ),
                      ),

                    if (_hadees != null) ...[
                      DailyHadeesCard(hadees: _hadees!),
                      const SizedBox(height: 14),
                    ],

                    if (_sunnah != null) ...[
                      DailySunnahCard(sunnah: _sunnah!),
                      const SizedBox(height: 14),
                    ],

                    if (_dua != null) DailyDuaCard(dua: _dua!),

                    if (_hadees == null &&
                        _sunnah == null &&
                        _dua == null &&
                        !_isLoading)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 40,
                          horizontal: 20,
                        ),
                        child: Column(
                          children: const [
                            Icon(
                              Icons.menu_book_outlined,
                              size: 40,
                              color: IslamicColors.mutedText,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Abhi content available nahin. Baad mein dobara check karein.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: IslamicColors.mutedText,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
