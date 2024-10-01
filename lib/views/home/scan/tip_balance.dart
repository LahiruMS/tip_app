import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/tipHistory/tip_history_view_model.dart';
import 'package:tipapp/views/home/my-withdrawals/my-withdrawals.dart';
import 'package:tipapp/views/home/scan/success_tip_sp.dart';
import 'package:tipapp/views/home/scan/success_withdraw.dart';
import 'package:tipapp/widgets/dataNo/empty_data.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';
import 'package:tipapp/widgets/review/review_tip_list_item.dart';

class TipBalancePage extends StatefulWidget {
  const TipBalancePage({super.key});

  @override
  _TipBalancePageState createState() => _TipBalancePageState();
}

void _showCardPopup(BuildContext context, TipViewModel viewModel) {
  int amount = 10; // Initial amount
  final TextEditingController _controller =
      TextEditingController(); // Add this as well
  bool isEditing = false; // Add this to the top of your stateful widget class

//   showModalBottomSheet(
//     context: context,
//     backgroundColor: Colors.transparent,
//     isScrollControlled: true,
//     builder: (BuildContext context) {
//       return StatefulBuilder(
//         builder: (BuildContext context, StateSetter setState) {
//           return Container(
//             decoration: const BoxDecoration(
//               color: Colors.black,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(20.0),
//                 topRight: Radius.circular(20.0),
//               ),
//             ),
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text(
//                   'Amount',
//                   style: TextStyle(
//                     fontSize: 18.0,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           int? currentAmount = int.tryParse(_controller.text);
//                           if (currentAmount != null && currentAmount > 0) {
//                             amount = currentAmount - 10;
//                             _controller.text =
//                                 '$amount'; // Update the text field
//                             _controller.selection = TextSelection.fromPosition(
//                               TextPosition(offset: _controller.text.length),
//                             );
//                           }
//                         });
//                       },
//                       child: const CircleAvatar(
//                         backgroundColor: Colors.white,
//                         child: Icon(Icons.remove, color: Colors.black),
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           isEditing = true;
//                           _controller.text = amount
//                               .toString(); // Initialize text field without .00
//                           _controller.selection = TextSelection.fromPosition(
//                             TextPosition(offset: _controller.text.length),
//                           );
//                         });
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 45.0),
//                         child: isEditing
//                             ? SizedBox(
//                                 width: 100,
//                                 child: TextField(
//                                   cursorColor: Colors.white,
//                                   controller: _controller,
//                                   textAlign: TextAlign.center,
//                                   keyboardType: TextInputType.number,
//                                   style: const TextStyle(
//                                     fontSize: 40.0,
//                                     fontWeight: FontWeight.w800,
//                                     color: Colors.white,
//                                   ),
//                                   onChanged: (value) {
//                                     if (value.isNotEmpty) {
//                                       setState(() {
//                                         amount = int.parse(value);
//                                       });
//                                     }
//                                   },
//                                   onSubmitted: (value) {
//                                     setState(() {
//                                       amount = int.parse(value);
//                                       isEditing = false;
//                                     });
//                                   },
//                                   onEditingComplete: () {
//                                     setState(() {
//                                       isEditing = false;
//                                     });
//                                   },
//                                   decoration: const InputDecoration(
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               )
//                             : Text(
//                                 '$amount.00',
//                                 style: const TextStyle(
//                                   fontSize: 40.0,
//                                   fontWeight: FontWeight.w800,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           int? currentAmount = int.tryParse(_controller.text);
//                           if (currentAmount != null) {
//                             amount = currentAmount + 10;
//                             _controller.text =
//                                 '$amount'; // Update the text field
//                             _controller.selection = TextSelection.fromPosition(
//                               TextPosition(offset: _controller.text.length),
//                             );
//                           }
//                         });
//                       },
//                       child: const CircleAvatar(
//                         backgroundColor: Colors.white,
//                         child: Icon(Icons.add, color: Colors.black),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 28),
//                 const Text(
//                   'AED',
//                   style: TextStyle(
//                     fontSize: 14.0,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 28),
//                 ElevatedButton(
//                   onPressed: amount > 0
//                       ? () async {
//                           await viewModel.createInvoice(totalAmount: amount);
//                           if (viewModel.invoiceResponse != null) {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) =>
//                                       const SuccessTipSpPage()),
//                             );
//                             ToastNotification.showSuccessToast(
//                                 context, viewModel.invoiceResponse!.message);
//                           } else if (viewModel.withdrawBalance != null) {
//                             ToastNotification.showErrorToast(
//                                 context, viewModel.withdrawBalance!.message);
//                           } else {
//                             ToastNotification.showErrorToast(
//                                 context, "Withdraw Unsuccessful");
//                           }
//                           if (kDebugMode) {
//                             print(amount);
//                           }
//                         }
//                       : null, // Disable button but keep it visible
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: amount > 0 ? Colors.white : Colors.grey,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: const Padding(
//                     padding: EdgeInsets.symmetric(vertical: 16),
//                     child: Text(
//                       'Withdraw',
//                       style: TextStyle(fontSize: 16, color: Colors.black),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
// }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context)
                    .viewInsets
                    .bottom, // Adjust for keyboard
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 20.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Amount',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                int? currentAmount =
                                    int.tryParse(_controller.text);
                                if (currentAmount != null &&
                                    currentAmount > 0) {
                                  amount = currentAmount - 10;
                                  if (amount < 0) amount = 0;
                                  _controller.text = '$amount';
                                  _controller.selection =
                                      TextSelection.fromPosition(
                                    TextPosition(
                                        offset: _controller.text.length),
                                  );
                                }
                              });
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child:
                                  const Icon(Icons.remove, color: Colors.black),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isEditing = true;
                                _controller.text = amount.toString();
                                _controller.selection =
                                    TextSelection.fromPosition(
                                  TextPosition(offset: _controller.text.length),
                                );
                              });
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 45.0),
                              child: isEditing
                                  ? SizedBox(
                                      width: 100,
                                      child: TextField(
                                        cursorColor: Colors.white,
                                        controller: _controller,
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        style: const TextStyle(
                                          fontSize: 40.0,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                        onChanged: (value) {
                                          if (value.isNotEmpty) {
                                            setState(() {
                                              amount = int.tryParse(value) ?? 0;
                                              if (amount > 100) {
                                                amount = 100;
                                                _controller.text = '100';
                                              }
                                            });
                                          }
                                        },
                                        onSubmitted: (value) {
                                          setState(() {
                                            amount = int.tryParse(value) ?? 0;
                                            if (amount > 100) {
                                              amount = 100;
                                              _controller.text = '100';
                                            }
                                            isEditing = false;
                                          });
                                        },
                                        onEditingComplete: () {
                                          setState(() {
                                            isEditing = false;
                                          });
                                        },
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    )
                                  : Text(
                                      '$amount.00',
                                      style: const TextStyle(
                                        fontSize: 40.0,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                int? currentAmount =
                                    int.tryParse(_controller.text);
                                if (currentAmount != null &&
                                    currentAmount < 100) {
                                  amount = currentAmount + 10;
                                  if (amount > 100) amount = 100;
                                  _controller.text = '$amount';
                                  _controller.selection =
                                      TextSelection.fromPosition(
                                    TextPosition(
                                        offset: _controller.text.length),
                                  );
                                }
                              });
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color:
                                    amount >= 100 ? Colors.grey : Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.add, color: Colors.black),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'AED',
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        // onPressed: amount > 0
                        //     ? () async {
                        //         await viewModel.createInvoice(
                        //             totalAmount: amount);
                        //         if (viewModel.invoiceResponse != null) {
                        //           Navigator.push(
                        //             context,
                        //             MaterialPageRoute(
                        //                 builder: (context) =>
                        //                     const SuccessTipSpPage()),
                        //           );
                        //           ToastNotification.showSuccessToast(context,
                        //               viewModel.invoiceResponse!.message);
                        //         } else if (viewModel.withdrawBalance != null) {
                        //           ToastNotification.showErrorToast(context,
                        //               viewModel.withdrawBalance!.message);
                        //         } else {
                        //           ToastNotification.showErrorToast(
                        //               context, "Withdraw Unsuccessful");
                        //         }
                        //         if (kDebugMode) {
                        //           print(amount);
                        //         }
                        //       }
                        //     : null, // D// Disable button but keep it visible
                        onPressed: () {
                          ToastNotification.showErrorToast(
                            context,
                            "The withdrawal feature is currently unavailable.",
                          );
                          Future.delayed(const Duration(seconds: 2), () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const SuccessWithdrawSpPage(),
                              ),
                            );
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              amount > 0 ? Colors.white : Colors.grey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          child: Text(
                            'Withdraw',
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

class _TipBalancePageState extends State<TipBalancePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTipsBasedOnRole();
    });
  }

  void _loadTipsBasedOnRole() {
    final viewModel = Provider.of<TipViewModel>(context, listen: false);
    viewModel.loadTipsBasedOnRole();
    viewModel.fetchBalance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        toolbarHeight: 56, // Adjusted toolbar height for consistency
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Consumer<TipViewModel>(
          builder: (context, viewModel, child) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final screenHeight = constraints.maxHeight;
                final screenWidth = constraints.maxWidth;
                final buttonWidth = screenWidth * 0.96;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(child: LogoWithText()),
                    SizedBox(height: screenHeight * 0.01),
                    const Center(
                      child: Text(
                        'Tip Balance',
                        style: TextStyle(
                            fontSize: 20.0, fontWeight: FontWeight.w800),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    _buildTotalTipsSection(screenHeight, viewModel),
                    SizedBox(height: screenHeight * 0.03),
                    Expanded(
                      child: Stack(
                        children: [
                          _buildTipsList(viewModel, screenHeight, screenWidth,
                              buttonWidth),
                          if (viewModel.isLoading)
                            const Positioned.fill(
                              child: Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.black),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildTotalTipsSection(double screenHeight, TipViewModel viewModel) {
    final formattedBalance = viewModel.balanceResponse?.balance != null
        ? NumberFormat.currency(locale: 'en_AE', symbol: '', decimalDigits: 2)
            .format(viewModel.balanceResponse?.balance)
        : '0.00';
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const Text(
            'Amount',
            style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: screenHeight * 0.01),
          Text(
            formattedBalance,
            style: const TextStyle(fontSize: 30.0, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: screenHeight * 0.01),
          const Text(
            'AED',
            style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: screenHeight * 0.02),
        ],
      ),
    );
  }

  Widget _buildTipHistoryTitle(double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: const Text(
        'Tip Received',
        style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTipsList(TipViewModel viewModel, double screenHeight,
      double screenWidth, double buttonWidth) {
    return Card(
      color: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: _buildTipHistoryTitle(screenWidth)),
            SizedBox(height: screenHeight * 0.01),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildTipsListContent(viewModel, screenHeight),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.01),
            viewModel.balanceResponse?.balance != null &&
                    viewModel.balanceResponse!.balance > 0
                ? SizedBox(
                    width: buttonWidth,
                    child: ElevatedButton(
                      onPressed: () {
                        _showCardPopup(context, viewModel);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'Withdraw',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
            SizedBox(height: screenHeight * 0.01),
            viewModel.balanceResponse?.balance != null &&
                    viewModel.balanceResponse!.balance > 0
                ? SizedBox(
                    width: buttonWidth,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyWithdrawals(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'My Withdrawals',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTipsListContent(
      TipViewModel viewModel, double screenHeight) {
    final tipsWidgets = <Widget>[];

    if ((viewModel.userRole == "sp" || viewModel.userRole == "both") &&
        viewModel.userRoleTagBoth == "sp") {
      tipsWidgets.add(SizedBox(height: screenHeight * 0.02));

      // First check if viewModel.tips is null
      if (viewModel.tips != null) {
        if (viewModel.tips!.isNotEmpty) {
          // Add the list of tips
          tipsWidgets.addAll(
            viewModel.tips!.map(
              (tip) => Padding(
                padding: EdgeInsets.only(bottom: screenHeight * 0.01),
                child: ReviewTipListItem(
                  name: '${tip.tipper.firstName} ${tip.tipper.lastName}',
                  amount: tip.amount,
                  date: tip.createdAt,
                  photoUrl: tip.tipper.profilePictureURL,
                ),
              ),
            ),
          );
        } else {
          // Handle the case where the list is empty
          tipsWidgets.add(const NoDataWidget(
            width: 400.0, // Custom width for the image
            height: 180.0, // Custom height for the image
          ));
        }
      } else {
        // Show a loading indicator when tips are null (data is being loaded)
        tipsWidgets.add(
          const Center(
            child: CircularProgressIndicator(
              color: Colors.black,
            ),
          ),
        );
      }
    } else {
      tipsWidgets.add(const NoDataWidget());
    }

    if ((viewModel.userRole == "tp" || viewModel.userRole == "both") &&
        viewModel.userRoleTagBoth == "tp") {
      tipsWidgets.add(SizedBox(height: screenHeight * 0.02));
      if (viewModel.tipper != null) {
        tipsWidgets.addAll(
          viewModel.tipper!.map(
            (tipper) => Padding(
              padding: EdgeInsets.only(bottom: screenHeight * 0.02),
              child: ReviewTipListItem(
                name:
                    '${tipper.serviceProvider.firstName} ${tipper.serviceProvider.lastName}',
                amount: tipper.amount,
                date: tipper.createdAt,
                photoUrl: tipper.serviceProvider.profilePictureUrl,
              ),
            ),
          ),
        );
      } else if (viewModel.isLoading) {
        tipsWidgets.add(
          const Center(
            child: CircularProgressIndicator(
              color: Colors.black,
            ),
          ),
        );
      }
    } else {
      tipsWidgets.add(const NoDataWidget());
    }

    return tipsWidgets;
  }
}
