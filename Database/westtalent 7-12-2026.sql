-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 07 dec 2026 om 14:21
-- Serverversie: 10.11.16-MariaDB
-- PHP-versie: 8.5.12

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
  `is_correct` varchar(255) DEFAULT NULL,
  `assignment_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `answer_option`
--

INSERT INTO `answer_option` (`id`, `option_text`, `is_correct`, `assignment_id`) VALUES
(1, 'b) onjuist', '1', 14),
(7, 'a) Een kwart van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.', '0', 9),
(8, 'b) De helft van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.\r\n\r\n', '1', 9),
(9, 'c) De helft van de ouders maakt zich zorgen over het internetgebruik van hun kind.', '0', 9),
(10, 'a) juist', '0', 10),
(11, 'b) onjuist', '1', 10),
(12, 'a) Opwinding\r\n', '0', 11),
(13, 'b) Remming', '1', 11),
(14, 'c) Onzichtbaarheid\r\n', '0', 11),
(15, 'd) Afstand', '0', 11),
(16, 'a) juist', '0', 12),
(17, 'b) onjuist', '1', 12),
(18, 'a) Snelheid', '0', 13),
(19, 'b) Afstand', '0', 13),
(20, 'c) Permanentie', '1', 13),
(21, 'd) Anonimiteit', '0', 13),
(22, 'a) juist', '0', 14),
(24, 'a) Altijd bereikbaar', '1', 15),
(25, 'b) Permanentie', '0', 15),
(26, 'c) Anonimiteit', '0', 15),
(27, 'd) Snelheid', '0', 15),
(28, 'Juist', NULL, 14),
(29, 'Onjuist', NULL, 14),
(32, 'A) Een kwart van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.', '0', 17),
(33, 'B) De helft van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.', '1', 17),
(34, 'C) De helft van de ouders maakt zich zorgen over het internetgebruik van hun kind.', '0', 17),
(35, 'D) De meeste jongeren gebruiken internet vooral om te gamen.', '0', 17),
(36, 'A) Juist', '0', 19),
(37, 'B) Onjuist', '1', 19),
(38, 'A) Opwinding', '0', 20),
(39, 'B) Remming', '1', 20),
(40, 'C) Onzichtbaarheid', '0', 20),
(41, 'D) Afstand', '0', 20),
(42, 'A) Juist', '0', 21),
(43, 'B) Onjuist', '1', 21),
(44, 'A) Snelheid', '0', 22),
(45, 'B) Afstand', '0', 22),
(46, 'C) Permanentie', '1', 22),
(47, 'D) Anonimiteit', '0', 22),
(48, 'A) Juist', '0', 23),
(49, 'B) Onjuist', '1', 23),
(50, 'A) Altijd bereikbaar', '1', 24),
(51, 'B) Permanentie', '0', 24),
(52, 'C) Anonimiteit', '0', 24),
(53, 'D) Snelheid', '0', 24),
(54, 'A) Afstand', '0', 25),
(55, 'B) Snelheid', '1', 25),
(56, 'C) Altijd bereikbaar', '0', 25),
(57, 'D) Anonimiteit', '0', 25),
(58, 'A) Juist', '0', 26),
(59, 'B) Onjuist', '1', 26),
(60, 'A) Juist', '1', 27),
(61, 'B) Onjuist', '0', 27),
(62, 'A) Juist', '1', 28),
(63, 'B) Onjuist', '0', 28),
(64, 'A) Juist', '0', 29),
(65, 'B) Onjuist', '1', 29),
(66, 'A) Juist', '1', 30),
(67, 'B) Onjuist', '0', 30),
(68, 'A) Juist', '0', 31),
(69, 'B) Onjuist', '1', 31),
(70, 'A) Juist', '1', 32),
(71, 'B) Onjuist', '0', 32),
(72, 'A) Juist', '0', 33),
(73, 'B) Onjuist', '1', 33),
(74, 'A) Juist', '0', 34),
(75, 'B) Onjuist', '1', 34),
(76, 'A) Juist', '1', 35),
(77, 'B) Onjuist', '0', 35),
(78, 'A) Juist', '0', 36),
(79, 'B) Onjuist', '1', 36),
(80, 'A) Juist', '1', 37),
(81, 'B) Onjuist', '0', 37),
(82, 'A) Juist', '0', 38),
(83, 'B) Onjuist', '1', 38),
(84, 'A) Juist', '1', 39),
(85, 'B) Onjuist', '0', 39),
(86, 'A) Juist', '0', 40),
(87, 'B) Onjuist', '1', 40),
(88, 'A) Een seksueel getinte foto sturen', '1', 41),
(89, 'B) Een seksueel getint berichtje sturen', '1', 41),
(90, 'C) Een seksueel getinte video sturen', '1', 41),
(91, 'D) Een vakantiefoto in je Instagram-story zetten', '0', 41),
(92, 'E) Een verliefd berichtje sturen zonder seksuele inhoud', '0', 41),
(93, 'F) Een grappige meme doorsturen in de klassenapp', '0', 41),
(94, 'A) Als de persoon op het beeld geen toestemming heeft gegeven', '1', 42),
(95, 'B) Alleen als degene die het doorstuurt ouder is dan 18', '0', 42),
(96, 'C) Als de persoon op het beeld jonger is dan 18', '1', 42),
(97, 'D) Alleen als je het beeld naar meer dan tien mensen stuurt', '0', 42),
(98, 'E) Nooit, als je het alleen naar je beste vriend stuurt', '0', 42),
(99, 'F) Alleen als je er geld voor vraagt', '0', 42),
(100, 'A) Afpersing met naaktbeelden', '1', 43),
(101, 'B) Twee mensen die allebei vrijwillig sexten', '0', 43),
(102, 'C) Dreigen beelden te verspreiden als iemand niet doet wat jij wilt', '1', 43),
(103, 'D) Een website waar je hulp kunt krijgen', '0', 43),
(104, 'E) Per ongeluk een foto naar de verkeerde persoon sturen', '0', 43),
(105, 'F) Iemand blokkeren nadat hij een ongewenst beeld heeft gestuurd', '0', 43),
(106, 'A) Helpwanted is een website en chat voor informatie en hulp bij online seksueel misbruik.', '1', 44),
(107, 'B) Sextortion is de meest voorkomende reden waarom mensen bij Helpwanted om hulp vragen.', '1', 44),
(108, 'C) In 2024 ging 38 procent van de hulpvragen over sextortion.', '1', 44),
(109, 'D) Je kunt bij Helpwanted alleen terecht als je ouder bent dan 18.', '0', 44),
(110, 'E) In 2024 ging 83 procent van de hulpvragen over sextortion.', '0', 44),
(111, 'F) Helpwanted is een app om veilig foto\'s te versturen.', '0', 44),
(112, 'A) Betalen, dan houdt het op', '0', 47),
(113, 'B) Het contact stoppen en de afperser blokkeren', '1', 47),
(114, 'C) Screenshots maken van het gesprek en het profiel', '1', 47),
(115, 'D) Het gesprek meteen helemaal wissen', '0', 47),
(116, 'E) Met iemand praten die je vertrouwt', '1', 47),
(117, 'F) Het geheimhouden en hopen dat het overgaat', '0', 47),
(118, 'A) Omdat betalen strafbaar is', '0', 48),
(119, 'B) Omdat de afperser na één keer betalen vaak een nieuwe eis stelt', '1', 48),
(120, 'C) Omdat je dan geen aangifte meer mag doen', '0', 48),
(121, 'D) Omdat Helpwanted je dan niet meer helpt', '0', 48),
(122, 'A) Juist', '1', 49),
(123, 'B) Onjuist', '0', 49),
(124, 'A) Je mag nepnaaktbeelden van iemand maken, zolang je ze niet verspreidt.', '0', 50),
(125, 'B) Als een app makkelijk te vinden is, mag je hem ook gebruiken.', '0', 50),
(126, 'C) Een nepnaaktbeeld van iemand onder de 18 kan als kinderporno gelden, ook als het met AI is gemaakt.', '1', 50),
(127, 'D) Beelden die met AI zijn gemaakt, vallen niet onder de wet, omdat ze niet echt zijn.', '0', 50),
(128, 'A) De politie', '0', 51),
(129, 'B) Het Openbaar Ministerie', '0', 51),
(130, 'C) De Autoriteit Persoonsgegevens', '1', 51),
(131, 'D) De Europese Unie', '0', 51),
(132, 'A) Juist', '1', 53),
(133, 'B) Onjuist', '0', 53),
(134, 'A) Juist', '0', 54),
(135, 'B) Onjuist', '1', 54),
(136, 'A) Juist', '1', 55),
(137, 'B) Onjuist', '0', 55),
(138, 'A) Juist', '0', 56),
(139, 'B) Onjuist', '1', 56),
(140, 'A) Juist', '1', 57),
(141, 'B) Onjuist', '0', 57),
(142, 'A) Juist', '0', 58),
(143, 'B) Onjuist', '1', 58),
(144, 'A) Juist', '1', 59),
(145, 'B) Onjuist', '0', 59),
(146, 'A) Juist', '0', 60),
(147, 'B) Onjuist', '1', 60),
(148, 'A) Juist', '1', 61),
(149, 'B) Onjuist', '0', 61),
(150, 'A) Juist', '0', 62),
(151, 'B) Onjuist', '1', 62),
(152, 'A) Een vaste baan met een goed salaris', '0', 63),
(153, 'B) Snel en makkelijk geld', '1', 63),
(154, 'C) Een gratis opleiding', '0', 63),
(155, 'D) Bescherming tegen de politie', '0', 63),
(156, 'A) Je verkoopt drugs op straat.', '0', 64),
(157, 'A) Je verkoopt drugs op straat.', '0', 64),
(158, 'C) Je leent je bankrekening of bankpas uit aan criminelen.', '1', 64),
(159, 'D) Je bedreigt iemand in opdracht van een ander.', '0', 64),
(160, 'A) Hij heeft een contract getekend.', '0', 65),
(161, 'B) Hij is strafbaar geworden of wordt bedreigd.', '1', 65),
(162, 'C) Hij moet eerst geld terugbetalen aan de bank.', '0', 65),
(163, 'D) Zijn vrienden doen ook mee.', '0', 65),
(164, 'A) In beide gevallen benadert de dader de jongere via school.', '0', 66),
(165, 'B) In beide gevallen krijgt de jongere meteen een straf.', '0', 66),
(166, 'C) In beide gevallen komt er eerst vertrouwen en beloning, en daarna controle en druk.', '1', 66),
(167, 'D) In beide gevallen kent de jongere de dader al lang.', '0', 66),
(168, 'A) Juist', '0', 68),
(169, 'B) Onjuist', '1', 68),
(170, 'A) Snapchat kost geld.', '0', 69),
(171, 'B) De berichten verdwijnen, dus niemand kan later zien wat er is gezegd.', '1', 69),
(172, 'C) Op Snapchat kun je alleen met onbekenden praten.', '0', 69),
(173, 'D) Snapchat stuurt berichten door naar ouders.', '0', 69);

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
(15, '7. Daan wordt gepest door klasgenoten. Ook \'s avonds en in het weekend krijgt hij gemene berichten. Welk kenmerk van internet past hier het best bij?', 'Meerkeuze vraag', 10),
(17, 'Wat bleek in 2025 uit het onderzoek van Ipsos I&O voor Fonds Slachtofferhulp?', 'Meerkeuze vraag', 12),
(18, 'Wat doe jij? Kijk je in de telefoon van je zus, of niet? Schrijf je antwoord op en geef één reden. Na de les mag je van mening veranderen.', 'Open vraag', 11),
(19, 'De schrijver vindt internet vooral slecht voor jongeren', 'Juist onjuist vraag', 12),
(20, 'Wat betekent het woord inhibitie?', 'Meerkeuze vraag', 12),
(21, 'Door het online disinhibitie-effect durven mensen online minder dan in het echt.', 'Juist onjuist vraag', 12),
(22, 'Mila stuurt een foto via Snapchat. De foto verdwijnt na tien seconden. Welk kenmerk van internet laat zien dat dit toch riskant is?', 'Meerkeuze vraag', 12),
(23, 'Als je iemand al maanden kent van Discord, weet je zeker wie er achter dat account zit.', 'Juist onjuist vraag', 12),
(24, 'Daan wordt gepest door klasgenoten. Ook \'s avonds en in het weekend krijgt hij gemene berichten. Welk kenmerk van internet past hier het best bij?', 'Meerkeuze vraag', 12),
(25, 'Een gênante foto van Lisa staat op maandagochtend in één groepsapp. In de middagpauze heeft bijna de hele school hem gezien. Welk kenmerk van internet zie je hier vooral?', 'Meerkeuze vraag', 12),
(26, 'Bij het risico content hoort de vraag: wie benadert je?', 'Juist onjuist vraag', 13),
(27, 'Sextortion is een voorbeeld van een contactrisico.', 'Juist onjuist vraag', 13),
(28, 'Sem filmt een vechtpartij op het schoolplein en zet het filmpje in de klassenapp. Dat is een voorbeeld van conduct.', 'Juist onjuist vraag', 13),
(29, 'Nepnieuws valt onder conduct, omdat mensen het zelf delen.', 'Juist onjuist vraag', 13),
(30, 'Een game die je elke dag beloningen geeft, zodat je steeds terugkomt, is een voorbeeld van een contract-risico.', 'Juist onjuist vraag', 13),
(31, 'De casus van Noor gaat alleen over contact.', 'Juist onjuist vraag', 13),
(32, 'Bij grooming probeert een volwassene het vertrouwen van een jongere te winnen.', 'Juist onjuist vraag', 13),
(33, 'Alleen meisjes kunnen slachtoffer worden van grooming.', 'Juist onjuist vraag', 13),
(34, 'Grooming gebeurt meestal in één keer, bijvoorbeeld in één chatgesprek.', 'Juist onjuist vraag', 14),
(35, 'Cadeautjes, zoals beltegoed of skins in een game, kunnen bij grooming horen.', 'Juist onjuist vraag', 14),
(36, 'Een dader probeert de jongere juist dichter bij ouders en vrienden te brengen.', 'Juist onjuist vraag', 14),
(37, 'Als iemand wil verder praten op een app waar niemand meekijkt, kan dat een waarschuwingssignaal zijn.', 'Juist onjuist vraag', 14),
(38, 'De gesprekken zijn meteen vanaf het begin seksueel.', 'Juist onjuist vraag', 14),
(39, 'Een dader kan foto\'s of geheimen gebruiken om het slachtoffer onder druk te zetten.', 'Juist onjuist vraag', 14),
(40, 'Slachtoffers hebben meestal meteen door dat er iets niet klopt.', 'Juist onjuist vraag', 14),
(41, 'Wat valt onder sexting?', 'Meerkeuze vraag', 15),
(42, 'Wanneer is het doorsturen van een seksueel beeld strafbaar?', 'Meerkeuze vraag', 15),
(43, 'Wat is sextortion?', 'Meerkeuze vraag', 15),
(44, 'Welke uitspraken over Helpwanted kloppen?', 'Meerkeuze vraag', 15),
(45, 'In de tekst staat dat je geen controle meer hebt over een foto die je hebt verstuurd. Noem twee dingen die er met een foto of video kunnen gebeuren nadat je hem hebt verstuurd.', 'Open vraag', 15),
(46, 'Leg in je eigen woorden uit wat het verschil is tussen seksuele en financiële sextortion. Schrijf 2 of 3 zinnen.', 'Open vraag', 15),
(47, 'Iemand dreigt jouw naaktfoto te verspreiden als je niet betaalt. Wat kun je het beste doen?', 'Meerkeuze vraag', 15),
(48, 'Waarom is betalen geen goed idee?', 'Meerkeuze vraag', 15),
(49, 'Je kunt bij sextortion aangifte doen bij de politie.', 'Juist onjuist vraag', 15),
(50, 'Welke uitspraak klopt volgens de tekst?', 'Meerkeuze vraag', 16),
(51, 'Bij welke organisatie kan een slachtoffer een klacht indienen omdat de AVG is overtreden?', 'Meerkeuze vraag', 16),
(52, 'Vind jij een verbod op nudify-apps een goed idee? Waarom wel of niet? Geef twee argumenten.', 'Open vraag', 16),
(53, 'Iemand buitensluiten uit een groepsapp is een vorm van cyberpesten.', 'Juist onjuist vraag', 17),
(54, 'Volgens het CBS was meer dan de helft van de jongeren van 15 tot 25 jaar slachtoffer van online bedreiging en intimidatie.', 'Juist onjuist vraag', 17),
(55, 'De cijfers over online bedreiging komen uit een onderzoek van het CBS.', 'Juist onjuist vraag', 17),
(56, 'Online pesten stopt meestal als het slachtoffer thuiskomt.', 'Juist onjuist vraag', 17),
(57, 'Jongeren van 15 tot 25 jaar waren vaker slachtoffer van online bedreiging en intimidatie dan mensen uit andere leeftijdsgroepen.', 'Juist onjuist vraag', 17),
(58, 'Het slachtoffer van cyberpesten weet altijd wie de pester is.', 'Juist onjuist vraag', 17),
(59, 'Doxing is iemands persoonlijke gegevens verspreiden om die persoon bang te maken of onder druk te zetten.', 'Juist onjuist vraag', 17),
(60, 'Doxing is al sinds 2020 strafbaar.', 'Juist onjuist vraag', 17),
(61, 'Voor doxing kun je maximaal twee jaar gevangenisstraf krijgen', 'Juist onjuist vraag', 17),
(62, 'Als je het adres van een journalist online zet, krijg je een lagere straf.', 'Juist onjuist vraag', 17),
(63, 'Wat beloven criminelen jongeren meestal als ze hen ronselen?', 'Meerkeuze vraag', 18),
(64, 'Wat doe je als je geldezel wordt?', 'Meerkeuze vraag', 18),
(65, 'Waarom kan een jongere na een tijdje niet meer stoppen?', 'Meerkeuze vraag', 18),
(66, 'Waarom lijkt het ronselen van jongeren op grooming?', 'Meerkeuze vraag', 18),
(67, 'Opdracht: Tips voor ouders\nJe school organiseert een ouderavond over online veiligheid. Schrijf de tekst voor een flyer met tips voor ouders: hoe zorg je ervoor dat je kind hulp durft te vragen als het online misgaat?\nJe tekst bevat:\n•	een titel\n•	een korte inleiding (1 of 2 zinnen)\n•	vijf tips: bij elke reden uit de tabel één tip, met één zin uitleg waarom die tip werkt\n•	een afsluiting met minstens één plek waar je hulp kunt krijgen\nJe schrijft voor volwassenen die je niet kent. Kies daarom u of je. Gebruik die vorm in de hele tekst.\nVoorbeeld van een goede tip:\nPak niet meteen de telefoon af. Als uw kind bang is dat het zijn telefoon kwijtraakt, vertelt het u niets meer.\nLever de flyer in bij je docent.', 'Open vraag', 19),
(68, 'Noor doet geheimzinnig over Dani. Daarmee is bewezen dat Dani haar groomt.', 'Juist onjuist vraag', 20),
(69, 'Waarom is het een risico dat Noor en Dani contact hebben via Snapchat?', 'Meerkeuze vraag', 20),
(70, 'Stel je voor: een paar weken later vertelt Noor jou dat Dani foto\'s van haar heeft. Hij dreigt ze te delen. Ze zegt: \"Als je het aan papa en mama vertelt, pakken ze mijn telefoon af.\" Wat zeg je tegen Noor? Gebruik wat je in dit onderdeel hebt geleerd. Schrijf 3 tot 5 zinnen.', 'Open vraag', 20);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `chapter`
--

CREATE TABLE `chapter` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `module_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `chapter`
--

