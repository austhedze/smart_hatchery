
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:tutorial_coach_mark/tutorial_coach_mark.dart'; // 🆕 ADDED
// import '../../theme/app_colors.dart';
// import '../../services/database_service.dart';
// import '../../models/incubator_data.dart';

// class SettingsSheet extends StatefulWidget {
//   final IncubatorSettings settings;

//   const SettingsSheet({super.key, required this.settings});

//   @override
//   State<SettingsSheet> createState() => _SettingsSheetState();
// }

// class _SettingsSheetState extends State<SettingsSheet> {
//   final _db = DatabaseService();
//   late double _targetTemp;
//   late double _targetHumidity;
//   late int _incubationDay;
//   late bool _eggTurning;

//   // 🆕 ADDED: Global key for the tutorial
//   final GlobalKey _dateTileKey = GlobalKey();

//   @override
//   void initState() {
//     super.initState();
//     _targetTemp = widget.settings.targetTemp;
//     _targetHumidity = widget.settings.targetHumidity;
//     _incubationDay = widget.settings.incubationDay;
//     _eggTurning = widget.settings.eggTurning;

//     _checkAndShowTutorial(); // 🆕 Check on load
//   }

//   // 🆕 ADDED: Tutorial Logic for the Settings Sheet
//   Future<void> _checkAndShowTutorial() async {
//     final prefs = await SharedPreferences.getInstance();
//     bool hasSeenTour = prefs.getBool('hasSeenSettingsTour') ?? false;

//     if (!hasSeenTour) {
//       Future.delayed(const Duration(milliseconds: 500), () {
//         if (!mounted) return;
//         _showTutorial();
//       });
//     }
//   }

//   void _showTutorial() {
//     TutorialCoachMark(
//       targets: [
//         TargetFocus(
//           identify: "dateTile",
//           keyTarget: _dateTileKey,
//           alignSkip: Alignment.topRight,
//           contents: [
//             TargetContent(
//               align: ContentAlign.top,
//               builder: (context, controller) {
//                 return Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "Set Incubation Start Date",
//                       style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       "Tap 'CHANGE' to select the exact day you placed the eggs inside. The app will calculate the days automatically!",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ],
//         )
//       ],
//       colorShadow: AppColors.info,
//       onFinish: () async {
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setBool('hasSeenSettingsTour', true);
//       },
//       onClickTarget: (target) async {
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setBool('hasSeenSettingsTour', true);
//       },
//       onSkip: () {
//         SharedPreferences.getInstance().then((prefs) {
//           prefs.setBool('hasSeenSettingsTour', true);
//         });
//         return true;
//       },
//     ).show(context: context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Container(
//       padding: EdgeInsets.only(left: 24, right: 24, top: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 24,),
//       decoration: BoxDecoration(color: isDark ? AppColors.darkSurface : AppColors.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20), decoration: BoxDecoration(color: isDark ? Colors.grey.shade700 : Colors.grey.shade300, borderRadius: BorderRadius.circular(2),),),),
//             Text('Incubator Settings', style: Theme.of(context).textTheme.headlineMedium,),
//             const SizedBox(height: 4),
//             Text('Adjust parameters remotely', style: Theme.of(context).textTheme.bodyMedium,),
//             const SizedBox(height: 28),
//             _buildSliderTile(context, icon: Icons.thermostat, iconColor: const Color(0xFFFF6B35), label: 'Target Temperature', value: '${_targetTemp.toStringAsFixed(1)}°C', slider: Slider(value: _targetTemp, min: 30, max: 42, divisions: 24, activeColor: const Color(0xFFFF6B35), onChanged: (v) => setState(() => _targetTemp = v), onChangeEnd: (v) => _db.setTargetTemp(v),),),
//             const SizedBox(height: 16),
//             _buildSliderTile(context, icon: Icons.water_drop, iconColor: AppColors.accent, label: 'Target Humidity', value: '${_targetHumidity.toStringAsFixed(0)}%', slider: Slider(value: _targetHumidity, min: 30, max: 90, divisions: 60, activeColor: AppColors.accent, onChanged: (v) => setState(() => _targetHumidity = v), onChangeEnd: (v) => _db.setTargetHumidity(v),),),
//             const SizedBox(height: 16),

