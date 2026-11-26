import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,  
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Favorite cards"),
        ),
        body: Column(
          children: const [
            FavoriteCard(isFavorite: true),
            FavoriteCard(isFavorite: false),
            FavoriteCard(isFavorite: true),
          ],
        ),
      ),
    ));
 
 
class FavoriteCard extends StatefulWidget {//yg use stateful cuz yg jg oy pel tapped on heart button
  final bool isFavorite;
  const FavoriteCard({super.key, this.isFavorite = false}); //

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
   bool _isFavorite = widget.isFavorite;

  void _toggleFavorite() {     //flip the value of _isFavorite when the button is pressed
    setState(() {           // prab flutter oy redraw the card 
      _isFavorite = !_isFavorite; //ber ot dak the value do tae the screen ot te
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(  // take all free speace pushing the heart to the far right
            child: Column(  
              crossAxisAlignment: CrossAxisAlignment.start, //align the text to the left
              children: const [
                Text(
                  'title',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8), //
                Text('description'),
              ],
            ),
          ),
          IconButton( // a heart del arch be trapped and calls traggleFavorite when pressed
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}