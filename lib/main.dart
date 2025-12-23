import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

final Set<String> favoriteUrls = <String>{};

void main() => runApp(const CityPhotosApp());

class CityPhotosApp extends StatelessWidget {
  const CityPhotosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'City Photos',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class City {
  final String name;
  final List<String> photos;

  const City(this.name, this.photos);
}

const cities = <City>[
  City("Istanbul", [
    "https://images.unsplash.com/photo-1524230562381-7fb9e1f7b73b?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=80",
  ]),
  City("Paris", [
    "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1522093007474-d86e9bf7ba6f?auto=format&fit=crop&w=1200&q=80",
  ]),
  City("Tokyo", [
    "https://images.unsplash.com/photo-1549693578-d683be217e58?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1503899036084-c55cdd92da26?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=1200&q=80",
  ]),
  City("London", [
    "https://images.unsplash.com/photo-1469474968028-56623f02e42e?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1488747279002-c8523379faaa?auto=format&fit=crop&w=1200&q=80",
    "https://images.unsplash.com/photo-1473959383410-a7f4d1c1f0a2?auto=format&fit=crop&w=1200&q=80",
  ]),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCityIndex = 0;

  @override
  Widget build(BuildContext context) {
    final city = cities[selectedCityIndex];

    return Scaffold(
      appBar: AppBar(title: const Text("Şehir Fotoğrafları (Demo)")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: cities.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) {
                  final isSelected = i == selectedCityIndex;
                  return ChoiceChip(
                    label: Text(cities[i].name),
                    selected: isSelected,
                    onSelected: (_) => setState(() => selectedCityIndex = i),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: city.photos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, i) {
                  final url = city.photos[i];

                  return Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PhotoViewPage(imageUrl: url),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            placeholder: (context, url) =>
                                Container(color: Colors.black12),
                            errorWidget: (context, url, error) =>
                            const Center(child: Icon(Icons.broken_image)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton(
                          icon: Icon(
                            favoriteUrls.contains(url)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: favoriteUrls.contains(url)
                                ? Colors.red
                                : Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              if (favoriteUrls.contains(url)) {
                                favoriteUrls.remove(url);
                              } else {
                                favoriteUrls.add(url);
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class PhotoViewPage extends StatelessWidget {
  final String imageUrl;

  const PhotoViewPage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fotoğraf")),
      body: InteractiveViewer(
        child: Center(
          child: CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
