import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:http/http.dart' as http;

class PaymentController extends GetxController {
  String? subTotal;
  String? eventName;
  String? eventID;
  String? bookingId;

  String calculateDiscountedPrice({
    required double price,
    required String discount,
    required String discountType,
    required int numberOfPersons,
    required String eventname,
    required String eventId,
  }) {
    double discountAmount = 0.0;

    if (discountType.toLowerCase() == 'fixed') {
      // Parse fixed discount value and validate
      discountAmount = double.tryParse(discount.replaceAll("\$", "")) ?? 0.0;
    } else if (discountType.toLowerCase() == 'percentage') {
      // Parse percentage discount value and validate
      double percentage = double.tryParse(discount.replaceAll("%", "")) ?? 0.0;
      if (percentage > 0 && percentage <= 100) {
        discountAmount = (price * percentage) / 100;
      } else {
        throw Exception("Invalid percentage discount: $discount");
      }
    } else {
      throw Exception("Invalid discount type: $discountType");
    }

    // Calculate the discounted price per person
    double discountedPricePerPerson =
        (price - discountAmount).clamp(0, double.infinity);

    subTotal = (discountedPricePerPerson * numberOfPersons)
        .toDouble()
        .toInt()
        .toString();
    eventName = eventname.toString();
    eventID = eventId.toString();
    log(subTotal.toString(), name: "SubTotal");
    // Calculate the total price for all persons
    return '\$${(discountedPricePerPerson * numberOfPersons)}';
  }

  String getTotalPrice({
    required double price,
    required int numberOfPersons,
  }) {
    return '\$${(price * numberOfPersons).toString()}';
  }

  String getDiscountText(String discount) {
    return discount.contains("%") ? discount : discount;
  }

  Future<void> makePayment(PurchaseTicketController controller,
      BuildContext context, String bookingid, String paymentIntent) async {
    try {
      bookingId = bookingid;
      if (subTotal != null) {
        //STEP 2: Initialize Payment Sheet
        await Stripe.instance
            .initPaymentSheet(
              paymentSheetParameters: SetupPaymentSheetParameters(
                paymentIntentClientSecret: paymentIntent,
                style: ThemeMode.system,
                merchantDisplayName: 'abhi',
                customFlow: false,
              ),
            )
            .then((value) {});

        //STEP 3: Display Payment sheet
        if (context.mounted) {
          displayPaymentSheet(controller, context, paymentIntent);
        }
      }
    } catch (err) {
      throw Exception(err);
    }
  }

  /// Converts the input amount in dollars to the smallest unit (e.g., cents for USD).
  /// Ensures the amount meets the minimum threshold required by Stripe.
  String calculateStripeAmount(String amount) {
    try {
      // Convert the input string to a double
      int amountDouble = int.parse(amount);

      // Validate the amount
      if (amountDouble < 0.50) {
        throw Exception("Amount must be at least \$0.50.");
      }

      // Convert dollars to cents and return as an integer
      return (amountDouble * 100).toString();
    } catch (e) {
      throw Exception("Invalid amount: ${e.toString()}");
    }
  }

  createPaymentIntent(String amount, String currency) async {
    try {
      //Request body
      Map<String, dynamic> body = {
        'amount': amount,
        'currency': currency,
        // "payment_method_types[]": "card",
        // "payment_method_types": "card",
      };

      //Make post request to Stripe
      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET']}',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: body,
      );
      return json.decode(response.body);
    } catch (err) {
      throw Exception(err.toString());
    }
  }

  displayPaymentSheet(PurchaseTicketController controller, BuildContext context,
      String paymentIntent) async {
    try {
      await Stripe.instance.presentPaymentSheet().then((value) {
        log(value.toString());
        if (context.mounted) {
          controller.purchaseTicketApi(
            context: context,
            eventid: eventID.toString(),
            amount: int.parse(subTotal.toString()),
            currency: "USD",
            intentId: paymentIntent,
            eventName: eventName.toString(),
            bookingId: bookingId.toString(),
          );
        }
      }).onError((error, stackTrace) {
        throw Exception(error);
      });
    } on StripeException catch (e) {
      debugPrint('Error is:---> $e');
      Get.defaultDialog(
        title: "Payment",
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.cancel,
              color: Colors.red,
              size: 100.0,
            ),
            SizedBox(height: 10.0),
            Text("Payment Failed!"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.close(1);
            },
            child: Text("Okay"),
          )
        ],
      );
    } catch (e) {
      debugPrint('$e');
    }
  }
}
