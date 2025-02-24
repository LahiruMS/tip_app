import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';
import 'package:tipapp/utils/utils.dart';

import '../../routes/routes.dart';
import '../common/core/buttons/rounded_text_button/variants.dart';

class TipSection extends StatefulWidget {
  const TipSection({super.key});

  @override
  State<TipSection> createState() => _TipSectionState();
}

class _TipSectionState extends State<TipSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    _controller.text =
        context.read<TipBloc>().state.tipAmount.toStringAsFixed(2);
    super.initState();
  }

  @override
  void dispose() {
    GlobalKeys.navigatorKey.currentContext!
        .read<TipBloc>()
        .add(ResetTipInputs());
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: screenWidth,
            height: 192,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 255, 255, 255),
              border: Border.all(
                color: Colors.black.withOpacity(0.3),
                width: 1.0,
              ),
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  const SizedBox(height: 35),
                  Text(
                    AppLocalizations.of(context)!.amount,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontSize: 13,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                  ),
                  BlocConsumer<TipBloc, TipState>(
                    buildWhen: (previous, current) =>
                        previous.tipAmount != current.tipAmount,
                    listener: (context, state) {
                      _controller.text = state.tipAmount.toStringAsFixed(2);
                    },
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () =>
                                context.read<TipBloc>().add(OnMinusTipAmount()),
                            child: const CircleAvatar(
                              backgroundColor: Colors.black,
                              radius: 31,
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: universalPadding),
                          Expanded(
                            child: CustomInput(
                              controller: _controller,
                              textAlign: TextAlign.center,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 42.0 * responsiveScaleFactor,
                                    color: Colors.black,
                                  ),
                              filled: false,
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                              ),
                              cursorColor: Colors.black,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: false,
                              ),
                              inputFormatters: [decimalPointFormatter(2)],
                              onTapOutside: (e) {
                                FocusScope.of(context).unfocus();
                                final amount = double.parse(_controller.text);
                                context
                                    .read<TipBloc>()
                                    .add(SetTipAmount(amount));
                                _controller.text = amount.toStringAsFixed(2);
                              },
                            ),
                          ),
                          const SizedBox(width: universalPadding),
                          GestureDetector(
                            onTap: () =>
                                context.read<TipBloc>().add(OnPlusTipAmount()),
                            child: const CircleAvatar(
                              backgroundColor: Colors.black,
                              radius: 31,
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Text(
                    AppLocalizations.of(context)!.aed,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: 13,
                        color: const Color.fromARGB(255, 0, 0, 0)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(Icons.edit),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          // SizedBox(
          //   height: Platform.isIOS ? 210 : 250,
          // ),
          SizedBox(
            height: 250,
          ),
          SizedBox(
            width: 350,
            child: BlocBuilder<TipBloc, TipState>(
              buildWhen: (previous, current) =>
                  previous.tipAmount != current.tipAmount,
              builder: (context, state) {
                String buttonTitle = state.tipAmount == 0
                    ? AppLocalizations.of(context)!.skip
                    : AppLocalizations.of(context)!.submit;

                Color backgroundColor =
                    state.tipAmount == 0 ? Colors.white : Colors.black;
                Color fontColor =
                    state.tipAmount == 0 ? Colors.black : Colors.white;

                return RoundedTextButton(
                  height: 48,
                  buttonTitle,
                  hasBlackBorder: true,

                  onPressed: () {
                    // Retrieve the current tip amount and other details to be passed
                    final tipAmount = double.parse(_controller.text);

                    // Debug print statements to log data

                    final currentState = context.read<TipBloc>().state;

                    // Trigger the events
                    context.read<TipBloc>().add(SetTipAmount(tipAmount));

                    // If tipAmount is 0, trigger Skip and navigate to FeedbackSuccess
                    if (tipAmount == 0) {
                      context.read<TipBloc>().add(OnSubmit(context));
                      context.read<TipBloc>().add(ResetTipInputs());
                      Toast.success(AppLocalizations.of(
                              GlobalKeys.navigatorKey.currentContext!)!
                          .feedbackSent);
                      Navigator.pushNamed(
                        context,
                        Routes
                            .feedackSucsess, // Navigate to feedback success screen
                      );
                    } else {
                      // Otherwise, submit and navigate to Payment screen
                      // context.read<TipBloc>().add(OnSubmit(context));
                      context.read<TipBloc>().add(ResetTipInputs());

                      Navigator.pushNamed(
                        context,
                        Routes.payment, // Navigate to payment screen
                        arguments: {
                          'tipAmount':
                              tipAmount, // Pass the TipAmount to the payment screen
                        },
                      );
                    }
                  },

                  textStyle: Theme.of(context).textTheme.headlineMedium,
                  color: backgroundColor,
                  textColor: fontColor,
                  type: ButtonType.secondary,
                  // loading: state.isSubmitting,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
