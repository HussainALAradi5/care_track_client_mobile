import 'package:flutter/material.dart';

import '../enums/pharmacy/medicine_control.dart';
import '../enums/ui/status_tone.dart';
import '../models/ui/status_style.dart';

/// Badge of each kind of medicine a doctor or patient has to know about; the others have none.
const controlStyles = <MedicineControl, StatusStyle>{
  MedicineControl.semiControlled: StatusStyle(
    label: 'Semi-controlled',
    tone: StatusTone.info,
    icon: Icons.shield_outlined,
  ),
  MedicineControl.controlled: StatusStyle(
    label: 'Controlled',
    tone: StatusTone.danger,
    icon: Icons.lock_outline_rounded,
  ),
};
