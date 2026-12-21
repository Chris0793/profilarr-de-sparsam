-- DE Sparsam: eigene Regeln, keine Änderung an anderen Datenbanken.
INSERT INTO regular_expressions (name, pattern, description) VALUES ('DE Sparsam | DL', '(?i)(?<![A-Za-z0-9])german[ ._-]*dl(?![A-Za-z0-9])|\[de\+[a-z]{2}\]|\[[a-z]{2}\+de\]|\[ger\s*,\s*[a-z]{3}\]|\[[a-z]{3}\s*,\s*ger\]', 'Erkennung für DE-Sparsam-Profile.');
INSERT INTO regular_expressions (name, pattern, description) VALUES ('DE Sparsam | HEVC', '(?i)(?<![A-Za-z0-9])(?:[xh][ ._-]?265|hevc)(?![A-Za-z0-9])', 'Erkennung für DE-Sparsam-Profile.');
INSERT INTO regular_expressions (name, pattern, description) VALUES ('DE Sparsam | AV1', '(?i)(?<![A-Za-z0-9])av1(?![A-Za-z0-9])', 'Erkennung für DE-Sparsam-Profile.');
INSERT INTO regular_expressions (name, pattern, description) VALUES ('DE Sparsam | Remux', '(?i)(?<![A-Za-z0-9])remux(?![A-Za-z0-9])', 'Erkennung für DE-Sparsam-Profile.');
INSERT INTO regular_expressions (name, pattern, description) VALUES ('DE Sparsam | Kino', '(?i)(?<![A-Za-z0-9])(?:cam|camrip|hd[ ._-]?(?:cam|ts|tc)|telesync|telecine|workprint|dvdscr|screener)(?![A-Za-z0-9])|\b(?:720p|1080p|2160p)[ ._-]+(?:ts|tc)(?![A-Za-z0-9])', 'Erkennung für DE-Sparsam-Profile.');

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | Deutsch erkannt', 'Deutsch als Sprache erkannt; weitere Tonspuren sind zulässig.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | Deutsch erkannt', 'Deutsch enthalten', 'language', 'all', 0, 1);
INSERT INTO condition_languages (custom_format_name, condition_name, language_name, except_language) VALUES ('DE Sparsam | Deutsch erkannt', 'Deutsch enthalten', 'German', 0);

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | Deutsch DL laut Titel', 'Eindeutige deutsche DL-Kennung als Fallback, nur wenn Deutsch nicht bereits erkannt wurde.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | Deutsch DL laut Titel', 'Deutsch nicht erkannt', 'language', 'all', 1, 1);
INSERT INTO condition_languages (custom_format_name, condition_name, language_name, except_language) VALUES ('DE Sparsam | Deutsch DL laut Titel', 'Deutsch nicht erkannt', 'German', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | Deutsch DL laut Titel', 'Eindeutiges DL', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DE Sparsam | Deutsch DL laut Titel', 'Eindeutiges DL', 'DE Sparsam | DL');

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | HEVC x265 bevorzugen', 'HEVC/x265/h265 in der Release-Bezeichnung bevorzugen.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | HEVC x265 bevorzugen', 'HEVC', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DE Sparsam | HEVC x265 bevorzugen', 'HEVC', 'DE Sparsam | HEVC');

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | AV1 weniger bevorzugen', 'AV1 wegen potenzieller Wiedergabeprobleme auf Apple TV geringer bewerten.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | AV1 weniger bevorzugen', 'AV1', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DE Sparsam | AV1 weniger bevorzugen', 'AV1', 'DE Sparsam | AV1');

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | Remux weniger bevorzugen', 'Remux ist erlaubt, wird aber gegenüber komprimierten Alternativen derselben Auflösung geringer bewertet.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | Remux weniger bevorzugen', 'Remux', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DE Sparsam | Remux weniger bevorzugen', 'Remux', 'DE Sparsam | Remux');

INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('DE Sparsam | Kinoaufnahme sperren', 'Bekannte Kennzeichnungen von Kinoaufnahmen, Screeners und Workprints sperren.', 0);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('DE Sparsam | Kinoaufnahme sperren', 'Kinoaufnahme', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DE Sparsam | Kinoaufnahme sperren', 'Kinoaufnahme', 'DE Sparsam | Kino');
