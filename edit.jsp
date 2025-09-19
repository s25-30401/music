<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>앨범 수정</title>
</head>
<body>
    <h2>앨범 정보 수정</h2>
    <form action="AlbumEditServlet" method="post">
        <input type="hidden" name="id" value="${album.id}"/>

        제목: <input type="text" name="title" value="${album.title}" required><br>
        가수: <input type="text" name="artist" value="${album.artist}" required><br>
        장르: <input type="text" name="genre" value="${album.genre}" required><br>
        발매일: <input type="date" name="releaseDate" value="${album.releaseDate}" required><br>

        <input type="submit" value="수정 완료">
        <a href="albumList">목록으로</a>
    </form>
</body>
</html>
