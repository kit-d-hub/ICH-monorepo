/*
Категория поездки
Бизнес-контекст: Компания хочет разделить поездки по длине маршрута для анализа спроса и планирования тарифов.

SQL-задача: Создать функцию trip_category(dist), определяющую категорию поездки:

менее 5 км - short;

от 5 до 15 км - medium;

более 15 км - long.

Показать: 

id поездки

категорию поездки (category)

Схема: Uber

Таблица: trips
*/
-- SELECT * FROM trips;
-- DROP FUNCTION IF EXISTS trip_category;


-- Задача 1 ----------------------------------------------------

USE 040926_ptm_kit;


CREATE FUNCTION trip_category(dist DECIMAL(10, 2))
RETURNS VARCHAR(10)
DETERMINISTIC
RETURN CASE
    WHEN dist < 5 THEN 'short'
    WHEN dist BETWEEN 5 AND 15 THEN 'medium'
    ELSE 'long'
END;


SELECT
    trip_id,
    trip_category(distance_km) AS category
FROM
    uber.trips;


/*
Хорошие водители

Бизнес-контекст: Компания хочет определить количество качественных водителей для программ лояльности.

SQL-задача: Создать функцию is_good_driver(active, rating), которая определяет хорошего водителя:

активен;

рейтинг не ниже 4.

Подсчитать количество таких водителей.

Показать количество хороших водителей (good_drivers).

Схема: Uber

Таблица: drivers
*/

-- SELECT * FROM uber.trips;
-- SELECT * FROM uber.drivers;

-- Задача 2 ----------------------------------------------------

USE 040926_ptm_kit;

DELIMITER $$

CREATE FUNCTION is_good_driver(activ INT, ranked DECIMAL(10,2))
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN  IF(activ = 1 AND ranked >= 4, 1, 0);
END $$

DELIMITER ;

SELECT
    SUM(040926_ptm_kit.is_good_driver(is_active, rating)) AS good_drivers
FROM
    uber.drivers;