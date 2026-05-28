<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %>
<!-- ======= Sidebar ======= -->
<aside id="sidebar" class="sidebar">
  <ul class="sidebar-nav" id="sidebar-nav">
    <!-- Home -->
    <li class="nav-item">
      <a
        class="nav-link collapsed"
        href="${pageContext.request.contextPath}/giangvien"
      >
        <i class="bi bi-grid"></i>
        <span>Trang chủ</span>
      </a>
    </li>
    <!-- Ho so giang vien -->
    <li class="nav-item">
      <a
        class="nav-link collapsed"
        href="${pageContext.request.contextPath}/giangvien/hoso"
      >
        <i class="bi bi-grid"></i>
        <span>Hồ sơ giảng viên</span>
      </a>
    </li>
    <!-- lop hoc phan -->
    <li class="nav-item">
      <a
        class="nav-link collapsed"
        href="${pageContext.request.contextPath}/giangvien/danhsachketqua/index"
      >
        <i class="bi bi-grid"></i>
        <span>Danh sách lớp học phần</span>
      </a>
    </li>
  

    

    <!-- het  -->
  </ul>
</aside>
<!-- End Sidebar-->
