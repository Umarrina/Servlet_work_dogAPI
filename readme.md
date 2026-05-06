# Dog Gallery — веб-галерея собак

Веб-приложение на Java (Servlets, Tomcat), которое показывает случайные фотографии собак выбранной породы. Галерея 3×3, подгрузка следующих 9 фото, статистика популярных пород, случайная порода и модальное окно.

## Функциональность

- Выбор породы из выпадающего списка (список грузится из Dog API)
- Загрузка и отображение 9 фотографий выбранной породы (AJAX)
- Кнопка «Показать ещё 9 фото» — догружает следующие 9 изображений
- Кнопка «Случайная порода» — выбирает случайную породу и подгружает её фото
- Логирование запросов к `/photos` (название породы, количество фото, timestamp)
- Статистика топ-5 самых просматриваемых пород (обновляется в реальном времени)
- Модальное окно: клик по фото открывает его в полном размере
- Фильтр: редирект с `/` на `/dog`

## Технологии

- Java 8+
- Java Servlets (javax.servlet)
- Apache FreeMarker (шаблонизатор)
- HTML, CSS, JavaScript (чистый, без фреймворков)
- AJAX (XMLHttpRequest)
- Dog API: [https://dog.ceo/dog-api/](https://dog.ceo/dog-api/)
- Логирование: SLF4J + Logback (или любой другой)
- Сборка: ручная (без Maven) или с Maven по желанию

## Запуск проекта

### Требования
- JDK 8 или новее
- Apache Tomcat 9+
- Библиотеки: servlet-api, freemarker, jackson (не обязателен, используется только в `ChatBot`? В этом проекте нет Jackson, только ручной парсинг или никакого – но `DogAPI` использует просто строки. Убедись, что в classpath есть `slf4j-api`, `logback-classic` и `freemarker`).

### Шаги для запуска (IntelliJ IDEA)

1. Клонируй репозиторий:  
   `git clone https://github.com/Umarrina/твой-репозиторий.git`
2. Открой как проект в IDEA.
3. Добавь библиотеки (если используешь Maven – добавь зависимости. Если нет – положи `.jar` в `web/WEB-INF/lib`).
4. Настрой Tomcat в IDEA: Run → Edit Configurations → Tomcat Server Local → Deployment → добавить артефакт `war exploded`.
5. Запусти Tomcat, открой браузер по адресу:  
   `http://localhost:8080/название_контекста/`

### Альтернативный запуск (через Maven)

```bash
mvn clean package
cp target/*.war $TOMCAT_HOME/webapps/
```

## Структура проекта

```
src/main/java/
├── ru.kpfu.itis.group400.amirova
│   ├── filter/
│   │   ├── LoggingActionFilter.java   # логирует запрос /photos
│   │   └── RedirectToDogsFilter.java  # редирект / → /dog
│   ├── servlet/
│   │   ├── DogServlet.java            # отдаёт dog.ftl
│   │   ├── BreedServlet.java          # список пород (JSON)
│   │   ├── PhotosServlet.java         # 9 фото породы (JSON)
│   │   ├── StatsServlet.java          # топ-5 пород (JSON)
│   │   └── RandomBreedServlet.java    # случайная порода (JSON)
│   └── util/
│       └── DogAPI.java                # общий метод для HTTP-вызовов к dog.ceo
webapp/
├── WEB-INF/
│   ├── web.xml                        # описания сервлетов, фильтров, маппингов
│   └── ftl/
│       └── dog.ftl                    # шаблон FreeMarker
└── index.html (не используется, т.к. редирект)
```

## Пример работы

1. Выбираешь породу `hound` → загружаются 9 фото ходундов.
2. Нажимаешь «Показать ещё 9 фото» → появляются следующие 9.
3. Клик на любом фото → открывается модальное окно с полным размером.
4. Справа снизу обновляется топ-5 пород по количеству просмотров.
5. «Случайная порода» → выбирает любую породу из списка и подгружает её фото.

## Логирование

При запросе к `/photos?breed=labrador` в лог пишется строка:
```
Breed: labrador, photos: 9, time: 2026-05-06T12:34:56Z
```
Лог виден в консоли Tomcat и в файле (если настроен FileAppender).

## Автор

Арина Амирова – студентка КФУ ИТИС  
GitHub: [Umarrina](https://github.com/Umarrina)
