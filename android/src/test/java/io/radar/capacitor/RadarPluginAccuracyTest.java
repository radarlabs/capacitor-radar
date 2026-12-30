package io.radar.capacitor;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNull;

import org.junit.Test;

import io.radar.sdk.RadarTrackingOptions.RadarTrackingOptionsDesiredAccuracy;

public class RadarPluginAccuracyTest {
    @Test
    public void mapsCommonAccuracyLevels() {
        assertEquals(RadarTrackingOptionsDesiredAccuracy.LOW, RadarPlugin.parseDesiredAccuracy("low"));
        assertEquals(RadarTrackingOptionsDesiredAccuracy.MEDIUM, RadarPlugin.parseDesiredAccuracy("medium"));
        assertEquals(RadarTrackingOptionsDesiredAccuracy.HIGH, RadarPlugin.parseDesiredAccuracy("high"));
    }

    @Test
    public void acceptsMixedCase() {
        assertEquals(RadarTrackingOptionsDesiredAccuracy.LOW, RadarPlugin.parseDesiredAccuracy("LoW"));
        assertEquals(RadarTrackingOptionsDesiredAccuracy.MEDIUM, RadarPlugin.parseDesiredAccuracy("MEDIUM"));
        assertEquals(RadarTrackingOptionsDesiredAccuracy.HIGH, RadarPlugin.parseDesiredAccuracy("HIGH"));
    }

    @Test
    public void leavesMissingAndInvalidValuesToTheCaller() {
        assertNull(RadarPlugin.parseDesiredAccuracy(null));
        assertNull(RadarPlugin.parseDesiredAccuracy(""));
        assertNull(RadarPlugin.parseDesiredAccuracy(" high "));
        assertNull(RadarPlugin.parseDesiredAccuracy("highest"));
    }

    @Test
    public void leavesNoneToTrackOnce() {
        assertNull(RadarPlugin.parseDesiredAccuracy("none"));
        assertNull(RadarPlugin.parseDesiredAccuracy("NONE"));
    }
}
