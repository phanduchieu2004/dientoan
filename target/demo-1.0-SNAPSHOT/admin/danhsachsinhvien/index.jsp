<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <title>Danh sách sinh viên</title>
    <jsp:include page="/WEB-INF/views/giaodien/head.jsp" />
  </head>
  <body>
    <jsp:include page="/WEB-INF/views/giaodien/header.jsp" />
    <jsp:include page="/WEB-INF/views/sidebar/admin.jsp" />
    <main id="main" class="main">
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
      <div class="pagetitle">
        <h1>Quản lý sinh viên</h1>
        <nav>
          <ol class="breadcrumb">
            <li class="breadcrumb-item">Trang chủ</li>
            <li class="breadcrumb-item active">Danh sách sinh viên</li>
          </ol>
        </nav>
      </div>
      <a
        class="btn btn-danger btn-sm"
        href="${pageContext.request.contextPath}/admin/danhsachsinhvien/them"
        >Thêm</a
      >
<div class="d-flex justify-content-end mb-3">

  <form action="${pageContext.request.contextPath}/admin/danhsachsinhvien/index" method="get" class="d-flex align-items-center me-3">
    <select name="tenNganh" class="form-select form-select-sm me-2" style="width: 180px;">
      <option value="">-- Ngành --</option>
      <c:forEach var="nganh" items="${danhSachNganh}">
        <option value="${nganh}" <c:if test="${tenNganhDaChon == nganh}">selected</c:if>>${nganh}</option>
      </c:forEach>
    </select>

    <select name="khoaHoc" class="form-select form-select-sm me-2" style="width: 180px;">
      <option value="">-- Khóa học --</option>
      <c:forEach var="khoa" items="${danhSachKhoaHoc}">
        <option value="${khoa}" <c:if test="${khoaHocDaChon == khoa}">selected</c:if>>${khoa}</option>
      </c:forEach>
    </select>

    <button type="submit" class="btn btn-success btn-sm">Lọc</button>
  </form>

  <form action="${pageContext.request.contextPath}/admin/danhsachsinhvien/index" method="get" class="btn-group">
    <button type="submit" name="trangThai" value=""
            class="btn btn-outline-secondary btn-sm <c:if test='${empty trangThaiDaChon}'>active</c:if>">Tất cả</button>
    <button type="submit" name="trangThai" value="Đang học"
            class="btn btn-outline-primary btn-sm <c:if test='${trangThaiDaChon == "Đang học"}'>active</c:if>">Đang học</button>
    <button type="submit" name="trangThai" value="Bảo lưu"
            class="btn btn-outline-warning btn-sm <c:if test='${trangThaiDaChon == "Bảo lưu"}'>active</c:if>">Bảo lưu</button>
    <button type="submit" name="trangThai" value="Tốt nghiệp"
            class="btn btn-outline-success btn-sm <c:if test='${trangThaiDaChon == "Tốt nghiệp"}'>active</c:if>">Tốt nghiệp</button>
    <button type="submit" name="trangThai" value="Nghỉ học"
            class="btn btn-outline-danger btn-sm <c:if test='${trangThaiDaChon == "Nghỉ học"}'>active</c:if>">Nghỉ học</button>
  </form>

</div>



      <section class="section dashboard">
        <form
          action="${pageContext.request.contextPath}/admin/danhsachsinhvien/index"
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
          <div class="row">
            <div class="col-lg-12">
              <div
                class="datatable-wrapper datatable-loading no-footer sortable searchable fixed-columns"
              >
                <table class="table datatable table-bordered table-striped">
                  <thead>
                    <tr>
                      <th class="col text-center" scope="col"></th>
                      <th class="col text-center" scope="col">Mã SV</th>
                      <th class="col text-center" scope="col">Họ tên</th>
                      <th class="col text-center" scope="col">Ngày sinh</th>
                      <th class="col text-center" scope="col">Giới tính</th>
                      <th class="col text-center" scope="col">Quê quán</th>
                      <th class="col text-center" scope="col">Email</th>
                      <th class="col text-center" scope="col">Lớp</th>
                                            <th class="col text-center" scope="col">Khoá học</th>

                      <th class="col text-center" scope="col">Ngành</th>
                      <th class="col text-center" scope="col">Số điện thoại</th>
                      <th class="col text-center" scope="col">Ảnh</th>
                                            <th class="col text-center" scope="col">Trạng thái</th>

                      <th class="col text-center" scope="col">Hành động</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:forEach var="sv" items="${danhSachSinhVien}">
                      <tr>
                        <td class="col text-center" scope="row">
                          <input
                            type="checkbox"
                            name="MSSV"
                            value="${sv.MSSV}"
                          />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.MSSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.HoTenSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.NgaySinhSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.GioiTinhSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.QueQuanSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.EmailSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.TenLop}" />
                        </td>
                         <td class="col text-center" scope="row">
                          <c:out value="${sv.KhoaHoc}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.TenNganh}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <c:out value="${sv.SoDienThoaiSV}" />
                        </td>
                        <td class="col text-center" scope="row">
                          <img
                            src="${pageContext.request.contextPath}/static/uploads/${sv.AnhSV}"
                            alt="${sv.AnhSV}"
                            style="width: 60px; height: 80px; object-fit: cover"
                          />
                        </td>
                         <td class="col text-center" scope="row">
                          <c:out value="${sv.TrangThaiSV}" />
                        </td>
                        
                        <td class="col text-center" scope="row">
                          <a
                            class="btn btn-primary btn-sm"
                            href="${pageContext.request.contextPath}/admin/danhsachsinhvien/sua?MSSV=${sv.MSSV}"
                            >Sửa</a
                          >
                          <a
                            class="btn btn-danger btn-sm"
                            href="${pageContext.request.contextPath}/admin/danhsachsinhvien/xoa?MSSV=${sv.MSSV}"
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
    <jsp:include page="/WEB-INF/views/giaodien/footer.jsp" />
  </body>
</html>
