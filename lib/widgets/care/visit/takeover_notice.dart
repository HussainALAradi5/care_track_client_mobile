import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../utilities/text/isolate.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/texts/takeover_texts.dart';
import '../../../controllers/auth/auth_controller.dart';
import '../../../controllers/care/takeover_controller.dart';
import '../../../controllers/care/visit_controller.dart';
import '../../../enums/ui/button_variant.dart';
import '../../../models/care/takeover_request.dart';
import '../../common/buttons/app_button.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/app_snack.dart';
import '../../common/feedback/error_state.dart';

/// The request to take this visit over: the doctor asked answers it, the responsible doctor can take it back. Nothing
/// shows while nobody is asked.
class TakeoverNotice extends ConsumerWidget {
  const TakeoverNotice({super.key, required this.appointmentId});

  final String appointmentId;

  /// The notice goes with its answer, so the page says what happened.
  Future<void> _run(BuildContext context, Future<void> Function() action, String done) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      if (messenger.mounted) AppSnack.success(messenger.context, done);
    } catch (error) {
      if (messenger.mounted) AppSnack.error(messenger.context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = takeoverProvider(appointmentId);
    final waiting = ref.watch(provider);
    final request = waiting.value;
    if (request == null) {
      if (!waiting.hasError) return const SizedBox.shrink();
      return ErrorState(error: waiting.error!, onRetry: () => ref.invalidate(provider));
    }
    final isAsked = ref.watch(signedInUserIdProvider) == request.askedDoctorId;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.medium),
      child: SectionCard(
        icon: Icons.swap_horiz_rounded,
        title: isAsked
            ? TakeoverTexts.askedTitle(request.askedByName)
            : TakeoverTexts.waitingTitle(request.askedDoctorName),
        hint: isAsked ? TakeoverTexts.askedHint : TakeoverTexts.waitingHint,
        children: [
          Text(isolate(request.reason)),
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: isAsked ? _answers(context, ref, request) : [_withdraw(context, ref, request)],
          ),
        ],
      ),
    );
  }

  List<Widget> _answers(BuildContext context, WidgetRef ref, TakeoverRequest request) => [
    AppButton(
      label: TakeoverTexts.accept,
      icon: Icons.check_circle_outline_rounded,
      onPressed: () => _run(
        context,
        () => ref.read(visitProvider(appointmentId).notifier).takeOver(request.id),
        TakeoverTexts.accepted,
      ),
    ),
    AppButton(
      label: TakeoverTexts.decline,
      variant: ButtonVariant.outlined,
      onPressed: () => _run(
        context,
        () => ref.read(takeoverProvider(appointmentId).notifier).decline(request),
        TakeoverTexts.declined,
      ),
    ),
  ];

  Widget _withdraw(BuildContext context, WidgetRef ref, TakeoverRequest request) => AppButton(
    label: TakeoverTexts.withdraw,
    icon: Icons.undo_rounded,
    variant: ButtonVariant.outlined,
    onPressed: () => _run(
      context,
      () => ref.read(takeoverProvider(appointmentId).notifier).withdraw(request),
      TakeoverTexts.withdrawn,
    ),
  );
}
