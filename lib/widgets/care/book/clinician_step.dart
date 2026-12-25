import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/booking_texts.dart';
import '../../../controllers/care/booking_draft_controller.dart';
import '../../../controllers/care/booking_options_controller.dart';
import '../../../utilities/text/initials.dart';
import '../../common/feedback/async_body.dart';
import '../../common/feedback/empty_state.dart';
import '../../common/inputs/choice_card.dart';
import '../../common/motion/fade_slide_in.dart';

const _typingPause = Duration(milliseconds: 350);

/// Step 2: a doctor of the hospital, the patient's own first. The search appears when there is more than one page.
class ClinicianStep extends ConsumerStatefulWidget {
  const ClinicianStep({super.key});

  @override
  ConsumerState<ClinicianStep> createState() => _ClinicianStepState();
}

class _ClinicianStepState extends ConsumerState<ClinicianStep> {
  Timer? _pause;
  String _search = '';
  bool _searching = false;

  @override
  void dispose() {
    _pause?.cancel();
    super.dispose();
  }

  void _typed(String text) {
    _pause?.cancel();
    _pause = Timer(_typingPause, () => setState(() => _search = text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final page = ref.watch(bookableDoctorsProvider(_search));
    final chosen = ref.watch(bookingDraftProvider.select((d) => d.doctor?.id));
    // Once shown it stays, also when a search finds only a few.
    _searching = _searching || (page.value?.hasNext ?? false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_searching) ...[
          TextField(
            onChanged: _typed,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              labelText: BookingTexts.searchDoctor,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 12),
        ],
        AsyncBody(
          value: page,
          skeletonRows: 3,
          onRetry: () => ref.invalidate(bookableDoctorsProvider),
          data: (result) {
            final doctors = result?.items ?? const [];
            if (doctors.isEmpty) {
              return _search.isEmpty
                  ? EmptyState(
                      icon: Icons.group_off_rounded,
                      title: BookingTexts.noDoctors,
                      hint: BookingTexts.noDoctorsHint,
                    )
                  : EmptyState(
                      icon: Icons.search_off_rounded,
                      title: BookingTexts.noDoctorMatch,
                      hint: BookingTexts.noDoctorMatchHint,
                    );
            }
            return Column(
              children: [
                for (var i = 0; i < doctors.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FadeSlideIn(
                      index: i,
                      child: ChoiceCard(
                        initials: initialsOf(doctors[i].name),
                        title: doctors[i].name,
                        subtitle: doctors[i].departmentName,
                        mark: doctors[i].onCareTeam ? BookingTexts.yourDoctor : null,
                        selected: doctors[i].id == chosen,
                        onTap: () => ref.read(bookingDraftProvider.notifier).chooseDoctor(doctors[i]),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
