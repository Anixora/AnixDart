import 'package:json_annotation/json_annotation.dart';

/// Тип действия системного объявления.
enum BulletinActions {
  @JsonValue(1)
  actionDialog(1, 'ActionDialog'),
  @JsonValue(2)
  actionToast(2, 'ActionToast'),
  @JsonValue(3)
  actionRelease(3, 'ActionRelease'),
  @JsonValue(4)
  actionCollection(4, 'ActionCollection'),
  @JsonValue(5)
  actionLink(5, 'ActionLink'),
  @JsonValue(6)
  actionDismiss(6, 'ActionDismiss'),
  @JsonValue(7)
  actionAppIcon(7, 'ActionAppIcon');

  const BulletinActions(this.value, this.codeName);
  final int value;
  final String codeName;
}

typedef IBulletinActions = BulletinActions;
typedef BulletinActionType = BulletinActions;
