import 'package:flutter/material.dart';

class TokenTypeSelector extends StatefulWidget {
  final List<dynamic> tokenTypeDetails;
  final Function(String tokenTypeNameCode, String tokentypname, bool selected)
      onSelectionChanged;
  final ScrollController tokenTypeScrollController;

  const TokenTypeSelector(
      {super.key,
      required this.tokenTypeDetails,
      required this.onSelectionChanged,
      required this.tokenTypeScrollController});

  @override
  _TokenTypeSelectorState createState() => _TokenTypeSelectorState();
}

class _TokenTypeSelectorState extends State<TokenTypeSelector> {
  String? _selectedTokenName; // ✅ Track selected token
  String? _selectedTokenNameCode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      width: double.infinity,
      child: SingleChildScrollView(
        controller: widget.tokenTypeScrollController,
        scrollDirection: Axis.horizontal,
        child: Row(
          children: widget.tokenTypeDetails.map<Widget>((token) {
            final tokenName = token['tokentypename'];
            final tokenNameCode = token['bookingtype'];
            final tokenColorHex = token['bookingtypecolor'] as String;
            final tokenColor =
                Color(int.parse('0xFF' + tokenColorHex.substring(1)));
           // final tokenAmount = (token['bookingamount'] as num).toDouble();

            return InkWell(
              onTap: () {
                setState(() {
                  if (_selectedTokenNameCode == tokenNameCode) {
                    _selectedTokenName = ''; // unselect if already selected
                    _selectedTokenNameCode = '';
                    widget.onSelectionChanged(_selectedTokenNameCode ?? '',
                        _selectedTokenName ?? '', false);
                  } else {
                    _selectedTokenName = tokenName; // select new
                    _selectedTokenNameCode = tokenNameCode;
                    widget.onSelectionChanged(_selectedTokenNameCode ?? '',
                        _selectedTokenName ?? '', true);
                  }
                });
              },
              child: Container(
                width: 70,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                decoration: BoxDecoration(
                  color: _selectedTokenName == tokenName
                      ? Colors.grey.shade300
                      : tokenColor,
                  borderRadius: BorderRadius.zero,
                  border: Border.all(color: Colors.grey.shade400, width: 0.5),
                ),
                child: Text(
                  tokenName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 9,
                    color: _selectedTokenName == tokenName
                        ? Colors.grey.shade800
                        : Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
