import 'package:flutter/material.dart';
import 'package:wisata_candi_fheysia/models/candi.dart';

import '../screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  //todo 1: deklarasi variable yang diinginkan
  final Candi candi;
  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    // todo 6 implementasi routing ke detail screen
    return InkWell(
      onTap: (){
        Navigator.push(
            context,
            MaterialPageRoute(
              builder:(context) => DetailScreen(candi: candi),),
        );
      },
      child: Card (
        // todo 2 tetapkan paramter shape, margin , dan elevation dari card
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: EdgeInsets.all(4),
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //TODO: 3 buat image sebagai anak dari column
            Expanded(
              // todo 7 implemnetasi hero animation
              child: ClipRRect(
                child: Image.asset(
                    candi.imageAsset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                ),
              ),
            ),
            // TODO: 4. buat text sebagai anak dari column
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: Text(
                candi.name,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                ),
              ),
            ),
            //TODO: 5. buat text sebagai anak dari column
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text(
                candi.type,
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
