# Музыкальная база данных

Схема базы данных для музыкального сервиса.

## Таблицы:
- genres - музыкальные жанры
- artists - исполнители
- albums - альбомы
- tracks - треки
- compilations - сборники
- artist_genres - связь исполнители и жанры
- album_artists - связь альбомы и исполнители
- compilation_tracks - связь сборники и треки

## Связи:
- Многие-ко-многим между artists и genres
- Многие-ко-многим между artists и albums
- Один-ко-многим между albums и tracks
- Многие-ко-многим между tracks и compilations
