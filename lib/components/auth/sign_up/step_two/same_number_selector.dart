import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class SameNumberSelector extends StatefulWidget {
  const SameNumberSelector({super.key});

  @override
  State<SameNumberSelector> createState() => _SameNumberSelectorState();
}

class _SameNumberSelectorState extends State<SameNumberSelector> {
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.forceReload != current.forceReload,
      builder: (context, state) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: _isChecked,
                  onChanged: state.phoneController.text.isNotEmpty
                      ? (bool? value) {
                          setState(() {
                            _isChecked = value!;
                          });
                          if (value!) {
                            state.whatsappController.text = state.phoneController.text;
                          } else {
                            state.whatsappController.clear();
                          }
                          context.read<SignUpBloc>().add(ForceReload());
                        }
                      : null,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.useSameNumber,
                style: Theme.of(context).textTheme.titleSmallQuaternary.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