//             // ── Incubation Start Date ──
//             Container(
//               key: _dateTileKey, // 🆕 Attach the key here
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: isDark ? AppColors.darkElevated : AppColors.background,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: AppColors.info.withValues(alpha: 0.12), // Note: opacity is deprecated
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: const Icon(Icons.calendar_today, color: AppColors.info, size: 20),
//                   ),
//                   const SizedBox(width: 14),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Incubation Start Date',
//                           style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 14,
//                               ),
//                         ),
//                         Text(
//                           widget.settings.startDate != null 
//                               ? "${widget.settings.startDate!.day}/${widget.settings.startDate!.month}/${widget.settings.startDate!.year}"
//                               : "Not Set",
//                           style: Theme.of(context).textTheme.bodySmall,
//                         ),
//                       ],
//                     ),
//                   ),
//                   TextButton(
//                     onPressed: () async {
//                       final DateTime? picked = await showDatePicker(
//                         context: context,
//                         initialDate: widget.settings.startDate ?? DateTime.now(),
//                         firstDate: DateTime.now().subtract(const Duration(days: 30)),
//                         lastDate: DateTime.now(),
//                       );
//                       if (picked != null) {
//                         _db.setStartDate(picked);
//                       }
//                     },
//                     child: const Text("CHANGE"),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
            
//             // ── Egg Turning Toggle ──
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(color: isDark ? AppColors.darkElevated : AppColors.background, borderRadius: BorderRadius.circular(14),),
//               child: Row(
//                 children: [
//                   Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _eggTurning ? AppColors.success.withValues(alpha: 0.12) : AppColors.danger.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10),), child: Icon(Icons.sync, color: _eggTurning ? AppColors.success : AppColors.danger, size: 20,),),
//                   const SizedBox(width: 14),
//                   Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Egg Turning', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 14,),), Text(_eggTurning ? 'Active - Every 4 hours' : 'Disabled', style: Theme.of(context).textTheme.bodySmall,),],),),
//                   Switch(value: _eggTurning, activeColor: AppColors.success, onChanged: (v) { setState(() => _eggTurning = v); _db.setEggTurning(v); },),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSliderTile(BuildContext context, {required IconData icon, required Color iconColor, required String label, required String value, required Slider slider,}) {
//     return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkElevated : AppColors.background, borderRadius: BorderRadius.circular(14),), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Icon(icon, size: 20, color: iconColor), const SizedBox(width: 10), Expanded(child: Text(label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 14,),),), Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 14, color: iconColor,),),],), slider,],),);
//   }
// }






import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import '../../theme/app_colors.dart';
import '../../services/database_service.dart';
import '../../models/incubator_data.dart';

class SettingsSheet extends StatefulWidget {
  final IncubatorSettings settings;

  const SettingsSheet({super.key, required this.settings});

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  final _db = DatabaseService();
  late double _targetTemp;
  late double _targetHumidity;
  late int _incubationDay;
  late bool _eggTurning;

  // Global key for the tutorial
  final GlobalKey _changeButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _targetTemp = widget.settings.targetTemp;
    _targetHumidity = widget.settings.targetHumidity;
    _incubationDay = widget.settings.incubationDay;
    _eggTurning = widget.settings.eggTurning;

