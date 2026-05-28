package com.example.controller.admin.quanlytaikhoan;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.example.data.ChucNangSQL;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/admin/danhsachtaikhoan", "/admin/danhsachtaikhoan/index" })
public class Index extends HttpServlet {
    ChucNangSQL sql = new ChucNangSQL();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Map<String, Object>> danhSach = sql.hienThi("tblTaiKhoan");
        req.setAttribute("danhSachTaiKhoan", danhSach);
        req.getRequestDispatcher("/admin/danhsachtaikhoan/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] maTaiKhoan = req.getParameterValues("MaTaiKhoan");
        if (maTaiKhoan != null) {
            for (String ma : maTaiKhoan) {
                sql.xoaBanGhi("tblTaiKhoan", "MaNguoiDung = '" + ma + "'");
            }
        }
        req.getSession().setAttribute("thongBao", "Xóa các tài khoản đã chọn thành công");
        resp.sendRedirect(req.getContextPath() + "/admin/danhsachtaikhoan");
    }
}
