import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Nodata_image_showing_widget.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_token_model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/assets_image_constants.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

class TokenDataContainer extends StatelessWidget {
  final double? height;
  final List<TokensArray>? chartTokenData;
  final bool showGridWise;
  final BuildContext screenContext;
  final String selectedToken; // Controlled token
  final Function(String? tokenName , String? tokenColor) onTokenSelected;

  const TokenDataContainer({
    super.key,
    this.height,
    this.chartTokenData,
    required this.showGridWise,
    required this.screenContext,
    required this.selectedToken,
    required this.onTokenSelected,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = chartTokenData ?? [];

    final totalCount =
        tokens.fold<int>(0, (sum, item) => sum + item.bookingcount);

    return ((chartTokenData == null || chartTokenData!.isEmpty) && showGridWise)
        ? Container(
            width: double.infinity,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.grey.shade200),
              color: Colors.grey.shade200,
            ),
            height: height,
            child: Center(
              child: shownodataimageandmessage(
                  context,
                  CommonImages.nomessagefound,
                  120,
                  170,
                  'NO Data Found',
                  false,
                  '',
                  Colors.grey),
            ),
          )
        : Container(
            height: height ?? 50,
            width: double.infinity,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.grey.shade400),
              color: Colors.grey.shade100,
            ),
            child: showGridWise
                ? Align(
                    alignment: Alignment.topLeft,
                    child: Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: [
                        if (tokens.isNotEmpty)
                          _allTokenItem(totalCount, context, showGridWise),
                        ...tokens.map((token) =>
                            _tokenItem(token, context, showGridWise)),
                      ],
                    ),
                  )
                : Align(
                    alignment: Alignment.topLeft,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (tokens.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: _allTokenItem(
                                  totalCount, context, showGridWise),
                            ),
                          ...tokens.map((token) => Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: _tokenItem(token, context, showGridWise),
                              )),
                        ],
                      ),
                    ),
                  ),
          );
  }

  Widget _tokenItem(
      TokensArray token, BuildContext context, bool showGridWise) {
    final isSelected = selectedToken == token.bookingtypename;
    final bgColor = isSelected
        ?  Provider.of<ColorNotifier>(context).selectedColor
        : Colors.white;
    final txtColor = isSelected
        ? Colors.white
        : ColorConstants().hexToColor(token.tokenColor ?? '', screenContext);

    return InkWell(
      onTap: () => onTokenSelected(token.bookingtypename , token.tokenColor),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(3),
          border: Border.all(color: txtColor),
        ),
        child: Column(
          children: [
            Text(
              token.bookingcount.toString(),
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: !showGridWise ? 16 : 18,
                  color: txtColor),
            ),
            SizedBox(height: !showGridWise ? 1 : 3),
            Text(
              token.bookingtypename,
              style: TextStyle(
                  fontSize: 9, fontWeight: FontWeight.bold, color: txtColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _allTokenItem(
      int totalCount, BuildContext context, bool showGridWise) {
    final isSelected = selectedToken == "ALL";
    final bgColor = isSelected
        ? Provider.of<ColorNotifier>(context).selectedColor
        : Colors.green.shade100;
    final txtColor = isSelected ? Colors.white : Colors.black;

    return InkWell(
      onTap: () => onTokenSelected("ALL" , "#000000" ),//here change
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(3),
          border: Border.all(color: bgColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              totalCount.toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: !showGridWise ? 16 : 18,
                color: txtColor,
              ),
            ),
            Text(
              "ALL",
              style: TextStyle(
                fontSize: !showGridWise ? 9 : 11,
                fontWeight: FontWeight.w600,
                color: txtColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
