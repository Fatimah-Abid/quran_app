import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

class SelectScriptScreen extends StatefulWidget {
  const SelectScriptScreen({super.key});

  @override
  _SelectScriptScreenState createState() => _SelectScriptScreenState();
}

class _SelectScriptScreenState extends State<SelectScriptScreen> {
  String _selectedScript = 'assets/quran.json';

  @override
  void initState() {
    super.initState();
    _loadSelectedScript();
  }

  Future<void> _loadSelectedScript() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedScript =
          prefs.getString('selected_script') ?? 'assets/quran.json';
    });
  }

  Future<void> _saveSelectedScript(String script) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_script', script);
    setState(() {
      _selectedScript = script;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Select Quran Script',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF009688),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Beautiful Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF009688).withOpacity(0.12),
                    const Color(0xFF009688).withOpacity(0.06),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF009688).withOpacity(0.2),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF009688).withOpacity(0.1),
                    spreadRadius: 0,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF009688).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.menu_book,
                      size: 32,
                      color: Color(0xFF009688),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Choose Your Script Style',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF009688),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select your preferred Arabic script style',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Options Container with Enhanced Design
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.12),
                    spreadRadius: 0,
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  _buildRadioTile('Noor-e-Huda Script', 'assets/noor.json', Icons.auto_awesome, 'Beautiful traditional script'),
                  _buildDivider(),
                  _buildRadioTile('Uthmani Script', 'assets/quran.json', Icons.book, 'Standard Mushaf script'),
                  _buildDivider(),
                  _buildRadioTile('Indo-Pak Script', 'assets/indo.json', Icons.text_fields, 'Indo-Pakistani style'),
                  const SizedBox(height: 8),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioTile(String title, String value, IconData icon, String description) {
    bool isSelected = _selectedScript == value;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected 
            ? const Color(0xFF009688).withOpacity(0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected 
            ? Border.all(color: const Color(0xFF009688).withOpacity(0.2), width: 1)
            : null,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected 
                ? const Color(0xFF009688).withOpacity(0.15)
                : Colors.grey.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: isSelected 
                ? Border.all(color: const Color(0xFF009688).withOpacity(0.3), width: 1)
                : null,
          ),
          child: Icon(
            icon,
            color: isSelected 
                ? const Color(0xFF009688)
                : Colors.grey[600],
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? const Color(0xFF009688) : Colors.black87,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            description,
            style: TextStyle(
              fontSize: 13,
              color: isSelected ? Colors.grey[700] : Colors.grey[600],
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Radio(
            value: value,
            groupValue: _selectedScript,
            activeColor: const Color(0xFF009688),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            onChanged: (selectedValue) {
              _saveSelectedScript(selectedValue as String);
            },
          ),
        ),
        onTap: () {
          _saveSelectedScript(value);
        },
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Divider(
        height: 1,
        thickness: 0.8,
        color: Colors.grey[200],
      ),
    );
  }
}