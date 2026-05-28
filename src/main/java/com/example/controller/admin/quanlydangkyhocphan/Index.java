package com.example.controller.admin.quanlydangkyhocphan;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.example.data.ChucNangSQL;
import com.example.model.tblGiangVien;
import com.example.model.tblLopHocPhan;
import com.example.model.tblSinhVien;
import com.example.model.tblVien;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/admin/danhsachdangkyhocphan", "/admin/danhsachdangkyhocphan/index" })
public class Index extends HttpServlet {
    ChucNangSQL sql = new ChucNangSQL();

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        List<Map<String, Object>> danhSachDangKy = sql.hienThi("tblDangKyHocPhan");
        for (Map<String, Object> map : danhSachDangKy) {
            tblSinhVien sv = new tblSinhVien();
            sv.truyVanTheoMa(map.get("MSSV").toString());
            map.put("TenSinhVien", sv.hoTenSV);
            tblLopHocPhan lhp = new tblLopHocPhan();
            lhp.truyVanTheoMa(map.get("MaLopHocPhan").toString());
            map.put("TenLopHocPhan", lhp.tenLopHocPhan);
            tblGiangVien gv = new tblGiangVien();
            gv.truyVanTheoMa(lhp.msgv);
            map.put("TenGiangVien", gv.hoTenGV);
        }
        req.setAttribute("danhSachDangKy", danhSachDangKy);

        req.getRequestDispatcher("/admin/danhsachdangkyhocphan/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {
        String[] maVien = req.getParameterValues("MaVien");
        // System.out.println("Đã vào hàm doPost xóa viện");
        // System.out.println("MaVien nhận được: " + java.util.Arrays.toString(maVien));
        if (maVien != null) {
            for (String ma : maVien) {
                tblVien vien = new tblVien();
                vien.maVien = ma;
                vien.xoa();
                System.out.println("Đã xóa viện với Mã Viện: " + ma);
            }
        }
        req.getSession().setAttribute("thongBao", "Xóa các viện đã chọn thành công");
        resp.sendRedirect(
                req.getContextPath() + "/admin/danhsachvien");
    }

}
