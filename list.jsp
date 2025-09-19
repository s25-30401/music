<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>앨범 목록</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }

        header {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
            font-size: 22px;
        }

        section {
            width: 80%;
            margin: 30px auto;
            background: white;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        table th, table td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }

        table th {
            background-color: #f2f2f2;
        }

        a.btn {
            display: inline-block;
            padding: 6px 12px;
            margin: 2px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }

        a.btn:hover {
            background-color: #45a049;
        }

        a.delete-btn {
            background-color: #e74c3c;
        }

        a.delete-btn:hover {
            background-color: #c0392b;
        }

        .top-actions {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<header>
    🎵 앨범 목록
</header>

<jsp:include page="nav.jsp" />

<section>
    <div class="top-actions">
        <a href="insert.jsp" class="btn">새 앨범 등록</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>제목</th>
                <th>가수</th>
                <th>장르</th>
                <th>발매일</th>
                <th colspan="2">관리</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="album" items="${albumList}">
                <tr>
                    <td>${album.id}</td>
                    <td>${album.title}</td>
                    <td>${album.artist}</td>
                    <td>${album.genre}</td>
                    <td>${album.releaseDate}</td>
                    <td>
                        <a href="AlbumEditServlet?id=${album.id}" class="btn">수정</a>
                    </td>
                    <td>
                        <a href="AlbumDeleteServlet?id=${album.id}" class="btn delete-btn" onclick="return confirm('정말 삭제하시겠습니까?')">삭제</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</section>

</body>
</html>
