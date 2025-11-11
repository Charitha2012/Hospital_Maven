<%@ page import="java.util.*, com.hospital.entity.Appointment" %>
<html>
<head>
<title>Hospital Management - Appointments</title>
<style>

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(120deg, #e3f0ff 0%, #f8faff 100%);
    margin: 0;
    padding: 0;
}
.container {
    max-width: 950px;
    margin: 40px auto;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 4px 24px rgba(33, 150, 243, 0.10);
    padding: 36px 48px 48px 48px;
}
h2 {
    color: #1976d2;
    margin-bottom: 28px;
    text-align: center;
    font-size: 2.1rem;
    letter-spacing: 1px;
}
form.add-form {
    display: flex;
    flex-wrap: wrap;
    gap: 18px;
    margin-bottom: 36px;
    justify-content: center;
}
form.add-form label {
    flex: 1 1 200px;
    display: flex;
    flex-direction: column;
    font-size: 16px;
    color: #1976d2;
    font-weight: 500;
}
form.add-form input {
    padding: 8px 12px;
    border: 1px solid #90caf9;
    border-radius: 6px;
    margin-top: 5px;
    font-size: 16px;
    background: #f4faff;
    transition: border 0.2s;
}
form.add-form input:focus {
    border-color: #1976d2;
    outline: none;
}
form.add-form button {
    background: linear-gradient(90deg, #1976d2 60%, #64b5f6 100%);
    color: #fff;
    border: none;
    border-radius: 6px;
    padding: 12px 28px;
    font-size: 17px;
    cursor: pointer;
    margin-top: 26px;
    font-weight: 600;
    box-shadow: 0 2px 8px rgba(33, 150, 243, 0.08);
    transition: background 0.2s;
}
form.add-form button:hover {
    background: linear-gradient(90deg, #1565c0 60%, #1976d2 100%);
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 12px;
    background: #f4faff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(33, 150, 243, 0.06);
}
th, td {
    padding: 14px 12px;
    text-align: left;
    font-size: 15px;
}
th {
    background: linear-gradient(90deg, #1976d2 80%, #64b5f6 100%);
    color: #fff;
    font-weight: 600;
    border-bottom: 2px solid #1565c0;
    letter-spacing: 0.5px;
}
tr {
    border-bottom: 1px solid #e3eafc;
    transition: background 0.2s;
}
tr:hover {
    background: #e3f2fd;
}
tr:last-child {
    border-bottom: none;
}
td form {
    display: inline;
}
input[type="text"] {
    width: 130px;
    background: #e3f0ff;
    border: 1px solid #90caf9;
    border-radius: 5px;
    padding: 7px 10px;
    font-size: 15px;
}
button {
    background: linear-gradient(90deg, #1976d2 60%, #64b5f6 100%);
    color: #fff;
    border: none;
    border-radius: 5px;
    padding: 7px 16px;
    font-size: 15px;
    cursor: pointer;
    font-weight: 500;
    box-shadow: 0 1px 4px rgba(33, 150, 243, 0.07);
    transition: background 0.2s;
}
button:hover {
    background: linear-gradient(90deg, #1565c0 60%, #1976d2 100%);
}
</style>
</style>
</head>
<body>
<div class="container">
<h2>Hospital Management System</h2>
<!-- Add Appointment Form -->
<form class="add-form" action="appointments" method="post">
  <label>Patient Name<input type="text" name="patientName" required></label>
  <label>Doctor Name<input type="text" name="doctorName" required></label>
  <label>Specialization<input type="text" name="specialization" required></label>
  <label>Date (yyyy-mm-dd hh:mm:ss)<input type="text" name="appointmentDate" required></label>
  <label>Remarks<input type="text" name="remarks"></label>
  <button type="submit">Add Appointment</button>
</form>
<table>
<tr>
  <th>ID</th><th>Patient</th><th>Doctor</th><th>Date</th><th>Remarks</th><th>Update</th><th>Delete Patient</th>
</tr>
<%
List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
if (appointments != null) {
    for (Appointment a : appointments) {
%>
<tr>
  <td><%= a.getId() %></td>
  <td><%= a.getPatient().getName() %></td>
  <td><%= a.getDoctor().getName() %></td>
  <td><%= a.getAppointmentDate() %></td>
  <td><%= a.getRemarks() %></td>
  <!-- Update Remarks Form -->
  <td>
    <form action="updateAppointment" method="post" style="display:inline;">
      <input type="hidden" name="appointmentId" value="<%= a.getId() %>">
      <input type="text" name="remarks" value="<%= a.getRemarks() %>">
      <button type="submit">Update</button>
    </form>
  </td>
  <!-- Delete Patient Button -->
  <td>
    <form action="patients" method="post" style="display:inline;">
      <input type="hidden" name="patientId" value="<%= a.getPatient().getId() %>">
      <button type="submit" onclick="return confirm('Delete patient and all their appointments?');">Delete</button>
    </form>
  </td>
</tr>
<%
    }
}
%>
</table>
</div>
</body>
</html>