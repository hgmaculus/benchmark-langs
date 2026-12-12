import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;

public class Java_read {
    private static final int BUF_SIZE = 8192;

    public static void main(String[] args) {
        String fileName = (args.length > 0) ? args[0] : "input.txt";
        Path path = Path.of(fileName);

        byte[] buffer = new byte[BUF_SIZE];

        try (InputStream in = Files.newInputStream(path)) {
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                System.out.write(buffer, 0, bytesRead);
            }
            System.out.flush();
        } catch (IOException e) {
            System.err.println("Error reading file '" + path + "' or writing to stdout: " + e.getMessage());
            System.exit(1);
        }
    }
}