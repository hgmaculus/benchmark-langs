import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;

public class Java_read {
    public static void main(String[] args) {
        String fileName = (args.length > 0) ? args[0] : "input.txt";
        Path path = Path.of(fileName);

        try {
            Files.copy(path, System.out);
            System.out.flush();
        } catch (IOException e) {
            System.err.println("Error reading file '" + path + "' or writing to stdout: " + e.getMessage());
            System.exit(1);
        }
    }
}