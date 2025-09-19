package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.AlbumDAO;
import model.AlbumDTO;

@WebServlet("/AlbumEditServlet")
public class AlbumEditServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 수정할 앨범의 ID 가져오기
        int id = Integer.parseInt(request.getParameter("id"));

        // DAO 호출 → 앨범 데이터 가져오기
        AlbumDAO dao = new AlbumDAO();
        AlbumDTO album = dao.getAlbumById(id);

        // JSP로 데이터 전달
        request.setAttribute("album", album);
        request.getRequestDispatcher("edit.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 폼 데이터 가져오기
        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String artist = request.getParameter("artist");
        String genre = request.getParameter("genre");
        String releaseDate = request.getParameter("releaseDate");

        // DTO 설정
        AlbumDTO dto = new AlbumDTO();
        dto.setId(id);
        dto.setTitle(title);
        dto.setArtist(artist);
        dto.setGenre(genre);
        dto.setReleaseDate(releaseDate);

        // DB 업데이트
        AlbumDAO dao = new AlbumDAO();
        dao.updateAlbum(dto);

        // 수정 완료 후 목록으로 리다이렉트
        response.sendRedirect("albumList");
    }
}
