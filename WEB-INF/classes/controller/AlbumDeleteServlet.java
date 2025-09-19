package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.AlbumDAO;

@WebServlet("/AlbumDeleteServlet")
public class AlbumDeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 삭제할 앨범 ID 가져오기
        int id = Integer.parseInt(request.getParameter("id"));

        // DAO 호출 → 삭제 실행
        AlbumDAO dao = new AlbumDAO();
        dao.deleteAlbum(id);

        // 삭제 후 목록 페이지로 리다이렉트
        response.sendRedirect("albumList");
    }
}
