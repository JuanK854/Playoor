import 'dart:async';
import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:playoor/model/audio_item.dart';

class DatabaseHelper
{
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? database;

  DatabaseHelper._init();

  Future<Database?> getDatabase() async
  {
    if (database != null)
    {
      return database!;
    }
    else
    {
      database = await initializeDatabase("playoor.db");
      return database;
    }
  }

  Future<Database?> initializeDatabase(String fileName) async
  {
    String databasePath, path;
    if (Platform.isWindows||Platform.isLinux||Platform.isMacOS)
    {
      sqfliteFfiInit();
    }

    if (Platform.isWindows||Platform.isLinux||Platform.isMacOS)
    {
      databasePath = await databaseFactoryFfi.getDatabasesPath();
      path= join(databasePath,fileName);
      return await databaseFactoryFfi.openDatabase
        (
          path,
          options: OpenDatabaseOptions(version: 1,onCreate: createAudioItem)
      );
    }
    if (Platform.isIOS||Platform.isAndroid)
    {
      databasePath = await getDatabasesPath();
      path= join(databasePath,fileName);
      return openDatabase(path,version: 1,onCreate: createAudioItem);
    }
  }

  FutureOr<void> createAudioItem(Database database, int version) async
  {
    await database.execute
      (
        """
        create table audioitem
        (
          id integer primary key autoincrement,
          assetPath varchar(200) not null,
          title varchar(100) not null,
          artist varchar(100) not null,
          imagePath varchar(200) not null
        )
      """
    );
  }

  Future<AudioItem> create (AudioItem audioItem) async
  {
    final dataBase = await instance.getDatabase();
    final id = await dataBase?.insert("audioitem", audioItem.toMap());
    return AudioItem(id: id, assetPath: audioItem.assetPath, title: audioItem.title, artist: audioItem.artist, imagePath: audioItem.imagePath);
  }

  Future<List<AudioItem>> read () async
  {
    final dataBase = await instance.getDatabase();
    final result = await dataBase?.query('audioitem');
    return result!.map((json) => AudioItem.fromMap(json)).toList();
  }

  Future<int?> update (AudioItem audioItem)async
  {
    final dataBase = await instance.getDatabase();
    return await dataBase?.update
      (
        'audioitem',
        audioItem.toMap(),
        where: 'id=?',
        whereArgs: [audioItem.id],
        conflictAlgorithm: ConflictAlgorithm.replace
    );
  }

  Future<int?> delete (int id)async
  {
    final dataBase = await instance.getDatabase();
    return await dataBase?.delete
      (
      'audioitem',
      where: 'id=?',
      whereArgs: [id],
    );
  }

  Future<bool> hasData() async
  {
    final dataBase = await instance.getDatabase();
    final result = await dataBase?.query('audioitem', limit: 1);
    return result != null && result.isNotEmpty;
  }

  Future<void> initializeDefaultData() async
  {
    final hasExistingData = await hasData();

    if (!hasExistingData)
    {
      await create(AudioItem(assetPath: "thegrefg.mp3", title: "Victory", artist: "The Grefg", imagePath: "assets/thegrefg.jpg"));
      await create(AudioItem(assetPath: "gigachad.mp3", title: "GigaChad", artist: "Mayelo", imagePath: "assets/ismamado.png"));
      await create(AudioItem(assetPath: "seventh.mp3", title: "Tite", artist: "War Y Donga", imagePath: "assets/spiderman.jfif"));
      await create(AudioItem(assetPath: "coral_chorus.mp3", title: "Choral chorus", artist: "Fortnite", imagePath: "assets/coral_chorus.jpg"));
      await create(AudioItem(assetPath: "bbshark.mp3", title: "Baby Shark", artist: "Megadeth", imagePath: "assets/bbshark.jpg"));
      await create(AudioItem(assetPath: "perrochino.mp3", title: "Montañas de oro y plata", artist: "Chinese Dog", imagePath: "assets/chinesedog.gif"));
      await create(AudioItem(assetPath: "mamberroi.mp3", title: "In my feelings", artist: "Mamberroi", imagePath: "assets/mamberroi.png"));
      await create(AudioItem(assetPath: "repo.mp3", title: "Ascension", artist: "Peak", imagePath: "assets/repo.jpg"));
    }
  }

  void close () async
  {
    final dataBase = await instance.getDatabase();
    dataBase?.close();
  }
}