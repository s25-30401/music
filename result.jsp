<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<title>등록 결과</title>
	<style>
		body {
			background-color: #0e0e10;
			color: #e8e8ea;
			font-family: system-ui, -apple-system, 'Segoe UI', Roboto, 'Noto Sans KR', sans-serif;
			display: flex;
			justify-content: center;
			align-items: center;
			height: 100vh;
			margin: 0;
		}
		.result-box {
			background: rgba(255, 255, 255, 0.03);
			border: 1px solid rgba(255, 255, 255, 0.08);
			border-radius: 16px;
			padding: 40px;
			text-align: center;
			box-shadow: 0 8px 24px rgba(0, 0, 0, .35);
		}
		.result-box h2 {
			margin-bottom: 20px;
		}
		.btn {
			display: inline-block;
			margin-top: 16px;
			padding: 10px 18px;
			border-radius: 10px;
			border: 1px solid rgba(255, 255, 255, .12);
			background: rgba(255, 255, 255, .04);
			color: #e8e8ea;
			text-decoration: none;
			font-size: 14px;
			cursor: pointer;
			transition: 0.2s;
		}
		.btn:hover {
			background: rgba(255, 255, 255, .08);
			border-color: rgba(255, 255, 255, .2);
		}
	</style>
</head>
<body>
	<div class="result-box">
		<%
			Integer result = (Integer) request.getAttribute("insertResult");
			if (result != null && result > 0) {
		%>
			<h2>✅ 앨범이 성공적으로 등록되었습니다!</h2>
		<%
			} else {
		%>
			<h2>❌ 등록 실패! 다시 시도해주세요.</h2>
		<%
			}
		%>
		<a href="insert.jsp" class="btn">← 다시 등록하기</a>
		<a href="index.jsp" class="btn">🏠 홈으로</a>
	</div>
</body>
</html>
