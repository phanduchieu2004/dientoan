<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Thêm đăng ký học phần</title>
    <jsp:include page="/WEB-INF/views/giaodien/head.jsp" />
  </head>
  <body>
    <jsp:include page="/WEB-INF/views/giaodien/header.jsp" />
    <jsp:include page="/WEB-INF/views/sidebar/admin.jsp" />
    <main id="main" class="main">
      <div class="pagetitle">
        <h1>Quản lý đăng ký học phần</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">Trang chủ</li>
            <li class="breadcrumb-item active">Thêm đăng ký học phần</li>
          </ol>
        </nav>
      </div>
      <div class="container shadow p-4">
        <form action="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan/them" method="post">
          <div class="row">
            
            <div class="form-group col-md-6 mb-3">
              <label>Mã sinh viên</label>
              <input type="text" class="form-control" name="MaSinhVien" value="${not empty MaSinhVien ? MaSinhVien : ''}" />
              <c:if test="${not empty loiMaSinhVien}"><small class="text-danger">${loiMaSinhVien}</small></c:if>
            </div>
            <div class="form-group col-md-6 mb-3">
              <label>Mã lớp học phần</label>
              <input type="text" class="form-control" name="MaLopHocPhan" value="${not empty MaLopHocPhan ? MaLopHocPhan : ''}" />
              <c:if test="${not empty loiMaLopHocPhan}"><small class="text-danger">${loiMaLopHocPhan}</small></c:if>
            </div>
            <div class="form-group col-md-6 mb-3">
              <label>Ngày đăng ký</label>
              <input type="date" class="form-control" name="NgayDangKy" value="${not empty NgayDangKy ? NgayDangKy : ''}" />
              <c:if test="${not empty loiNgayDangKy}"><small class="text-danger">${loiNgayDangKy}</small></c:if>
            </div>
          </div>
          <button type="submit" class="btn btn-primary">Thêm</button>
          <a href="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan" class="btn btn-secondary">Quay lại</a>
        </form>
      </div>
    </main>
  </body>
</html>
