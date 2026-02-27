package com.example.demo178;
import java.io.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Форма деректерін алу
        String movie = req.getParameter("movies");
        String cinema = req.getParameter("cinemas");
        String[] seats = req.getParameterValues("seat");

        // Тексеру
        if (movie == null || movie.isEmpty()) {
            resp.sendRedirect("index.jsp?error=movie");
            return;
        }

        if (cinema == null || cinema.isEmpty()) {
            resp.sendRedirect("index.jsp?error=cinema");
            return;
        }

        if (seats == null || seats.length == 0) {
            resp.sendRedirect("index.jsp?error=seats");
            return;
        }

        // Booking ID генерациялау
        String bookingId = "BK" + System.currentTimeMillis() % 100000;

        // Күн мен уақыт
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd.MM.yyyy HH:mm");
        String bookingDate = now.format(formatter);

        // Session-ға сақтау
        HttpSession session = req.getSession();
        session.setAttribute("movie", movie);
        session.setAttribute("cinema", cinema);
        session.setAttribute("seats", seats);
        session.setAttribute("bookingId", bookingId);
        session.setAttribute("bookingDate", bookingDate);

        // Билет бетіне өту
        resp.sendRedirect("ticket.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // GET сұранысын POST-қа redirect
        resp.sendRedirect("index.jsp");
    }
}