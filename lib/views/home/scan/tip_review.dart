import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tipapp/viewModels/qr/qr_view_model.dart';
import 'package:tipapp/views/home/payment/payment_add.dart';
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
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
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
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Center(child: LogoWithText()),
                      SizedBox(height: screenHeight * 0.02),
                      _buildProfileAndRating(),
                      const SizedBox(height: 10.0),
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
              image: NetworkImage(widget.profileUrl),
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
          style: TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 10.0),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            maxLines: null,
            minLines: 5,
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
                borderSide: const BorderSide(
                  color: Colors.black,
                  width: 2.0,
                ),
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
      padding: const EdgeInsets.all(16.0),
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
      onPressed: () async {
        if (amount > 1) {
          await viewModel.createTip(
              totalAmount: amount, totalRating: rating, totalComment: comment);
          if (viewModel.errorMessage == null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PaymentAddPage()),
            );
            ToastNotification.showSuccessToast(context, "Tip Sent");
          } else {
            ToastNotification.showErrorToast(context, "Tip Send Failed");
          }
          if (kDebugMode) {
            print(amount);
          }
        } else {
          ToastNotification.showErrorToast(
              context, "Minimum amount should be 1.00 AED");
        }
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
