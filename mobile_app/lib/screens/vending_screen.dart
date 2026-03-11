import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VendingScreen extends StatefulWidget {
  @override
  _VendingScreenState createState() => _VendingScreenState();
}

class _VendingScreenState extends State<VendingScreen> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  String? _selectedNetwork;
  bool _isProcessing = false;

  final List<Map<String, String>> _networks = [
    {"id": "1", "name": "MTN"},
    {"id": "2", "name": "Glo"},
    {"id": "3", "name": "Airtel"},
    {"id": "4", "name": "9mobile"},
  ];

  Future<void> _processVending() async {
    if (_selectedNetwork == null || _phoneController.text.length < 11 || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please check all fields")));
      return;
    }

    setState(() => _isProcessing = true);

    // Replace with your actual backend URL
    final url = Uri.parse("https://your-vtu-api.com/backend/vend_airtime.php");
    
    try {
      final response = await http.post(
        url,
        body: jsonEncode({
          "user_id": 1, // Example user ID
          "network_id": _selectedNetwork,
          "phone": _phoneController.text,
          "amount": _amountController.text,
        }),
      );

      final result = jsonDecode(response.body);

      if (result['status'] == 'success') {
        _showSuccessDialog();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result['message'])));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Connection error")));
    } finally {
      setState(() => _isProcessing = false);
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Vending Successful"),
        content: Text("Airtime has been sent to ${_phoneController.text}"),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Buy Airtime")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: "Select Network", border: OutlineInputBorder()),
              items: _networks.map((n) => DropdownMenuItem(value: n['id'], child: Text(n['name']!))).toList(),
              onChanged: (val) => setState(() => _selectedNetwork = val),
            ),
            SizedBox(height: 15),
            TextField(
              controller: _phoneController,
              decoration: InputDecoration(labelText: "Phone Number", border: OutlineInputBorder()),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 15),
            TextField(
              controller: _amountController,
              decoration: InputDecoration(labelText: "Amount (₦)", border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 30),
            _isProcessing 
              ? CircularProgressIndicator() 
              : ElevatedButton(
                  onPressed: _processVending,
                  child: Text("Purchase Now"),
                  style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 55)),
                ),
          ],
        ),
      ),
    );
  }
}
