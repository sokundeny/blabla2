import 'package:flutter/material.dart';
import 'package:blabla/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla/model/ride_pref/ride_pref.dart';

class RidePreferenceState extends ChangeNotifier {
  final RidePreferenceRepository _ridePref;
  final List<RidePreference> _rideHistory = [];
  RidePreference? selectefPref;
  RidePreferenceState(this._ridePref);

  Future<void> loadPreferences() async {
    final data = await _ridePref.fetchRidePreference();

    _rideHistory.clear();
    _rideHistory.addAll(data);

    notifyListeners();
  }

  List<RidePreference> get history => _rideHistory;

  void selectCurPref(RidePreference pref) {
    if (selectefPref != pref) {
      selectefPref = pref;
      _rideHistory.add(pref);
      notifyListeners();
    }
  }
}
