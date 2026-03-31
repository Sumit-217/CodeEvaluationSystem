import java.sql.Connection;
import com.aces.util.DatabaseConnection;

public class TestDBConnection {
    public static void main(String[] args) {
        try {
            Connection conn = DatabaseConnection.getConnection();
            if (conn != null) {
                System.out.println("SUCCESS: Connected to Database!");
                conn.close();
            } else {
                System.out.println("FAILED: Connection is null.");
            }
        } catch (Exception e) {
            System.err.println("FAILED: Database connection failed.");
            e.printStackTrace();
        }
    }
}
