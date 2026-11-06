import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/common/utils/format_date.dart';
import 'package:biblioteca/app/common/widgets/app_snack_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_app_bar.dart';
import 'package:biblioteca/app/common/widgets/custom_scaffold.dart';
import 'package:biblioteca/app/common/widgets/reading_goal_dialog.dart';
import 'package:biblioteca/app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:biblioteca/app/features/profile/presentation/widgets/custom_profile_card.dart';
import 'package:biblioteca/app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_app_bar_model.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/models/custom_text_field_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/utils/device_size.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:biblioteca/core/widgets/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../common/constants/app_routes.dart';

part 'pages/settings_page.dart';
