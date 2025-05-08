
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:delivio_delivery_man/features/language/logic/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';


class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String? selectedLanguageCode;
  late String initialLanguageCode;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentLocale = Localizations.localeOf(context);
    initialLanguageCode = currentLocale.languageCode;
    selectedLanguageCode ??= initialLanguageCode;
  }

  Map<String, String> getLanguages(BuildContext context) {
    final Map<String, String> languages = {
      S.of(context).anglais: "en",
      S.of(context).francais: "fr",
      S.of(context).arabe: "ar",

    };

    // Alphabetical sorting by language names (keys)
    final sortedEntries = languages.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return Map.fromEntries(sortedEntries);
  }


  @override
  Widget build(BuildContext context) {
    final languages = getLanguages(context);
    final isSelectionChanged = selectedLanguageCode != null &&
        selectedLanguageCode != initialLanguageCode;

    return Scaffold(
      backgroundColor: ColorsManager.lightGray,
      appBar: AppBar(
        backgroundColor: ColorsManager.lightGray,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, size: 30),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 13.w),
              child: Text(S.of(context).langue_preferee,
                  style: TextStyles.contentDialog),
            ),
            verticalSpace(10),
            Expanded(
              child: ListView(
                children: languages.entries
                    .map((entry) => _buildLanguageField(
                  context,
                  entry.key,
                  entry.value,
                ))
                    .toList(),
              ),
            ),
            verticalSpace(20),
            AppMainButton(
              buttonText: S.of(context).valider,
              backgroundColor: isSelectionChanged
                  ? ColorsManager.primaryColor
                  : ColorsManager.primaryColor.withOpacity(0.5),
              textStyle: TextStyles.titleButton,
              onPressed: () {
                if (!isSelectionChanged) return;
                context
                    .read<LanguageCubit>()
                    .changeLanguage(selectedLanguageCode!);
                Navigator.pop(context,selectedLanguageCode);
              },
            ),
            verticalSpace(30),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageField(
      BuildContext context, String languageName, String languageCode) {
    final isSelected = selectedLanguageCode == languageCode;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedLanguageCode == languageCode) {
            selectedLanguageCode = null; // Deselects if already selected
          } else {
            selectedLanguageCode =
                languageCode; // Select the chosen language
          }
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: ColorsManager.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color:
              isSelected ? ColorsManager.primaryColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(languageName, style: TextStyles.contentDialog),
              if (isSelected)
                const Icon(Icons.check, color: ColorsManager.primaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