    _checkAndShowTutorial(); // Check on load
  }

  // Tutorial Logic for the Settings Sheet
  Future<void> _checkAndShowTutorial() async {
    final prefs = await SharedPreferences.getInstance();
    bool hasSeenTour = prefs.getBool('hasSeenSettingsTour') ?? false;

    if (!hasSeenTour) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        _showTutorial();
      });
    }
  }

  void _showTutorial() {
    TutorialCoachMark(
      targets: [
        TargetFocus(
          identify: "changeButton",
          keyTarget: _changeButtonKey,
          alignSkip: Alignment.bottomLeft,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text(
                      "Set Start Date",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.right,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Tap here to select the exact day you placed the eggs inside.",
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.right,
                    ),
                  ],
                );
              },
            ),
          ],
        )
      ],
      colorShadow: AppColors.info,
      onFinish: () async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('hasSeenSettingsTour', true);
      },
      onClickTarget: (target) async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('hasSeenSettingsTour', true);
      },
      onSkip: () {
        SharedPreferences.getInstance().then((prefs) {
          prefs.setBool('hasSeenSettingsTour', true);
        });
        return true;
      },
    ).show(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.only(left: 24, right: 24, top: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 24,),
      decoration: BoxDecoration(color: isDark ? AppColors.darkSurface : AppColors.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20), decoration: BoxDecoration(color: isDark ? Colors.grey.shade700 : Colors.grey.shade300, borderRadius: BorderRadius.circular(2),),),),
            Text('Incubator Settings', style: Theme.of(context).textTheme.headlineMedium,),
            const SizedBox(height: 4),
            Text('Adjust parameters remotely', style: Theme.of(context).textTheme.bodyMedium,),
            const SizedBox(height: 28),
            _buildSliderTile(context, icon: Icons.thermostat, iconColor: const Color(0xFFFF6B35), label: 'Target Temperature', value: '${_targetTemp.toStringAsFixed(1)}°C', slider: Slider(value: _targetTemp, min: 30, max: 42, divisions: 24, activeColor: const Color(0xFFFF6B35), onChanged: (v) => setState(() => _targetTemp = v), onChangeEnd: (v) => _db.setTargetTemp(v),),),
            const SizedBox(height: 16),
            _buildSliderTile(context, icon: Icons.water_drop, iconColor: AppColors.accent, label: 'Target Humidity', value: '${_targetHumidity.toStringAsFixed(0)}%', slider: Slider(value: _targetHumidity, min: 30, max: 90, divisions: 60, activeColor: AppColors.accent, onChanged: (v) => setState(() => _targetHumidity = v), onChangeEnd: (v) => _db.setTargetHumidity(v),),),
            const SizedBox(height: 16),

            // ── Incubation Start Date ──
            Container(
              // REMOVED KEY FROM HERE
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkElevated : AppColors.background,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.calendar_today, color: AppColors.info, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Incubation Start Date',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                        ),
                        Text(
                          widget.settings.startDate != null 
                              ? "${widget.settings.startDate!.day}/${widget.settings.startDate!.month}/${widget.settings.startDate!.year}"
                              : "Not Set",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    key: _changeButtonKey, // 🆕 MOVED THE KEY EXACTLY TO THE BUTTON!
                    onPressed: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: widget.settings.startDate ?? DateTime.now(),
                        firstDate: DateTime.now().subtract(const Duration(days: 30)),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) {
                        _db.setStartDate(picked);
                      }
                    },
                    child: const Text("CHANGE"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // ── Egg Turning Toggle ──
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: isDark ? AppColors.darkElevated : AppColors.background, borderRadius: BorderRadius.circular(14),),
              child: Row(
                children: [
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: _eggTurning ? AppColors.success.withValues(alpha: 0.12) : AppColors.danger.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10),), child: Icon(Icons.sync, color: _eggTurning ? AppColors.success : AppColors.danger, size: 20,),),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Egg Turning', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 14,),), Text(_eggTurning ? 'Active - Every 4 hours' : 'Disabled', style: Theme.of(context).textTheme.bodySmall,),],),),
                  Switch(value: _eggTurning, activeColor: AppColors.success, onChanged: (v) { setState(() => _eggTurning = v); _db.setEggTurning(v); },),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

    Widget _buildSliderTile(BuildContext context, {required IconData icon, required Color iconColor, required String label, required String value, required Slider slider,}) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? AppColors.darkElevated : AppColors.background,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: iconColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: iconColor,
                      ),
                ),
              ],
            ),
            slider,
          ],
        ),
      );
    }
  }