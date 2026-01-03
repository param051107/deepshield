import 'package:hive/hive.dart';

class VaultItem extends HiveObject {
  String title;
  String secret;

  VaultItem({
    required this.title,
    required this.secret,
  });
}

class VaultItemAdapter extends TypeAdapter<VaultItem> {
  @override
  final int typeId = 0;

  @override
  VaultItem read(BinaryReader reader) {
    return VaultItem(
      title: reader.readString(),
      secret: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, VaultItem obj) {
    writer.writeString(obj.title);
    writer.writeString(obj.secret);
  }
}
