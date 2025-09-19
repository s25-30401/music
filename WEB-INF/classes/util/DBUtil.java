package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DBUtil {
    // DB 연결에 필요한 정보
    private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";  // SID 기반 URL
    private static final String USER = "system";   // 사용자명
    private static final String PASSWORD = "1234"; // 비밀번호

    // DB 연결 메서드
    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Oracle JDBC 드라이버 로드
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // 데이터베이스 연결
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ DB 연결 성공!");
        } catch (Exception e) {
            System.out.println("🚨 DB 연결 실패");
            e.printStackTrace();
        }
        return conn;
    }

    // 자원 해제 메서드
    public static void close(Connection conn, PreparedStatement ps, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