INSERT INTO `chapter` (`id`, `name`, `module_id`) VALUES
(1, 'Hoofdstuk 1', 9),
(2, 'Hoofdstuk 1 (3)', 5);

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
('App\\Migrations\\Version20261125100052', '2026-11-25 10:06:16', 102),
('App\\Migrations\\Version20261201090208', '2026-12-01 10:02:38', 391),
('App\\Migrations\\Version20261201091214', '2026-12-01 10:12:34', 403),
('App\\Migrations\\Version20261201095235', '2026-12-01 10:52:56', 301);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `hard_words`
--

CREATE TABLE `hard_words` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `chapter_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `hard_words`
--

INSERT INTO `hard_words` (`id`, `name`, `description`, `chapter_id`) VALUES
(1, 'intimidatie', 'Iemand bang maken of onder druk zetten, zodat die persoon zich niet meer vrij of veilig voelt.', 1),
(2, 'anonimiteit', 'Het niet bekend zijn van iemands naam of identiteit. Online weet je niet altijd wie iemand echt is', 1),
(3, 'inhibitie', 'Remming: iets wat je tegenhoudt om bepaalde dingen te doen of te zeggen.', 1),
(4, 'online disinhibitie-effect', 'Het verschijnsel dat mensen online hun remmingen verliezen en dingen doen die ze in het echt niet zouden doen.', 1),
(5, 'psychologie	', 'De wetenschap die bestudeert hoe mensen denken, voelen en zich gedragen.', 1),
(6, 'permanentie	', 'Het blijvend zijn. Wat online staat, krijg je bijna nooit meer helemaal weg.', 1),
(7, 'content	', 'Inhoud: alles wat je online ziet of leest, zoals beelden, filmpjes en berichten.', 1),
(8, 'conduct	', 'Gedrag: wat je zelf online doet, of wat leeftijdsgenoten doen.', 1),
(9, 'commercieel', 'Gericht op geld verdienen.', 1),
(10, 'ronselaar', 'Iemand die mensen probeert over te halen om mee te doen aan iets, vaak aan criminele activiteiten.', 1),
(11, 'grooming	', 'Het stap voor stap winnen van het vertrouwen van een jongere, met als doel seksueel contact.', 1),
(12, 'doelwit	', 'De persoon die een dader uitkiest om aan te pakken.', 1),
(13, 'isoleren	', 'Iemand los maken van de mensen om hem of haar heen, zoals ouders en vrienden.', 1),
(14, 'seksualiseren	', 'Iets een seksuele lading geven, terwijl dat eerst niet zo was.', 1),
(15, 'sexting	', 'Het sturen van seksueel getinte berichten, foto\'s of video\'s.', 1),
(16, 'seksueel getint	', 'Met een seksuele inhoud of bedoeling.', 1),
(17, 'toestemming	', 'Het duidelijk goedvinden dat iets gebeurt.', 1),
(18, 'minderjarig	', 'Jonger dan 18 jaar.', 1),
(19, 'sextortion	', 'Afpersing met naaktbeelden: de dader dreigt beelden te verspreiden als het slachtoffer niet doet wat hij wil.', 1),
(20, 'afpersing	', 'Iemand door bedreiging dwingen om geld te geven of iets te doen.', 1),
(21, 'financieel	', 'Met geld te maken.', 1),
(22, 'misdrijf', 'Een ernstig strafbaar feit.', 1),
(23, 'aangifte doen	', 'Bij de politie officieel melden dat er een strafbaar feit is gepleegd.', 1),
(24, 'kunstmatige intelligentie (AI)	', 'Computerprogramma\'s die zelf kunnen leren en taken uitvoeren waar normaal menselijk denken voor nodig is, zoals beelden maken.', 1),
(25, 'deepfake	', 'Een nepbeeld of nepvideo die met AI is gemaakt en er echt uitziet.', 1),
(26, 'nudify-app	', 'Een app die met AI een gewone foto van iemand digitaal \'uitkleedt\'.', 1),
(27, 'AVG (Algemene verordening gegevensbescherming)	', 'De Europese privacywet. Die regelt wat organisaties en personen met persoonsgegevens mogen doen.', 1),
(28, 'Autoriteit Persoonsgegevens	', 'De organisatie in Nederland die controleert of de AVG wordt nageleefd en boetes kan geven.', 1),
(29, 'toezichthouder	', 'Een organisatie die controleert of iedereen zich aan de regels houdt.', 1),
(30, 'Openbaar Ministerie (OM)	', 'De organisatie die beslist of iemand voor de rechter komt en die bij de rechter een straf eist.', 1),
(31, 'pleiten voor	', 'Je hard maken voor iets; er met argumenten voor zorgen dat iets gebeurt.', 1),
(32, 'cyberpesten	', 'Pesten via internet of telefoon.', 1),
(33, 'intimideren	', 'Iemand bang maken of onder druk zetten.', 1),
(34, 'doxing	', 'Iemands persoonlijke gegevens, zoals adres of telefoonnummer, verspreiden om die persoon bang te maken of te intimideren.', 1),
(35, 'Wetboek van Strafrecht	', 'Het boek met wetten waarin staat welke handelingen strafbaar zijn en welke straffen erbij horen.', 1),
(36, 'ronselen	', 'Mensen overhalen om mee te doen, bijvoorbeeld aan criminele klussen.', 1),
(37, 'uitbuiting	', 'Iemand misbruiken of voor je laten werken voor je eigen voordeel.', 1),
(38, 'geldezel	', 'Iemand die zijn bankrekening of bankpas laat gebruiken door criminelen, bijvoorbeeld om geld wit te wassen.', 1),
(39, 'het topje van de ijsberg	', 'Een klein deel dat je ziet, terwijl het grootste deel verborgen blijft.', 1),
(40, 'loyaliteit	', 'Trouw aan iemand, ook als die persoon iets fout doet.', 1),
(41, 'signaal	', 'Een teken dat er misschien iets aan de hand is. Een signaal is geen bewijs.', 1),
(42, 'risico', 'De kans dat er iets misgaat.', 2),
(43, 'intimidatie', 'Iemand bang maken of onder druk zetten.', 2),
(44, 'nepprofiel', 'Een account met een valse naam of foto.', 2),
(45, 'anonimiteit', 'Je weet niet wie iemand echt is.', 2),
(46, 'dader', 'De persoon die iets fout of strafbaars doet.', 2),
(47, 'slachtoffer', 'De persoon die iets ergs overkomt.', 2),
(48, 'inhibitie', 'Remming: iets wat je tegenhoudt.', 2),
(49, 'online disinhibitie-effect', 'Online durven mensen meer, omdat ze zich minder inhouden.', 2),
(50, 'permanentie', 'Iets blijft bestaan. Wat online staat, gaat bijna nooit meer weg.', 2),
(51, 'gênant', 'Iets waarvoor je je schaamt.', 2),
(52, 'content', 'Inhoud: wat je online ziet of leest.', 2),
(53, 'conduct', 'Gedrag: wat je zelf online doet.', 2),
(54, 'commercieel', 'Gericht op geld verdienen.', 2),
(55, 'ronselaar', 'Iemand die jongeren overhaalt om mee te doen aan iets crimineels.', 2),
(56, 'grooming', 'Een volwassene wint stap voor stap het vertrouwen van een jongere, omdat hij seksueel contact wil.', 2),
(57, 'doelwit', 'De persoon die de dader uitkiest.', 2),
(58, 'isoleren', 'Iemand apart zetten, los van ouders en vrienden.', 2),
(59, 'geheimhouding', 'Iets geheim houden voor anderen.', 2),
(60, 'seksualiseren', 'Iets seksueel maken.', 2),
(61, 'sexting', 'Berichten, foto\'s of video\'s met een seksuele inhoud sturen.', 2),
(62, 'seksueel getint', 'Met een seksuele inhoud.', 2),
(63, 'toestemming', 'Zeggen dat iets mag.', 2),
(64, 'strafbaar', 'Verboden door de wet. Je kunt er straf voor krijgen.', 2),
(65, 'sextortion', 'Iemand bedreigen met naaktbeelden.', 2),
(66, 'afpersing', 'Iemand bedreigen, zodat die persoon geld geeft of iets doet.', 2),
(67, 'financieel', 'Met geld te maken.', 2),
(68, 'misdrijf', 'Een ernstig strafbaar feit.', 2),
(69, 'aangifte doen', 'Bij de politie melden dat er iets strafbaars is gebeurd.', 2),
(70, 'kunstmatige intelligentie (AI)', 'Computerprogramma\'s die zelf dingen kunnen maken, zoals teksten en beelden.', 2),
(71, 'deepfake', 'Een nepfoto of nepvideo die met AI is gemaakt en echt lijkt.', 2),
(72, 'nudify-app', 'Een app die van een gewone foto een nepnaaktfoto maakt.', 2),
(73, 'minderjarige', 'Iemand die jonger is dan 18.', 2),
(74, 'AVG', 'De privacywet. Daarin staat wat je met gegevens van anderen mag doen.', 2),
(75, 'Autoriteit Persoonsgegevens', 'De organisatie die controleert of iedereen zich aan de privacywet houdt.', 2),
(76, 'toezichthouder', 'Een organisatie die controleert of iedereen zich aan de regels houdt.', 2),
(77, 'Openbaar Ministerie (OM)', 'De organisatie die bepaalt of iemand voor de rechter komt.', 2),
(78, 'cyberpesten', 'Pesten via internet of telefoon.', 2),
(79, 'vernederend', 'Waardoor iemand zich klein of belachelijk voelt.', 2),
(80, 'doxing', 'Iemands adres of telefoonnummer online zetten om die persoon bang te maken.', 2),
(81, 'Wetboek van Strafrecht', 'Het boek met wetten over wat strafbaar is.', 2),
(82, 'ronselen', 'Iemand overhalen om mee te doen aan iets, bijvoorbeeld aan criminele klussen.', 2),
(83, 'uitbuiting', 'Iemand misbruiken om er zelf beter van te worden.', 2),
(84, 'geldezel', 'Iemand die zijn bankrekening of bankpas uitleent aan criminelen.', 2),
(85, 'het topje van de ijsberg', 'Je ziet maar een klein deel. Het grootste deel zie je niet.', 2),
(86, 'loyaliteit', 'Trouw zijn aan iemand.', 2),
(87, 'signaal', 'Een teken dat er misschien iets mis is. Een signaal is geen bewijs.', 2);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `lesson`
--

CREATE TABLE `lesson` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `contents` longtext NOT NULL,
  `module_id` int(11) DEFAULT NULL,
  `chapter_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `lesson`
