package com.example.controller.sinhvien.quanlydangky;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.example.data.ChucNangSQL;
import com.example.model.tblGiangVien;
import com.example.model.tblHocPhan;
import com.example.model.tblLopHocPhan;
import com.example.model.tblNganh;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/sinhvien/dangkylophocphan", "/sinhvien/dangkylophocphan/index" })
public class Index extends HttpServlet {
    ChucNangSQL sql = new ChucNangSQL();

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {
        List<Map<String, Object>> danhsach = sql.hienThi("tblLopHocPhan");
        System.out.println("ma nguoi dung: " + (String) req.getSession().getAttribute("SS_MaNguoiDung"));
        for (Map<String, Object> i : danhsach) {
            tblLopHocPhan lhp = new tblLopHocPhan();
            lhp.truyVanTheoMa((String) i.get("MaLopHocPhan"));
            Integer soLuongDangKy = lhp.getSoLuongDangKy();
            i.put("SoLuongDangKy", soLuongDangKy);

            tblHocPhan hp = new tblHocPhan();
            hp.truyVanTheoMa((String) i.get("MaHocPhan"));
            i.put("TenHocPhan", hp.tenHocPhan);

            tblNganh nganh = new tblNganh();
            nganh.truyVanTheoMa(hp.maNganh);
            i.put("TenNganh", nganh.tenNganh);

            tblGiangVien gv = new tblGiangVien();
            gv.truyVanTheoMa((String) i.get("MSGV"));
            i.put("TenGiangVien", gv.hoTenGV);
        }
        //// ! co the dung
        // danhsach.removeIf(
        // i -> {
        // return i.get("TenNganh").equals((String)
        //// req.getSession().getAttribute("SS_Nganh"));
        // });
        danhsach.removeIf(
                i -> {
                    return (int) i.get("SoLuongDangKy") >= (int) i.get("SoLuongToiDa");
                });

        req.setAttribute("danhSachLopHocPhan", danhsach);
        req.getRequestDispatcher("/sinhvien/dangkylophocphan/index.jsp").forward(req, resp);

    }

}
