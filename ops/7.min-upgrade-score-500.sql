-- DE Sparsam | Weniger unnoetige Upgrades durch kleine Custom-Format-Score-Differenzen.
-- Aufloesungsgrenzen, Deutsch-Pflicht, alle CF-Scores und sonstigen Einstellungen unveraendert.
UPDATE quality_profiles
SET upgrade_score_increment = 500
WHERE name IN ('DE - 720p Sparsam', 'DE - 1080p Sparsam', 'DE - 4K Sparsam');
