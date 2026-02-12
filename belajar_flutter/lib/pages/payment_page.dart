import 'package:flutter/material.dart';
import '../widgets/bill_card.dart';
import '../widgets/payment_tile.dart';
import '../dialogs/payment_dialogs.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F2F2),

      /// ===== APPBAR =====
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Pembayaran",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      /// ===== BODY =====
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BillCard(),

            const SizedBox(height: 30),

            const Text(
              "Pilih Metode Pembayaran",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 15),

            /// CASH
            PaymentTile(
              icon: Icons.money,
              color: Colors.green,
              title: "Tunai (Cash)",
              onTap: () => showCashDialog(context),
            ),

            const SizedBox(height: 12),

            /// CARD
            PaymentTile(
              icon: Icons.credit_card,
              color: Colors.purple,
              title: "Kartu Kredit",
              onTap: () => showCardDialog(context),
            ),

            const SizedBox(height: 12),

            /// QR
            PaymentTile(
              icon: Icons.qr_code_2,
              color: Colors.blue,
              title: "QRIS / QR Pay",
              onTap: () => showQRDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}