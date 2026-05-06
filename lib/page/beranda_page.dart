import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _button(
              label: "Submit",
              color: Colors.green,
              onTap: () => _showSubmitDialog(context),
            ),

            const SizedBox(height: 12),

            _button(
              label: "Delete",
              color: Colors.red,
              onTap: () => _showDeleteDialog(context),
            ),

            const SizedBox(height: 12),

            _button(
              label: "Show Dialog",
              color: Colors.grey,
              onTap: () => _showDefaultDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Reusable Button
  Widget _button({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  /// 🔹 Submit Dialog
  void _showSubmitDialog(BuildContext context) {
    SimpleAlertDialog.show(
      context,
      title: AlertTitleText("Apakah kamu yakin?"),
      content: AlertContentText("Apakah kamu ingin menambahkan data"),
      onConfirmButtonPressed: (ctx) {
        CherryToast.success(
          inheritThemeColors: true,
          title: const Text("Berhasil menambahkan data!"),
        ).show(context);

        Navigator.pop(context);
      },
    );
  }

  /// 🔹 Delete Dialog
  void _showDeleteDialog(BuildContext context) {
    SimpleAlertDialog.show(
      context,
      title: AlertTitleText("Apakah kamu yakin?"),
      content: AlertContentText("Apakah kamu ingin menghapus data"),
      onConfirmButtonPressed: (ctx) {
        CherryToast.success(
          inheritThemeColors: true,
          title: const Text("Berhasil menghapus data!"),
        ).show(context);

        Navigator.pop(context);
      },
    );
  }

  /// 🔹 Dialog Biasa
  void _showDefaultDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("AlertDialog"),
        content: const Text("Ini AlertDialog"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }
}