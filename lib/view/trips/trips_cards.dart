import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project/controller/trips_controller.dart';
import 'package:project/core/constant/app_colors.dart';
import 'package:project/view/reservation.dart/reserve.dart';

class TripsCards extends StatelessWidget {
  final TripsController tripsController = Get.put(TripsController());
  TripsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Obx(
                  () => DropdownButton<String>(
                    isExpanded: true,
                    value: tripsController.selectedTransport.value.isEmpty
                        ? null
                        : tripsController.selectedTransport.value,
                    hint: const Text('Mode', style: TextStyle(fontWeight: FontWeight.w700, ),),
                    underline: const SizedBox(),
                    items: ['Bus', 'Train', 'Taxi']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) =>
                        tripsController.selectedTransport.value = v ?? '',
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Obx(
                () => ActionChip(
                  avatar: const Icon(Icons.access_time, size: 20),
                  label: Text(
                    '${tripsController.minDepartureTime.value.hour}:${tripsController.minDepartureTime.value.minute.toString().padLeft(2, '0')}',
                  ),
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(
                        tripsController.minDepartureTime.value,
                      ),
                    );
                    if (picked != null) {
                      final d = tripsController.minDepartureTime.value;
                      tripsController.minDepartureTime.value = DateTime(
                        d.year,
                        d.month,
                        d.day,
                        picked.hour,
                        picked.minute,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: Obx(() {
            final trips = tripsController.filteredTrips;
            return ListView.builder(
              itemCount: trips.length,
              itemBuilder: (context, index) {
                final trip = trips[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.cardColor,
                    child: Icon(
                      trip.transportMode == 'Bus'
                          ? Icons.directions_bus
                          : trip.transportMode == 'Train'
                          ? Icons.train
                          : Icons.local_taxi,size: 30,
                    ),
                  ),
                  title: Text(
                    trip.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  subtitle: Text(
                    '${trip.destination} • ${trip.departureTime.hour}:${trip.departureTime.minute.toString().padLeft(2, '0')}',style: TextStyle(fontSize: 18),
                  ),
                  trailing: Text(
                    '${trip.budget} DA',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 14
                    ),
                  ),
                  onTap: () => Get.to(ReserveSeat(t: trip)),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
