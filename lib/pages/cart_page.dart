import 'package:flutter/material.dart';
import '../data/global_data.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Fonksyon pou kalkile total la
  double _calculateTotal() {
    return cartList.fold(0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    double total = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon panier"),
        actions: [
          // Bouton pou vide panyen an nèt
          if (cartList.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              onPressed: () {
                setState(() => cartList.clear());
              },
            ),
        ],
      ),
      body: cartList.isEmpty
          ? const Center(
              child: Text(
                "Le panier est vide",
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartList.length,
                    itemBuilder: (context, index) {
                      final item = cartList[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(item.imagePath),
                        ),
                        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("${item.price} €", style: const TextStyle(color: Color(0xFFD4AF37))),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                          onPressed: () {
                            setState(() => cartList.removeAt(index));
                          },
                        ),
                      );
                    },
                  ),
                ),
                
                // Seksyon Total la anba a
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(128, 0, 0, 0), // 128 = opacité (~0.5)

  
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("TOTAL:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          Text("${total.toStringAsFixed(2)} €", 
                            style: const TextStyle(fontSize: 22, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD4AF37),
                          minimumSize: const Size(double.infinity, 55),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        onPressed: total > 0 ? () {
                          // Isit la ou ka mete yon mesaj siksè
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Commande validée avec succès!"))
                          );
                        } : null,
                        child: const Text("Passer la commande", style: TextStyle(color: Colors.black, fontSize: 16)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}