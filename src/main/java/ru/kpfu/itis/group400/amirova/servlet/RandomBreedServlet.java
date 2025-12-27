package ru.kpfu.itis.group400.amirova.servlet;

import ru.kpfu.itis.group400.amirova.util.DogAPI;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class RandomBreedServlet extends HttpServlet {

    private final Random random = new Random();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String json = DogAPI.callDogAPI("https://dog.ceo/api/breeds/list/all");

        int msgIndex = json.indexOf("\"message\":");
        int start = json.indexOf('{', msgIndex);
        int end = json.indexOf('}', start);
        if (msgIndex < 0 || start < 0 || end < 0) {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            return;
        }

        String inner = json.substring(start + 1, end);
        String[] entries = inner.split(",");
        List<String> breeds = new ArrayList<>();
        for (String e : entries) {
            int colon = e.indexOf(':');
            if (colon > 0) {
                String key = e.substring(0, colon).trim().replace("\"", "");
                if (!key.isEmpty() && !breeds.contains(key)) {
                    breeds.add(key);
                }
            }
        }

        String breed = breeds.isEmpty()
                ? "hound"
                : breeds.get(random.nextInt(breeds.size()));

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().write("{\"breed\":\"" + breed + "\"}");
    }
}
