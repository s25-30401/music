package model;

import java.sql.*;
import java.util.*;
import util.DBUtil;

public class AlbumDAO {
    private Connection conn;
    private PreparedStatement ps;
    private ResultSet rs;

    /**
     * 1. 앨범 등록
     */
    public int insertAlbum(AlbumDTO dto) {
        // ✅ id는 시퀀스로 자동 생성, release_date는 TO_DATE 사용
        String sql = "INSERT INTO album (id, title, artist, release_date, genre) "
                   + "VALUES (album_seq.NEXTVAL, ?, ?, TO_DATE(?, 'YYYY-MM-DD'), ?)";
        int result = 0;

        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, dto.getTitle());
            ps.setString(2, dto.getArtist());
            ps.setString(3, dto.getReleaseDate()); // yyyy-MM-dd 형식 그대로 전달
            ps.setString(4, dto.getGenre());

            result = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("🚨 앨범 등록 실패! SQL 예외 발생");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("🚨 앨범 등록 실패! 일반 예외 발생");
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, ps, rs);
        }
        return result;
    }

    /**
     * 2. 앨범 목록 조회
     */
    public List<AlbumDTO> getAllAlbums() {
        List<AlbumDTO> list = new ArrayList<>();
        String sql = "SELECT id, title, artist, genre, "
                   + "TO_CHAR(release_date, 'YYYY-MM-DD') AS release_date "
                   + "FROM album ORDER BY id DESC";

        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                AlbumDTO dto = new AlbumDTO();
                dto.setId(rs.getInt("id"));
                dto.setTitle(rs.getString("title"));
                dto.setArtist(rs.getString("artist"));
                dto.setGenre(rs.getString("genre"));
                dto.setReleaseDate(rs.getString("release_date")); // 문자열로 변환된 날짜
                list.add(dto);
            }
        } catch (SQLException e) {
            System.out.println("🚨 앨범 목록 조회 실패! SQL 예외 발생");
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, ps, rs);
        }
        return list;
    }

    /**
     * 3. 앨범 단일 조회 (상세보기 및 수정용)
     */
    public AlbumDTO getAlbumById(int id) {
        AlbumDTO dto = null;
        String sql = "SELECT id, title, artist, genre, "
                   + "TO_CHAR(release_date, 'YYYY-MM-DD') AS release_date "
                   + "FROM album WHERE id = ?";

        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                dto = new AlbumDTO();
                dto.setId(rs.getInt("id"));
                dto.setTitle(rs.getString("title"));
                dto.setArtist(rs.getString("artist"));
                dto.setGenre(rs.getString("genre"));
                dto.setReleaseDate(rs.getString("release_date"));
            }
        } catch (SQLException e) {
            System.out.println("🚨 앨범 상세 조회 실패! SQL 예외 발생");
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, ps, rs);
        }
        return dto;
    }

    /**
     * 4. 앨범 수정
     */
    public int updateAlbum(AlbumDTO dto) {
        String sql = "UPDATE album "
                   + "SET title = ?, artist = ?, release_date = TO_DATE(?, 'YYYY-MM-DD'), genre = ? "
                   + "WHERE id = ?";
        int result = 0;

        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, dto.getTitle());
            ps.setString(2, dto.getArtist());
            ps.setString(3, dto.getReleaseDate());
            ps.setString(4, dto.getGenre());
            ps.setInt(5, dto.getId());
            result = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("🚨 앨범 수정 실패! SQL 예외 발생");
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, ps, rs);
        }
        return result;
    }

    /**
     * 5. 앨범 삭제
     */
    public int deleteAlbum(int id) {
        String sql = "DELETE FROM album WHERE id = ?";
        int result = 0;

        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            result = ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("🚨 앨범 삭제 실패! SQL 예외 발생");
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, ps, rs);
        }
        return result;
    }
}
