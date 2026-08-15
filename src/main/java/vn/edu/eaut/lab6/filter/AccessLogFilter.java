package vn.edu.eaut.lab6.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebFilter("/*")
public class AccessLogFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest =
                (HttpServletRequest) request;

        // URI đang truy cập
        String uri = httpRequest.getRequestURI();

        // Method GET / POST
        String method = httpRequest.getMethod();

        // Lấy user từ session
        HttpSession session = httpRequest.getSession(false);

        String username = "Guest";

        if (session != null) {

            Object user =
                    session.getAttribute("username");

            if (user != null) {
                username = user.toString();
            }
        }

        // Thời gian truy cập
        String time = LocalDateTime.now()
                .format(
                        DateTimeFormatter.ofPattern(
                                "dd/MM/yyyy HH:mm:ss"
                        )
                );

        // Ghi log ra Console
        System.out.println(
                "[ACCESS LOG] "
                        + "Time=" + time
                        + " | Method=" + method
                        + " | URI=" + uri
                        + " | User=" + username
        );

        // Cho request tiếp tục
        chain.doFilter(request, response);
    }
}