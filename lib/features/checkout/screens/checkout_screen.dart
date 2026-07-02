import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../cart/providers/cart_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController addressController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  String selectedPaymentMethod = 'Cash on Delivery';

  bool isLoading = false;

  @override
  void dispose() {
    addressController.dispose();
    phoneController.dispose();

    super.dispose();
  }

  // ================= PLACE ORDER =================

  Future<void> placeOrder() async {
    // التأكد من صحة البيانات
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // الحصول على نفس CartProvider
      final cartProvider = context.read<CartProvider>();

      // مسح السلة من Firestore والذاكرة
      await cartProvider.clearCart();

      if (!mounted) return;

      // رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order placed successfully 🎉')),
      );

      // الرجوع إلى شاشة السلة
      Navigator.pop(context);
    } catch (e) {
      debugPrint('PLACE ORDER ERROR: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Something went wrong')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout'), centerTitle: true),

      body: Form(
        key: _formKey,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ================= DELIVERY INFORMATION =================
              Text(
                'Delivery Information',

                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              // ================= ADDRESS =================
              TextFormField(
                controller: addressController,

                maxLines: 3,

                decoration: InputDecoration(
                  labelText: 'Delivery Address',

                  hintText: 'Enter your delivery address',

                  prefixIcon: const Icon(Icons.location_on_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your address';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // ================= PHONE =================
              TextFormField(
                controller: phoneController,

                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  labelText: 'Phone Number',

                  hintText: 'Enter your phone number',

                  prefixIcon: const Icon(Icons.phone_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your phone number';
                  }

                  if (value.trim().length < 11) {
                    return 'Enter a valid phone number';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // ================= PAYMENT METHOD =================
              Text(
                'Payment Method',

                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Card(
                child: RadioListTile<String>(
                  value: 'Cash on Delivery',

                  groupValue: selectedPaymentMethod,

                  onChanged: (value) {
                    setState(() {
                      selectedPaymentMethod = value!;
                    });
                  },

                  title: const Text('Cash on Delivery'),

                  subtitle: const Text('Pay when your order arrives'),

                  secondary: const Icon(Icons.money),
                ),
              ),

              Card(
                child: RadioListTile<String>(
                  value: 'Credit Card',

                  groupValue: selectedPaymentMethod,

                  onChanged: (value) {
                    setState(() {
                      selectedPaymentMethod = value!;
                    });
                  },

                  title: const Text('Credit Card'),

                  subtitle: const Text('Pay securely by card'),

                  secondary: const Icon(Icons.credit_card),
                ),
              ),

              const SizedBox(height: 30),

              // ================= ORDER SUMMARY =================
              Text(
                'Order Summary',

                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [
                    // ================= ITEMS =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text('Items'),

                        Text('${cart.totalItems}'),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ================= SUBTOTAL =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text('Subtotal'),

                        Text('${cart.subtotal.toStringAsFixed(2)} EGP'),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ================= DELIVERY =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text('Delivery Fee'),

                        Text('${cart.deliveryFee.toStringAsFixed(2)} EGP'),
                      ],
                    ),

                    const Divider(height: 25),

                    // ================= TOTAL =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          'Total',

                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 18,
                          ),
                        ),

                        Text(
                          '${cart.total.toStringAsFixed(2)} EGP',

                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 18,

                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ================= PLACE ORDER =================
              SizedBox(
                width: double.infinity,

                height: 55,

                child: ElevatedButton(
                  onPressed: isLoading ? null : placeOrder,

                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Place Order',

                          style: TextStyle(
                            fontSize: 17,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
