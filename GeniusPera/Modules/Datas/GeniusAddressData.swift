//
//  GeniusAddressData.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

import Foundation
import CoreLocation

@objcMembers class GeniusAddressData: NSObject, CLLocationManagerDelegate {
    /// 维度
    var latitude: String = "0"
    
    /// 经度
    var longitude: String = "0"
    
    let geniusRequest = HighPeraDataTool()
    
    lazy var locationMgr: CLLocationManager = {
        let locationManager = CLLocationManager()
        locationManager.delegate = self
//        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
//        locationManager.activityType = .automotiveNavigation
        
        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        locationManager.activityType = .automotiveNavigation
        locationManager.pausesLocationUpdatesAutomatically = false
        locationManager.allowsBackgroundLocationUpdates = false

        
        return locationManager
    }()
    
    static let shared: GeniusAddressData = {
        let instance = GeniusAddressData()
        return instance
    }()

    func startSingleLocation() {

        let status = self.locationMgr.authorizationStatus
        if status == .notDetermined {
            locationMgr.requestWhenInUseAuthorization()
        } else {
            GeniusTrackingTool.share.geniusTrackingAtuh()
        }
        
        guard status != .denied else {
            return
        }
        
        locationMgr.startUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        let currentLocation = locations.first
        latitude =  String(format: "%.6f", currentLocation!.coordinate.latitude)
        longitude = String(format: "%.6f", currentLocation!.coordinate.longitude)
        
        print("XXXXX当前经纬度信息：\(latitude) \(longitude)")
        
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(currentLocation!) { [self] placemarks, error in
            if let placemarks = placemarks {
                
                let placemark = placemarks[0]
                print("当前" + placemark.description)
                let contryName = placemark.country ?? ""
                let contryCode = placemark.isoCountryCode ?? ""
                var provinceName = placemark.administrativeArea ?? ""
                let cityName = placemark.locality ?? ""
                if provinceName.count == 0 {
                    provinceName = cityName
                }
                let areaName = placemark.subLocality ?? ""
                let thoroughfare = placemark.thoroughfare ?? ""
                let subThoroughfare = placemark.subThoroughfare ?? ""
                
                var streetName = ""
                
                if (thoroughfare.count > 0 && subThoroughfare.count > 0) {
                    streetName = thoroughfare + subThoroughfare
                }else {
                    let addressDict = placemark.addressDictionary
                    if addressDict != nil {
                        let street: String = addressDict!["Street"] as! String
                        streetName = street
                    }else{
                        streetName = ""
                    }
                }
                geocoder.cancelGeocode()
                
                var dicts: [String: String] = [:]
                dicts.updateValue(provinceName, forKey: "georgie")
                dicts.updateValue(contryCode, forKey: "smyth")
                dicts.updateValue(contryName, forKey: "think")
                dicts.updateValue(streetName, forKey: "kyle")
                dicts.updateValue(latitude, forKey: "guaranteed")
                dicts.updateValue(longitude, forKey: "usd")
                dicts.updateValue(areaName, forKey: "conversion")
                dicts.updateValue(thoroughfare, forKey: "citizenship")

                
                geniusRequest.highPeraData(path: "banner/available", params: dicts) { s in
                    
                }
                
            }
        }
        
        locationMgr.stopUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        
        self.locationMgr.stopUpdatingLocation()

    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = self.locationMgr.authorizationStatus

        if status == .authorizedWhenInUse {
            self.locationMgr.startUpdatingLocation()
        }
        if status != .notDetermined {
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.75, execute: {[weak self] in
                GeniusTrackingTool.share.geniusTrackingAtuh()
            })
            
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        
        if status == .authorizedWhenInUse {
            self.locationMgr.startUpdatingLocation()
        }
        if status != .notDetermined {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.75, execute: {[weak self] in
                GeniusTrackingTool.share.geniusTrackingAtuh()
            })
        }
    }
    
}
