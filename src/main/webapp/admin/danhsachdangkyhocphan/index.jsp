<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Danh sách đăng ký học phần</title>
    <jsp:include page="/WEB-INF/views/giaodien/head.jsp" />
  </head>
  <body>
    <jsp:include page="/WEB-INF/views/giaodien/header.jsp" />
    <jsp:include page="/WEB-INF/views/sidebar/admin.jsp" />
    <main id="main" class="main">
      <c:if test="${not empty thongBao}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
          <strong>Thông báo:</strong>
          <c:out value="${thongBao}" />
          <c:remove scope="session" var="thongBao" />
          <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
      </c:if>
      <div class="pagetitle">
        <h1>Quản lý đăng ký học phần</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">Trang chủ</li>
            <li class="breadcrumb-item active">Danh sách đăng ký học phần</li>
          </ol>
        </nav>
      </div>
      <a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan/them">Thêm</a>
      <br /><br />
      <section class="section dashboard">
        <form action="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan/index" method="post">
          <button class="btn btn-primary btn-sm" type="submit" style="margin-bottom: 10px" onclick="return confirm('Bạn có chắc chắn muốn xóa các mục đã chọn không?');">Xóa các mục đã chọn</button>
          <br />
          <div class="row">
            <div class="col-lg-12">
              <div class="datatable-wrapper datatable-loading no-footer sortable searchable fixed-columns">
                <table class="table datatable table-bordered table-striped">
                  <thead>
                    <tr>
                      <th class="col text-center" scope="col"></th>
                      <th class="col text-center" scope="col">Mã đăng ký</th>
                      <th class="col text-center" scope="col">Mã sinh viên</th>
                      <th class="col text-center" scope="col">Mã lớp học phần</th>
                      <th class="col text-center" scope="col">Ngày đăng ký</th>
                      <th class="col text-center" scope="col">Hành động</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:forEach var="dangKy" items="${danhSachDangKyHocPhan}">
                      <tr>
                        <td class="text-center">
                          <input type="checkbox" name="selectedIds" value="${dangKy.MaDangKy}" />
                        </td>
                        <td class="text-center">${dangKy.MaDangKy}</td>
                        <td class="text-center">${dangKy.MaSinhVien}</td>
                        <td class="text-center">${dangKy.MaLopHocPhan}</td>
                        <td class="text-center">${dangKy.NgayDangKy}</td>
                        <td class="text-center">
                          <a href="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan/sua?MaDangKy=${dangKy.MaDangKy}" class="btn btn-warning btn-sm">Sửa</a>
                          <a href="${pageContext.request.contextPath}/admin/danhsachdangkyhocphan/xoa?MaDangKy=${dangKy.MaDangKy}" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa mục này không?');">Xóa</a>
                        </td>
                      </tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </form>
      </section>
    </main>
  </body>
</html>
      <br /><br />
      <!-- Mục chính -->
      <section class="section dashboard">
        <form
          action="${pageContext.request.contextPath}/admin/danhsachvien/index"
          method="post"
        >
          <button
            class="btn btn-primary btn-sm"
            type="submit"
            style="margin-bottom: 10px"
            onclick="return confirm('Bạn có chắc chắn muốn xóa các mục đã chọn không?');"
          >
            Xóa các mục đã chọn
          </button>
          <br />
          <div class="row">
            <div class="col-lg-12">
              <div
                class="datatable-wrapper datatable-loading no-footer sortable searchable fixed-columns"
              >
                <table class="table datatable table-bordered table-striped">
                  <thead>
                    <tr>
                      <th class="col text-center" scope="col"></th>
                      <th class="col text-center" scope="col">Mã Đăng ký</th>
                      <th class="col text-center" scope="col">Tên Lớp học phần</th>
                      <th class="col text-center" scope="col">Tên giảng viên</th>
                      <th class="col text-center" scope="col">Hành động</th>
                    </tr>
                  </thead>
                  <tbody>
                    <!-- Danh sách -->
                    <c:forEach var="ds" items="${danhSachDangKy}">
                      <tr>

                        <td class="col text-center" scope="row">
                          <c:out value="${ds.MSSV}" />
                        </td>
                        
                        <td class="col text-center" scope="row">
                          <a
                            class="btn btn-primary btn-sm"
                            href="${pageContext.request.contextPath}/admin/danhsachvien/sua?MaVien=${ds.MSSV}"
                            >Sửa</a
                          >
                          <a
                            class="btn btn-danger btn-sm"
                            href="${pageContext.request.contextPath}/admin/danhsachvien/xoa?MaVien=${ds.MSSV}"
                            onclick="return confirm('Bạn có chắc chắn muốn xóa không?');"
                            >Xóa</a
                          >
                        </td>
                      </tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </form>
      </section>
    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/giaodien/footer.jsp" />
  </body>
</html>
