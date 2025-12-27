package ru.kpfu.itis.group400.amirova.servlet;

import ru.kpfu.itis.group400.amirova.util.DogAPI;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class BreedServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String json = DogAPI.callDogAPI("https://dog.ceo/api/breeds/list/all");
        response.setContentType("application/json");
        response.getWriter().write(json);
    }
}
