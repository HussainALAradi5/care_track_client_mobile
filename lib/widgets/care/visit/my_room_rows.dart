import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/visit_texts.dart';
import '../../../controllers/workforce/my_rooms_controller.dart';
import '../../../enums/ui/button_variant.dart';
import '../../../models/workforce/my_room_coverage.dart';
import '../../../utilities/time/dates.dart';
import '../../common/buttons/app_button.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/async_body.dart';

/// The room the clinician is checked in to, with Check out. It stays after its planned time and after a handover,
/// because the clinician still has to leave it.
class MyRoomRows extends ConsumerWidget {
  const MyRoomRows({super.key});

  Future<void> _leave(BuildContext context, WidgetRef ref, MyRoomCoverage room) async {
    await ref.read(myRoomsProvider.notifier).checkOut(room);
    if (context.mounted) AppSnack.success(context, VisitTexts.checkedOut(room.roomName));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncBody<List<MyRoomCoverage>>(
    value: ref.watch(myRoomsProvider),
    skeletonRows: 1,
    onRetry: () => ref.invalidate(myRoomsProvider),
    data: (rooms) => Column(
      children: [
        for (final room in rooms.where((r) => r.isCheckedIn))
          Row(
            key: ValueKey(room.id),
            children: [
              Expanded(child: Text(VisitTexts.inRoom(room.roomName, timeOfDayLabel(room.endsAt)))),
              const SizedBox(width: AppSpacing.small),
              AppButton(
                label: VisitTexts.checkOut,
                variant: ButtonVariant.text,
                onPressed: () => _leave(context, ref, room),
                onError: (error) {
                  if (context.mounted) AppSnack.error(context, error);
                },
              ),
            ],
          ),
      ],
    ),
  );
}
