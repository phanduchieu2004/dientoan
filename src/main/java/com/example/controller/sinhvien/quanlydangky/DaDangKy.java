package com.example.controller.sinhvien.quanlydangky;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.example.data.ChucNangSQL;
import com.example.model.tblGiangVien;
import com.example.model.tblHocPhan;
import com.example.model.tblLopHocPhan;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/sinhvien/dangkylophocphan/dadangky" })
public class DaDangKy extends HttpServlet {
    ChucNangSQL sql = new ChucNangSQL();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Map<String, Object>> danhSachDaDangKy = sql.hienThi("tblDangKyHocPhan").stream()
                .filter(dk -> dk.get("MSSV").toString()
                        .equalsIgnoreCase(
                                (String) req.getSession().getAttribute("SS_MaNguoiDung")))
                .toList();

        for (Map<String, Object> map : danhSachDaDangKy) {
            tblLopHocPhan lhp = new tblLopHocPhan();
            lhp.truyVanTheoMa(map.get("MaLopHocPhan").toString());
            map.put("TenLopHocPhan", lhp.tenLopHocPhan);
            map.put("ThuTiet", lhp.thuTiet);

            tblGiangVien gv = new tblGiangVien();
            gv.truyVanTheoMa(lhp.msgv);
            map.put("TenGiangVien", gv.hoTenGV);

            tblHocPhan hp = new tblHocPhan();
            hp.truyVanTheoMa(lhp.maHocPhan);
            map.put("TenHocPhan", hp.tenHocPhan);

        }

        req.setAttribute("danhSachDaDangKy", danhSachDaDangKy);

        System.out.println("danhSachDaDangKy: " + danhSachDaDangKy);

        // req.getSession().setAttribute("thongBao", "eo biet ghi gi");
        req.getRequestDispatcher("/sinhvien/dangkylophocphan/dadangky.jsp").forward(req, resp);

    }

}
