import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ReviewInput extends StatelessWidget {
  const ReviewInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: Text(
            AppLocalizations.of(context)!.whatElseCanIDoToImproveMyService,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: universalPadding),
          child: BlocBuilder<TipBloc, TipState>(
            buildWhen: (previous, current) => previous.reviewController != current.reviewController,
            builder: (context, state) {
              return CustomInput(
                controller: state.reviewController,
                placeholder: AppLocalizations.of(context)!.typeHere,
                maxLines: 5,
              );
            },
          ),
        ),
      ],
    );
  }
}
