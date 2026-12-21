ПМ.09 — УЧЕБНАЯ ПРАКТИКА

Студент: Огнев К.Д.
Тема: Ремонт окон и остекление балконов (Тюмень)
Компания: Эра Пласт
Сайт-образец: https://eraplast72.ru/balkony/
Дата: 19.12.2026

СОСТАВ АРХИВА

practice-pm09/
  database/
    practice_2days.sql      — SQL-дамп базы данных (4 таблицы + данные)
  site/
    index.html              — прототип посадочной страницы
    submit.php              — обработка формы заявки (PDO, защита от SQL-инъекций)
  audit/
    report.docx             — отчёт по практике (аудит, семантика, БД, прототип, Lighthouse, ab)
    lighthouse_before.png   — скриншот Lighthouse «до» (Performance 40)
    lighthouse_after.png    — скриншот Lighthouse «после» (Performance 100)
  README.txt                — этот файл

ЧТО СДЕЛАНО

1. SEO-аудит сайта eraplast72.ru/balkony/:
   - теги title, description, h1 трёх страниц;
   - проверка robots.txt и sitemap.xml;
   - 7 проблемных мест с исправлениями.

2. Семантическое ядро:
   - 18 целевых запросов с привязкой к Тюмени;
   - 4 кластера;
   - карта релевантности (кластер → страница).

3. База данных:
   - 4 связанные таблицы: users, services, requests, promotions;
   - заполнение реальными ценами «Эра Пласт»;
   - дамп: database/practice_2days.sql.

4. Прототип страницы:
   - адаптив 360 px – десктоп;
   - первый экран, услуги/цены, форма заявки, контакты;
   - исправленные мета-теги, иерархия h1–h3, alt/title;
   - форма → submit.php (PDO, prepare/execute).

5. Оптимизация:
   - Lighthouse «до»: 40;
   - Lighthouse «после»: 100;
   - WebP, удаление лишних стилей/скриптов.

6. Нагрузочный тест (ab -n 100 -c 10 http://practice/):
   - Complete requests: 100;
   - Failed requests: 0;
   - Requests per second: 4057.78;
   - Time per request (mean): 2.464 ms;
   - 95% запросов: ≤ 7 ms.

ЗАПУСК ПРОТОТИПА

1. Open Server → папка home/practice/.
2. Положить туда index.html и submit.php.
3. Открыть http://practice/.
4. Импортировать practice_2days.sql в phpMyAdmin (БД practice_db).