<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>네비게이션</title>
<style>
:root {
    --text: #e8e9ed;
    --muted: #9aa0a6;
    --line: rgba(255, 255, 255, .06);
}

nav {
    width: 100%;
    height: 44px;
    background: linear-gradient(180deg, #1a1d23, #161a20);
    border-bottom: 1px solid var(--line);
    display: flex;
    align-items: center;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
}

.nav-wrap {
    max-width: 1100px;
    margin: 0 auto;
    padding: 0 16px;
    display: flex;
    gap: 8px;
    align-items: center;
    width: 100%;
}

nav a {
    color: var(--text);
    text-decoration: none;
    padding: 7px 12px;
    border-radius: 10px;
    font-size: 14px;
    line-height: 1;
    display: inline-flex;
    align-items: center;
    gap: 6px;
    transition: background .18s ease, transform .06s ease;
}

nav a:hover {
    background: #222631;
    transform: translateY(-1px);
}

nav a.active {
    background: rgba(124, 92, 255, .14);
    border: 1px solid rgba(124, 92, 255, .25);
}

.right {
    margin-left: auto;
    color: var(--muted);
    font-size: 12px;
}
</style>
</head>
<body>
    <nav>
        <div class="nav-wrap">
            <!-- 홈 이동 -->
            <a href="index.jsp">홈</a>
            
            <!-- 앨범 관련 메뉴 -->
            <a href="insert.jsp">앨범 등록</a>
            <a href="albumList" class="active">앨범 목록</a>
            <a href="search.jsp">앨범 검색</a> <!-- 🔥 새로 추가된 부분 -->
		<a href="chart.jsp">Top5 차트</a>

            <div class="right">Ready</div>
        </div>
    </nav>
</body>
</html>
