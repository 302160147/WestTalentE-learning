-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 30 nov 2026 om 12:37
-- Serverversie: 10.4.32-MariaDB
-- PHP-versie: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `westtalent`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `answer_option`
--

CREATE TABLE `answer_option` (
  `id` int(11) NOT NULL,
  `option_text` varchar(255) NOT NULL,
  `is_correct` int(11) DEFAULT NULL,
  `assignment_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `answer_option`
--

INSERT INTO `answer_option` (`id`, `option_text`, `is_correct`, `assignment_id`) VALUES
(1, 'b) onjuist', 1, 14),
(7, 'a) Een kwart van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.', 0, 9),
(8, 'b) De helft van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.\r\n\r\n', 1, 9),
(9, 'c) De helft van de ouders maakt zich zorgen over het internetgebruik van hun kind.', 0, 9),
(10, 'a) juist', 0, 10),
(11, 'b) onjuist', 1, 10),
(12, 'a) Opwinding\r\n', 0, 11),
(13, 'b) Remming\r\n', 1, 11),
(14, 'c) Onzichtbaarheid\r\n', 0, 11),
(15, 'd) Afstand', 0, 11),
(16, 'a) juist', 0, 12),
(17, 'b) onjuist', 1, 12),
(18, 'a) Snelheid', 0, 13),
(19, 'b) Afstand', 0, 13),
(20, 'c) Permanentie', 1, 13),
(21, 'd) Anonimiteit', 0, 13),
(22, 'a) juist', 0, 14),
(24, 'a) Altijd bereikbaar', 1, 15),
(25, 'b) Permanentie', 0, 15),
(26, 'c) Anonimiteit', 0, 15),
(27, 'd) Snelheid', 0, 15);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `assignment`
--

CREATE TABLE `assignment` (
  `id` int(11) NOT NULL,
  `question` longtext NOT NULL,
  `question_type` varchar(50) NOT NULL,
  `lesson_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `assignment`
--

INSERT INTO `assignment` (`id`, `question`, `question_type`, `lesson_id`) VALUES
(8, 'Wat doe jij? Kijk je in de telefoon van je zus, of niet? Schrijf je antwoord op een geef één reden. Na de les mag je van mening veranderen.', 'Open vraag', 3),
(9, '1. Wat bleek in 2025 uit het onderzoek van Ipsos I&O voor Fonds Slachtofferhulp?', 'Meerkeuze vraag', 4),
(10, '2. Juist of onjuist? De schrijver vindt internet vooral slecht voor jongeren.', 'Meerkeuze vraag', 5),
(11, '3. Wat betekent het woord inhibitie?', 'Meerkeuze vraag', 6),
(12, '4. Juist of onjuist? Het online disinhibitie-effect houdt in dat mensen online minder durven dan in het echt.', 'Meerkeuze vraag', 7),
(13, '5. Mila stuurt een foto via Snapchat. De foto verdwijnt na tien seconden. Welk kenmerk van internet laat zien dat dit toch riskant is?', 'Meerkeuze vraag', 8),
(14, '6. Juist of onjuist? Als je iemand al maanden kent van Discord, weet je zeker wie er achter dat account zit.', 'Meerkeuze vraag', 9),
(15, '7. Daan wordt gepest door klasgenoten. Ook \'s avonds en in het weekend krijgt hij gemene berichten. Welk kenmerk van internet past hier het best bij?', 'Meerkeuze vraag', 10);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('App\\Migrations\\Version20261102074832', '2026-11-02 10:22:23', 65),
('App\\Migrations\\Version20261102075430', '2026-11-02 10:22:23', 7),
('App\\Migrations\\Version20261102110155', '2026-11-02 11:55:19', 16),
('App\\Migrations\\Version20261102110432', '2026-11-02 11:55:19', 5),
('App\\Migrations\\Version20261109102236', '2026-11-10 09:29:18', 52),
('App\\Migrations\\Version20261110092059', '2026-11-10 09:29:18', 67),
('App\\Migrations\\Version20261110092906', '2026-11-10 11:57:26', 1),
('App\\Migrations\\Version20261110114912', '2026-11-10 11:57:26', 549),
('App\\Migrations\\Version20261110120151', '2026-11-10 12:05:02', 96),
('App\\Migrations\\Version20261116074720', '2026-11-16 10:42:33', 399),
('App\\Migrations\\Version20261116100533', '2026-11-16 11:48:32', 2),
('App\\Migrations\\Version20261116112645', '2026-11-16 11:58:13', 62),
('App\\Migrations\\Version20261120083516', '2026-11-26 07:49:21', 180),
('App\\Migrations\\Version20261125100052', '2026-11-25 10:06:16', 102);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `lesson`
--

CREATE TABLE `lesson` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `contents` longtext NOT NULL,
  `module_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `lesson`
--

INSERT INTO `lesson` (`id`, `name`, `description`, `contents`, `module_id`) VALUES
(3, 'Startvraag', 'dit is een startvraag', '', 9),
(4, 'Les 1', 'dit is les 1', '', 9),
(5, ' les 2', 'dit is les 2', '', 9),
(6, 'Les 3', 'dit is les 3', '', 9),
(7, 'Les 4', 'dit is les 4', '', 9),
(8, 'Les 5', 'dit is les 5', '', 9),
(9, 'Les 6', 'dit is les 6', '', 9),
(10, 'Les 7', 'dit is les 7', '', 9);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `module`
--

CREATE TABLE `module` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `vak_id` int(11) DEFAULT NULL,
  `niveau_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `module`
--

INSERT INTO `module` (`id`, `name`, `created_at`, `vak_id`, `niveau_id`) VALUES
(1, 'Economie dimensie module 1', '0000-00-00 00:00:00', 1, 1),
(2, 'Sociaal maatschappelijke dimensie module 2', '0000-00-00 00:00:00', 1, 1),
(3, 'Vitaal dimensie module 3', '0000-00-00 00:00:00', 1, 1),
(4, 'Politiek juridische dimensie module 4', '0000-00-00 00:00:00', 1, 1),
(5, 'Economie dimensie module 1', '0000-00-00 00:00:00', 1, 2),
(6, 'Sociaal maatschappelijke dimensie module 2', '0000-00-00 00:00:00', 1, 2),
(7, 'Vitaal dimensie module 3', '0000-00-00 00:00:00', 1, 2),
(8, 'Politiek juridische dimensie module 4', '0000-00-00 00:00:00', 1, 2),
(9, 'Economie dimensie module 1', '0000-00-00 00:00:00', 1, 3),
(10, 'Sociaal maatschappelijke dimensie module 2', '0000-00-00 00:00:00', 1, 3),
(11, 'Vitaal dimensie module 3', '0000-00-00 00:00:00', 1, 3),
(12, 'Politiek juridische dimensie module 4', '0000-00-00 00:00:00', 1, 3);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `niveau`
--

CREATE TABLE `niveau` (
  `id` int(11) NOT NULL,
  `niveau` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `niveau`
--

INSERT INTO `niveau` (`id`, `niveau`) VALUES
(1, 'Niveau 4'),
(2, 'Niveau 3'),
(3, 'Niveau 4');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `page`
--

CREATE TABLE `page` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `info` longtext DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `lesson_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `page`
--

INSERT INTO `page` (`id`, `title`, `info`, `content`, `img`, `lesson_id`) VALUES
(4, 'De telefoon van je zus', 'Thema 1: Vrijheid tegenover gelijkheid', 'Je zus Noor is 15. Ze zit de laatste tijd veel op haar telefoon. Ze heeft contact met Dani, een jongen van 19. Ze kent hem via Snapchat. Ze lacht als hij een bericht stuurt.\r\n\r\nMaar als jij vraagt wie hij is, zegt ze: \"Gaat je niks aan.\"\r\n\r\nJe ouders maken zich zorgen. Ze weten dat jij de code van Noors telefoon kent. Ze vragen: \"Wil jij even in haar chats kijken? Dan weten we of het veilig is.\"', NULL, 3),
(5, '1. Risico\'s van internet', NULL, 'Internet is voor jongeren een plek om vrienden te spreken, te gamen, informatie te zoeken en jezelf te laten zien. Dat is waardevol. Maar internet heeft ook risico\'s. In 2025 bleek uit onderzoek van Ipsos I&O voor Fonds Slachtofferhulp dat de helft van de jongeren van 12 tot 25 jaar ooit te maken krijgt met online seksueel misbruik of seksuele intimidatie. Het is dus niet vreemd dat ouders zich zorgen maken. In dit onderdeel leer je welke risico\'s er zijn, hoe ze werken en wat je kunt doen.', NULL, 4),
(6, '1.1 Waarom is online anders dan offline?', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 5),
(7, '1.1 Waarom is online anders dan offline?', '', 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 6),
(8, '1.1 Waarom is online anders dan offline?', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 7),
(9, '1.1 Waarom is online anders dan offline?', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 8),
(10, '1.1 Waarom is online anders dan offline?', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 9),
(11, '1. Risico\'s van internet', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 10);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `studentprogress`
--

CREATE TABLE `studentprogress` (
  `id` int(11) NOT NULL,
  `completed_lesson` int(11) NOT NULL,
  `total_lessons` int(11) NOT NULL,
  `status` varchar(50) NOT NULL,
  `module_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `lesson_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `studentprogress`
--

INSERT INTO `studentprogress` (`id`, `completed_lesson`, `total_lessons`, `status`, `module_id`, `user_id`, `lesson_id`) VALUES
(2, 0, 0, 'Voltooid', 1, 2, NULL),
(3, 0, 0, 'Nog niet gestart', 2, 2, NULL),
(4, 0, 0, 'Nog niet gestart', 3, 2, NULL),
(5, 0, 0, 'Nog niet gestart', 4, 2, NULL);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `submission`
--

CREATE TABLE `submission` (
  `id` int(11) NOT NULL,
  `answer_text` longtext DEFAULT NULL,
  `is_correct` int(11) DEFAULT NULL,
  `feedback` longtext DEFAULT NULL,
  `submitted_at` datetime NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `assignment_id` int(11) DEFAULT NULL,
  `lesson_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `submission_answer_option`
--

CREATE TABLE `submission_answer_option` (
  `submission_id` int(11) NOT NULL,
  `answer_option_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(180) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`roles`)),
  `password` varchar(255) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `is_verified` tinyint(4) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `niveau_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `user`
--

INSERT INTO `user` (`id`, `email`, `roles`, `password`, `first_name`, `is_verified`, `last_name`, `niveau_id`) VALUES
(2, 'Joshua@gmail.com', '[\"ROLE_ADMIN\"]', '$2y$13$7jcCVOvsLJ5SBa.XZWeDruRv31oBDuBdwDEkJPvEC2crt27OpWUcO', 'Joshua', 0, 'Soebhag', 1),
(3, 'Test@gmail.com', '[\"ROLE_ADMIN\"]', '$2y$13$mHS9OTW3uRVSaO1GEafBtOtPpVtvT5x/I6lt8xD6s8MjNEJK3LyAa', 'test', 0, 'test', NULL);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `vak`
--

CREATE TABLE `vak` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `vak`
--

INSERT INTO `vak` (`id`, `name`, `description`, `image`) VALUES
(1, 'Burgerschap', 'Burgerschap betekent dat je deel uitmaakt van een samenleving of een democratische rechtsstaat en hoe je daarin meedoet. Het gaat om de relatie tussen jou als burger en de maatschappij, waarbij je rechten hebt maar ook verantwoordelijkheden draagt.', 'Maatschappijleer.jpg');

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `answer_option`
--
ALTER TABLE `answer_option`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_A87F3A17D19302F8` (`assignment_id`);

--
-- Indexen voor tabel `assignment`
--
ALTER TABLE `assignment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_30C544BACDF80196` (`lesson_id`);

--
-- Indexen voor tabel `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indexen voor tabel `lesson`
--
ALTER TABLE `lesson`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F87474F3AFC2B591` (`module_id`);

--
-- Indexen voor tabel `module`
--
ALTER TABLE `module`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_C242628BDCC7DA2` (`vak_id`),
  ADD KEY `IDX_C242628B3E9C81` (`niveau_id`);

--
-- Indexen voor tabel `niveau`
--
ALTER TABLE `niveau`
  ADD PRIMARY KEY (`id`);

--
-- Indexen voor tabel `page`
--
ALTER TABLE `page`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_140AB620CDF80196` (`lesson_id`);

--
-- Indexen voor tabel `studentprogress`
--
ALTER TABLE `studentprogress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_BB7FA6C3AFC2B591` (`module_id`),
  ADD KEY `IDX_BB7FA6C3A76ED395` (`user_id`),
  ADD KEY `IDX_BB7FA6C3CDF80196` (`lesson_id`);

--
-- Indexen voor tabel `submission`
--
ALTER TABLE `submission`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_DB055AF3A76ED395` (`user_id`),
  ADD KEY `IDX_DB055AF3D19302F8` (`assignment_id`),
  ADD KEY `IDX_DB055AF3CDF80196` (`lesson_id`);

--
-- Indexen voor tabel `submission_answer_option`
--
ALTER TABLE `submission_answer_option`
  ADD PRIMARY KEY (`submission_id`,`answer_option_id`),
  ADD KEY `IDX_955A4AFDE1FD4933` (`submission_id`),
  ADD KEY `IDX_955A4AFD9A3BC2B9` (`answer_option_id`);

--
-- Indexen voor tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_IDENTIFIER_EMAIL` (`email`),
  ADD KEY `IDX_8D93D649B3E9C81` (`niveau_id`);

--
-- Indexen voor tabel `vak`
--
ALTER TABLE `vak`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `answer_option`
--
ALTER TABLE `answer_option`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT voor een tabel `assignment`
--
ALTER TABLE `assignment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT voor een tabel `lesson`
--
ALTER TABLE `lesson`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT voor een tabel `module`
--
ALTER TABLE `module`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT voor een tabel `niveau`
--
ALTER TABLE `niveau`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT voor een tabel `page`
--
ALTER TABLE `page`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT voor een tabel `studentprogress`
--
ALTER TABLE `studentprogress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT voor een tabel `submission`
--
ALTER TABLE `submission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT voor een tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT voor een tabel `vak`
--
ALTER TABLE `vak`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Beperkingen voor geëxporteerde tabellen
--

--
-- Beperkingen voor tabel `answer_option`
--
ALTER TABLE `answer_option`
  ADD CONSTRAINT `FK_A87F3A17D19302F8` FOREIGN KEY (`assignment_id`) REFERENCES `assignment` (`id`);

--
-- Beperkingen voor tabel `assignment`
--
ALTER TABLE `assignment`
  ADD CONSTRAINT `FK_30C544BACDF80196` FOREIGN KEY (`lesson_id`) REFERENCES `lesson` (`id`);

--
-- Beperkingen voor tabel `lesson`
--
ALTER TABLE `lesson`
  ADD CONSTRAINT `FK_F87474F3AFC2B591` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`);

--
-- Beperkingen voor tabel `module`
--
ALTER TABLE `module`
  ADD CONSTRAINT `FK_C242628B3E9C81` FOREIGN KEY (`niveau_id`) REFERENCES `niveau` (`id`),
  ADD CONSTRAINT `FK_C242628BDCC7DA2` FOREIGN KEY (`vak_id`) REFERENCES `vak` (`id`);

--
-- Beperkingen voor tabel `page`
--
ALTER TABLE `page`
  ADD CONSTRAINT `FK_140AB620CDF80196` FOREIGN KEY (`lesson_id`) REFERENCES `lesson` (`id`);

--
-- Beperkingen voor tabel `studentprogress`
--
ALTER TABLE `studentprogress`
  ADD CONSTRAINT `FK_BB7FA6C3A76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK_BB7FA6C3AFC2B591` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`),
  ADD CONSTRAINT `FK_BB7FA6C3CDF80196` FOREIGN KEY (`lesson_id`) REFERENCES `lesson` (`id`);

--
-- Beperkingen voor tabel `submission`
--
ALTER TABLE `submission`
  ADD CONSTRAINT `FK_DB055AF3A76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK_DB055AF3CDF80196` FOREIGN KEY (`lesson_id`) REFERENCES `lesson` (`id`),
  ADD CONSTRAINT `FK_DB055AF3D19302F8` FOREIGN KEY (`assignment_id`) REFERENCES `assignment` (`id`);

--
-- Beperkingen voor tabel `submission_answer_option`
--
ALTER TABLE `submission_answer_option`
  ADD CONSTRAINT `FK_955A4AFD9A3BC2B9` FOREIGN KEY (`answer_option_id`) REFERENCES `answer_option` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_955A4AFDE1FD4933` FOREIGN KEY (`submission_id`) REFERENCES `submission` (`id`) ON DELETE CASCADE;

--
-- Beperkingen voor tabel `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `FK_8D93D649B3E9C81` FOREIGN KEY (`niveau_id`) REFERENCES `niveau` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
