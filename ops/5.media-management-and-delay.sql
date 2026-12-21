-- DE Sparsam | Erweiterung fuer Profilarr v2 / PCD schema 1.1.0
-- Nur neue Konfigurationen. Vorhandene Profile bleiben unveraendert.
-- Dateigroessen: MB pro Minute; bevorzugte Werte, keine Zielgroessen fuer Transcoding.

-- 1. Dateinamen fuer Jellyfin, mit stabilen Metadaten-IDs
INSERT INTO radarr_naming (name, rename, movie_format, movie_folder_format, replace_illegal_characters, colon_replacement_format) VALUES ('DE - Jellyfin', 1, '{Movie CleanTitle} {(Release Year)} [tmdbid-{TmdbId}] - {{Edition Tags}} {[Quality Full]}{MediaInfo AudioLanguages}{[MediaInfo VideoCodec]}{[MediaInfo VideoDynamicRangeType]}{[MediaInfo AudioCodec}{ MediaInfo AudioChannels]}{-Release Group}', '{Movie CleanTitle} {(Release Year)} [tmdbid-{TmdbId}]', 1, 'smart');
INSERT INTO sonarr_naming (name, rename, standard_episode_format, daily_episode_format, anime_episode_format, series_folder_format, season_folder_format, replace_illegal_characters, colon_replacement_format, custom_colon_replacement_format, multi_episode_style) VALUES ('DE - Jellyfin', 1, '{Series CleanTitleWithoutYear} {(Series Year)} - S{season:00}E{episode:00} - {Episode CleanTitle:90} {[Quality Full]}{MediaInfo AudioLanguages}{[MediaInfo VideoCodec]}{[MediaInfo VideoDynamicRangeType]}{[MediaInfo AudioCodec}{ MediaInfo AudioChannels]}{-Release Group}', '{Series CleanTitleWithoutYear} {(Series Year)} - {Air-Date} - {Episode CleanTitle:90} {[Quality Full]}{MediaInfo AudioLanguages}{[MediaInfo VideoCodec]}{[MediaInfo VideoDynamicRangeType]}{[MediaInfo AudioCodec}{ MediaInfo AudioChannels]}{-Release Group}', '{Series CleanTitleWithoutYear} {(Series Year)} - S{season:00}E{episode:00} - {absolute:000} - {Episode CleanTitle:90} {[Quality Full]}{MediaInfo AudioLanguages}{[MediaInfo VideoCodec]}{[MediaInfo VideoDynamicRangeType]}{[MediaInfo AudioCodec}{ MediaInfo AudioChannels]}{-Release Group}', '{Series CleanTitleWithoutYear} {(Series Year)} [tvdbid-{TvdbId}]', 'Season {season:00}', 1, 4, NULL, 5);

-- 2. Groessenrichtwerte fuer SD, 720p, 1080p und 2160p.
-- Kleine Dateien bleiben zulaessig; Remux darf als Ausnahme groesser sein.
-- radarr
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'BR-DISK', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-1080p', 0, 150, 25);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-2160p', 0, 400, 85);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-480p', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-576p', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-720p', 0, 70, 12);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'CAM', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'DVD', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'DVD-R', 0, 120, 30);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'DVDSCR', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-1080p', 0, 150, 25);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-2160p', 0, 400, 85);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-720p', 0, 70, 12);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'REGIONAL', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Raw-HD', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Remux-1080p', 0, 400, 130);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Remux-2160p', 0, 800, 300);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'SDTV', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'TELECINE', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'TELESYNC', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Unknown', 0, 2000, 1990);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-1080p', 0, 150, 25);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-2160p', 0, 400, 85);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-480p', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-720p', 0, 70, 12);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-1080p', 0, 150, 25);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-2160p', 0, 400, 85);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-480p', 0, 40, 6);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-720p', 0, 70, 12);
INSERT INTO radarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WORKPRINT', 0, 2000, 1990);
-- sonarr
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-1080p', 0, 150, 25);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-2160p', 0, 400, 85);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-480p', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-576p', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Bluray-720p', 0, 70, 12);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'DVD', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-1080p', 0, 150, 25);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-2160p', 0, 400, 85);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'HDTV-720p', 0, 70, 12);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Raw-HD', 0, 1000, 990);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Remux-1080p', 0, 400, 130);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Remux-2160p', 0, 800, 300);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'SDTV', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'Unknown', 0, 1000, 990);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-1080p', 0, 150, 25);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-2160p', 0, 400, 85);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-480p', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBDL-720p', 0, 70, 12);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-1080p', 0, 150, 25);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-2160p', 0, 400, 85);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-480p', 0, 40, 6);
INSERT INTO sonarr_quality_definitions (name, quality_name, min_size, max_size, preferred_size) VALUES ('DE - Sparsame Groessen', 'WEBRip-720p', 0, 70, 12);

-- 3. Medieninformationen aktivieren; keine automatische Bevorzugung von Proper/Repack.
INSERT INTO radarr_media_settings (name, propers_repacks, enable_media_info) VALUES ('DE - Medienverwaltung', 'doNotPrefer', 1);
INSERT INTO sonarr_media_settings (name, propers_repacks, enable_media_info) VALUES ('DE - Medienverwaltung', 'doNotPrefer', 1);

-- 4. Standard-Delay-Profil nur Usenet. 30 Minuten RSS-Wartezeit.
INSERT INTO delay_profiles (name, preferred_protocol, usenet_delay, torrent_delay, bypass_if_highest_quality, bypass_if_above_custom_format_score, minimum_custom_format_score) VALUES ('DE - Usenet 30 min', 'only_usenet', 30, NULL, 0, 0, NULL);
