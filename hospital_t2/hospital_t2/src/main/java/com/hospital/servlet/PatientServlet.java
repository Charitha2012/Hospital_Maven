package com.hospital.servlet;

import com.hospital.entity.Patient;
import com.hospital.util.HibernateUtil;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class PatientServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Optionally, redirect to appointments page or show a message
        resp.sendRedirect("appointments");
    }
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long patientId = Long.parseLong(req.getParameter("patientId"));
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        Patient patient = session.get(Patient.class, patientId);
        if (patient != null) {
            session.delete(patient); // Cascades to appointments
        }
        tx.commit();
        session.close();
        resp.sendRedirect("appointments");
    }
}
