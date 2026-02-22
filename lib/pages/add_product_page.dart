import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/global_data.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  
  String? selectedImagePath;

  final List<String> availableImages = [
    "lib/assets/images/montre.jpg",
    "lib/assets/images/sac.jpg",
    "lib/assets/images/parfum.jpg",
    "lib/assets/images/lunette.jpg",
  ];

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      if (selectedImagePath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ere: Ou dwe chwazi yon foto!")),
        );
        return;
      }

      setState(() {
        catalogList.add(Product(
          name: _nameController.text.trim(),
          price: double.parse(_priceController.text),
          description: _descController.text.trim(),
          imagePath: selectedImagePath!,
        ));
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pwodwi ajoute ak siksè!"), backgroundColor: Colors.green),
      );
      
      // Nou voye 'true' pou fè CatalogPage a konnen li dwe refresh
      Navigator.pop(context, true); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un produit")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Choissir un photo *", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: availableImages.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedImagePath == availableImages[index];
                    return GestureDetector(
                      onTap: () => setState(() => selectedImagePath = availableImages[index]),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: isSelected ? Colors.blue : Colors.grey, width: isSelected ? 3 : 1),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(availableImages[index], width: 80, height: 80, fit: BoxFit.cover),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Nom Pwodwi (Lèt sèlman) *"),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Non an obligatwa";
                  if (RegExp(r'[0-9]').hasMatch(v)) return "Non an pa dwe gen chif";
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Pri (€) (Chif sèlman) *"),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Pri a obligatwa";
                  if (double.tryParse(v) == null) return "Mete yon nimewo valid";
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: "Deskripsyon (Lèt sèlman) *"),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Deskripsyon an obligatwa";
                  if (RegExp(r'[0-9]').hasMatch(v)) return "Deskripsyon an pa dwe gen chif";
                  return null;
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, minimumSize: const Size(double.infinity, 50)),
                onPressed: _saveProduct,
                child: const Text("ANREJISTRE", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}