--

INSERT INTO `lesson` (`id`, `name`, `description`, `contents`, `module_id`, `chapter_id`) VALUES
(3, 'Startvraag', 'dit is een startvraag', 't', 9, 1),
(4, 'Les 1', 'dit is les 1', '', 9, 1),
(5, ' les 2', 'dit is les 2', '', 9, 1),
(6, 'Les 3', 'dit is les 3', '', 9, 1),
(7, 'Les 4', 'dit is les 4', '', 9, 1),
(8, 'Les 5', 'dit is les 5', '', 9, 1),
(9, 'Les 6', 'dit is les 6', '', 9, 1),
(10, 'Les 7', 'dit is les 7', '', 9, 1),
(11, 'De telefoon van je zus', 'Risico\'s van internet', '1 vragen', 5, 2),
(12, 'Waarom is online anders dan offline?', 'test', '8 vragen', 5, 2),
(13, 'De vier soorten risico\'s', 'De vier soorten risico\'s die op de internet te vinden zijn', '6 vragen', 5, 2),
(14, 'Grooming: hoe werkt het?', 'Een uitleg over de actie', '9 vragen', 5, 2),
(15, 'Sexting, doorsturen en sextortion', 'Vragen en uitleg over deze acties', '9 vragen', 5, 2),
(16, 'Deepfakes en nudify-apps', 'Uitleg over deze dingen', '3 vragen', 5, 2),
(17, 'Cyberpesten en doxing', 'Uitleg over cyberpesten en doxing', '10 vragen', 5, 2),
(18, 'Ronselen en uitbuiting', 'Uitleg over deze woorden', '4 vragen', 5, 2),
(19, 'Waarom vragen jongeren zo weinig hulp?', 'Uitleg over deze situatie', '1 vraag/opdracht', 5, 2),
(20, 'Terug naar Noor', 'Terug naar het begin maar nu met meer informatie', '3 vragen', 5, 2);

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
(1, 'Thema 1 Vrijheid tegenover gelijkheid 2', '0000-00-00 00:00:00', 1, 1),
(2, 'Thema 2 ???', '0000-00-00 00:00:00', 1, 1),
(3, 'Thema 3 ???', '0000-00-00 00:00:00', 1, 1),
(4, 'Politiek juridische dimensie module 4 ', '0000-00-00 00:00:00', 1, 1),
(5, 'Thema 1 Vrijheid tegenover gelijkheid 3', '0000-00-00 00:00:00', 1, 2),
(6, 'Thema 2 ???', '0000-00-00 00:00:00', 1, 2),
(7, 'Thema 3 ???', '0000-00-00 00:00:00', 1, 2),
(8, 'Politiek juridische dimensie module 4', '0000-00-00 00:00:00', 1, 2),
(9, 'Thema 1 Vrijheid tegenover gelijkheid 4', '0000-00-00 00:00:00', 1, 3),
(10, 'Thema 2 ???', '0000-00-00 00:00:00', 1, 3),
(11, 'Thema 3 ???', '0000-00-00 00:00:00', 1, 3),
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
(1, 'Niveau 2'),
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
(11, '1. Risico\'s van internet', NULL, 'Veel risico\'s bestaan ook offline. Toch werkt het online anders. Vijf kenmerken maken internet extra riskant:\r\n\r\nDe vijf kenmerken van internet\r\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet nooit zeker wie er achter een account zit. Dat geldt ook voor iemand die je kent uit een game of van Discord.\r\n\r\nAfstand. Een dader ziet de reactie van zijn slachtoffer niet. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat die remmingen wegvallen. De term komt uit de psychologie.\r\n\r\nSnelheid. Een foto is binnen een paar seconden naar honderden mensen doorgestuurd.\r\n\r\nPermanentie. Wat eenmaal online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand met een screenshot bewaren.\r\n\r\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis, \'s nachts en in het weekend bereiken.', NULL, 10),
(12, 'Casus: De telefoon van je zus', NULL, 'De telefoon van je zus\nJe zus Noor is 15. Ze zit de laatste tijd veel op haar telefoon. Ze heeft contact met Dani, een jongen van 19. Ze kent hem via Snapchat. Ze lacht als hij een bericht stuurt.\nMaar als jij vraagt wie hij is, zegt ze: \"Gaat je niks aan.\"\nJe ouders maken zich zorgen. Ze weten dat jij de code van Noors telefoon kent. Ze vragen: \"Wil jij even in haar chats kijken? Dan weten we of het veilig is.\"', NULL, 11),
(13, 'Risico\'s van internet', NULL, 'Internet is voor jongeren een plek om vrienden te spreken, te gamen, informatie te zoeken en jezelf te laten zien. Dat is waardevol. Maar internet heeft ook risico\'s.\nOnderzoeksbureau Ipsos I&O deed in 2025 onderzoek voor Fonds Slachtofferhulp. Daaruit bleek: de helft van de jongeren van 12 tot 25 jaar krijgt ooit te maken met online seksueel misbruik of seksuele intimidatie. Intimidatie betekent: iemand bang maken of onder druk zetten.\nHet is dus niet vreemd dat ouders zich zorgen maken. In dit onderdeel leer je welke risico\'s er zijn, hoe ze werken en wat je kunt doen.', NULL, 11),
(14, 'Waarom is online anders dan offline?', NULL, 'Veel risico\'s bestaan ook offline. Toch is het online anders. Vijf kenmerken maken internet extra riskant:\nAnonimiteit. Iedereen kan een nepprofiel maken. Je weet dus nooit zeker wie er achter een account zit. Ook niet bij iemand die je kent uit een game of van Discord.\nAfstand. Een dader ziet niet hoe zijn slachtoffer reageert. Daardoor durven mensen online dingen die ze in het echt niet zouden doen. Dat heet het online disinhibitie-effect. Inhibitie betekent \'remming\'. Disinhibitie betekent dat je remmingen wegvallen: je houdt je minder in.\nSnelheid. Een foto kun je binnen een paar seconden naar honderden mensen sturen.\nPermanentie. Wat online staat, krijg je bijna nooit meer helemaal weg. Ook berichten die \'verdwijnen\', zoals op Snapchat, kan iemand bewaren met een screenshot.\nAltijd bereikbaar. Je telefoon gaat overal mee. Een pester of afperser kan je dus ook thuis bereiken, \'s nachts en in het weekend.', NULL, 12),
(15, 'De vier soorten risico\'s', NULL, 'Onderzoekers verdelen online risico\'s vaak in vier groepen. Je kunt ze onthouden als de vier C\'s:\nSoort risico  |	Vraag   |	Voorbeelden\nContent (inhoud)  | Wat zie je?   |	Geweld, porno, nepnieuws, gevaarlijke challenges\nContact  | Wie benadert je?	| Grooming, sextortion, ronselaars\nConduct (gedrag) | Wat doe je zelf? Wat doen leeftijdsgenoten? | Cyberpesten, beelden doorsturen, deepfakes maken, vechtpartijen filmen\nContract (commercieel)   |	Wat doen bedrijven met jou?   |	Je gegevens verzamelen, verslavende apps en games, oplichting\n\nDe casus van Noor gaat vooral over contact: een oudere jongen benadert haar online. Maar de andere C\'s spelen ook een rol. In de volgende paragrafen lees je meer over de belangrijkste risico\'s.', NULL, 13),
(16, 'Grooming: hoe werkt het?', NULL, 'Bij grooming probeert een volwassene het vertrouwen van een jongere te winnen. Het doel is seksueel contact. Meestal is de dader een man en het slachtoffer een meisje. Maar ook jongens worden slachtoffer.\nGrooming gebeurt bijna nooit in één keer. Het gaat meestal in stappen:\n1. Een doelwit kiezen. De dader zoekt iemand die eenzaam of onzeker is, of die thuis ruzie heeft.\n2. Vertrouwen winnen. Hij geeft veel aandacht en complimenten. Hij doet alsof alleen hij de jongere echt begrijpt. Soms geeft hij cadeautjes, zoals beltegoed of skins in een game.\n3. Isoleren (apart zetten). Hij zegt dingen als: \"Je ouders snappen je niet\" of \"Je vrienden zijn jaloers.\" Zo raakt de jongere los van mensen die haar kunnen beschermen.\n4. Geheimhouding. Hij zegt: \"Dit is iets tussen ons.\" Vaak wil hij verder praten op een app waar niemand meekijkt.\n5. Seksualiseren. De gesprekken worden langzaam steeds seksueler. Hij vraagt om foto\'s of wil afspreken.\n6. Controle. Heeft hij foto\'s of geheimen van haar? Dan kan hij die gebruiken om haar onder druk te zetten.\nHet lastige is: in het begin voelt grooming als een fijne, spannende relatie. Het slachtoffer heeft vaak niet door wat er gebeurt.', NULL, 14),
(17, 'Sexting, doorsturen en sextortion', NULL, 'Sexting is het sturen van seksueel getinte berichten, foto\'s of video\'s. Seksueel getint betekent: met een seksuele inhoud. Als twee mensen dat allebei willen, voelt het als iets privé. Maar als je een beeld hebt verstuurd, heb je er geen controle meer over.\nHet wordt een probleem als iemand een beeld doorstuurt zonder toestemming. Dat is strafbaar. Is de persoon op het beeld jonger dan 18? Dan kan doorsturen zelfs gelden als het verspreiden van kinderporno. Dat geldt ook als degene die het doorstuurt zelf jonger is dan 18.\nSextortion is afpersing met naaktbeelden. De dader dreigt beelden te verspreiden als het slachtoffer niet doet wat hij wil. Bij Helpwanted is sextortion de meest voorkomende reden waarom mensen hulp vragen. In 2024 ging 38 procent van alle hulpvragen over sextortion.\nHelpwanted is een website en chat. Je vindt er informatie en hulp bij online seksueel misbruik.', NULL, 15),
(18, 'Sexting, doorsturen en sextortion 2', NULL, 'Er zijn twee vormen van sextortion:\nSeksuele sextortion. De dader eist meer beelden, of beelden die steeds verder gaan. Dit overkomt vaker meisjes.\nFinanciële sextortion. De dader eist geld. Dit overkomt vooral jongens. Vaak begint het met een nepprofiel van een aantrekkelijk meisje van jouw leeftijd. Ze flirt met je. Soms stuurt ze eerst zelf een foto, die gestolen is. Daarna vraagt ze om een naaktfoto of een webcamgesprek. Dat gesprek wordt stiekem opgenomen. Dan verandert de toon meteen: betaal binnen een paar uur, anders gaat het beeld naar je familie en vrienden. Achter het \'meisje\' zit meestal een criminele bende.\nJongens praten hier weinig over, vaak omdat ze zich schamen. Toch komt een flink deel van de meldingen over sextortion bij Helpwanted van jongens. Onthoud: het slachtoffer is nooit schuldig. De afperser pleegt een misdrijf.', NULL, 15),
(19, 'Wat moet je doen bij sextortion?', NULL, '1. Betaal niet. Betalen stopt de afpersing bijna nooit. Wie één keer betaalt, krijgt vaak een nieuwe eis.\n2. Bewaar bewijs. Maak screenshots van het gesprek en van het profiel.\n3. Stop het contact en blokkeer de afperser. Let op: maak eerst screenshots en blokkeer daarna pas. Na het blokkeren verdwijnt het gesprek of het profiel soms.\n4. Vraag hulp. Praat met iemand die je vertrouwt. Neem contact op met Helpwanted of doe aangifte bij de politie.', NULL, 15),
(20, 'Deepfakes en nudify-apps', NULL, 'Met kunstmatige intelligentie (AI) kun je nepbeelden maken die echt lijken. Zo\'n beeld heet een deepfake. Met nudify-apps kun je een gewone foto van iemand digitaal \'uitkleden\'. De app verzint hoe die persoon er naakt uitziet.\nVeel jongeren denken: als een app zo makkelijk te vinden is, dan mag het vast. Dat klopt niet:\n•	Nepnaaktbeelden van iemand maken of verspreiden zonder toestemming is strafbaar.\n•	Staat er iemand op die jonger is dan 18? Dan kan het gaan om het maken en verspreiden van kinderporno. Dat geldt ook voor nepbeelden die met AI zijn gemaakt.\n•	Het is ook in strijd met de AVG (Algemene verordening gegevensbescherming). Dat is de privacywet. Een slachtoffer kan een klacht indienen bij de Autoriteit Persoonsgegevens. Die kan hoge boetes geven.\nOok minderjarigen gebruiken deze apps om beelden van leeftijdsgenoten te maken. Dat zeggen de politie, het Openbaar Ministerie en toezichthouders. Toezichthouders zijn organisaties die controleren of iedereen zich aan de regels houdt.\nVoor het slachtoffer zijn de gevolgen hetzelfde als bij echte naaktbeelden: schaamte, angst en een slechter beeld van zichzelf. Nudify-apps worden vooral gebruikt tegen vrouwen en meisjes. Daarom willen Nederlandse en Europese organisaties een Europees verbod op deze apps.', NULL, 16),
(21, 'Cyberpesten en doxing', NULL, 'Cyberpesten is pesten via internet of telefoon. Denk aan gemene berichten, roddels, iemand buitensluiten uit een groepsapp of vernederende filmpjes verspreiden.\nHet CBS (Centraal Bureau voor de Statistiek) onderzoekt hoe veilig mensen zich voelen en wat ze meemaken. Uit de Veiligheidsmonitor 2025 van het CBS blijkt: ruim 5 procent van de jongeren van 15 tot 25 jaar was in één jaar slachtoffer van online bedreiging en intimidatie. Dat is meer dan in elke andere leeftijdsgroep.\nOnline pesten is extra zwaar, want het stopt niet als je thuiskomt. Ook weet het slachtoffer vaak niet wie de pester is.\nDoxing is iemands persoonlijke gegevens online zetten, zoals een adres of telefoonnummer. De dader doet dat om die persoon bang te maken of onder druk te zetten. Sinds 1 januari 2024 is doxing strafbaar (artikel 285d Wetboek van Strafrecht). Je kunt er maximaal twee jaar gevangenisstraf voor krijgen. De straf is hoger als je bijvoorbeeld het adres van een minister, burgemeester, politieagent of journalist online zet.', NULL, 17),
(22, 'Ronselen en uitbuiting', NULL, 'Criminelen gebruiken sociale media om jongeren te ronselen. Ronselen betekent: iemand overhalen om mee te doen, in dit geval aan criminele klussen. Ze beloven snel en makkelijk geld. Bekende voorbeelden:\n•	geldezel worden: je bankrekening of bankpas \'uitlenen\' aan criminelen;\n•	drugs vervoeren of verkopen;\n•	\'klusjes\' doen, zoals iets ophalen, iets bezorgen of iemand bedreigen.\nHet begint vaak onschuldig. Maar daarna kan de jongere niet meer terug. Hij is strafbaar geworden, of hij wordt bedreigd. Dit lijkt op grooming: eerst vertrouwen en beloningen, daarna controle en druk. In onderdeel 3 lees je welke straffen hierop staan.', NULL, 18),
(23, 'Waarom vragen jongeren zo weinig hulp?', NULL, 'Volgens Helpwanted zijn de meldingen bij hulplijnen en politie maar het topje van de ijsberg. Dat betekent: de meeste gevallen worden nooit gemeld. Jongeren vragen om verschillende redenen geen hulp:\nReden | Wat denkt de jongere?\nSchaamte | \"Ik heb die foto zelf gestuurd.\"\nAngst voor straf | \"Straks ben ik zelf strafbaar.\"\nAngst voor de reactie van ouders | \"Dan pakken ze mijn telefoon af.\"\nLoyaliteit (trouw zijn aan iemand)	| \"Hij is echt lief, jullie snappen het niet.\"\nNiet weten dat het fout is | \"Iedereen doet het toch?\"\nZwijgen bij misbruik is niet verstandig. Het overkomt heel veel jongeren en er is veel hulp. Praat dus altijd met iemand die je vertrouwt, of zoek (online) hulp.\nDit geldt ook voor ouders. Is een kind bang voor controle of straf? Dan gaat het dingen verbergen. Strenge controle kan dus precies het tegenovergestelde opleveren van wat ouders willen.\nVertrouwen en een open gesprek zorgen ervoor dat een jongere hulp durft te vragen als het misgaat.', NULL, 19),
(24, 'Terug naar Noor', NULL, 'Noor (15) heeft via Snapchat contact met Dani (19). Ze doet geheimzinnig over hem. Je ouders vragen jou om in haar telefoon te kijken. Welke risico\'s uit dit onderdeel zie je terug?\n•	Contact: Dani is 19 en Noor is 15. Hij heeft haar leren kennen via Snapchat, een app waarop berichten verdwijnen.\n•	Signalen die passen bij grooming: Noor is geheimzinnig over hem. Ze reageert afwijzend als jij, haar broer, ernaar vraagt.\n•	Mogelijke gevolgen: als Dani om foto\'s vraagt, kan sexting overgaan in sextortion.\nMaar let op: een signaal is geen bewijs. Misschien is Dani gewoon een aardige jongen en is Noor verliefd. Signalen zijn een reden om goed op te letten en het gesprek aan te gaan. Ze bewijzen niet dat er iets mis is. In onderdeel 2 leer je hoe je met zulke twijfel omgaat.', NULL, 20);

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
(5, 0, 0, 'Nog niet gestart', 4, 2, NULL),
(6, 2, 8, 'Bezig', 9, 7, 5);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `submission`
--

