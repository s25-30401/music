<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>앨범 등록 | Mini Music Chart</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<style>
	body {
		margin: 0;
		padding: 0;
		background-color: #0e0e10;
		color: #e8e8ea;
		font-family: system-ui, -apple-system, 'Segoe UI', Roboto, 'Noto Sans KR', sans-serif;
	}

	section {
		max-width: 500px;
		margin: 60px auto;
		background: rgba(255,255,255,0.03);
		border: 1px solid rgba(255,255,255,0.1);
		border-radius: 18px;
		padding: 32px;
		box-shadow: 0 6px 20px rgba(0,0,0,0.4);
	}

	h2 {
		text-align: center;
		font-size: 24px;
		margin-bottom: 20px;
	}

	form {
		display: flex;
		flex-direction: column;
		gap: 16px;
	}

	label {
		font-size: 14px;
		color: #bdbdc2;
		margin-bottom: 4px;
	}

	input {
		padding: 10px 14px;
		border: 1px solid rgba(255, 255, 255, 0.12);
		border-radius: 10px;
		background: rgba(255, 255, 255, 0.06);
		color: #fff;
		outline: none;
	}

	input:focus {
		border-color: #7c5cff;
		box-shadow: 0 0 0 2px rgba(124, 92, 255, 0.3);
	}

	button {
		margin-top: 10px;
		padding: 12px;
		border: none;
		border-radius: 12px;
		background: linear-gradient(135deg, rgba(124, 92, 255, .25), rgba(64, 179, 255, .18));
		color: #e8e8ea;
		cursor: pointer;
		font-size: 15px;
		transition: background 0.2s ease, transform 0.1s ease;
	}

	button:hover {
		background: rgba(255, 255, 255, 0.08);
		transform: translateY(-1px);
	}
</style>
</head>
<body>

	<jsp:include page="header.jsp" />
	<jsp:include page="nav.jsp" />

	<section>
		<h2>📀 앨범 등록</h2>
		<form method="post" action="albumInsert">
			<div>
				<label for="title">앨범 제목</label>
				<input type="text" name="title" id="title" required>
			</div>
			<div>
				<label for="artist">아티스트</label>
				<input type="text" name="artist" id="artist" required>
			</div>
			<div>
				<label for="releaseDate">발매일</label>
				<input type="date" name="releaseDate" id="releaseDate" required>
			</div>
			<div>
				<label for="genre">장르</label>
				<input type="text" name="genre" id="genre" required>
			</div>
			<button type="submit">등록하기</button>
		</form>
	</section>

	<jsp:include page="footer.jsp" />
</body>
</html>
