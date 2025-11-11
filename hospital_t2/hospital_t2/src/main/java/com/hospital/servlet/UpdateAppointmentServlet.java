package com.hospital.servlet;

import com.hospital.entity.Appointment;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class UpdateAppointmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long appointmentId = Long.parseLong(req.getParameter("appointmentId"));
        String remarks = req.getParameter("remarks");

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        Appointment appointment = session.get(Appointment.class, appointmentId);
        if (appointment != null) {
            appointment.setRemarks(remarks); // Dirty checking auto-updates
        }
        tx.commit();
        session.close();
        resp.sendRedirect("appointments");
    }
}
