<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Top 5 차트</title>
</head>
<body>
    <h2>판매량 Top 5 앨범</h2>
    <table border="1" cellpadding="8">
        <tr>
            <th>순위</th>
            <th>앨범명</th>
            <th>아티스트</th>
            <th>장르</th>
            <th>총 판매량</th>
        </tr>
        <%
            String sql = 
                "SELECT a.title, a.artist, a.genre, SUM(s.quantity) AS total_sales " +
                "FROM album a " +
                "JOIN sale s ON a.id = s.album_id " +
                "GROUP BY a.title, a.artist, a.genre " +
                "ORDER BY total_sales DESC FETCH FIRST 5 ROWS ONLY";

            PreparedStatement pstmt = conn.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery();
            int rank = 1;
            while(rs.next()) {
        %>
        <tr>
            <td><%= rank++ %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("artist") %></td>
            <td><%= rs.getString("genre") %></td>
            <td><%= rs.getInt("total_sales") %></td>
        </tr>
        <%
            }
            rs.close();
            pstmt.close();
        %>
    </table>
</body>
</html>
