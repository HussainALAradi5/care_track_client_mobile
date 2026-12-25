import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/route_paths.dart';
import '../../../constants/texts/booking_texts.dart';
import '../../../controllers/care/booking_draft_controller.dart';
import '../../../controllers/care/booking_options_controller.dart';
import '../../../controllers/care/patient_context_controller.dart';
import '../../../utilities/billing/price_label.dart';
import '../../common/feedback/error_state.dart';
import '../../common/inputs/choice_card.dart';
import '../../common/motion/fade_slide_in.dart';
import 'booking_note.dart';

/// Step 1: which hospital, with its price; one that has no price yet can't be booked.
class HospitalStep extends ConsumerWidget {
  const HospitalStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hospitals = ref.watch(patientContextProvider).value?.hospitals ?? const [];
    final selected = ref.watch(selectedHospitalProvider);
    final options = ref.watch(bookingOptionsProvider);
    final value = options.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < hospitals.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: FadeSlideIn(
              index: i,
              child: ChoiceCard(
                icon: Icons.local_hospital_rounded,
                title: hospitals[i].name,
                subtitle: [
                  ?hospitals[i].city,
                  // The options are newer than the list of hospitals.
                  consultationLabel(
                    value != null && hospitals[i].id == selected?.id ? value.price : hospitals[i].consultationPrice,
                  ),
                ].join(' · '),
                selected: hospitals[i].id == selected?.id,
                onTap: () => ref.read(bookingDraftProvider.notifier).chooseHospital(hospitals[i].id),
              ),
            ),
          ),
        if (options.hasError && !options.isLoading)
          ErrorState(error: options.error!, onRetry: () => ref.invalidate(bookingOptionsProvider))
        else if (value != null && value.price == null)
          BookingNote(icon: Icons.sell_rounded, text: BookingTexts.noPrice, strong: true),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            onPressed: () => context.push(RoutePaths.hospitals),
            icon: const Icon(Icons.travel_explore_rounded),
            label: Text(BookingTexts.otherHospital),
          ),
        ),
      ],
    );
  }
}
