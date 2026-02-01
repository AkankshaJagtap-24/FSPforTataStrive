package electricity.billing.system;

import javax.swing.*;
import java.awt.*;
import java.net.URL;

/**
 * Loads icons from classpath. Returns a safe non-null ImageIcon so that
 * getImage() never returns null (avoids NPE when resource is missing).
 */
public final class ResourceHelper {
    private static final Image FALLBACK_IMAGE = new java.awt.image.BufferedImage(1, 1, java.awt.image.BufferedImage.TYPE_INT_ARGB);

    public static ImageIcon loadIcon(String path) {
        URL url = ClassLoader.getSystemResource(path);
        if (url == null) {
            return new ImageIcon(FALLBACK_IMAGE);
        }
        return new ImageIcon(url);
    }

    /** Returns an Image that is never null (fallback 1x1 pixel if resource missing). */
    public static Image loadImage(String path) {
        ImageIcon icon = loadIcon(path);
        Image img = icon.getImage();
        return img != null ? img : FALLBACK_IMAGE;
    }
}
