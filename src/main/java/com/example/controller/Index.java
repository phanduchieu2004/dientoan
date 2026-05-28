package com.example.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/index" })
public class Index extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {
        String role = (String) req.getSession().getAttribute("SS_ChucVu");
        String path = req.getServletPath();
        if (role != null) {
            if (path.startsWith("/admin") && role.equals("Admin")) {

            } else if (path.startsWith("/giangvien") && role.equals("Giảng viên")) {

            } else if (path.startsWith("/sinhvien") && role.equals("Sinh viên")) {

            } else {
                req.getSession().setAttribute("loiDangNhap",
                        "Vui lòng đăng nhập đúng tài khoản chức vụ được giao tương ứng để tiếp tục");
                resp.sendRedirect(req.getContextPath() + "/taikhoan/dangnhap");
            }

        } else {
            req.getSession().setAttribute("loiDangNhap", "Vui lòng đăng nhập để tiếp tục");
            resp.sendRedirect(req.getContextPath() + "/taikhoan/dangnhap");
        }
    }

}
