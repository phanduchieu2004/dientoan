<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Danh sách đã đăng ký</title>
    <meta content="" name="description" />
    <meta content="" name="keywords" />

    <!-- CSS files -->
    <jsp:include page="/WEB-INF/views/giaodien/head.jsp" />
  </head>

  <body>
    <!-- Header -->
    <jsp:include page="/WEB-INF/views/giaodien/header.jsp" />

    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/sidebar/sinhvien.jsp" />

    <main id="main" class="main">
      <!-- Phần thông báo -->
      <c:if test="${not empty thongBao}">
        <div
          class="alert alert-success alert-dismissible fade show"
          role="alert"
        >
          <strong>Thông báo:</strong>
          <c:out value="${thongBao}" />
          <c:remove scope="session" var="thongBao" />
          <button
            type="button"
            class="btn-close"
            data-bs-dismiss="alert"
            aria-label="Close"
          ></button>
        </div>
      </c:if>

      <!-- Phần đầu trang -->
      <div class="pagetitle">
        <h1>Danh sách học phần đã đăng ký</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">Trang chủ</li>
            <li class="breadcrumb-item active">
              Danh sách học phần đã đăng ký
            </li>
          </ol>
        </nav>
      </div>

      <br />
      <!-- Mục chính -->
      <section class="section dashboard">
        <br />
        <div class="row">
          <div class="col-lg-12">
            <div
              class="datatable-wrapper datatable-loading no-footer sortable searchable fixed-columns"
            >
              <table class="table datatable table-bordered table-striped">
                <thead>
                  <tr>
                    <th class="col text-center" scope="col">IDDangKy</th>
                    <th class="col text-center" scope="col">
                      Tên lớp học phần
                    </th>
                    <th class="col text-center" scope="col">Tên học phần</th>
                    <th class="col text-center" scope="col">Tên giảng viên</th>
                    <th class="col text-center" scope="col">Thứ tiết</th>

                    <th class="col text-center" scope="col">Hành động</th>
                  </tr>
                </thead>
                <tbody>
                  <!-- Danh sách -->
                  <c:forEach var="ds" items="${danhSachDaDangKy}">
                    <tr>
                      <td class="col text-center" scope="row">
                        <c:out value="${ds.IDDangKyHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${ds.TenLopHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${ds.TenHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${ds.TenGiangVien}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${ds.ThuTiet}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <a
                          class="btn btn-danger btn-sm"
                          href="${pageContext.request.contextPath}/sinhvien/dangkylophocphan/huydangky?id=${ds.MaDangKyHocPhan}"
                          onclick="return confirm('Bạn có chắc chắn muốn hủy đăng ký lớp học phần này không?');"
                          >Hủy đăng ký</a
                        >
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </section>
    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/giaodien/footer.jsp" />
  </body>
</html>
