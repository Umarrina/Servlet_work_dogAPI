package ru.kpfu.itis.group400.amirova.servlet;

import ru.kpfu.itis.group400.amirova.util.DogAPI;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class PhotosServlet extends HttpServlet {

    private static final Map<String, Integer> COUNT_VIEWS = new ConcurrentHashMap<>();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String breed = req.getParameter("breed");
        if (breed == null || breed.isBlank()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Parameter 'breed' is required");
            return;
        }

        String apiUrl = "https://dog.ceo/api/breed/"
                + URLEncoder.encode(breed, StandardCharsets.UTF_8)
                + "/images/random/9";

        String json = DogAPI.callDogAPI(apiUrl);

        COUNT_VIEWS.merge(breed, 1, Integer::sum);

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().write(json);
    }

    public static Map<String, Integer> getBreedViews() {
        return COUNT_VIEWS;
    }
}
