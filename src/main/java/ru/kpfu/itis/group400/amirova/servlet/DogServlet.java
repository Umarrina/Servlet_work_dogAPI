package ru.kpfu.itis.group400.amirova.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

 /*
[+] Создать Servlet для получения списка всех пород собак
[+] Реализовать AJAX для загрузки случайных фотографий выбранной породы (9 штук)
Создать FreeMarker шаблон с dropdown списком пород и галереей изображений 3x3
Добавить AJAX-запрос при выборе породы из списка
[+] Настроить логирование: название породы, количество загруженных фото, timestamp
Реализовать кнопку "Показать еще" для подгрузки следующих 9 фотографий
Добавить модальное окно для просмотра фото в полном размере
[+] Создать статистику популярных пород (топ-5 просматриваемых)
[+] Добавить кнопку "Случайная порода" для сюрприза
Добавить фильтр для перенаправления на /dog
 */

public class DogServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/dog.ftl").forward(request, response);
    }
}
