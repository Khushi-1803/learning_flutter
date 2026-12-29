import 'package:favourite_places/models/places.dart';
import 'package:favourite_places/screens/map.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart' hide Location;
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key, required this.onSelectLocation});

  final void Function(PlaceLocation location) onSelectLocation;

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  PlaceLocation? _pickedLocation;
  var _isGettingLocation = false;
  String? _errorMessage;

  void _showError(String message) {
    if (!mounted) {
      return;
    }
    setState(() {
      _errorMessage = message;
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<String> _reverseGeocode(double lat, double lng) async {
    try {
      final placemarks = await Geocoding().placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final parts = <String>[
          if (place.name != null && place.name!.trim().isNotEmpty)
            place.name!.trim(),
          if (place.street != null &&
              place.street!.trim().isNotEmpty &&
              place.street!.trim() != place.name?.trim())
            place.street!.trim(),
          if (place.subLocality != null && place.subLocality!.trim().isNotEmpty)
            place.subLocality!.trim(),
          if (place.locality != null && place.locality!.trim().isNotEmpty)
            place.locality!.trim(),
          if (place.administrativeArea != null &&
              place.administrativeArea!.trim().isNotEmpty)
            place.administrativeArea!.trim(),
          if (place.postalCode != null && place.postalCode!.trim().isNotEmpty)
            place.postalCode!.trim(),
          if (place.country != null && place.country!.trim().isNotEmpty)
            place.country!.trim(),
        ];
        if (parts.isNotEmpty) {
          return parts.join(', ');
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to resolve street address. Using coordinates instead.',
            ),
          ),
        );
      }
    }
    return 'Lat: ${lat.toStringAsFixed(5)}, Lng: ${lng.toStringAsFixed(5)}';
  }

  Future<void> _savePlace(double latitude, double longitude) async {
    final address = await _reverseGeocode(latitude, longitude);
    if (!mounted) {
      return;
    }

    final placeLocation = PlaceLocation(
      lattitude: latitude,
      longitude: longitude,
      address: address,
    );

    setState(() {
      _pickedLocation = placeLocation;
      _errorMessage = null;
    });
    widget.onSelectLocation(placeLocation);
  }

  Future<void> _getCurrentLocation() async {
    final location = Location();

    try {
      var serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          _showError(
            'Location services are disabled. Please enable GPS and try again.',
          );
          return;
        }
      }

      var permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
      }

      if (permissionGranted == PermissionStatus.deniedForever) {
        _showError(
          'Location permission is permanently denied. Please enable it in app settings.',
        );
        return;
      }

      if (permissionGranted != PermissionStatus.granted &&
          permissionGranted != PermissionStatus.grantedLimited) {
        _showError('Location permission denied.');
        return;
      }

      setState(() {
        _isGettingLocation = true;
        _errorMessage = null;
      });

      final locationData = await location.getLocation();
      final lat = locationData.latitude;
      final lng = locationData.longitude;

      await _savePlace(lat, lng);
    } catch (e) {
      _showError('Could not get current location: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation = false;
        });
      }
    }
  }

  Future<void> _selectOnMap() async {
    final pickedLatLng = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute(
        builder: (ctx) => MapScreen(
          initialLocation: _pickedLocation == null
              ? null
              : LatLng(
                  _pickedLocation!.lattitude,
                  _pickedLocation!.longitude,
                ),
        ),
      ),
    );

    if (pickedLatLng == null) {
      return;
    }

    setState(() {
      _isGettingLocation = true;
      _errorMessage = null;
    });

    try {
      await _savePlace(pickedLatLng.latitude, pickedLatLng.longitude);
    } catch (e) {
      _showError('Could not process selected location: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget previewContent = Text(
      _errorMessage ?? 'No location is selected yet',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: _errorMessage != null
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.onBackground,
          ),
    );

    if (_pickedLocation != null) {
      previewContent = Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_on,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 6),
            Text(
              _pickedLocation!.address,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Lat: ${_pickedLocation!.lattitude.toStringAsFixed(5)}, '
              'Lng: ${_pickedLocation!.longitude.toStringAsFixed(5)}',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onBackground
                        .withOpacity(0.75),
                  ),
            ),
          ],
        ),
      );
    }

    if (_isGettingLocation) {
      previewContent = const CircularProgressIndicator();
    }

    return Column(
      children: [
        Container(
          height: 170,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
            ),
          ),
          child: previewContent,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              icon: const Icon(Icons.location_on),
              label: const Text('Get current location'),
              onPressed: _isGettingLocation ? null : _getCurrentLocation,
            ),
            TextButton.icon(
              icon: const Icon(Icons.map),
              label: const Text('Select on Map'),
              onPressed: _isGettingLocation ? null : _selectOnMap,
            ),
          ],
        ),
      ],
    );
  }
}
