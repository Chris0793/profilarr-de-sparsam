-- DE Sparsam | automatische Upgrades bis zur jeweiligen maximalen Aufloesung.
-- Bestehende Profile, Custom Formats, Qualitaetsreihenfolge und Media Settings bleiben erhalten.

UPDATE quality_profiles
SET upgrades_allowed = 1, upgrade_until_score = 10250, description = 'Maximal 720p; Deutsch Pflicht, German DL erlaubt. HEVC bevorzugt, keine Kinoaufnahmen. Upgrades bis 720p und Zielscore 10250.'
WHERE name = 'DE - 720p Sparsam';

UPDATE quality_profiles
SET upgrades_allowed = 1, upgrade_until_score = 10250, description = 'Maximal 1080p; Deutsch Pflicht, German DL erlaubt. HEVC bevorzugt, keine Kinoaufnahmen. Upgrades bis 1080p und Zielscore 10250.'
WHERE name = 'DE - 1080p Sparsam';

UPDATE quality_profiles
SET upgrades_allowed = 1, upgrade_until_score = 10250, description = 'Maximal 2160p; Deutsch Pflicht, German DL erlaubt. HEVC bevorzugt, keine Kinoaufnahmen. Upgrades bis 2160p und Zielscore 10250.'
WHERE name = 'DE - 4K Sparsam';
