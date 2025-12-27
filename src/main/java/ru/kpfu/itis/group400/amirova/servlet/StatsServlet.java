package ru.kpfu.itis.group400.amirova.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class StatsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Map<String, Integer> views = PhotosServlet.getBreedViews();
        List<Map.Entry<String, Integer>> list = new ArrayList<>(views.entrySet());
        list.sort((a, b) -> b.getValue().compareTo(a.getValue()));

        StringBuilder sb = new StringBuilder();
        sb.append("[");

        int limit = Math.min(5, list.size());
        for (int i = 0; i < limit; i++) {
            Map.Entry<String, Integer> e = list.get(i);
            sb.append("{\"breed\":\"").append(e.getKey())
                    .append("\",\"views\":").append(e.getValue()).append("}");
            if (i < limit - 1) sb.append(",");
        }
        sb.append("]");

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().write(sb.toString());
    }
}
