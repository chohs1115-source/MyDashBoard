<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="./res/css/include/nav.css" rel="stylesheet" type="text/css">
<nav>
	<div class="nav_wrap">
	
		<!-- 네비게이션 -->
	
		<a href="<%= request.getContextPath() %>/">홈</a>
		
		<c:choose>
			
			<c:when test="${empty sessionScope.signinedMemId}">
				<ul class="menu">
				
					<li>
						<a>회원가입 &nbsp;|</a> 
						<ul class="subMenu">
							<li>
								<a href="${pageContext.request.contextPath}/signup_form.mem">회원가입</a>
							</li>
						</ul>
					</li>
					
					<li>
						<a>회원가입 &nbsp;|</a> 
						<ul class="subMenu">
							<li>
							<a href="${pageContext.request.contextPath}/signin_form.mem">로그인</a>
							</li>
						</ul>	
					</li>
					
				</ul>	
				
			</c:when>
			
			<c:otherwise>
				<a href="${pageContext.request.contextPath}/signout_confirm.mem">로그아웃</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/modify.mem">회원정보 수정</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/delete.mem">회원 탈퇴</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
			</c:otherwise>
			
		</c:choose>
		
		<!-- 화면별 컨텐츠 -->
		<main>
			<jsp:include page="/view/member/${contentPage}" />
		</main>
		
		
	</div>
</nav>