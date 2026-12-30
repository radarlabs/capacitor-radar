package io.radar.capacitor;

import static org.junit.Assert.assertArrayEquals;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;

import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

import java.io.IOException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import org.junit.Test;

public class RadarPluginRegistrationTest {
    @Test
    public void registersAsRadar() {
        CapacitorPlugin plugin = RadarPlugin.class.getAnnotation(CapacitorPlugin.class);
        assertNotNull(plugin);
        assertEquals("Radar", plugin.name());
    }

    @Test
    public void registersPublicMethodsExactlyOnce() throws IOException {
        // npm run test:android generates this file before Gradle runs from android/.
        List<String> expected = Files.readAllLines(Paths.get("../build/RadarMethods.txt"));
        List<String> registered = new ArrayList<>();
        for (Method method : RadarPlugin.class.getMethods()) {
            if (method.getDeclaringClass() == RadarPlugin.class && method.isAnnotationPresent(PluginMethod.class)) {
                registered.add(method.getName());
            }
        }
        Collections.sort(expected);
        Collections.sort(registered);
        assertEquals(expected, registered);
    }

    @Test
    public void registeredMethodsAcceptOnePluginCallAndReturnPromises() {
        for (Method method : RadarPlugin.class.getDeclaredMethods()) {
            PluginMethod annotation = method.getAnnotation(PluginMethod.class);
            if (annotation == null) {
                continue;
            }
            String name = method.getName();
            assertFalse(name, Modifier.isStatic(method.getModifiers()));
            assertEquals(name, PluginMethod.RETURN_PROMISE, annotation.returnType());
            assertEquals(name, void.class, method.getReturnType());
            assertArrayEquals(name, new Class<?>[] { PluginCall.class }, method.getParameterTypes());
        }
    }
}
