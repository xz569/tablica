-- Таблица «Пути»
CREATE TABLE IF NOT EXISTS puti(
    depo_number        INT          NOT NULL,              -- номер депо
    track_number       INT          NOT NULL,              -- номер пути
    purpose            VARCHAR(100) NOT NULL,              -- назначение
    track_length       NUMERIC(8,2) NOT NULL CHECK (track_length > 0), -- длина пути, м
    is_free            BOOLEAN      NOT NULL DEFAULT TRUE, -- путь свободен
    is_electrified     BOOLEAN      NOT NULL DEFAULT TRUE, -- путь электрифицирован
    PRIMARY KEY (depo_number, track_number)                -- составной ключ: путь уникален в рамках депо
);

-- Таблица «Занятость путей»
CREATE TABLE zanyatost_putey (
    id                 BIGSERIAL    PRIMARY KEY,           -- суррогатный ключ записи
    depo_number        INT          NOT NULL,              -- номер депо
    track_number       INT          NOT NULL,              -- номер пути
    arrival_datetime   TIMESTAMP    NOT NULL,              -- дата и время заезда трамвая
    departure_datetime TIMESTAMP,                          -- дата и время выезда (NULL, пока трамвай стоит)
    tram_number        VARCHAR(20)  NOT NULL,              -- номер трамвая
    extra_info         TEXT,                               -- дополнительная информация
    -- ссылка на путь из таблицы «Пути»
    FOREIGN KEY (depo_number, track_number)
        REFERENCES puti (depo_number, track_number)
        ON DELETE CASCADE ON UPDATE CASCADE,
    -- выезд не может быть раньше заезда
    CONSTRAINT check_times CHECK (
        departure_datetime IS NULL OR departure_datetime > arrival_datetime
    )
);
