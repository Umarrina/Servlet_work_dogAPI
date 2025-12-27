<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Галерея собак</title>
    <style>
        body {
            margin: 0;
            font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            background: #f3f4f6;
        }
        .page {
            max-width: 1100px;
            margin: 20px auto;
            padding: 16px 20px 24px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.08);
        }
        h1 {
            margin: 0 0 16px;
            font-size: 26px;
        }
        .controls {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
            margin-bottom: 12px;
        }
        select {
            padding: 6px 10px;
            border-radius: 4px;
            border: 1px solid #d1d5db;
            font-size: 14px;
        }
        button {
            padding: 6px 12px;
            border-radius: 4px;
            border: 1px solid #2563eb;
            background: #2563eb;
            color: #ffffff;
            font-size: 14px;
            cursor: pointer;
        }
        button:disabled {
            border-color: #9ca3af;
            background: #9ca3af;
            cursor: default;
        }
        #gallery {
            margin-top: 12px;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 8px;
            min-height: 160px;
        }

        #gallery img {
            width: 100%;
            max-height: 320px;
            object-fit: contain;
            background: #f9fafb;
            border-radius: 4px;
        }

        #stats {
            margin-top: 18px;
            padding-top: 10px;
            border-top: 1px solid #e5e7eb;
        }
        #stats h3 {
            margin: 0 0 6px;
            font-size: 16px;
        }
        #statsList {
            margin: 0;
            padding-left: 18px;
            font-size: 14px;
        }
        #modal {
            display:none;
            position:fixed;
            inset:0;
            background:rgba(0,0,0,0.8);
        }
        #modal-content {
            position:absolute;
            left:50%;
            top:50%;
            transform:translate(-50%,-50%);
        }
        #modal-img {
            max-width:90vw;
            max-height:90vh;
        }
        #modal-close {
            position:absolute;
            top:-28px;
            right:0;
            color:#ffffff;
            font-size:22px;
            cursor:pointer;
        }
    </style>
</head>
<body>
<div class="page">
    <h1>Галерея собак</h1>

    <div class="controls">
        <label for="breedSelect">Порода:</label>
        <select id="breedSelect">
            <option value="">Загрузка пород</option>
        </select>
        <button id="randomBreedBtn">Случайная порода</button>
        <button id="loadMoreBtn" disabled>Показать ещё 9 фото</button>
    </div>

    <div id="gallery">Выберите породу</div>

    <div id="stats">
        <h3>Популярные породы (топ-5)</h3>
        <ul id="statsList"></ul>
    </div>
</div>

<div id="modal">
    <div id="modal-content">
        <span id="modal-close">X</span>
        <img id="modal-img" src="" alt="">
    </div>
</div>

<script>
    var currentBreed = null;
    var currentPage = 0;

    function ajaxGet(url, onSuccess) {
        var xhr = new XMLHttpRequest();
        xhr.open('GET', url, true);
        xhr.onreadystatechange = function () {
            if (xhr.readyState === 4 && xhr.status === 200) {
                onSuccess(JSON.parse(xhr.responseText));
            }
        };
        xhr.send();
    }

    function loadBreeds() {
        ajaxGet('/breed', function (data) {
            var msg = data.message;
            var select = document.getElementById('breedSelect');
            select.innerHTML = '<option value="">-- выберите породу --</option>';
            for (var b in msg) {
                if (!msg.hasOwnProperty(b)) continue;
                var opt = document.createElement('option');
                opt.value = b;
                opt.textContent = b;
                select.appendChild(opt);
            }
        });
    }

    function loadPhotos(reset) {
        if (!currentBreed) return;
        var gallery = document.getElementById('gallery');
        if (reset) {
            currentPage = 0;
            gallery.innerHTML = '';
        }
        ajaxGet('/photos?breed=' + encodeURIComponent(currentBreed) +
            '&page=' + currentPage, function (data) {
            var images = data.message;
            images.forEach(function (url) {
                var img = document.createElement('img');
                img.src = url;
                img.onclick = function () { openModal(url); };
                gallery.appendChild(img);
            });
            document.getElementById('loadMoreBtn').disabled = false;
            currentPage++;
            loadStats();
        });
    }

    function loadStats() {
        ajaxGet('/stats', function (data) {
            var ul = document.getElementById('statsList');
            ul.innerHTML = '';
            if (data.length === 0) {
                ul.innerHTML = '<li>Пока нет данных</li>';
                return;
            }
            data.forEach(function (item) {
                var li = document.createElement('li');
                li.textContent = item.breed + ' - ' + item.views;
                ul.appendChild(li);
            });
        });
    }

    function loadRandomBreed() {
        ajaxGet('/randomBreed', function (data) {
            currentBreed = data.breed;
            var select = document.getElementById('breedSelect');
            select.value = currentBreed;
            loadPhotos(true);
        });
    }

    function openModal(url) {
        var modal = document.getElementById('modal');
        var img = document.getElementById('modal-img');
        img.src = url;
        modal.style.display = 'block';
    }

    window.onload = function () {
        var select = document.getElementById('breedSelect');
        var loadMoreBtn = document.getElementById('loadMoreBtn');
        var randomBtn = document.getElementById('randomBreedBtn');
        var modal = document.getElementById('modal');
        var modalClose = document.getElementById('modal-close');

        loadBreeds();
        loadStats();

        select.onchange = function () {
            currentBreed = select.value;
            if (currentBreed) {
                loadPhotos(true);
            } else {
                document.getElementById('gallery').innerHTML = 'Выберите породу';
                loadMoreBtn.disabled = true;
            }
        };

        loadMoreBtn.onclick = function () {
            loadPhotos(false);
        };

        randomBtn.onclick = function () {
            loadRandomBreed();
        };

        modalClose.onclick = function () {
            modal.style.display = 'none';
        };
        modal.onclick = function (e) {
            if (e.target === modal) {
                modal.style.display = 'none';
            }
        };
    };
</script>

</body>
</html>
