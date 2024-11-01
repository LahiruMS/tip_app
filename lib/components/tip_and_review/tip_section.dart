import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';
import 'package:tipapp/utils/size.dart';

class TipSection extends StatefulWidget {
  const TipSection({super.key});

  @override
  State<TipSection> createState() => _TipSectionState();
}

class _TipSectionState extends State<TipSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    _controller.text = context.read<TipBloc>().state.tipAmount.toStringAsFixed(2);
    super.initState();
  }

  @override
  void dispose() {
    GlobalKeys.navigatorKey.currentContext!.read<TipBloc>().add(ResetTipInputs());
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
      ),
      child: Column(
        children: [
          const SizedBox(height: universalPadding),
          Text(
            AppLocalizations.of(context)!.amount,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w600, color: Colors.white),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: universalPadding),
            child: BlocConsumer<TipBloc, TipState>(
                buildWhen: (previous, current) => previous.tipAmount != current.tipAmount,
                listener: (context, state) {
                  _controller.text = state.tipAmount.toStringAsFixed(2);
                },
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => context.read<TipBloc>().add(OnMinusTipAmount()),
                        child: const CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.remove, color: Colors.black),
                        ),
                      ),
                      const SizedBox(width: universalPadding),
                      Expanded(
                        child: CustomInput(
                          controller: _controller,
                          placeholder: AppLocalizations.of(context)!.typeHere,
                          onChange: (value) => context.read<TipBloc>().add(SetTipAmount(double.parse(value))),
                          textAlign: TextAlign.center,
                          textStyle: Theme.of(context).textTheme.headlineLarge!.copyWith(
                                fontSize: 39.0 * responsiveScaleFactor,
                                color: Colors.white,
                              ),
                          filled: false,
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(width: universalPadding),
                      GestureDetector(
                        onTap: () => context.read<TipBloc>().add(OnPlusTipAmount()),
                        child: const CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.add, color: Colors.black),
                        ),
                      )
                    ],
                  );
                }),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: 200,
            child: RoundedTextButton(
              AppLocalizations.of(context)!.submit,
              onPressed: () => context.read<TipBloc>().add(OnSubmit(context)),
              textStyle: Theme.of(context).textTheme.headlineMedium,
              type: ButtonType.secondary,
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
