import 'package:drift/drift.dart';
import 'package:drift/web.dart';
import '../themes.dart';

part 'theme_prefs.g.dart';

class ThemePrefs extends Table {
  IntColumn get themeId => integer()();
  TextColumn get themeName => text()();
}

@DriftDatabase(tables: [ThemePrefs])
class MyDatabase extends _$MyDatabase {
  MyDatabase() : super(WebDatabase('books_theme_db')); // ✅ FIX

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(themePrefs).insert(
            ThemePrefsCompanion(
              themeId: Value(AppThemes.light.index),
              themeName: Value(AppThemes.light.toString()),
            ),
          );
        },
      );

  Stream<ThemePref> watchTheme() {
    return (select(themePrefs)..limit(1)).watchSingle();
  }

  Future<void> setTheme(AppThemes theme) async {
    await (update(themePrefs)..where((t) => t.themeId.isNotNull())).write(
      ThemePrefsCompanion(
        themeId: Value(theme.index),
        themeName: Value(theme.toString()),
      ),
    );
  }
}