<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>Mini Music Chart & Insights</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

body {
    font-family: system-ui, -apple-system, Segoe UI, Roboto, Noto Sans KR,
        Helvetica, Arial, sans-serif;
    background: #0e0e10;
    color: #e8e8ea;
}

section {
    width: 100%;
    height: calc(100vh - 164px);
    display: flex;
    align-items: flex-start;
    justify-content: center;
    padding: 24px 0;
}

h2 {
    text-align: center;
    font-size: 26px;
    font-weight: 700;
    letter-spacing: .3px;
    margin-bottom: 6px;
}

.sub {
    text-align: center;
    color: #a4a4a9;
    font-size: 14px;
    margin-bottom: 20px;
}

.container {
    width: 100%;
    max-width: 1100px;
    padding: 0 16px;
}

.board {
    width: 100%;
    background: rgba(255, 255, 255, .03);
    border: 1px solid rgba(255, 255, 255, .08);
    border-radius: 16px;
    padding: 18px;
    box-shadow: 0 8px 24px rgba(0, 0, 0, .35);
}

table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 12px;
    font-size: 15px;
}

th, td {
    padding: 16px 18px;
    text-align: left;
    vertical-align: middle;
}

thead th {
    color: #bdbdc2;
    font-weight: 700;
    font-size: 13px;
    letter-spacing: .6px;
}

tr.item {
    background: rgba(255, 255, 255, .04);
    border: 1px solid rgba(255, 255, 255, .08);
    border-radius: 12px;
}

tr.item td:first-child {
    border-top-left-radius: 12px;
    border-bottom-left-radius: 12px;
}

tr.item td:last-child {
    border-top-right-radius: 12px;
    border-bottom-right-radius: 12px;
}

.muted {
    color: #a4a4a9;
    font-size: 14px;
}

.actions {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.btn {
    display: inline-block;
    padding: 10px 14px;
    border-radius: 10px;
    border: 1px solid rgba(255, 255, 255, .12);
    background: rgba(255, 255, 255, .04);
    color: #e8e8ea;
    text-decoration: none;
    font-size: 14px;
    cursor: pointer;
    transition: transform .06s ease, background .2s ease, border-color .2s ease;
    outline: 0;
}

.btn:hover {
    background: rgba(255, 255, 255, .08);
    border-color: rgba(255, 255, 255, .2);
    transform: translateY(-1px);
}

.btn.primary {
    border-color: #7c5cff;
    background: linear-gradient(135deg, rgba(124, 92, 255, .25),
        rgba(64, 179, 255, .18));
}
</style>
</head>
<body>
    <jsp:include page="header.jsp"></jsp:include>
    <jsp:include page="nav.jsp"></jsp:include>

    <section>
        <div class="container">
            <h2>Mini Music Chart & Insights</h2>
            <p class="sub">앨범을 등록하고 목록을 확인하세요.</p>

            <div class="board">
                <table>
                    <thead>
                        <tr>
                            <th style="width: 180px;">메뉴</th>
                            <th>설명</th>
                            <th style="width: 280px;">바로가기</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- 앨범 관리 메뉴만 남김 -->
                        <tr class="item">
                            <td>앨범</td>
                            <td class="muted">앨범 등록 · 목록 조회</td>
                            <td>
                                <div class="actions">
                                    <a class="btn" href="<%=request.getContextPath()%>/insert.jsp">등록</a>
                                    <a class="btn" href="<%=request.getContextPath()%>/albumList">목록</a>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </section>

    <jsp:include page="footer.jsp"></jsp:include>
</body>
</html>
