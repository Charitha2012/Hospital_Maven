package com.hospital.servlet;

import com.hospital.entity.*;
import com.hospital.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AppointmentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Session session = HibernateUtil.getSessionFactory().openSession();
        List<Appointment> appointments = session.createQuery("from Appointment", Appointment.class).list();
        req.setAttribute("appointments", appointments);
        session.close();
        req.getRequestDispatcher("/appointments.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String patientName = req.getParameter("patientName");
        String doctorName = req.getParameter("doctorName");
        String specialization = req.getParameter("specialization");
        String appointmentDate = req.getParameter("appointmentDate");
        String remarks = req.getParameter("remarks");

        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();

        Patient patient = (Patient) session.createQuery("from Patient where name = :name")
            .setParameter("name", patientName).uniqueResult();
        if (patient == null) {
            patient = new Patient();
            patient.setName(patientName);
            session.save(patient);
        }

        Doctor doctor = (Doctor) session.createQuery("from Doctor where name = :name")
            .setParameter("name", doctorName).uniqueResult();
        if (doctor == null) {
            doctor = new Doctor();
            doctor.setName(doctorName);
            doctor.setSpecialization(specialization);
            session.save(doctor);
        }

        Appointment appointment = new Appointment();
        appointment.setPatient(patient);
        appointment.setDoctor(doctor);
        appointment.setAppointmentDate(java.sql.Timestamp.valueOf(appointmentDate));
        appointment.setRemarks(remarks);

        session.save(appointment);
        tx.commit();
        session.close();
        resp.sendRedirect("appointments");
    }
}
