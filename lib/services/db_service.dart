import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/journal_entry.dart';
import '../models/checklist_item.dart';

class DbService {
  static Database? _db;

  static Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'gem_penang.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE journal (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            date TEXT NOT NULL,
            imagePath TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE checklist (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            placeName TEXT NOT NULL,
            category TEXT NOT NULL,
            isDone INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
              'ALTER TABLE journal ADD COLUMN imagePath TEXT');
        }
      },
    );
  }

  // ── Journal ──────────────────────────────────────────────
  static Future<List<JournalEntry>> getJournalEntries() async {
    final db = await database;
    final maps = await db.query('journal', orderBy: 'id DESC');
    return maps.map(JournalEntry.fromMap).toList();
  }

  static Future<void> insertJournalEntry(JournalEntry entry) async {
    final db = await database;
    await db.insert('journal', entry.toMap());
  }

  static Future<void> updateJournalEntry(JournalEntry entry) async {
    final db = await database;
    await db.update('journal', entry.toMap(),
        where: 'id = ?', whereArgs: [entry.id]);
  }

  static Future<void> deleteJournalEntry(int id) async {
    final db = await database;
    await db.delete('journal', where: 'id = ?', whereArgs: [id]);
  }

  // ── Checklist ────────────────────────────────────────────
  static Future<List<ChecklistItem>> getChecklistItems() async {
    final db = await database;
    final maps = await db.query('checklist', orderBy: 'id DESC');
    return maps.map(ChecklistItem.fromMap).toList();
  }

  static Future<void> insertChecklistItem(ChecklistItem item) async {
    final db = await database;
    await db.insert('checklist', item.toMap());
  }

  static Future<void> updateChecklistItem(ChecklistItem item) async {
    final db = await database;
    await db.update('checklist', item.toMap(),
        where: 'id = ?', whereArgs: [item.id]);
  }

  static Future<void> deleteChecklistItem(int id) async {
    final db = await database;
    await db.delete('checklist', where: 'id = ?', whereArgs: [id]);
  }
}
