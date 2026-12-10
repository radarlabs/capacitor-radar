import Foundation
import CoreLocation
import Capacitor
import RadarSDK
#if canImport(RadarRevealRiskBridge)
import RadarRevealRiskBridge
#endif

@objc(RadarPlugin)
public class RadarPlugin: CAPPlugin, CAPBridgedPlugin, RadarDelegate, RadarVerifiedDelegate, RadarInAppMessageProtocol {

    public let identifier = "RadarPlugin"
    public let jsName = "Radar"
    private static var storedPublishableKey: String?
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "initialize", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "initializeWithAppGroup", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "nativeSetup", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLogLevel", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setUserId", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getUserId", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setDescription", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDescription", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setProduct", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getProduct", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setUserLanguage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getUserLanguage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setMetadata", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isSharing", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "clearSharing", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMetadata", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "addTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "removeTags", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAnonymousTrackingEnabled", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setAppGroup", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setPushNotificationToken", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setLocationExtensionToken", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLocationPermissionsStatus", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "requestLocationPermissions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "requestMotionActivityPermission", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getLocation", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "trackOnce", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "trackVerified", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getVerifiedLocationToken", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isTrackingVerified", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "clearVerifiedLocationToken", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setExpectedJurisdiction", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrackingVerified", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrackingEfficient", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrackingResponsive", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrackingContinuous", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrackingCustom", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "mockTracking", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stopTracking", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stopTrackingVerified", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startIndoorScan", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isTracking", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getTrackingOptions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setForegroundServiceOptions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "startTrip", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "updateTrip", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "completeTrip", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "cancelTrip", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "updateTripLeg", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "updateCurrentTripLeg", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "reorderTripLegs", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "acceptEvent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "rejectEvent", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getTripOptions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getContext", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "searchPlaces", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "searchGeofences", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "autocomplete", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "validateAddress", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "geocode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "reverseGeocode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "ipGeocode", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getDistance", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "logConversion", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "didReceivePushNotificationPayload", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "logTermination", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "logBackgrounding", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "logResigningActive", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getMatrix", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setNotificationOptions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "showInAppMessage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "loadImage", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "stringForActivityType", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getPublishableKey", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "getHost", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "isUsingRemoteTrackingOptions", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "revealRisk", returnType: CAPPluginReturnPromise),
    ]

    let locationManager = CLLocationManager()

    public func didReceiveEvents(_ events: [RadarEvent], user: RadarUser?) {
        DispatchQueue.main.async {
            self.notifyListeners("events", data: [
                "events": RadarEvent.array(for: events) ?? [],
                "user": user?.dictionaryValue() ?? [:]
            ])
        }
    }

    public func didUpdateLocation(_ location: CLLocation, user: RadarUser) {
        DispatchQueue.main.async {
            self.notifyListeners("location", data: [
                "location": Radar.dictionaryForLocation(location),
                "user": user.dictionaryValue()
            ])
        }
    }

    public func didUpdateClientLocation(_ location: CLLocation, stopped: Bool, source: RadarLocationSource) {
        DispatchQueue.main.async {
            self.notifyListeners("clientLocation", data: [
                "location": Radar.dictionaryForLocation(location),
                "stopped": stopped,
                "source": Radar.stringForLocationSource(source)
            ])
        }
    }

    public func didFail(status: RadarStatus) {
        DispatchQueue.main.async {
            self.notifyListeners("error", data: [
                "status": Radar.stringForStatus(status)
            ])
        }
    }
    
    public func didLog(message: String) {
        DispatchQueue.main.async {
            self.notifyListeners("log", data: [
                "message": message
            ])
        }
    }

    public func didUpdateToken(_ token: RadarVerifiedLocationToken) {
        DispatchQueue.main.async {
            self.notifyListeners("token", data: [
                "token": token.dictionaryValue()
            ])
        }
    }

    public func didChangeIP() {
        DispatchQueue.main.async {
            self.notifyListeners("ipChanged", data: [:])
        }
    }

    public func didChangeSharing(_ sharing: Bool) {
        DispatchQueue.main.async {
            self.notifyListeners("sharingChanged", data: [
                "sharing": sharing
            ])
        }
    }

    // MARK: - CAPPlugin

    @objc func initialize(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let publishableKey = call.getString("publishableKey")
            let optionsDict = call.getObject("options")
            let authToken = optionsDict?["authToken"] as? String

            guard publishableKey != nil || authToken != nil else {
                call.reject("publishableKey or authToken is required")
                return
            }

            UserDefaults.standard.set("Capacitor", forKey: "radar-xPlatformSDKType")
            UserDefaults.standard.set("6.1.0", forKey: "radar-xPlatformSDKVersion")

            let options = optionsDict != nil ? RadarInitializeOptions(dict: optionsDict!) : nil

            if let authToken = authToken {
                if let options = options {
                    Radar.initialize(authToken: authToken, options: options)
                } else {
                    Radar.initialize(authToken: authToken)
                }
            } else if let publishableKey = publishableKey {
                RadarPlugin.storedPublishableKey = publishableKey
                if let options = options {
                    Radar.initialize(publishableKey: publishableKey, options: options)
                } else {
                    Radar.initialize(publishableKey: publishableKey)
                }
            }

            call.resolve()
        }
    }

    @objc func getPublishableKey(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve(["publishableKey": RadarPlugin.storedPublishableKey as Any])
        }
    }

    @objc func getHost(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve(["host": "https://api.radar.io"])
        }
    }

    @objc func initializeWithAppGroup(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let appGroup = call.getString("appGroup") else {
                call.reject("appGroup is required")
                return
            }
            Radar.initialize(withAppGroup: appGroup)
            call.resolve()
        }
    }

    @objc func nativeSetup(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            if let optionsDict = call.getObject("options") {
                let options = RadarInitializeOptions(dict: optionsDict)
                Radar.nativeSetup(options)
            } else {
                // Use default options if none provided
                let options = RadarInitializeOptions(dict: [:])
                Radar.nativeSetup(options)
            }
            call.resolve()
        }
    }

    override public func load() {
        // By default, Capacitor passes JavaScript Dates to native code as
        // ISO8601 strings. Setting this to false keeps them as Date objects,
        // so no further string -> Date parsing needs to take place in iOS.
        // (Android doesn't have this property, so it _does_ need to do the
        // conversion manually.)
        // (https://capacitorjs.com/docs/core-apis/data-types#dates)
        shouldStringifyDatesInCalls = false
        Radar.setDelegate(self)
        Radar.setVerifiedDelegate(self)
            Radar.setInAppMessageDelegate(self)
    }

    @objc func setUserId(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let userId = call.getString("userId")
            Radar.setUserId(userId)
            call.resolve()
        }
    }

    @objc func setLogLevel(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let level = call.getString("level") ?? ""
            if (level == "") {                
                call.reject("level is required")
                return
            }
            var logLevel = RadarLogLevel.none
            switch level.lowercased() {
            case "error":
                logLevel = RadarLogLevel.error
            case "warning":
                logLevel = RadarLogLevel.warning
            case "info":
                logLevel = RadarLogLevel.info
            case "debug":
                logLevel = RadarLogLevel.debug
            default:                
                call.reject("invalid level: " + level)
                return
            }
            Radar.setLogLevel(logLevel)
            call.resolve()
        }
    }

    @objc func getUserId(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "userId": Radar.getUserId()!
            ]);
        }
    }

    @objc func setDescription(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let description = call.getString("description")
            Radar.setDescription(description)
            call.resolve()
        }
    }

    @objc func getDescription(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "description": Radar.getDescription()!
            ]);
        }
    }

    @objc func setProduct(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let product = call.getString("product")
            Radar.setProduct(product)
            call.resolve()
        }
    }

    @objc func getProduct(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "product": Radar.getProduct() ?? ""
            ]);
        }
    }

    @objc func setUserLanguage(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let userLanguage = call.getString("userLanguage")
            Radar.setUserLanguage(userLanguage)
            call.resolve()
        }
    }

    @objc func getUserLanguage(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "userLanguage": Radar.getUserLanguage() ?? ""
            ])
        }
    }

    @objc func isSharing(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "isSharing": Radar.isSharing()
            ])
        }
    }

    @objc func clearSharing(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.clearSharing()
            call.resolve()
        }
    }

    @objc func setMetadata(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let metadata = call.getObject("metadata")
            Radar.setMetadata(metadata)
            call.resolve()
        }
    }

    @objc func getMetadata(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve(Radar.getMetadata() as? [String:String] ?? [:]);
        }
    }

    @objc func getTags(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "tags": Radar.getTags() ?? []
            ]);
        }
    }

    @objc func setTags(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let tags = call.getArray("tags", String.self)
            Radar.setTags(tags)
            call.resolve()
        }
    }

    @objc func addTags(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let tags = call.getArray("tags", String.self) else {
                call.reject("tags is required")
                return
            }
            Radar.addTags(tags)
            call.resolve()
        }
    }

    @objc func removeTags(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let tags = call.getArray("tags", String.self) else {
                call.reject("tags is required")
                return
            }
            Radar.removeTags(tags)
            call.resolve()
        }
    }

    @objc func setAnonymousTrackingEnabled(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let enabled = call.getBool("enabled") else {
                call.reject("enabled is required")

                return
            };
            Radar.setAnonymousTrackingEnabled(enabled)
            call.resolve()
        }
    }

    @objc func setAppGroup(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let appGroup = call.getString("appGroup")
            Radar.setAppGroup(appGroup)
            call.resolve()
        }
    }

    @objc func setPushNotificationToken(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let token = call.getString("token")
            Radar.setPushNotificationToken(token)
            call.resolve()
        }
    }

    @objc func setLocationExtensionToken(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let token = call.getString("token")
            Radar.setLocationExtensionToken(token)
            call.resolve()
        }
    }

    @objc func getLocationPermissionsStatus(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let authorizationStatus = CLLocationManager.authorizationStatus()
            var authorizationStatusStr = "DENIED"
            switch authorizationStatus {
            case .authorizedAlways:
                authorizationStatusStr = "GRANTED_BACKGROUND"
            case .authorizedWhenInUse:
                authorizationStatusStr = "GRANTED_FOREGROUND"
            default:
                authorizationStatusStr = "DENIED"
            }
            call.resolve([
                "status": authorizationStatusStr
            ])
        }
    }

    @objc func requestLocationPermissions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let background = call.getBool("background") else {
                call.reject("background is required")

                return
            }
            if background {
                self.locationManager.requestAlwaysAuthorization()
            } else {
                self.locationManager.requestWhenInUseAuthorization()
            }
            call.resolve()
        }
    }

    @objc func requestMotionActivityPermission(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.requestMotionActivityPermission()
            call.resolve()
        }
    }

    @objc func getLocation(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let desiredAccuracy = call.getString("desiredAccuracy") ?? "medium";
            var accuracy = RadarTrackingOptions.desiredAccuracy(for:"medium");
            
            switch desiredAccuracy.lowercased() {
            case "high":
                accuracy = RadarTrackingOptions.desiredAccuracy(for:"high")
            case "medium":
                accuracy = RadarTrackingOptions.desiredAccuracy(for:"medium")
            case "low":
                accuracy = RadarTrackingOptions.desiredAccuracy(for:"low")
            default:
                call.reject("invalid desiredAccuracy: " + desiredAccuracy)
                return
            }

            Radar.getLocation(desiredAccuracy: accuracy,  completionHandler: { (status: RadarStatus, location: CLLocation?, stopped: Bool) in
                if status == .success && location != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "location": Radar.dictionaryForLocation(location!),
                        "stopped": stopped
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            })
        }
    }

    @objc func trackOnce(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarTrackCompletionHandler = { (status: RadarStatus, location: CLLocation?, events: [RadarEvent]?, user: RadarUser?) in
                if status == .success && location != nil && events != nil && user != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "location": Radar.dictionaryForLocation(location!),
                        "events": RadarEvent.array(for: events!) ?? [],
                        "user": user!.dictionaryValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            let latitude = call.getDouble("latitude") ?? 0.0
            let longitude = call.getDouble("longitude") ?? 0.0
            let accuracy = call.getDouble("accuracy") ?? 0.0
            let coordinate = CLLocationCoordinate2DMake(latitude, longitude)
            let location = CLLocation(coordinate: coordinate, altitude: -1, horizontalAccuracy: accuracy, verticalAccuracy: -1, timestamp: Date())
            var accuracyLevel = RadarTrackingOptions.desiredAccuracy(for:"medium")
            let beaconsTrackingOption = call.getBool("beacons") ?? false
            var desiredAccuracy = call.getString("desiredAccuracy") ?? "medium"
            desiredAccuracy = desiredAccuracy.lowercased()

            if desiredAccuracy == "high" {
                accuracyLevel = RadarTrackingOptions.desiredAccuracy(for:"high")
            } else if desiredAccuracy == "medium" {
                accuracyLevel = RadarTrackingOptions.desiredAccuracy(for:"medium")
            } else if desiredAccuracy == "low" {
                accuracyLevel = RadarTrackingOptions.desiredAccuracy(for:"low")
            } else {
                call.reject("invalid desiredAccuracy: " + desiredAccuracy)

                return
            }

            if latitude != 0.0 && longitude != 0.0 && accuracy != 0.0 {
                Radar.trackOnce(location: location, completionHandler: completionHandler)
            } else {
                Radar.trackOnce(desiredAccuracy: accuracyLevel, beacons: beaconsTrackingOption, completionHandler: completionHandler)
            }
        }
    }

    @objc func revealRisk(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            RadarRevealRiskBridge.revealRisk { status, token in
                if let token = token {
                    call.resolve([
                        "status": status,
                        "token": token
                    ])
                } else {
                    call.reject(status)
                }
            }
        }
    }

    @objc func trackVerified(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let beacons = call.getBool("beacons") ?? false
            
            var desiredAccuracy = RadarTrackingOptionsDesiredAccuracy.medium
            if let accuracyStr = call.getString("desiredAccuracy") {
                switch accuracyStr.lowercased() {
                case "high":
                    desiredAccuracy = .high
                case "medium":
                    desiredAccuracy = .medium
                case "low":
                    desiredAccuracy = .low
                default:
                    desiredAccuracy = .medium
                }
            }
            
            let options = RadarTrackVerifiedOptions()
            options.beacons = beacons
            options.desiredAccuracy = desiredAccuracy
            options.reason = call.getString("reason")
            options.transactionId = call.getString("transactionId")
            if call.getString("verificationLevel")?.lowercased() == "ip" {
                options.verificationLevel = .ip
            }

            Radar.trackVerified(options: options) { (status: RadarStatus, token: RadarVerifiedLocationToken?) in
                if status == .success && token != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "token": token!.dictionaryValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }
        }
    }

    @objc func getVerifiedLocationToken(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let beacons = call.getBool("beacons") ?? false
            
            var desiredAccuracy = RadarTrackingOptionsDesiredAccuracy.medium
            if let accuracyStr = call.getString("desiredAccuracy") {
                switch accuracyStr.lowercased() {
                case "high":
                    desiredAccuracy = .high
                case "medium":
                    desiredAccuracy = .medium
                case "low":
                    desiredAccuracy = .low
                default:
                    desiredAccuracy = .medium
                }
            }
            
            if call.hasOption("beacons") || call.hasOption("desiredAccuracy") {
                Radar.getVerifiedLocationToken(beacons: beacons, desiredAccuracy: desiredAccuracy) { (status: RadarStatus, token: RadarVerifiedLocationToken?) in
                    if status == .success && token != nil {
                        call.resolve([
                            "status": Radar.stringForStatus(status),
                            "token": token!.dictionaryValue()
                        ])
                    } else {
                        call.reject(Radar.stringForStatus(status))
                    }
                }
            } else {
                Radar.getVerifiedLocationToken() { (status: RadarStatus, token: RadarVerifiedLocationToken?) in
                    if status == .success && token != nil {
                        call.resolve([
                            "status": Radar.stringForStatus(status),
                            "token": token!.dictionaryValue()
                        ])
                    } else {
                        call.reject(Radar.stringForStatus(status))
                    }
                }
            }
        }
    }

    @objc func isTrackingVerified(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "isTrackingVerified": Radar.isTrackingVerified()
            ]);
        }
    }

    @objc func clearVerifiedLocationToken(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.clearVerifiedLocationToken()
            call.resolve()
        }
    }

    @objc func setExpectedJurisdiction(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let countryCode = call.getString("countryCode")
            let stateCode = call.getString("stateCode")

            Radar.setExpectedJurisdiction(countryCode: countryCode, stateCode: stateCode)
            call.resolve()
        }
    }

    @objc func startTrackingVerified(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let interval = call.getDouble("interval") ?? 1200.0
            let beacons = call.getBool("beacons") ?? false

            Radar.startTrackingVerified(interval: interval, beacons: beacons)
            call.resolve()
        }
    }

    @objc func startTrackingEfficient(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.startTracking(trackingOptions: RadarTrackingOptions.presetEfficient)
            call.resolve()
        }
    }

    @objc func startTrackingResponsive(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.startTracking(trackingOptions: RadarTrackingOptions.presetResponsive)
            call.resolve()
        }
    }

    @objc func startTrackingContinuous(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.startTracking(trackingOptions: RadarTrackingOptions.presetContinuous)
            call.resolve()
        }
    }
    
    @objc func startTrackingCustom(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let trackingOptionsDict = call.getObject("options") ?? [:]
            guard let trackingOptions = RadarTrackingOptions(from: trackingOptionsDict) else {
                call.reject("options is required")

                return
            }
            Radar.startTracking(trackingOptions: trackingOptions)
            call.resolve()
        }
    }

    @objc func mockTracking(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let originDict = call.options["origin"] as? [String:Double] else {
                call.reject("origin is required")

                return
            }
            let originLatitude = originDict["latitude"] ?? 0.0
            let originLongitude = originDict["longitude"] ?? 0.0
            let origin = CLLocation(coordinate: CLLocationCoordinate2DMake(originLatitude, originLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

            guard let destinationDict = call.options["destination"] as? [String:Double] else {
                call.reject("destination is required")

                return
            }
            let destinationLatitude = destinationDict["latitude"] ?? 0.0
            let destinationLongitude = destinationDict["longitude"] ?? 0.0
            let destination = CLLocation(coordinate: CLLocationCoordinate2DMake(destinationLatitude, destinationLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

            guard let modeStr = call.getString("mode") else {
                call.reject("mode is required")

                return
            }
            var mode = RadarRouteMode.car
            if modeStr == "FOOT" || modeStr == "foot" {
                mode = .foot
            } else if modeStr == "BIKE" || modeStr == "bike" {
                mode = .bike
            } else if modeStr == "CAR" || modeStr == "car" {
                mode = .car
            }

            let steps = Int32(call.getInt("steps") ?? 10)
            let interval = TimeInterval(call.getInt("interval") ?? 1)

            Radar.mockTracking(origin: origin, destination: destination, mode: mode, steps: steps, interval: interval, completionHandler: nil)
            
            call.resolve()
        }
    }

    @objc func stopTracking(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.stopTracking()
            call.resolve()
        }
    }

    @objc func stopTrackingVerified(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.stopTrackingVerified()
            call.resolve()
        }
    }

    @objc func startIndoorScan(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let geofenceId = call.getString("geofenceId") else {
                call.reject("geofenceId is required")
                return
            }
            
            let scanLengthSeconds = call.getInt("scanLengthSeconds") ?? 10
            
            Radar.startIndoorScan(geofenceId, forLength: Int32(scanLengthSeconds)) { (result: String?, locationAtStartOfScan: CLLocation?) in
                if let result = result, let location = locationAtStartOfScan {
                    call.resolve([
                        "result": result,
                        "location": Radar.dictionaryForLocation(location)
                    ])
                } else {
                    call.reject("Indoor scan failed")
                }
            }
        }
    }

    @objc func isTracking(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "isTracking": Radar.isTracking()
            ]);
        }
    }

    @objc func getTrackingOptions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let options = Radar.getTrackingOptions()
            call.resolve(options.dictionaryValue() as? [String:Any] ?? [:])
            
        }
    }

    @objc func setForegroundServiceOptions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            // not implemented
            call.resolve()
        }
    }

    @objc func startTrip(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let optionsDict = call.getObject("options") ?? [:]
            // { tripOptions, trackingOptions } is the new req format.
            // fallback to reading trip options from the top level options.
            let tripOptionsDict = optionsDict["tripOptions"] as? [String:Any] ?? optionsDict
            guard let options = RadarTripOptions(from: tripOptionsDict) else {
                call.reject("tripOptions is required")

                return
            }
            let trackingOptionsDict = optionsDict["trackingOptions"] as? [String:Any]
            var trackingOptions: RadarTrackingOptions?
            if (trackingOptionsDict != nil) {
                trackingOptions = RadarTrackingOptions(from: trackingOptionsDict!)
            }
            Radar.startTrip(options: options, trackingOptions: trackingOptions) { (status: RadarStatus, trip: RadarTrip?, events: [RadarEvent]?) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
        }
    }

    @objc func updateTrip(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let optionsDict = call.getObject("options") ?? [:]
            guard let options = RadarTripOptions(from: optionsDict) else {
                call.reject("options is required")

                return
            }
            let statusStr = call.getString("status")
            var status = RadarTripStatus.unknown
            if statusStr == "STARTED" || statusStr == "started" {
                status = .started
            } else if statusStr == "APPROACHING" || statusStr == "approaching" {
                status = .approaching
            } else if statusStr == "ARRIVED" || statusStr == "arrived" {
                status = .arrived
            } else if statusStr == "COMPLETED" || statusStr == "completed" {
                status = .completed
            } else if statusStr == "CANCELED" || statusStr == "canceled" {
                status = .canceled
            }

            Radar.updateTrip(options: options, status: status) { (status: RadarStatus, trip: RadarTrip?, events: [RadarEvent]?) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
        }
    }

    @objc func completeTrip(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.completeTrip() { (status: RadarStatus, trip: RadarTrip?, events: [RadarEvent]?) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
        }
    }

    @objc func cancelTrip(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.cancelTrip() { (status: RadarStatus, trip: RadarTrip?, events: [RadarEvent]?) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
        }
    }

    @objc func updateTripLeg(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let legId = call.getString("legId") else {
                call.reject("legId is required")
                return
            }
            let status = RadarTripLeg.status(for: (call.getString("status") ?? "unknown").lowercased())
            let completion: (RadarStatus, RadarTrip?, RadarTripLeg?, [RadarEvent]?) -> Void = { (status, trip, leg, events) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "leg": leg?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
            if let tripId = call.getString("tripId") {
                Radar.updateTripLeg(tripId: tripId, legId: legId, status: status, completionHandler: completion)
            } else {
                Radar.updateTripLeg(legId: legId, status: status, completionHandler: completion)
            }
        }
    }

    @objc func updateCurrentTripLeg(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let status = RadarTripLeg.status(for: (call.getString("status") ?? "unknown").lowercased())
            Radar.updateCurrentTripLeg(status: status) { (status, trip, leg, events) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "leg": leg?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
        }
    }

    @objc func reorderTripLegs(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let legIdsRaw = call.getArray("legIds") else {
                call.reject("legIds is required")
                return
            }
            let legIds = legIdsRaw.compactMap { $0 as? String }
            let completion: (RadarStatus, RadarTrip?, [RadarEvent]?) -> Void = { (status, trip, events) in
                call.resolve([
                    "status": Radar.stringForStatus(status),
                    "trip": trip?.dictionaryValue() ?? [:],
                    "events": RadarEvent.array(for: events) ?? []
                ])
            }
            if let tripId = call.getString("tripId") {
                Radar.reorderTripLegs(tripId: tripId, legIds: legIds, completionHandler: completion)
            } else {
                Radar.reorderTripLegs(legIds: legIds, completionHandler: completion)
            }
        }
    }

    @objc func acceptEvent(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let eventId = call.getString("eventId") else {
                call.reject("eventId is required")

                return
            }
            let verifiedPlaceId = call.getString("verifiedPlaceId") ?? nil
            Radar.acceptEventId(eventId, verifiedPlaceId: verifiedPlaceId)
            call.resolve()
        }
    }

    @objc func rejectEvent(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let eventId = call.getString("eventId") else {
                call.reject("eventId is required")

                return
            }
            Radar.rejectEventId(eventId)
            call.resolve()
        }
    }

     @objc func getTripOptions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let options = Radar.getTripOptions()
            call.resolve(options?.dictionaryValue() as? [String:Any] ?? [:])
        }
    }

    @objc func getContext(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarContextCompletionHandler = { (status: RadarStatus, location: CLLocation?, context: RadarContext?) in
                if status == .success && location != nil && context != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "location": Radar.dictionaryForLocation(location!),
                        "context": context!.dictionaryValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            let latitude = call.getDouble("latitude") ?? 0.0
            let longitude = call.getDouble("longitude") ?? 0.0
            
            if latitude != 0.0 && longitude != 0.0 {
                let coordinate = CLLocationCoordinate2DMake(latitude, longitude)
                let location = CLLocation(coordinate: coordinate, altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())
                
                Radar.getContext(location: location, completionHandler: completionHandler)
            } else {
                Radar.getContext(completionHandler: completionHandler)
            }
        }
    }

    @objc func searchPlaces(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarSearchPlacesCompletionHandler = { (status: RadarStatus, location: CLLocation?, places: [RadarPlace]?) in
                if status == .success && location != nil && places != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "location": Radar.dictionaryForLocation(location!),
                        "places": RadarPlace.array(for: places!) ?? []
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            let radius = Int32(call.getInt("radius") ?? 1000)
            let chains = call.getArray("chains", String.self)
            let chainMetadata = call.options["chainMetadata"] as? [String:String] ?? nil
            let categories = call.getArray("categories", String.self)
            let groups = call.getArray("groups", String.self)
            let limit = Int32(call.getInt("limit") ?? 10)
            let countryCodes = call.getArray("countryCodes", String.self)

            let nearDict = call.options["near"] as? [String:Double] ?? nil
            
            if nearDict != nil {
                let latitude = nearDict?["latitude"] ?? 0.0
                let longitude = nearDict?["longitude"] ?? 0.0
                let near = CLLocation(coordinate: CLLocationCoordinate2DMake(latitude, longitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())
                
                Radar.searchPlaces(near: near, radius: radius, chains: chains, chainMetadata: chainMetadata, categories: categories, groups: groups, countryCodes: countryCodes, limit: limit, completionHandler: completionHandler)
            } else {
                Radar.searchPlaces(radius: radius, chains: chains, chainMetadata: chainMetadata, categories: categories, groups: groups, countryCodes: countryCodes, limit: limit, completionHandler: completionHandler)
            }
        }
    }

    @objc func searchGeofences(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarSearchGeofencesCompletionHandler = { (status: RadarStatus, location: CLLocation?, geofences: [RadarGeofence]?) in
                if status == .success && location != nil && geofences != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "location": Radar.dictionaryForLocation(location!),
                        "geofences": RadarGeofence.array(for: geofences!) ?? []
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            let radius = Int32(call.getInt("radius") ?? 1000)
            let tags = call.getArray("tags", String.self)
            let metadata = call.getObject("metadata") ?? nil
            let limit = Int32(call.getInt("limit") ?? 10)
            let includeGeometry = call.getBool("includeGeometry") ?? false

            let nearDict = call.options["near"] as? [String:Double] ?? nil
            if nearDict != nil {
                let latitude = nearDict?["latitude"] ?? 0.0
                let longitude = nearDict?["longitude"] ?? 0.0
                let near = CLLocation(coordinate: CLLocationCoordinate2DMake(latitude, longitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

                Radar.searchGeofences(near: near, radius: radius, tags: tags, metadata: metadata, limit: limit, includeGeometry: includeGeometry, completionHandler: completionHandler)
            } else {
                Radar.searchGeofences(near: nil, radius: radius, tags: tags, metadata: metadata, limit: limit, includeGeometry: includeGeometry, completionHandler: completionHandler)
            }
        }
    }

    @objc func autocomplete(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let query = call.getString("query") else {
                call.reject("query is required")

                return
            }

            guard let nearDict = call.options["near"] as? [String:Double] else {
                call.reject("near is required")

                return
            }
            let latitude = nearDict["latitude"] ?? 0.0
            let longitude = nearDict["longitude"] ?? 0.0
            let near = CLLocation(coordinate: CLLocationCoordinate2DMake(latitude, longitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

            let limit = Int32(call.getInt("limit") ?? 10)
            let country = call.getString("country")
            let layers = call.getArray("layers", String.self)
            let mailable = call.getBool("mailable") ?? false

            Radar.autocomplete(query: query, near: near, layers: layers, limit: limit, country: country, mailable: mailable) { (status: RadarStatus, addresses: [RadarAddress]?) in
                if status == .success && addresses != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "addresses": RadarAddress.array(forAddresses: addresses!) ?? []
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }
        }
    }

    @objc func validateAddress(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let street = call.getString("street")
            let number = call.getString("number")
            let unit = call.getString("unit")
            // The SDK returns ERROR_BAD_REQUEST for an empty required field, so pass "" for a missing one.
            let city = call.getString("city") ?? ""
            let stateCode = call.getString("stateCode") ?? ""
            let postalCode = call.getString("postalCode") ?? ""
            let countryCode = call.getString("countryCode") ?? ""

            let completionHandler: @Sendable (RadarStatus, RadarAddress?, RadarAddressVerificationStatus) -> Void = { status, address, verificationStatus in
                if status == .success && address != nil {

                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "address": address?.dictionaryValue() ?? [:],
                        "verificationStatus": Radar.stringForVerificationStatus(verificationStatus)
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            // Use the street and number when either is set. Otherwise, use the address label.
            if street != nil || number != nil {
                Radar.validateAddress(street: street ?? "", number: number ?? "", unit: unit, city: city, stateCode: stateCode, postalCode: postalCode, countryCode: countryCode, completionHandler: completionHandler)
            } else {
                Radar.validateAddress(addressLabel: call.getString("addressLabel") ?? "", unit: unit, city: city, stateCode: stateCode, postalCode: postalCode, countryCode: countryCode, completionHandler: completionHandler)
            }
        }
    }

    @objc func geocode(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let query = call.getString("query") else {
                call.reject("query is required")
                return
            }

            let layers = call.getArray("layers", String.self)
            let countries = call.getArray("countries", String.self)

            Radar.geocode(address: query, layers: layers, countries: countries) { (status: RadarStatus, addresses: [RadarAddress]?) in
                if status == .success && addresses != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "addresses": RadarAddress.array(forAddresses: addresses!) ?? []
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }
        }
    }

    @objc func reverseGeocode(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarGeocodeCompletionHandler = { (status: RadarStatus, addresses: [RadarAddress]?) in
                if status == .success && addresses != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "addresses": RadarAddress.array(forAddresses: addresses!) ?? []
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            let location = call.getObject("location")
            let layers = call.getArray("layers", String.self)
            
            if location != nil {
                let latitude = location?["latitude"] as? Double ?? 0.0
                let longitude = location?["longitude"] as? Double ?? 0.0

                let coordinate = CLLocationCoordinate2DMake(latitude, longitude)
                let location = CLLocation(coordinate: coordinate, altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

                Radar.reverseGeocode(location: location, layers: layers, completionHandler: completionHandler)
            } else {
                Radar.reverseGeocode(layers: layers, completionHandler: completionHandler)
            }
        }
    }

    @objc func ipGeocode(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.ipGeocode { (status: RadarStatus, address: RadarAddress?, proxy: Bool) in
                if status == .success && address != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "address": address!.dictionaryValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }
        }
    }

    @objc func getDistance(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarRouteCompletionHandler = { (status: RadarStatus, routes: RadarRoutes?) in
                if status == .success && routes != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "routes": routes!.dictionaryValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }

            guard let destinationDict = call.options["destination"] as? [String:Double] else {
                call.reject("destination is required")

                return
            }
            let destinationLatitude = destinationDict["latitude"] ?? 0.0
            let destinationLongitude = destinationDict["longitude"] ?? 0.0
            let destination = CLLocation(coordinate: CLLocationCoordinate2DMake(destinationLatitude, destinationLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

            guard let modesArr = call.getArray("modes", String.self) else {
                call.reject("modes is required")

                return
            }
            var modes: RadarRouteMode = []
            if modesArr.contains("FOOT") || modesArr.contains("foot") {
                modes.insert(.foot)
            }
            if modesArr.contains("BIKE") || modesArr.contains("bike") {
                modes.insert(.bike)
            }
            if modesArr.contains("CAR") || modesArr.contains("car") {
                modes.insert(.car)
            }

            guard let unitsStr = call.getString("units") else {
                call.reject("units is required")

                return
            }
            let units: RadarRouteUnits = unitsStr == "METRIC" || unitsStr == "metric" ? .metric : .imperial;

            if let originDict = call.options["origin"] as? [String: Double] {
                let originLatitude = originDict["latitude"] ?? 0.0
                let originLongitude = originDict["longitude"] ?? 0.0
                let origin = CLLocation(coordinate: CLLocationCoordinate2DMake(originLatitude, originLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

                Radar.getDistance(origin: origin, destination: destination, modes: modes, units: units, completionHandler: completionHandler)
            } else {
                Radar.getDistance(destination: destination, modes: modes, units: units, completionHandler: completionHandler)
            }
        }
    }

    @objc func getMatrix(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarRouteMatrixCompletionHandler  = { (status: RadarStatus, matrix: RadarRouteMatrix?) in
                if status == .success && matrix != nil {
                    call.resolve([
                        "status": Radar.stringForStatus(status),
                        "matrix": matrix!.arrayValue()
                    ])
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            }
            let originsArr = call.getArray("origins", JSObject.self) ?? []
            let origins: [CLLocation] = originsArr.map{ (originDict) -> CLLocation in
                let originLatitude = originDict["latitude"] as? Double ?? 0.0
                let originLongitude = originDict["longitude"] as? Double ?? 0.0
                let origin = CLLocation(coordinate: CLLocationCoordinate2DMake(originLatitude, originLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())
                return origin
            }

            let destinationsArr = call.getArray("destinations", JSObject.self) ?? []
            let destinations: [CLLocation] = destinationsArr.map{ (destinationDict) -> CLLocation in
                let destinationLatitude = destinationDict["latitude"] as? Double ?? 0.0
                let destinationLongitude = destinationDict["longitude"] as? Double ?? 0.0
                let destination = CLLocation(coordinate: CLLocationCoordinate2DMake(destinationLatitude, destinationLongitude), altitude: -1, horizontalAccuracy: 5, verticalAccuracy: -1, timestamp: Date())

                return destination
            }

            guard let modeStr = call.getString("mode") else {
                call.reject("mode is required")

                return
            }
            var mode: RadarRouteMode = .car
            switch modeStr.lowercased() {
            case "foot":
                mode = .foot
            case "bike":
                mode = .bike
            case "car":
                mode = .car
            case "truck":
                mode = .truck
            case "motorbike":
                mode = .motorbike
            default:                
                call.reject("invalid mode: " + modeStr)
                return
            }

            guard let unitsStr = call.getString("units") else {
                call.reject("units is required")

                return
            }
            let units: RadarRouteUnits = unitsStr == "METRIC" || unitsStr == "metric" ? .metric : .imperial;

            Radar.getMatrix(origins: origins, destinations: destinations, mode: mode, units: units, completionHandler: completionHandler)            
        }
    }

    @objc func logConversion(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let completionHandler: RadarLogConversionCompletionHandler  = { (status: RadarStatus, event: RadarEvent? ) in
                if status == .success {
                    // Leave out event when the SDK returns none, the same as Android.
                    var ret: [String: Any] = ["status": Radar.stringForStatus(status)]
                    if let event = event {
                        ret["event"] = event.dictionaryValue()
                    }
                    call.resolve(ret)
                } else {
                    call.reject(Radar.stringForStatus(status))
                }
            } 
            
            guard let name = call.getString("name") else {
                call.reject("name is required")

                return
            }
            // revenue is a number in the TS types. getString returns nil for a number, so read it as a Double.
            // Also accept a numeric string, which was the only form that worked before. Send revenue only when it
            // is greater than 0, the same as Android.
            let revenue = call.getDouble("revenue") ?? call.getString("revenue").flatMap { Double($0) }
            let metadata = call.getObject("metadata")

            if let revenue = revenue, revenue > 0 {
                Radar.logConversion(name: name, revenue: NSNumber(value: revenue), metadata: metadata, completionHandler: completionHandler)
            } else {
                Radar.logConversion(name: name, metadata: metadata, completionHandler: completionHandler)
            }
        }
    }

    @objc func didReceivePushNotificationPayload(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let payload = call.getObject("payload") else {
                call.reject("payload is required")
                return
            }
            
            Radar.didReceivePushNotificationPayload(payload) {
                call.resolve()
            }
        }
    }

    @objc func logTermination(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.logTermination()
            call.resolve()
        }
    }

    @objc func logBackgrounding(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.logBackgrounding()
            call.resolve()
        }
    }

    @objc func logResigningActive(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            Radar.logResigningActive()
            call.resolve()
        }
    }

    @objc func setNotificationOptions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            // Not implemented
            call.resolve()
        }
    }

    @objc func isUsingRemoteTrackingOptions(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            call.resolve([
                "isUsingRemoteTrackingOptions": Radar.isUsingRemoteTrackingOptions()
            ]);
        }
    }

    @objc func stringForActivityType(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let typeStr = call.getString("type") else {
                call.reject("type is required")
                return
            }
            
            var activityType = RadarActivityType.unknown
            switch typeStr.lowercased() {
            case "unknown":
                activityType = .unknown
            case "stationary":
                activityType = .stationary
            case "foot", "walking":
                activityType = .foot
            case "run", "running":
                activityType = .run
            case "bike", "biking":
                activityType = .bike
            case "car", "driving":
                activityType = .car
            default:
                activityType = .unknown
            }
            
            call.resolve([
                "activityType": Radar.stringForActivityType(activityType)
            ])
        }
    }

    @objc func showInAppMessage(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let messageDict = call.getObject("message") else {
                call.reject("message is required")
                return
            }
            
            guard let message = RadarInAppMessage.fromDictionary(messageDict) else {
                call.reject("invalid message format")
                return
            }
            
            Radar.showInAppMessage(message)
            call.resolve()
        }
    }

    @objc func loadImage(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            guard let url = call.getString("url") else {
                call.reject("url is required")
                return
            }
            
            Radar.loadImage(url) { image in
                if let image = image {
                    // Convert UIImage to base64 string for cross-platform compatibility
                    if let imageData = image.pngData() {
                        let base64String = imageData.base64EncodedString()
                        call.resolve([
                            "image": base64String
                        ])
                    } else {
                        call.reject("Failed to convert image")
                    }
                } else {
                    call.reject("Failed to load image")
                }
            }
        }
    }

    // MARK: - RadarInAppMessageProtocol

    public func onNewInAppMessage(_ message: RadarInAppMessage) {
        DispatchQueue.main.async {
            self.notifyListeners("inAppMessage", data: [
                "message": Radar.dictionaryForInAppMessage(message)
            ])
            Radar.showInAppMessage(message)
        }
    }

    public func onInAppMessageDismissed(_ message: RadarInAppMessage) {
        DispatchQueue.main.async {
            self.notifyListeners("inAppMessageDismissed", data: [
                "message": Radar.dictionaryForInAppMessage(message)
            ])
        }
    }

    public func onInAppMessageButtonClicked(_ message: RadarInAppMessage) {
        DispatchQueue.main.async {
            self.notifyListeners("inAppMessageButtonClicked", data: [
                "message": Radar.dictionaryForInAppMessage(message)
            ])
        }
    }

    public func createInAppMessageView(_ message: RadarInAppMessage, onDismiss: @escaping () -> Void, onInAppMessageClicked: @escaping () -> Void, completionHandler: @escaping (UIViewController) -> Void) {
        let defaultDelegate = RadarInAppMessageDelegate()
        defaultDelegate.createInAppMessageView(message, onDismiss: onDismiss, onInAppMessageClicked: onInAppMessageClicked, completionHandler: completionHandler)
    }
}
