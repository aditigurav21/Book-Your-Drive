
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // GoogleMapController? mapController;

  LatLng currentLocation = LatLng(18.5204, 73.8567);

  final TextEditingController pickupController =
      TextEditingController(text: "Current Live Location");

  final TextEditingController destinationController =
      TextEditingController();

  DateTime selectedDateTime = DateTime.now();

  List<String> recentLocations = [
    "Pune Station",
    "FC Road",
    "Viman Nagar",
    "Kothrud",
  ];

  List<String> popularLocations = [
    "Airport",
    "Phoenix Mall",
    "Hinjewadi",
    "Baner",
  ];

  @override
  void initState() {
    super.initState();
    requestLocation();
  }

  Future<void> requestLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
    });
  }

  Future<void> pickDateTime() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        setState(() {
          selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              child: Center(
                child: Text(
                  "SoberBuddy",
                  style: TextStyle(fontSize: 28),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Ride History"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {},
            ),
            SwitchListTile(
              title: const Text("Dark Mode"),
              value: widget.isDark,
              onChanged: (value) {
                widget.onToggleTheme();
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Sign Out"),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          // GoogleMap(
          //   initialCameraPosition: CameraPosition(
          //     target: currentLocation,
          //     zoom: 14,
          //   ),
          //   myLocationEnabled: true,
          //   myLocationButtonEnabled: true,
          //   onMapCreated: (controller) {
          //     mapController = controller;
          //   },
          // ),

          FlutterMap(
  options: MapOptions(
    initialCenter: currentLocation,
    initialZoom: 14,
  ),
  children: [
    TileLayer(
      urlTemplate:
          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'com.example.soberbuddy',
    ),

    MarkerLayer(
      markers: [
        Marker(
          point: currentLocation,
          width: 80,
          height: 80,
          child: const Icon(
            Icons.location_pin,
            color: Colors.red,
            size: 40,
          ),
        ),
      ],
    ),
  ],
),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.topLeft,
                child: Builder(
                  builder: (context) => CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.22,
            minChildSize: 0.22,
            maxChildSize: 0.65,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 50,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      TextField(
                        controller: pickupController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.my_location),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.map),
                            onPressed: () {},
                          ),
                          hintText: "Pickup Location",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: destinationController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.location_on),
                          hintText: "Search Destination",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Recent Locations",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...recentLocations.map(
                        (location) => ListTile(
                          leading: const Icon(Icons.history),
                          title: Text(location),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "Popular Locations",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...popularLocations.map(
                        (location) => ListTile(
                          leading: const Icon(Icons.local_fire_department),
                          title: Text(location),
                        ),
                      ),

                      const SizedBox(height: 16),

                      ListTile(
                        leading: const Icon(Icons.calendar_month),
                        title: Text(
                          DateFormat('dd MMM yyyy - hh:mm a')
                              .format(selectedDateTime),
                        ),
                        trailing: ElevatedButton(
                          onPressed: pickDateTime,
                          child: const Text("Change"),
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 58,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Book Driver",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
