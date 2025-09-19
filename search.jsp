<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>앨범 검색</title>
</head>
<body>
    <h2>앨범 검색</h2>
    <form method="get" action="search.jsp">
        <input type="text" name="keyword" placeholder="앨범명 / 아티스트 / 장르 검색">
        <input type="submit" value="검색">
    </form>
    <hr/>

    <%
        String keyword = request.getParameter("keyword");
        if(keyword != null && !keyword.trim().equals("")) {
            String sql = "SELECT * FROM album WHERE title LIKE ? OR artist LIKE ? OR genre LIKE ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, "%" + keyword + "%");
            pstmt.setString(2, "%" + keyword + "%");
            pstmt.setString(3, "%" + keyword + "%");
            ResultSet rs = pstmt.executeQuery();
    %>

    <h3>검색 결과</h3>
    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th><th>제목</th><th>아티스트</th><th>발매일</th><th>장르</th>
        </tr>
        <%
            while(rs.next()) {
        %>
        <tr>
            <td><%=rs.getInt("id") %></td>
            <td><%=rs.getString("title") %></td>
            <td><%=rs.getString("artist") %></td>
            <td><%=rs.getDate("release_date") %></td>
            <td><%=rs.getString("genre") %></td>
        </tr>
        <%
            }
            rs.close();
            pstmt.close();
        }
    %>
    </table>
</body>
</html>
