// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tipapp/viewModels/qr/qr_view_model.dart';
// import 'package:tipapp/views/home/payment/payment_add.dart';
// import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
// import 'package:tipapp/widgets/log_with_text.dart';

// class TipBalanceReviewPage extends StatefulWidget {
//   final String profileUrl;
//   const TipBalanceReviewPage({super.key, required this.profileUrl});

//   @override
//   _TipBalancePageState createState() => _TipBalancePageState();
// }

// class _TipBalancePageState extends State<TipBalanceReviewPage> {
//   int amount = 10;
//   int rating = 0;
//   String comment = '';
//   bool isEditing = false;
//   final TextEditingController _controller = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _controller.text = '$amount';
//   }

//   void _onStarTap(int starIndex) {
//     setState(() {
//       rating = starIndex;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final viewModel = Provider.of<QRServiceViewModel>(context, listen: false);

//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 28,
//         forceMaterialTransparency: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: GestureDetector(
//         onTap: () {
//           FocusScope.of(context).unfocus(); // Unfocus to close the keyboard
//         },
//         child: SingleChildScrollView(
//           // Wrap the whole body in a SingleChildScrollView

//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Center(child: LogoWithText()),
//                     const SizedBox(height: 20),
//                     _buildProfileAndRating(),
//                     const SizedBox(height: 10),
//                     _buildCommentSection(),
//                   ],
//                 ),
//               ),
//               _buildAmountSection(
//                   viewModel), // Keep the amount section at the bottom
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileAndRating() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Container(
//           width: 80,
//           height: 80,
//           decoration: BoxDecoration(
//             image: DecorationImage(
//               image: NetworkImage(widget.profileUrl),
//               fit: BoxFit.cover,
//             ),
//             borderRadius: BorderRadius.circular(40),
//           ),
//         ),
//         const SizedBox(height: 10),
//         const Text(
//           "Rate my service",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 10),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(5, (index) {
//             return IconButton(
//               icon: Icon(
//                 index < rating ? Icons.star : Icons.star_border,
//                 size: 40.0,
//                 color: Colors.amber,
//               ),
//               onPressed: () => _onStarTap(index + 1),
//             );
//           }),
//         ),
//       ],
//     );
//   }

//   Widget _buildCommentSection() {
//     return Column(
//       crossAxisAlignment:
//           CrossAxisAlignment.center, // Center content horizontally
//       children: [
//         const Center(
//           child: Text(
//             "What else can I do to improve my service?",
//             style: TextStyle(fontSize: 14),
//           ),
//         ),
//         const SizedBox(height: 5.0),
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: TextField(
//             onChanged: (value) => setState(() => comment = value),
//             decoration: InputDecoration(
//               hintText: 'Type here...',
//               fillColor: const Color(0xFFF8F7FF),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15.0),
//                 borderSide: const BorderSide(
//                   color: Color.fromARGB(255, 207, 200, 200),
//                   width: 2.0,
//                 ),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15.0),
//                 borderSide: const BorderSide(
//                   color: Color.fromARGB(255, 180, 176, 176),
//                   width: 2.0,
//                 ),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(15.0),
//                 borderSide: const BorderSide(color: Colors.black, width: 2.0),
//               ),
//               contentPadding: const EdgeInsets.symmetric(
//                 vertical: 36.0,
//                 horizontal: 16.0,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildAmountSection(QRServiceViewModel viewModel) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(26.0),
//       decoration: const BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(10.0),
//           topRight: Radius.circular(10.0),
//         ),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Amount',
//             style: TextStyle(
//               fontSize: 20.0,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _buildAmountButton(Icons.remove, () => _updateAmount(-10)),
//               _buildAmountDisplay(),
//               _buildAmountButton(Icons.add, () => _updateAmount(10)),
//             ],
//           ),
//           const SizedBox(height: 20),
//           _buildSubmitButton(viewModel),
//         ],
//       ),
//     );
//   }

//   Widget _buildAmountButton(IconData icon, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: CircleAvatar(
//         backgroundColor: Colors.white,
//         child: Icon(icon, color: Colors.black),
//       ),
//     );
//   }

//   Widget _buildAmountDisplay() {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           isEditing = true;
//           _controller.text = amount.toString();
//           _controller.selection = TextSelection.fromPosition(
//             TextPosition(offset: _controller.text.length),
//           );
//         });
//       },
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 45.0),
//         child: isEditing
//             ? SizedBox(
//                 width: 100,
//                 child: TextField(
//                   cursorColor: Colors.white,
//                   controller: _controller,
//                   textAlign: TextAlign.center,
//                   keyboardType: TextInputType.number,
//                   style: const TextStyle(
//                     fontSize: 40.0,
//                     fontWeight: FontWeight.w800,
//                     color: Colors.white,
//                   ),
//                   onChanged: (value) {
//                     if (value.isNotEmpty) {
//                       setState(() {
//                         amount = int.parse(value);
//                       });
//                     }
//                   },
//                   onSubmitted: (value) {
//                     setState(() {
//                       amount = int.parse(value);
//                       isEditing = false;
//                     });
//                   },
//                   onEditingComplete: () {
//                     setState(() {
//                       isEditing = false;
//                     });
//                   },
//                   decoration: const InputDecoration(
//                     border: InputBorder.none,
//                   ),
//                 ),
//               )
//             : Text(
//                 '$amount.00',
//                 style: const TextStyle(
//                   fontSize: 40.0,
//                   fontWeight: FontWeight.w800,
//                   color: Colors.white,
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildSubmitButton(QRServiceViewModel viewModel) {
//     return ElevatedButton(
//       onPressed: () async {
//         if (rating != 0) {
//           if (amount > 1) {
//             await viewModel.createTip(
//                 totalAmount: amount,
//                 totalRating: rating,
//                 totalComment: comment);
//             if (viewModel.createdTip != null) {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const PaymentAddPage()),
//               );
//             } else {
//               ToastNotification.showErrorToast(context, "Tip Send Failed");
//             }
//             if (kDebugMode) {
//               print(amount);
//             }
//           } else {
//             ToastNotification.showErrorToast(
//                 context, "Minimum amount should be 1.00 AED");
//           }
//         } else {
//           ToastNotification.showErrorToast(
//               context, "Review star selection is required ");
//         }
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//       child: const Padding(
//         padding: EdgeInsets.symmetric(vertical: 16),
//         child: Text(
//           'Submit',
//           style: TextStyle(fontSize: 16, color: Colors.black),
//         ),
//       ),
//     );
//   }

//   void _updateAmount(int change) {
//     setState(() {
//       int? currentAmount = int.tryParse(_controller.text);
//       if (currentAmount != null) {
//         amount = (currentAmount + change).clamp(1, 999999);
//         _controller.text = '$amount';
//         _controller.selection = TextSelection.fromPosition(
//           TextPosition(offset: _controller.text.length),
//         );
//       }
//     });
//   }
// }

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/views/home/payment/payment_add.dart';
import 'package:tipapp/views/home/scan/success_tip_tp.dart';
import 'package:tipapp/widgets/errorBarSnack/notification_pop.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class TipBalanceReviewPage extends StatefulWidget {
  final String profileUrl;
  const TipBalanceReviewPage({super.key, required this.profileUrl});

  @override
  _TipBalancePageState createState() => _TipBalancePageState();
}

class _TipBalancePageState extends State<TipBalanceReviewPage> {
  int amount = 10;
  int rating = 0;
  String comment = '';
  bool isEditing = false;
  bool isLoading = false;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = '$amount';
  }

  void _onStarTap(int starIndex) {
    setState(() {
      rating = starIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<QRServiceViewModel>(context, listen: false);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        toolbarHeight: 28,
        forceMaterialTransparency: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GestureDetector(
        // GestureDetector to dismiss the keyboard
        onTap: () {
          FocusScope.of(context).unfocus(); // Unfocus to close the keyboard
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Center(child: LogoWithText()),
                      const SizedBox(height: 20),
                      _buildProfileAndRating(),
                      const SizedBox(height: 10),
                      _buildCommentSection(),
                    ],
                  ),
                ),
              ),
            ),
            _buildAmountSection(viewModel),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileAndRating() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: widget.profileUrl.isEmpty
                  ? Image.asset('lib/utils/home/myprofile.png').image
                  : NetworkImage(widget.profileUrl),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Rate my service",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return IconButton(
              icon: Icon(
                index < rating ? Icons.star : Icons.star_border,
                size: 40.0,
                color: Colors.amber,
              ),
              onPressed: () => _onStarTap(index + 1),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildCommentSection() {
    return Column(
      children: [
        const Text(
          "What else can I do to improve my service?",
          style: TextStyle(
            fontSize: 15.0, // Set font size
            fontStyle: FontStyle.normal, // Set font style to normal
            fontWeight: FontWeight.w800, // Set font weight to 400 (normal)
            color: Color(0xFF414141), // Set color to #414141
          ),
          textAlign: TextAlign.center, // Center text alignment
        ),
        const SizedBox(height: 5.0),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            maxLines: null,
            minLines: 3,
            onChanged: (value) => setState(() => comment = value),
            decoration: InputDecoration(
              hintText: 'Type here...',
              filled: true,
              fillColor: const Color(0xFFF8F7FF),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: const BorderSide(
                  color: Color.fromARGB(255, 207, 200, 200),
                  width: 2.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: const BorderSide(
                  color: Color.fromARGB(255, 180, 176, 176),
                  width: 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: const BorderSide(color: Colors.black, width: 2.0),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16.0,
                horizontal: 16.0,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAmountSection(QRServiceViewModel viewModel) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26.0),
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.0),
          topRight: Radius.circular(10.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Amount',
            style: TextStyle(
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAmountButton(Icons.remove, () => _updateAmount(-10)),
              _buildAmountDisplay(),
              _buildAmountButton(Icons.add, () => _updateAmount(10)),
            ],
          ),
          const SizedBox(height: 20),
          _buildSubmitButton(viewModel),
        ],
      ),
    );
  }

  Widget _buildAmountButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _buildAmountDisplay() {
    return GestureDetector(
      onTap: () {
        setState(() {
          isEditing = true;
          _controller.text = amount.toString();
          _controller.selection = TextSelection.fromPosition(
            TextPosition(offset: _controller.text.length),
          );
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 45.0),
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
                        amount = int.parse(value);
                      });
                    }
                  },
                  onSubmitted: (value) {
                    setState(() {
                      amount = int.parse(value);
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
    );
  }

  Widget _buildSubmitButton(QRServiceViewModel viewModel) {
    return ElevatedButton(
      onPressed: isLoading
          ? null
          : () async {
              setState(() {
                isLoading = true;
              });
              if (rating != 0) {
                if (amount > 1) {
                  await viewModel.createTip(
                    totalAmount: amount,
                    totalRating: rating,
                    totalComment: comment,
                  );
                  if (viewModel.createdTip != null &&
                      viewModel.errorMessage == null) {
                    ToastNotification.showSuccessToast(context, "Tip Sent");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SuccessTipTpPage()),
                    );
                  } else if (viewModel.errorMessage != null) {
                    // Display the error message from the backend
                    ToastNotification.showErrorToast(
                        context, viewModel.errorMessage!);
                  } else {
                    // Fallback error message if no specific error is provided
                    ToastNotification.showErrorToast(
                        context, "Tip Send Failed");
                  }
                } else {
                  ToastNotification.showErrorToast(
                      context, "Minimum amount should be 1.00 AED");
                }
              } else {
                ToastNotification.showErrorToast(
                    context, "Review star selection is required");
              }
              setState(() {
                isLoading = false;
              });
            },
      style: ElevatedButton.styleFrom(
        backgroundColor: isLoading ? Colors.black : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: isLoading
            ? const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.0,
                ),
              )
            : const Text(
                'Submit',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
      ),
    );
  }

  void _updateAmount(int change) {
    setState(() {
      int? currentAmount = int.tryParse(_controller.text);
      if (currentAmount != null) {
        amount = (currentAmount + change).clamp(1, 999999);
        _controller.text = '$amount';
        _controller.selection = TextSelection.fromPosition(
          TextPosition(offset: _controller.text.length),
        );
      }
    });
  }
}