CREATE TABLE `submission` (
  `id` int(11) NOT NULL,
  `answer_text` longtext DEFAULT NULL,
  `is_correct` varchar(255) DEFAULT NULL,
  `feedback` longtext DEFAULT NULL,
  `submitted_at` datetime NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `assignment_id` int(11) DEFAULT NULL,
  `lesson_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `submission`
--

INSERT INTO `submission` (`id`, `answer_text`, `is_correct`, `feedback`, `submitted_at`, `user_id`, `assignment_id`, `lesson_id`) VALUES
(67, 'b) De helft van de jongeren krijgt ooit te maken met online seksueel misbruik of intimidatie.\r\n\r\n', NULL, NULL, '2026-12-01 11:43:23', 7, 9, 4),
(68, 'a) juist', NULL, NULL, '2026-12-01 11:51:32', 7, 10, 5);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `submission_answer_option`
--

CREATE TABLE `submission_answer_option` (
  `submission_id` int(11) NOT NULL,
  `answer_option_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `submission_answer_option`
--

INSERT INTO `submission_answer_option` (`submission_id`, `answer_option_id`) VALUES
(67, 8),
(68, 10);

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
(3, 'Test@gmail.com', '[\"ROLE_ADMIN\"]', '$2y$13$mHS9OTW3uRVSaO1GEafBtOtPpVtvT5x/I6lt8xD6s8MjNEJK3LyAa', 'test', 0, 'test', NULL),
(7, 'best@gmail.com', '[\"ROLE_STUDENT\"]', '$2y$13$TbdqsDScChVkzUUkwluCXO.vzaag2Q6TQMzjzS7Ya/tVO1YXeuTH2', 'Best', 0, 'Test', 3);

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
-- Indexen voor tabel `chapter`
--
ALTER TABLE `chapter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F981B52EAFC2B591` (`module_id`);

--
-- Indexen voor tabel `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indexen voor tabel `hard_words`
--
ALTER TABLE `hard_words`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B1A914BD579F4768` (`chapter_id`);

--
-- Indexen voor tabel `lesson`
--
ALTER TABLE `lesson`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F87474F3AFC2B591` (`module_id`),
  ADD KEY `IDX_F87474F3579F4768` (`chapter_id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;

--
-- AUTO_INCREMENT voor een tabel `assignment`
--
ALTER TABLE `assignment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT voor een tabel `chapter`
--
ALTER TABLE `chapter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT voor een tabel `hard_words`
--
ALTER TABLE `hard_words`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT voor een tabel `lesson`
--
ALTER TABLE `lesson`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT voor een tabel `studentprogress`
--
ALTER TABLE `studentprogress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT voor een tabel `submission`
--
ALTER TABLE `submission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT voor een tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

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
-- Beperkingen voor tabel `chapter`
--
ALTER TABLE `chapter`
  ADD CONSTRAINT `FK_F981B52EAFC2B591` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`);

--
-- Beperkingen voor tabel `hard_words`
--
ALTER TABLE `hard_words`
  ADD CONSTRAINT `FK_B1A914BD579F4768` FOREIGN KEY (`chapter_id`) REFERENCES `chapter` (`id`);

--
-- Beperkingen voor tabel `lesson`
--
ALTER TABLE `lesson`
  ADD CONSTRAINT `FK_F87474F3579F4768` FOREIGN KEY (`chapter_id`) REFERENCES `chapter` (`id`),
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
