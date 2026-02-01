package electricity.billing.system;

import javax.swing.*;
import java.awt.*;

public class Splash extends JFrame {
    private static final long serialVersionUID = 1L;

    Splash() {
        Image imageOne = ResourceHelper.loadImage("icon/splash/Splash.jpg");
        imageOne = imageOne.getScaledInstance(600, 400, Image.SCALE_DEFAULT);
        JLabel imageLabel = new JLabel(new ImageIcon(imageOne));
        add(imageLabel);

        setSize(600, 400);
        setLocation(500, 200);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setVisible(true);

        // Run delay off EDT so splash window paints
        new Thread(() -> {
            try {
                Thread.sleep(3000);
                SwingUtilities.invokeLater(() -> {
                    setVisible(false);
                    dispose();
                    new Login();
                });
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                e.printStackTrace();
            }
        }).start();
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> new Splash());
    }
}
