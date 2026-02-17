import 'package:flutter/material.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

ValueNotifier<bool> isDarkMode = ValueNotifier(false);
ValueNotifier<Session?> sessionNotifier = ValueNotifier<Session?>(null);
ValueNotifier<ProfileModel?> authProfileNotifier = ValueNotifier(null);
