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
      <jsp:include page="/WEB-INF/views/sidebar/admin.jsp" />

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
        

      </main>

      <!-- Include footer -->
      <jsp:include page="/WEB-INF/views/giaodien/footer.jsp" />
    </body>
  </html>
