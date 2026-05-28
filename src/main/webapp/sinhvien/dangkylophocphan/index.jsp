<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Trang chủ</title>
    <meta content="" name="description" />
    <meta content="" name="keywords" />

    <!-- Include CSS files -->
    <jsp:include page="/WEB-INF/views/giaodien/head.jsp" />
  </head>

  <body>
    <!-- Include header -->

    <jsp:include page="/WEB-INF/views/giaodien/header.jsp" />

    <!-- Include sidebar -->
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
        <h1>Trang chủ</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">Trang chủ</li>
          </ol>
        </nav>
      </div>
      <!-- End Page Title -->
      <!-- Mục chính -->

      <br />
      <section class="section dashboard">
        <div class="row">
          <div class="col-lg-12">
            <div
              class="datatable-wrapper datatable-loading no-footer sortable searchable fixed-columns"
            >
              <table class="table datatable table-bordered table-striped">
                <thead>
                  <tr>
                    <!-- <th class="col text-center" scope="col"></th> -->
                    <th class="col text-center" scope="col">Mã LHP</th>
                    <th class="col text-center" scope="col">Tên LHP</th>
                    <th class="col text-center" scope="col">Tên học phần</th>
                    <th class="col text-center" scope="col">Tên ngành</th>
                    <th class="col text-center" scope="col">Tên giảng viên</th>
                    <th class="col text-center" scope="col">Số buổi</th>
                    <th class="col text-center" scope="col">Số tiết</th>
                    <th class="col text-center" scope="col">Số tuần học</th>
                    <th class="col text-center" scope="col">Thứ tiết</th>
                    <th class="col text-center" scope="col">Phòng học</th>
                    <th class="col text-center" scope="col">
                      Thời gian bắt đầu
                    </th>
                    <th class="col text-center" scope="col">
                      Thời gian kết thúc
                    </th>
                    <th class="col text-center" scope="col">Thời gian học</th>
                    <th class="col text-center" scope="col">Số lượng đã ĐK</th>
                    <th class="col text-center" scope="col">Trạng thái</th>
                    <th class="col text-center" scope="col">Hành động</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="lhp" items="${danhSachLopHocPhan}">
                    <tr>
                      <!-- <td class="col text-center" scope="row">
                          <input type="checkbox" name="MaLopHocPhan" value="${lhp.MaLopHocPhan}" />
                        </td> -->
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.MaLopHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.TenLopHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.TenHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.TenNganh}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.TenGiangVien}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.SoBuoi}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.SoTiet}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.SoTuanHoc}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.ThuTiet}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.PhongHoc}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.ThoiGianBatDau}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.ThoiGianKetThuc}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.ThoiGianHoc}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out
                          value="${lhp.SoLuongDangKy}/${lhp.SoLuongToiDa}"
                        />
                      </td>
                      <td class="col text-center" scope="row">
                        <c:out value="${lhp.TrangThaiLopHocPhan}" />
                      </td>
                      <td class="col text-center" scope="row">
                        <a
                          class="btn btn-primary btn-sm"
                          href="${pageContext.request.contextPath}/sinhvien/dangkylophocphan/dangky?MaLopHocPhan=${lhp.MaLopHocPhan}"
                          onclick="return confirm('Đăng ký?');"
                          >Đăng ký</a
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

    <!-- Include footer -->
    <jsp:include page="/WEB-INF/views/giaodien/footer.jsp" />
  </body>
</html>
