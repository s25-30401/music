package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.AlbumDAO;
import model.AlbumDTO;

@WebServlet("/albumInsert")
public class AlbumInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("utf-8");

        // 1. 파라미터 값 받기
        String title = req.getParameter("title");
        String artist = req.getParameter("artist");
        String releaseDate = req.getParameter("releaseDate");
        String genre = req.getParameter("genre");

        // 2. DTO에 담기
        AlbumDTO dto = new AlbumDTO(title, artist, releaseDate, genre);

        // 3. DAO 호출
        AlbumDAO dao = new AlbumDAO();
        int result = dao.insertAlbum(dto);

        // 4. 결과를 JSP에 전달
        req.setAttribute("insertResult", result);
        req.getRequestDispatcher("result.jsp").forward(req, res);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        doPost(req, res);
    }
}
