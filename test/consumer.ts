// Compile against the package's emitted declarations, just as a consumer would.
import { Radar, type RadarEvent, type RadarUser, type RadarVerifiedLocationToken } from '..';
import type { PluginListenerHandle } from '@capacitor/core';

Radar.initialize({ publishableKey: 'pk_test' });
Radar.setUserId({ userId: 'customer' });
// @ts-expect-error User IDs must be strings.
Radar.setUserId({ userId: 123 });

const near = { latitude: 47.6, longitude: -122.3, accuracy: 10 };
await Radar.trackOnce();
await Radar.trackOnce(near);
const tracked = await Radar.trackOnce({ desiredAccuracy: 'high', beacons: false });
tracked.status satisfies string;
tracked.location?.latitude satisfies number | undefined;
tracked.events satisfies RadarEvent[] | undefined;
// @ts-expect-error Coordinates must include longitude.
Radar.trackOnce({ latitude: 47.6 });
// @ts-expect-error Accuracy is a named level.
Radar.trackOnce({ desiredAccuracy: 'highest', beacons: false });

const verified = await Radar.trackVerified({ verificationLevel: 'ip', transactionId: 'order' });
verified.token satisfies RadarVerifiedLocationToken | undefined;
verified.token?.passed satisfies boolean | undefined;
const risk = await Radar.revealRisk();
risk.token._id satisfies string;
// @ts-expect-error ID-only responses can omit the signed token.
risk.token.token satisfies string;
// @ts-expect-error Only ip and precise checks are supported.
Radar.trackVerified({ verificationLevel: 'approximate' });

const listener = await Radar.addListener('events', ({ events, user }) => {
  events satisfies RadarEvent[];
  user satisfies RadarUser;
});
listener satisfies PluginListenerHandle;
await listener.remove();
// @ts-expect-error The events listener is plural.
Radar.addListener('event', () => {});
// @ts-expect-error Errors carry a status, not a location.
Radar.addListener('error', ({ location }) => location);

const trip = { externalId: 'order' };
await Radar.startTrip({ options: trip });
await Radar.startTrip({ options: { tripOptions: trip } });
await Radar.updateTripLeg({ legId: 'pickup', status: 'arrived' });
// @ts-expect-error A trip requires an external ID.
Radar.startTrip({ options: {} });
// @ts-expect-error Unsupported leg status.
Radar.updateTripLeg({ legId: 'pickup', status: 'delivered' });

await Radar.searchPlaces({ near, radius: 100, limit: 5 });
await Radar.getDistance({ destination: near, modes: ['car'], units: 'metric' });
const address = { city: 'Brooklyn', stateCode: 'NY', postalCode: '11201', countryCode: 'US' };
await Radar.validateAddress({ ...address, street: 'Jay St', number: '20' });
await Radar.validateAddress({ ...address, addressLabel: '20 Jay St' });
// @ts-expect-error The two street address forms are mutually exclusive.
Radar.validateAddress({ ...address, addressLabel: '20 Jay St', street: 'Jay St', number: '20' });
