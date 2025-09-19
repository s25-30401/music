<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<style>
:root {
	--bg: #111317;
	--panel: #171a1f;
	--panel2: #14171b;
	--text: #e8e9ed;
	--muted: #9aa0a6;
	--line: rgba(255, 255, 255, .06)
}

html, body {
	margin: 0;
	padding: 0;
	height: 100%;
	overflow: hidden
}

body {
	background: var(--bg);
	color: var(--text)
}

header {
	width: 100%;
	height: 64px;
	background: linear-gradient(180deg, var(--panel), var(--panel2));
	border-bottom: 1px solid var(--line);
	display: flex;
	align-items: center;
	justify-content: center
}

.header-inner {
	width: 100%;
	max-width: 1100px;
	padding: 0 18px;
	display: grid;
	grid-template-columns: 1fr auto;
	align-items: center
}

.brand {
	display: flex;
	align-items: center;
	gap: 10px;
	text-decoration: none;
	color: inherit
}

.logo {
	width: 26px;
	height: 26px;
	border-radius: 8px;
	background: #1f2330;
	display: flex;
	align-items: center;
	justify-content: center;
	border: 1px solid var(--line)
}

.logo svg{
  width:14px;
  height:14px;
  fill:#cfd3ff;
  display:block;
  transform:translateY(4px);
}


.ttl {
	display: flex;
	align-items: center
}

.ttl .main {
	font-weight: 700;
	letter-spacing: .2px;
	font-size: 18px;
	color: #f3f4f6;
	line-height: 1
}

.meta {
	display: flex;
	align-items: center;
	gap: 10px;
	color: #9aa0a6;
	font-size: 12px;
	justify-self: end
}

.badge {
	padding: 4px 8px;
	border-radius: 999px;
	border: 1px solid rgba(124, 92, 255, .28);
	background: rgba(124, 92, 255, .12);
	color: #ded8ff
}

@media ( max-width :720px) {
	.meta {
		display: none
	}
	.ttl .main {
		font-size: 17px
	}
}
</style>
<header>
	<div class="header-inner">
		<a class="brand" href="<%=request.getContextPath()%>/">
			<div class="logo" aria-hidden="true">
				<svg viewBox="0 0 24 24">
					<path
						d="M9 5.5V16a3.5 3.5 0 1 1-2-3.146V6.6c0-.374.262-.7.63-.78l9-2a.8.8 0 0 1 .97.78V13a3.5 3.5 0 1 1-2-3.146V6.08L9 7.7V5.5z" /></svg>
			</div>
			<div class="ttl">
				<span class="main">Album Managers</span>
			</div>
		</a>
		<div class="meta">
			<span>JSP/Servlet · Oracle</span> <span class="badge">v0.1</span>
		</div>
	</div>
</header>
