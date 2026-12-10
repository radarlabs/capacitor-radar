import type { PluginListenerHandle } from '@capacitor/core';

export interface RadarPlugin {
  addListener(eventName: 'clientLocation', listenerFunc: (result: { location: Location, stopped: boolean, source: string }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'location', listenerFunc: (result: { location: Location, user: RadarUser }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'events', listenerFunc: (result: { events: RadarEvent[], user: RadarUser }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'error', listenerFunc: (result: { status: string }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'log', listenerFunc: (result: { message: string }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'token', listenerFunc: (result: { token: RadarVerifiedLocationToken }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'ipChanged', listenerFunc: () => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'sharingChanged', listenerFunc: (result: { sharing: boolean }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'inAppMessage', listenerFunc: (result: { message: RadarInAppMessage }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'inAppMessageDismissed', listenerFunc: (result: { message: RadarInAppMessage }) => void): Promise<PluginListenerHandle>;
  addListener(eventName: 'inAppMessageButtonClicked', listenerFunc: (result: { message: RadarInAppMessage }) => void): Promise<PluginListenerHandle>;
  initialize(options: { publishableKey?: string, options?: RadarInitializeOptions }): void;
  initializeWithAppGroup(options: { appGroup: string }): void;
  nativeSetup(options?: { options?: RadarInitializeOptions }): void;
  setLogLevel(options: { level: string }): void;
  setUserId(options: { userId?: string }): void;
  getUserId(): Promise<object>,
  setDescription(options: { description?: string }): void;
  getDescription(): Promise<object>,
  setProduct(options: { product?: string }): void;
  getProduct(): Promise<{ product: string }>,
  setUserLanguage(options: { userLanguage?: string }): void;
  getUserLanguage(): Promise<{ userLanguage: string }>,
  isSharing(): Promise<{ isSharing: boolean }>;
  clearSharing(): void;
  setMetadata(options: { metadata?: object }): void;
  getMetadata(): Promise<object>,
  getTags(): Promise<{ tags: string[] }>;
  setTags(options: { tags?: string[] }): void;
  addTags(options: { tags: string[] }): void;
  removeTags(options: { tags: string[] }): void;
  setAnonymousTrackingEnabled(options: { enabled: boolean }): void;
  setAppGroup(options: { appGroup?: string }): void;
  setPushNotificationToken(options: { token?: string }): void;
  setLocationExtensionToken(options: { token?: string }): void;
  getLocationPermissionsStatus(): Promise<RadarLocationPermissionsCallback>;
  requestLocationPermissions(options: { background: boolean }): void;
  requestMotionActivityPermission(): void;
  getLocation(options: { desiredAccuracy: RadarTrackingOptionsDesiredAccuracy }): Promise<RadarLocationCallback>;
  trackOnce(options?: Location | { desiredAccuracy: RadarTrackingOptionsDesiredAccuracy, beacons: boolean}): Promise<RadarTrackCallback>;
  revealRisk(): Promise<RadarRevealRiskCallback>;
  trackVerified(options?: RadarTrackVerifiedOptions): Promise<RadarTrackVerifiedCallback>;
  getVerifiedLocationToken(options?: { beacons?: boolean, desiredAccuracy?: RadarTrackingOptionsDesiredAccuracy }): Promise<RadarTrackVerifiedCallback>;
  isTrackingVerified(): Promise<{ isTrackingVerified: boolean }>;
  clearVerifiedLocationToken(): void;
  setExpectedJurisdiction(options?: { countryCode: string, stateCode: string }): void;
  startTrackingVerified(options: { interval: number, beacons: boolean }): void;
  startTrackingEfficient(): void;
  startTrackingResponsive(): void;
  startTrackingContinuous(): void;
  startTrackingCustom(options: { options: RadarTrackingOptions}): void;
  mockTracking(options: { origin: Location, destination: Location, mode: RadarRouteMode, steps: number, interval: number }): void;
  stopTracking(): void;
  stopTrackingVerified(): void;
  startIndoorScan(options: { geofenceId: string, scanLengthSeconds?: number }): Promise<RadarIndoorScanCallback>;
  isTracking(): Promise<RadarTrackingStatus>;
  getTrackingOptions(): Promise<RadarTrackingOptions>,
  setForegroundServiceOptions(options: { options: RadarTrackingOptionsForegroundService }): void;
  startTrip(options: { options: RadarTripOptions | { tripOptions: RadarTripOptions, trackingOptions?: RadarTrackingOptions }}): Promise<RadarTripCallback>;
  updateTrip(options: {options: RadarTripOptions, status?: RadarTripStatus}): Promise<RadarTripCallback>;
  completeTrip(): Promise<RadarTripCallback>;
  cancelTrip(): Promise<RadarTripCallback>;
  updateTripLeg(options: { tripId?: string, legId: string, status: RadarTripLegStatus }): Promise<RadarTripLegCallback>;
  updateCurrentTripLeg(options: { status: RadarTripLegStatus }): Promise<RadarTripLegCallback>;
  reorderTripLegs(options: { tripId?: string, legIds: string[] }): Promise<RadarTripCallback>;
  acceptEvent(options: { eventId: string, verifiedPlaceId: string }): void;
  rejectEvent(options: { eventId: string }): void;
  getTripOptions(): Promise<RadarTripOptions>,
  getContext(options?: Location): Promise<RadarContextCallback>;
  searchPlaces(options: { near?: Location, radius: number, chains?: string[], chainMetadata?: object, categories?: string[], groups?: string[], countryCodes?: string[], limit: number }): Promise<RadarSearchPlacesCallback>;
  searchGeofences(options: { near?: Location, radius?: number, metadata?: object, tags?: string[], limit?: number, includeGeometry: boolean }): Promise<RadarSearchGeofencesCallback>;
  autocomplete(options: { query: string, near?: Location, layers?: string[], limit: number, country?: string, mailable?: boolean }): Promise<RadarGeocodeCallback>;
  validateAddress(options: RadarValidateAddressOptions): Promise<RadarValidateAddressCallback>;
  geocode(options: { query: string, layers?: string[], countries?: string[] }): Promise<RadarGeocodeCallback>;
  reverseGeocode(options?: { location?: Location, layers?: string[] }): Promise<RadarGeocodeCallback>;
  ipGeocode(): Promise<RadarIPGeocodeCallback>;
  getDistance(options: { origin?: Location, destination: Location, modes: string[], units: string }): Promise<RadarRouteCallback>;
  getMatrix(options: { origins?: Location[], destinations?: Location[], mode: string, units: string }): Promise<RadarRouteMatrix>;
  logConversion(options: { name: string, revenue?: number, metadata?: object }): Promise<RadarLogConversionCallback>;
  didReceivePushNotificationPayload(options: { payload: object }): void;
  logTermination(): void; // iOS only
  logBackgrounding(): void;
  logResigningActive(): void;
  setNotificationOptions(options: RadarNotificationOptions): void; // Android only
  showInAppMessage(options: { message: RadarInAppMessage }): void;
  loadImage(options: { url: string }): Promise<{ image: string }>;
  stringForActivityType(options: { type: string }): Promise<{ activityType: string }>;
  isUsingRemoteTrackingOptions(): Promise<object>;
  getHost(): Promise<object>;
  getPublishableKey(): Promise<{ publishableKey: string }>;
}

export interface RadarLocationCallback {
  status: string;
  location?: Location;
  stopped?: boolean;
}

export interface RadarTrackCallback {
  status: string;
  location?: Location;
  user?: RadarUser;
  events?: RadarEvent[];
}

export interface RadarTrackVerifiedCallback {
  status: string;
  token?: RadarVerifiedLocationToken;
}

export interface RadarTripCallback {
  status: string;
  trip?: RadarTrip;
  events?: RadarEvent[];
}

export interface RadarTripLegCallback {
  status: string;
  trip?: RadarTrip;
  leg?: RadarTripLeg;
  events?: RadarEvent[];
}

export interface RadarContextCallback {
  status: string;
  location?: Location;
  context?: RadarContext;
}

export interface RadarSearchPlacesCallback {
  status: string;
  location?: Location;
  places?: RadarPlace[];
}

export interface RadarSearchGeofencesCallback {
  status: string;
  location?: Location;
  geofences?: RadarGeofence[];
}

export interface RadarGeocodeCallback {
  status: string;
  addresses?: RadarAddress[];
}

interface RadarValidateAddressBaseOptions {
  /** The unit, such as an apartment or suite number. */
  unit?: string;
  city: string;
  /** The state code, such as `"NY"`. */
  stateCode: string;
  postalCode: string;
  /** The two-letter country code, such as `"US"`. */
  countryCode: string;
}

/** Validate an address from its street and number. */
export interface RadarValidateAddressStreetOptions extends RadarValidateAddressBaseOptions {
  /** The street name, such as `"Jay St"`. */
  street: string;
  /** The street number, such as `"20"`. */
  number: string;
  addressLabel?: never;
}

/** Validate an address from its street address on one line. */
export interface RadarValidateAddressLabelOptions extends RadarValidateAddressBaseOptions {
  /** The street address on one line, such as `"20 Jay St"`. */
  addressLabel: string;
  street?: never;
  number?: never;
}

/**
 * Pass `street` and `number`, or `addressLabel`, but not both. Every other field except `unit` is required.
 * If a required field is empty, `validateAddress()` returns `ERROR_BAD_REQUEST`.
 */
export type RadarValidateAddressOptions = RadarValidateAddressStreetOptions | RadarValidateAddressLabelOptions;

export interface RadarValidateAddressCallback {
  status: string;
  address?: RadarAddress;
  verificationStatus?: RadarAddressVerificationStatus;
}

export interface RadarIPGeocodeCallback {
  status: string;
  address?: RadarAddress;
}

export interface RadarRouteCallback {
  status: string;
  routes?: RadarRoutes;
}

export interface RadarLogConversionCallback {
  status: string;
  /** Not set when the SDK returns no event. */
  event?: RadarEvent;
}

export interface RadarIndoorScanCallback {
  result: string;
  location: Location;
}

export interface RadarRouteMatrix {
  status: string;
  matrix?: object;
}

export interface Location {
  latitude: number;
  longitude: number;
  accuracy?: number;
  speed?: number;
  altitude?: number;
  course?: number;
  verticalAccuracy?: number;
  speedAccuracy?: number;
  courseAccuracy?: number;
}

export interface RadarUser {
  _id: string;
  userId?: string;
  deviceId?: string;
  description?: string;
  metadata?: object;
  location?: Point;
  geofences?: RadarGeofence[];
  place?: RadarPlace;
  beacons?: RadarBeacon[];
  stopped?: boolean;
  foreground?: boolean;
  country?: RadarRegion;
  state?: RadarRegion;
  dma?: RadarRegion;
  postalCode?: RadarRegion;
  nearbyPlaceChains?: RadarPlace[];
  segments?: RadarSegment[];
  topChains?: RadarPlace[];
  source?: LocationSource;
  trip?: RadarTrip;
  debug?: boolean;
  fraud?: RadarFraud;
}

export interface Point {
  type: "Point";
  coordinates: [number, number];
}

export type LocationSource =
  | 'FOREGROUND_LOCATION'
  | 'BACKGROUND_LOCATION'
  | 'MANUAL_LOCATION'
  | 'VISIT_ARRIVAL'
  | 'VISIT_DEPARTURE'
  | 'GEOFENCE_ENTER'
  | 'GEOFENCE_EXIT'
  | 'MOCK_LOCATION'
  | 'BEACON_ENTER'
  | 'BEACON_EXIT'
  | 'UNKNOWN';

export interface RadarTrip {
  _id: string;
  externalId: string;
  metadata?: object;
  destinationGeofenceTag?: string;
  destinationGeofenceExternalId?: string;
  mode?: string;
  eta?: RadarTripEta;
  status: string;
  scheduledArrivalAt?: Date;
}

export interface RadarSegment {
  description: string;
  externalId: string;
}

export interface RadarInAppMessage {
  [key: string]: any;
}

export interface RadarContext {
  geofences?: RadarGeofence[];
  place?: RadarPlace;
  country?: RadarRegion;
  state?: RadarRegion;
  dma?: RadarRegion;
  postalCode?: RadarRegion;
}

export interface RadarEvent {
  _id: string;
  live: boolean;
  type: RadarEventType;
  geofence?: RadarGeofence;
  place?: RadarPlace;
  region?: RadarRegion;
  confidence: RadarEventConfidence;
  duration?: number;
  beacon?: RadarBeacon;
  trip?: RadarTrip;
  alternatePlaces?: RadarPlace[];
  location?: Point;
  metadata?: object;
  replayed: boolean;
  createdAt: string;
  actualCreatedAt?: string;
}

export enum RadarEventConfidence {
  none = 0,
  low = 1,
  medium = 2,
  high = 3
}

export type RadarEventType =
  | 'unknown'
  | 'user.entered_geofence'
  | 'user.entered_beacon'
  | 'user.dwelled_in_geofence'
  | 'user.entered_place'
  | 'user.entered_region_country'
  | 'user.entered_region_dma'
  | 'user.entered_region_state'
  | 'user.entered_region_postal_code'
  | 'user.exited_geofence'
  | 'user.exited_beacon'
  | 'user.exited_place'
  | 'user.exited_region_country'
  | 'user.exited_region_dma'
  | 'user.exited_region_state'
  | 'user.exited_region_postal_code'
  | 'user.nearby_place_chain'
  | 'user.started_trip'
  | 'user.updated_trip'
  | 'user.approaching_trip_destination'
  | 'user.arrived_at_trip_destination'
  | 'user.stopped_trip';

export type RadarTrackingOptionsDesiredAccuracy = 
  | 'high'
  | 'medium'
  | 'low'
  | 'none'

export enum RadarEventVerification {
  accept = 1,
  unverify = 0,
  reject = -1
}

export type RadarBeaconType = 
  | 'eddystone'
  | 'ibeacon'

export interface RadarGeofence {
  _id: string;
  description: string;
  tag?: string;
  externalId?: string;
  metadata?: object;
  operatingHours?: object;
}

export interface RadarBeacon {
  _id: string;
  metadata?: object;
  type: RadarBeaconType;
  uuid?: string;
  uid?: string;
  instance?: string;
  major?: string;
  minor?: string;
}

export interface RadarPlace {
  _id: string;
  name: string;
  categories: string[];
  chain?: RadarChain;
}

export interface RadarChain {
  name: string;
  slug: string;
  externalId?: string;
  metadata?: object;
}

export interface RadarRegion {
  _id: string;
  type: string;
  code: string;
  name: string;
  allowed?: boolean;
}

export interface RadarLocationPermissionsCallback {
  status: string;
}

export interface RadarAddress {
  latitude: number;
  longitude: number;
  placeLabel?: string;
  addressLabel?: string;
  formattedAddress?: string;
  country?: string;
  countryCode?: string;
  countryFlag?: string;
  state?: string;
  stateCode?: string;
  postalCode?: string;
  city?: string;
  borough?: string;
  county?: string;
  neighborhood?: string;
  street?: string;
  number?: string;
  unit?: string;
  distance?: number;
  confidence?: string;
  layer?: string;
  plus4?: string; 
}

export interface RadarAddressVerificationStatus {
  status: string;
}

export interface RadarRoutes {
  geodesic: RadarRoute;
  foot?: RadarRoute;
  bike?: RadarRoute;
  car?: RadarRoute;
}

export interface RadarRoute {
  distance?: RadarRouteDistance;
  duration?: RadarRouteDuration;
}

export interface RadarRouteDistance {
  value: number;
  text: string;
}

export interface RadarRouteDuration {
  value: number;
  text: string;
}

export interface RadarTripEta {
  distance?: number;
  duration?: number;
}

export interface RadarFraud {
  passed: boolean;
  bypassed: boolean;
  verified: boolean;
  proxy: boolean;
  mocked: boolean;
  compromised: boolean;
  jumped: boolean;
  sharing: boolean;
}

/**
 * The response format of `trackVerified()` and `revealRisk()`. You set it on the Radar project.
 * `jws` is the legacy full response. `jwe` is an encrypted token. `id` is an evaluation ID only.
 * A response without `format` is a `jws` response.
 */
export type RadarResponseFormat = 'jws' | 'jwe' | 'id';

/**
 * The level of a verified location check.
 * `precise` uses the device location.
 * `ip` uses device, network, and IP signals, and uses the device location only when the app already has location permission.
 */
export type RadarVerificationLevel = 'ip' | 'precise';

export interface RadarTrackVerifiedOptions {
  beacons?: boolean;
  desiredAccuracy?: RadarTrackingOptionsDesiredAccuracy;
  reason?: string;
  transactionId?: string;
  /**
   * The level of check to run. Defaults to `precise`, which always uses the device location.
   * `ip` uses the device location when the app already has location permission. Otherwise it runs an IP-only check,
   * with no location request and no permission prompt. An IP-only check ignores `beacons` and `desiredAccuracy`.
   * The token's `verificationLevel` tells which check ran.
   */
  verificationLevel?: RadarVerificationLevel;
}

export interface RadarVerifiedLocationToken {
  /** Not set for `jwe` and `id` responses. */
  user?: RadarUser;
  /** Not set for `jwe` and `id` responses. */
  events?: RadarEvent[];
  /** Not set for `id` responses. */
  token?: string;
  /** An ISO 8601 date string. Not set for `id` responses. */
  expiresAt?: string;
  /** Not set for `id` responses. */
  expiresIn?: number;
  /** Not set for `id` responses. Verify the result on your backend. */
  passed?: boolean;
  /** Not set for `jwe` and `id` responses. */
  failureReasons?: string[];
  /** Not set for `jwe` and `id` responses. */
  warningReasons?: string[];
  /** Not set for `jwe` and `id` responses. */
  nearbyGeofences?: RadarGeofence[];
  meta?: object;
  _id?: string;
  format?: RadarResponseFormat;
  /** The level of the check that ran. Set only when the server returns it. */
  verificationLevel?: RadarVerificationLevel;
  /**
   * The level that the app must run next. `precise` means that the app must run a precise check.
   * Not set means that no step-up is required. Use this field, not `passed`, to decide on a step-up.
   * Your backend must verify the result.
   */
  requiredVerificationLevel?: RadarVerificationLevel;
}

export type RadarTrackingOptionsReplay = 
  | 'all'
  | 'stops'
  | 'none'

export type RadarTrackingOptionsSync =
  | 'none'
  | 'stopsAndExits'
  | 'all'

export interface RadarTrackingOptions {
   desiredStoppedUpdateInterval: number;
   fastestStoppedUpdateInterval: number;
   desiredMovingUpdateInterval: number;
   fastestMovingUpdateInterval: number;
   desiredSyncInterval: number;
   desiredAccuracy: RadarTrackingOptionsDesiredAccuracy,
   stopDuration: number;
   stopDistance: number;
   startTrackingAfter?: Date;
   stopTrackingAfter?: Date;
   replay: RadarTrackingOptionsReplay;
   sync: RadarTrackingOptionsSync;
   showBlueBar: boolean;
   useStoppedGeofence: boolean,
   stoppedGeofenceRadius: number;
   useMovingGeofence: boolean,
   movingGeofenceRadius: number;
   syncGeofences: boolean,
   syncGeofencesLimit: number;
   foregroundServiceEnabled: boolean,
   beacons: boolean
}

export interface RadarNotificationOptions {
  iconString?: string;
  iconColor?: string;
  foregroundServiceIconString?: string;
  foregroundServiceIconColor?: string;
  eventIconString?: string;
  eventIconColor?: string;
}

export type RadarRouteMode =
  | 'foot'
  | 'bike'
  | 'car'

export interface RadarTrackingStatus {
  isTracking: string;
}

export interface RadarTrackingOptionsForegroundService {
  text?: string;
  title?: string;
  icon?: number;
  iconColor?: string;
  iconString?: string;
  updatesOnly?: boolean;
  activity?: string;
  importance?: number;
  id?: number;
  channelName?: string;
}

export interface RadarInitializeOptions {
  authToken?: string;
  autoLogNotificationConversions?: boolean;
  autoHandleNotificationDeepLinks?: boolean;
  silentPush?: boolean;
  /**
   * @deprecated This option has no effect. `trackVerified()` always retries against a backup host when the primary
   * host does not return a response from Radar.
   */
  trackVerifiedAutoFailover?: boolean;
  /**
   * Android only. Turns on additional fraud detection signals for location verification. Defaults to `false`.
   * On iOS, fraud detection turns on when `RadarSDKFraud` is linked, so this option has no effect.
   */
  fraud?: boolean;
}

export interface RadarTripOptions {
  externalId: string;
  metadata?: object;
  destinationGeofenceTag?: string;
  destinationGeofenceExternalId?: string;
  mode?: RadarRouteMode;
  scheduledArrivalAt?: Date;
  approachingThreshold?: number
}

export type RadarTripStatus = 
  | 'unknown'
  | 'started'
  | 'approaching'
  | 'arrived'
  | 'expired'
  | 'completed'
  | 'canceled'

export type RadarTripLegStatus =
  | 'unknown'
  | 'pending'
  | 'started'
  | 'approaching'
  | 'arrived'
  | 'completed'
  | 'canceled'
  | 'expired'

export interface RadarTripLeg {
  _id?: string;
  status?: RadarTripLegStatus;
  destinationType?: 'unknown' | 'geofence' | 'address' | 'coordinates';
  createdAt?: string;
  updatedAt?: string;
  etaDuration?: number;
  etaDistance?: number;
  destinationGeofenceTag?: string;
  destinationGeofenceExternalId?: string;
  destinationGeofenceId?: string;
  address?: string;
  coordinates?: { latitude: number; longitude: number };
  arrivalRadius?: number;
  stopDuration?: number;
  metadata?: object;
}

export interface RadarRevealRiskCallback {
  status: string;
  token: RadarRevealRiskToken;
}

export interface RadarRevealRiskToken {
  _id: string;
  token?: string;
  expiresAt?: string;
  expiresIn?: number;
  /** Not set for `jwe` and `id` responses. */
  risk?: { level: 'none' | 'low' | 'medium' | 'high'; reasons: string[] };
  /** Not set for `jwe` and `id` responses. */
  network?: object;
  /** Not set for `jwe` and `id` responses. */
  device?: object;
  format?: RadarResponseFormat;
}