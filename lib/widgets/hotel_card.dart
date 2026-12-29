import 'package:ghar_manager/model/hotel_model.dart';

import 'package:material_ui/material_ui.dart';

class HotelCard extends StatelessWidget {
  final HotelModel hotel;

  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    // Choose the label color from the status
    Color statusColor = const Color(0xFFB5A9EA);
    if (hotel.status == "Confirmed") {
      statusColor = const Color(0xFFA5CBA5);
    } else if (hotel.status == "Pending") {
      statusColor = const Color(0xFFE5A9A9);
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0E0E0)),
      ),
      child: Row(
        children: [
          // Hotel icon
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: const Color(0xFFE3ECFA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.apartment, color: Color(0xFF456990)),
          ),

          const SizedBox(width: 12),

          // Hotel name and detail
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hotel.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  hotel.detail,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),

          // Status label (saved hotels have no status)
          if (hotel.status != "")
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(hotel.status, style: const TextStyle(fontSize: 12)),
            ),
        ],
      ),
    );
  }
}
