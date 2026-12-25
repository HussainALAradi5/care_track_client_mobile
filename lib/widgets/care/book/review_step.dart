import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/booking_texts.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../controllers/care/booking_draft_controller.dart';
import '../../../controllers/care/booking_options_controller.dart';
import '../../../controllers/care/patient_context_controller.dart';
import '../../../utilities/billing/price_label.dart';
import '../../../utilities/time/dates.dart';
import '../../common/motion/fade_slide_in.dart';
import 'booking_note.dart';
import 'review_row.dart';

/// Step 4: what will be sent, and a note that staff still confirm it.
class ReviewStep extends ConsumerWidget {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(bookingDraftProvider);
    final hospital = ref.watch(selectedHospitalProvider);
    final options = ref.watch(bookingOptionsProvider).value;
    final price = options?.price;
    final slot = draft.slot;
    final rows = [
      (Icons.local_hospital_rounded, BookingTexts.stepHospital, hospital?.name ?? ''),
      (Icons.person_rounded, BookingTexts.stepClinician, draft.doctor?.name ?? ''),
      (
        Icons.schedule_rounded,
        BookingTexts.stepTime,
        slot == null
            ? ''
            : visitTime(
                slot.startsAt,
                slot.endsAt,
                utcOffsetMinutes: slot.clock.difference(onClock(slot.startsAt, 0)).inMinutes,
                timeZone: options?.timeZone,
              ),
      ),
      (Icons.sell_rounded, BookingTexts.price, price == null ? '' : priceToPay(price)),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++)
          FadeSlideIn(
            index: i,
            child: ReviewRow(icon: rows[i].$1, label: rows[i].$2, value: rows[i].$3),
          ),
        const SizedBox(height: 8),
        if (draft.priceChanged)
          BookingNote(icon: Icons.price_change_rounded, text: CommonTexts.errorCodes['PRICE_CHANGED']!, strong: true),
        BookingNote(icon: Icons.info_outline_rounded, text: BookingTexts.reviewNote),
      ],
    );
  }
}
