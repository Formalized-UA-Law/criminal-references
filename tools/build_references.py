#!/usr/bin/env python3
"""Check the links of the Criminal Code to its own anchors, and pin provisions that do not agree.

Every link of the text to an anchor of the same text is read: the article and
the part its words name, and the article and the part its anchor stands in.
References in words to a part or a point, of the same article or of another,
are checked against the parts and points that article has.

Pinned by their wording: the definition of arrest in article 60 and every
sanction that names arrest; two thresholds for one term in article 232-2; the
list of article 96-9 against the grounds of article 96-3; three qualified parts
punished more lightly than the part before them; the note to article 212-1; the
exceptions from limitation in articles 49 and 80.
"""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CORPUS = ROOT.parent / "source-of-truth"
DEFAULT_SKELETON = ROOT.parent / "skeleton"

CORPUS_COMMIT = "736055ecb1cecf8a1a739a04ae59545ebcbd44fd"
SKELETON_COMMIT = "19efb0127dc0829e390e164e9a661e62ed630a57"
SOURCE_SHA256 = "eb134ee0ddcfbbf2c7dc6dbfc50c2d7ab06377df36506bbe954c23a2fa3d8d61"
NREG = "2341-14"
ACT_DIR = "2341-14"
SKELETON_SLUG = "2341-14"
SKELETON_LEAN = "criminal"
EDITION_DATE = "2026-11-28"
EXPECTED_ARTICLES = 566

HEADING_RE = re.compile(r"^###### Стаття\s+(\d+(?:\s*-\s*\d+)*)\.?\s*(.*)$")
SECTION_RE = re.compile(r"^#{1,5}\s+\S")
LINK_RE = re.compile(r"\[([^\]]*)\]\([^)]*\)")

LIB = "CriminalReferences"
TITLE_ON_NEXT_LINE = True
BODY_NOTES = frozenset()

# (line, name, wording on the softened line, the words it must capture, their values)
PINS = [
    (1464, "arrestDefinition", r"^1 покарання у виді арешту полягає в триманні засудженого (військовослужбовця) в умовах ізоляції на гауптвахті і встановлюється на строк від (\S+) до (\S+) місяців$",
     ("військовослужбовця", "одного", "шести"), (1, 6)),
    (11214, "militaryChapterOpens", r"^розділ (xix) кримінальні правопорушення проти встановленого порядку несення військової служби", ("xix",), (11214,)),
    (6267, "significantInNote2222", r"^примітка 1 значним розміром у статтях 222 2 та 232 2 вважається розмір що у (\S+ \S+) і більше разів перевищує", ("тридцять тисяч",), (30000,)),
    (6468, "significantInNote2322", r"^примітка у цій статті матеріальна шкода вважається заподіяною у значному розмірі якщо її розмір у (\S+) і більше разів перевищує", ("п'ятсот",), (500,)),
    (2751, "liquidationNames", r"258 6 301 1 303 260 262 306 436 (436 1) 437 439 442 442 1 444 447 цього кодексу$", ("436 1",), (4360100,)),
    (2565, "groundsPointFour", r"статтями 160 260 262 (436) (437) 439 442 442 1 444 447 цього кодексу$", ("436", "437"), (4360000, 4370000)),
    (6492, "energyPartThreeFine", r"^караються штрафом від (\S+ \S+ \S+) до (\S+ \S+ \S+) неоподатковуваних мінімумів", ("шістдесяти п'яти тисяч", "сімдесяти п'яти тисяч"), (65000, 75000)),
    (6498, "energyPartFourFine", r"^караються штрафом від (\S+ \S+) до (\S+ \S+) неоподатковуваних мінімумів", ("шістдесяти тисяч", "сімдесяти тисяч"), (60000, 70000)),
    (6861, "huntingPartOneFine", r"^караються штрафом від (\S+ \S+) до (\S+ \S+) неоподатковуваних мінімумів", ("однієї тисячі", "трьох тисяч"), (1000, 3000)),
    (6867, "huntingPartTwoFine", r"^караються штрафом від (\S+) до (\S+) неоподатковуваних мінімумів", ("двохсот", "чотирьохсот"), (200, 400)),
    (11751, "specialPeriodYears", r"^карається позбавленням волі на строк від (\S+) до (\S+) років$", ("трьох", "п'яти"), (3, 5)),
    (11757, "martialLawYears", r"^карається позбавленням волі на строк до (\S+) років$", ("п'яти",), (5,)),
    (6084, "contributionsLargeAmount",
     r"під великим розміром коштів слід розуміти суми (єдиного внеску на загальнообов.?язкове державне соціальне страхування) які в (\S+ \S+) і більше разів",
     ("єдиного внеску на загальнообов'язкове державне соціальне страхування", "три тисячі"), (3000,)),
    (1170, "noLimitationForProsecution",
     r"^5 давність не застосовується у разі вчинення кримінальних правопорушень проти основ національної безпеки україни передбачених статтями (109) (114 2) катування",
     ("109", "114 2"), (1090000, 1140200)),
    (2004, "noLimitationForSentence", r"^(6) давність не застосовується у разі засудження за катування передбачене частиною третьою статті 127", ("6",), (80,)),
    (705, "youngOffendersArticles", r"статті (112) (348) (379) (400) (443) умисне тяжке тілесне ушкодження .* захоплення заручників статті (147) і (349) .* частина друга статей (194) (347) (352) (378) частини друга та третя статті 399",
     ("112", "348", "379", "400", "443", "147", "349", "194", "347", "352", "378"), (348, 349, 347)),
    (1284, "pleaFineFirst", r"^1 від двадцяти тисяч .* у разі вчинення (нетяжкого злочину)$", ("нетяжкого злочину",), (1,)),
    (1287, "pleaFineSecond", r"^2 від ста двадцяти тисяч .* у разі вчинення (тяжкого злочину)$", ("тяжкого злочину",), (2,)),
    (1290, "pleaFineThird", r"^3 від двохсот сімдесяти тисяч .* у разі вчинення (особливо тяжкого злочину)$", ("особливо тяжкого злочину",), (3,)),
    (1404, "confiscationRule", r"^2 конфіскація майна встановлюється за (тяжкі та особливо тяжкі корисливі злочини) а також за злочини проти (основ національної безпеки україни та громадської безпеки) незалежно від ступеня їх тяжкості",
     ("тяжкі та особливо тяжкі корисливі злочини", "основ національної безпеки україни та громадської безпеки"), (59,)),
    (12036, "chapterTwentyOpens", r"^розділ (xx) кримінальні правопорушення проти миру безпеки людства", ("xx",), (12036,)),
    (12060, "symbolsSanction", r"^карається обмеженням волі на строк до (\S+) років або позбавленням волі на той самий строк (з конфіскацією майна) або без такої$", ("п'яти", "з конфіскацією майна"), (5,)),
    (9822, "extortionDefinedFor", r"^5 у статтях (354) (368) (368 3) і (368 4) цього кодексу під вимаганням неправомірної вигоди слід розуміти", ("354", "368", "368 3", "368 4"), (3540000, 3680000, 3680300, 3680400)),
    (10542, "influenceWithExtortion", r"^(3) прийняття пропозиції обіцянки або одержання неправомірної вигоди .* поєднане з вимаганням такої вигоди$", ("3",), (3690200,)),
    (10149, "officialsDefinedFor", r"^примітка 1 службовими особами у статтях (364) (368) (368 5) (369) цього кодексу є особи", ("364", "368", "368 5", "369"), (3680500,)),
    (10467, "enrichmentSubject", r"^1 набуття (особою уповноваженою на виконання функцій держави або місцевого самоврядування) активів", ("особою уповноваженою на виконання функцій держави або місцевого самоврядування",), (3680500,)),
    (5712, "aidNoteObjects", r"у значному розмірі якщо загальна вартість такої (гуманітарної допомоги благодійних пожертв або безоплатної допомоги) у триста п.?ятдесят і більше разів .* у великому розмірі якщо загальна вартість (товарів безоплатної допомоги або грошової допомоги) у тисячу і більше разів",
     ("гуманітарної допомоги благодійних пожертв або безоплатної допомоги", "товарів безоплатної допомоги або грошової допомоги"), (350, 1000)),
    (4191, "vulnerableStateDefinedFor", r"^2 у статтях (149) та (303) цього кодексу під уразливим станом особи слід розуміти", ("149", "303"), (1490000, 3030000)),
    (7206, "vulnerableStateUsedIn", r"з використанням обману шантажу (уразливого стану особи) або із застосуванням", ("уразливого стану особи",), (2580100,)),
    (5184, "especiallyLargeDefinedFor", r"^4 у статтях (185) (187) та (189) (191) (194) цього кодексу в особливо великих розмірах визнається", ("185", "187", "189", "191", "194"), (185, 186, 187, 189, 190, 191, 194)),
    (11172, "especiallyLargeUsedIn", r"або якщо вони заподіяли шкоду в (особливо великих розмірах)$", ("особливо великих розмірах",), (399,)),
    (12003, "emblemInPartOne", r"^(1) (носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права)", ("1", "носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права"), (435,)),
    (12009, "emblemInPartTwo", r"^(2) (носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права)", ("2", "носіння в районі воєнних дій символіки червоного хреста червоного півмісяця червоного кристала особами які не мають на те права"), (435,)),
    (12006, "emblemPartOneSanction", r"^караються (пробаційним наглядом) на строк до (двох) років або обмеженням волі на той самий строк$", ("пробаційним наглядом", "двох"), (2,)),
    (12012, "emblemPartTwoSanction", r"^караються (позбавленням волі) на строк до (двох) років$", ("позбавленням волі", "двох"), (2,)),
    (9951, "restrictionNamedTwice", r"або (обмеженням волі на строк від одного до трьох років) або пробаційним наглядом на строк до двох років або (обмеженням волі на той самий строк)$", ("обмеженням волі на строк від одного до трьох років", "обмеженням волі на той самий строк"), (3, 2)),
    (12429, "finalProvisionRefersTo", r"відповідно до вимог частини другої статті 12 та частини (другої) статті (102) цього кодексу", ("другої", "102"), (102, 2)),
    (9015, "releaseNamesActs", r"(їх ввезення на територію україни вивезення з території україни транзит через її територію) частина перша", ("їх ввезення на територію україни вивезення з території україни транзит через її територію",), (4,)),
    (8997, "partOneNamesActs", r"^1 (виготовлення придбання перевезення пересилання зберігання з метою збуту або збут) завідомо фальсифікованих лікарських засобів", ("виготовлення придбання перевезення пересилання зберігання з метою збуту або збут",), (1,)),
    (10473, "authorisedPersonsFirst", r"особи зазначені у пункті 1 та у (підпункті ґ) пункту 2", ("підпункті ґ",), (3680500,)),
    (10548, "authorisedPersonsSecond", r"особи визначені у пункті 1 (підпункті а) пункту 2", ("підпункті а",), (3690200,)),
    (8280, "monumentInPartTwo", r"^2 осквернення або руйнування .* (пам.?ятника спорудженого в пам.?ять тих хто боровся проти нацизму в роки другої світової війни)", ("пам'ятника спорудженого в пам'ять тих хто боровся проти нацизму в роки другої світової війни",), (297,)),
    (8286, "monumentInPartThree", r"або щодо (пам.?ятника спорудженого в пам.?ять тих хто боровся проти нацизму в роки другої світової війни)", ("пам'ятника спорудженого в пам'ять тих хто боровся проти нацизму в роки другої світової війни",), (297,)),
    (8283, "monumentPartTwoYears", r"^караються обмеженням волі на строк від (трьох) до (п.?яти) років", ("трьох", "п'яти"), (3, 5)),
    (8289, "monumentPartThreeYears", r"або позбавленням волі від (чотирьох) до (семи) років$", ("чотирьох", "семи"), (4, 7)),
    (7032, "influenceDefinedFor", r"^примітка 1 під злочинним впливом у цій статті та статтях (255 1) (255 3) цього кодексу", ("255 1", "255 3"), (2550000, 2550100, 2550300)),
    (7068, "influenceInGathering", r"осіб які здійснюють (злочинний вплив)", ("злочинний вплив",), (2550200,)),
    (7272, "influenceInTerrorFinancing", r"вчинені особою яка здійснює (злочинний вплив)", ("злочинний вплив",), (2580400,)),
    (10182, "benefitDefinedFor", r"^примітка у статтях (364) (364 1) (365 2) (368) (368 3) (368 4) (369) (369 2) та (370) цього кодексу під неправомірною вигодою", ("364", "364 1", "365 2", "368", "368 3", "368 4", "369", "369 2", "370"), (3640000, 3640100, 3650200, 3680000, 3680300, 3680400, 3690000, 3690200, 3700000)),
    (10557, "benefitInSportArticle", r"з метою одержання (неправомірної вигоди) для себе чи третьої особи", ("неправомірної вигоди",), (3690300,)),
    (9894, "forgeryFineCap", r"^караються штрафом до (однієї тисячі) неоподатковуваних", ("однієї тисячі",), (1000,)),
    (9900, "officialForgeryFineCap", r"^караються штрафом до (двохсот) неоподатковуваних", ("двохсот",), (200,)),
    (7425, "weaponsPartOneObjects", r"бойових припасів вибухових речовин (вибухових пристроїв) чи радіоактивних матеріалів", ("вибухових пристроїв",), (1,)),
    (7437, "weaponsRobberyObjects", r"розбій з метою викрадення вогнепальної зброї крім гладкоствольної мисливської (бойових припасів вибухових речовин або радіоактивних матеріалів)", ("бойових припасів вибухових речовин або радіоактивних матеріалів",), (3,)),
    (8502, "vulnerableStateAlsoUsedIn", r"з використанням обману шантажу (уразливого стану особи)", ("уразливого стану особи",), (3010200,)),
    (1770, "restrictionPerPrisonDay", r"^б (два) дні обмеження волі$", ("два",), (2,)),
    (1773, "correctivePerPrisonDay", r"^в три дні службового обмеження для військовослужбовців або (три) дні виправних робіт$", ("три",), (3,)),
    (1776, "communityHoursPerPrisonDay", r"^г (вісім) годин громадських робіт$", ("вісім",), (8,)),
    (1791, "correctivePerRestrictionDay", r"^3 одному дню обмеження волі відповідають .* або (три) дні виправних робіт$", ("три",), (3,)),
    (1794, "communityHoursPerRestrictionDay", r"^4 одному дню (обмеження волі або арешту) відповідають (вісім) годин громадських робіт$", ("обмеження волі або арешту", "вісім"), (8,)),
    (1764, "arrestPerPrisonDay", r"^а (один) день тримання в дисциплінарному батальйоні військовослужбовців або (арешту)$", ("один", "арешту"), (1,)),
    (1482, "restrictionNotAppliedTo", r"^3 обмеження волі (не застосовується) до неповнолітніх (вагітних жінок) і жінок що мають дітей віком до (чотирнадцяти) років", ("не застосовується", "вагітних жінок", "чотирнадцяти"), (14,)),
    (1950, "releaseFromRestrictionOf", r"^1 у разі призначення покарання у виді (обмеження волі) або позбавлення волі (вагітним жінкам) або жінкам які мають дітей віком до (семи) років", ("обмеження волі", "вагітним жінкам", "семи"), (7,)),
    (1149, "adultLimitationYears", r"^2 (три) роки у разі вчинення кримінального проступку .* чи у разі вчинення нетяжкого злочину за який передбачено покарання у виді позбавлення волі на строк не більше двох років$", ("три",), (3,)),
    (3096, "minorLimitationYears", r"^2 (п.?ять) років у разі вчинення нетяжкого злочину$", ("п'ять",), (5,)),
    (1977, "enforcementBracketOne", r"^1 два роки у разі засудження до покарання (менш суворого ніж обмеження волі)$", ("менш суворого ніж обмеження волі",), (1,)),
    (1980, "enforcementBracketTwo", r"^2 три роки у разі засудження до покарання у виді (обмеження волі)$", ("обмеження волі",), (2,)),
    (1236, "battalionInLadder", r"^(10) тримання в дисциплінарному батальйоні військовослужбовців$", ("10",), (10,)),
    (1611, "conspiracyRefersTo", r"групою осіб за попередньою змовою частина (друга) або (третя) статті 28$", ("друга", "третя"), (2, 3)),
    (798, "organisedGroupPart", r"^(3) кримінальне правопорушення визнається вчиненим (організованою групою)", ("3", "організованою групою"), (3,)),
    (2820, "fundsOfWhat", r"міжнародних технічних проектів та міжнародних фінансових (операцій)$", ("операцій",), (2,)),
    (2865, "noteDefinesFundsOf", r"міжнародних технічних проектів та міжнародних фінансових (організацій) у цій статті слід розуміти", ("організацій",), (9,)),
    (4419, "closeRelativesDefinedFor", r"^примітка у статтях (155) (156) цього кодексу під близькими родичами", ("155", "156"), (155, 156)),
    (5283, "closeRelativesUsedIn", r"над потерпілим чи його (близькими родичами)", ("близькими родичами",), (189,)),
]
# (name, wording on the softened line, the lines that must have it and no other)
GUARDS = [
    ("sanctionsWithArrest", r"\bарештом на строк\b", [3321, 3924, 5463, 8031, 8967, 8973, 10179, 11373, 11565]),
    ("article4361Named", r"\b436 1\b", [2751, 12054]),
    ("nationalSecurityRange", r"статтями 109 114 2\b", [1170]),
    ("sibling3451", r"\b345 1\b", [9534]),
    ("sibling3471", r"\b347 1\b", [9561, 9609]),
    ("sibling3481", r"\b348 1\b", [9561, 9639]),
    ("sibling3491", r"\b349 1\b", [9663]),
    ("symbolsSanctions", r"^кара\S+ обмеженням волі на строк до п.?яти років або позбавленням волі на той самий строк з конфіскацією майна або без такої$", [3207, 12060, 12084]),
]

EXPECTED_COUNTS = {'reference': 745, 'selfReference': 553, 'pin': 74}
EXPECTED_TALLIES = {'byKind': {'article': 196, 'bareArticle': 335, 'other': 68, 'part': 110, 'point': 36},
 'notInForce': [],
 'anchorMissing': [],
 'anchorElsewhere': [],
 'partElsewhere': [],
 'selfChecked': 553,
 'selfMissing': [],
 'duplicatePoints': []}

EXTRA_LEAN = [
    "/-- The lines of the text whose sanction names arrest. -/",
    "def sanctionsWithArrest : List Nat := [3321, 3924, 5463, 8031, 8967, 8973, 10179, 11373, 11565]",
    "",
    "/-- Article 60 defines arrest as holding a convicted serviceman. Seven of the nine sanctions",
    "that name arrest stand before the chapter on military offences. -/",
    "theorem arrest_outside_the_military_chapter :",
    "    (sanctionsWithArrest.filter (fun l => militaryChapterOpens.all (fun c => decide (l < c)))).length = 7 := by",
    "  decide",
    "",
    "/-- Two notes define «значний розмір» for article 232-2: thirty thousand and five hundred. -/",
    "theorem two_thresholds_for_one_article : significantInNote2222 = [30000] ∧ significantInNote2322 = [500] := by",
    "  decide",
    "",
    "/-- Article 96-9 names article 436-1; point 4 of article 96-3 goes from 436 to 437. -/",
    "theorem liquidation_names_an_article_outside_the_grounds :",
    "    liquidationNames.all (fun a => !groundsPointFour.contains a) = true := by",
    "  decide",
    "",
    "/-- Article 232-3: both bounds of the fine of part four (organised group) are below part three. -/",
    "theorem organised_group_is_fined_less :",
    "    (energyPartFourFine.zip energyPartThreeFine).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- Article 248: the highest fine of part two (an official) is below the lowest fine of part one. -/",
    "theorem official_is_fined_less : huntingPartTwoFine.getLast? = some 400 ∧ huntingPartOneFine.head? = some 1000 ∧ 400 < 1000 := by",
    "  decide",
    "",
    "/-- Article 421: the special period has a lower bound of three years; martial law has none. -/",
    "theorem martial_law_has_no_lower_bound : specialPeriodYears = [3, 5] ∧ martialLawYears = [5] := by",
    "  decide",
    "",
    "/-- Article 22 lists articles 347, 348, 349; their siblings 345-1, 347-1, 348-1, 349-1 are",
    "named nowhere in it (a guard of the builder pins the lines that name them). -/",
    "theorem young_offenders_list_has_the_three : youngOffendersArticles = [348, 349, 347] := by",
    "  decide",
    "",
    "/-- The additional fine of a plea deal has three brackets, all for a «злочин»; none for a",
    "misdemeanor. -/",
    "theorem plea_fine_has_three_brackets : pleaFineFirst ++ pleaFineSecond ++ pleaFineThird = [1, 2, 3] := by",
    "  decide",
    "",
    "/-- Sanctions with confiscation for an offence punished by up to five years, in the chapter",
    "that opens after the chapters article 59 names. -/",
    "theorem confiscation_for_a_lesser_offence : symbolsSanction = [5] ∧ confiscationRule = [59] := by",
    "  decide",
    "",
    "/-- The definition of extortion names four articles; article 369-2 uses the term and is not one. -/",
    "theorem extortion_is_used_outside_its_definition :",
    "    influenceWithExtortion.all (fun a => !extortionDefinedFor.contains a) = true := by",
    "  decide",
    "",
    "/-- Two more terms used in an article the definition does not name: «уразливий стан» in",
    "article 258-1, «особливо великі розміри» in article 399. -/",
    "theorem terms_used_outside_their_definitions :",
    "    vulnerableStateUsedIn.all (fun a => !vulnerableStateDefinedFor.contains a) = true ∧",
    "      especiallyLargeUsedIn.all (fun a => !especiallyLargeDefinedFor.contains a) = true := by",
    "  decide",
    "",
    "/-- The note to article 201-2 names one set of things for the first threshold and another",
    "for the second. -/",
    "theorem aid_note_thresholds : aidNoteObjects = [350, 1000] := by",
    "  decide",
    "",
    "/-- Article 435 opens both parts with the same act; the sanctions differ. -/",
    "theorem same_act_in_two_parts : emblemInPartOne = emblemInPartTwo ∧ emblemPartOneSanction = emblemPartTwoSanction := by",
    "  decide",
    "",
    "/-- One sanction of article 360 names restriction of liberty twice, with two upper terms. -/",
    "theorem one_penalty_two_terms : restrictionNamedTwice = [3, 2] := by",
    "  decide",
    "",
    "/-- The same monument stands in parts two and three of article 297; part three is heavier. -/",
    "theorem monument_is_in_both_parts :",
    "    monumentInPartTwo = monumentInPartThree ∧ (monumentPartTwoYears.zip monumentPartThreeYears).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- «Злочинний вплив» and «неправомірна вигода» are used in articles their definitions do not name. -/",
    "theorem two_more_terms_outside_their_definitions :",
    "    (influenceInGathering ++ influenceInTerrorFinancing).all (fun a => !influenceDefinedFor.contains a) = true ∧",
    "      benefitInSportArticle.all (fun a => !benefitDefinedFor.contains a) = true := by",
    "  decide",
    "",
    "/-- The forgery by a notary or registrar has a fine cap lower than the plain forgery. -/",
    "theorem special_subject_has_a_lower_cap :",
    "    (officialForgeryFineCap.zip forgeryFineCap).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- Wordings of the linear read of the second half of the Code. -/",
    "theorem linear_read_second_half :",
    "    finalProvisionRefersTo = [102, 2] ∧ releaseNamesActs = [4] ∧ partOneNamesActs = [1] ∧ authorisedPersonsFirst = [3680500] ∧",
    "      authorisedPersonsSecond = [3690200] ∧ weaponsPartOneObjects = [1] ∧ weaponsRobberyObjects = [3] ∧ vulnerableStateAlsoUsedIn = [3010200] := by",
    "  decide",
    "",
    "/-- Article 72: a day of imprisonment is two days of restriction of liberty and three days of",
    "corrective work; yet a day of restriction of liberty is also three days of corrective work,",
    "and eight hours of community work answer both a day of imprisonment and a day of restriction. -/",
    "theorem conversion_ratios_do_not_agree :",
    "    (restrictionPerPrisonDay.zip correctivePerRestrictionDay).all (fun p => decide (p.1 * p.2 ≠ 3)) = true ∧",
    "      correctivePerPrisonDay = [3] ∧ communityHoursPerPrisonDay = communityHoursPerRestrictionDay ∧ restrictionPerPrisonDay = [2] := by",
    "  decide",
    "",
    "/-- A minor's limitation period for a non-grave crime is longer than an adult's shortest one. -/",
    "theorem minor_waits_longer :",
    "    (adultLimitationYears.zip minorLimitationYears).all (fun p => decide (p.1 < p.2)) = true := by",
    "  decide",
    "",
    "/-- The aggravating circumstance cites part three of article 28, which is the organised group. -/",
    "theorem conspiracy_cites_the_organised_group :",
    "    organisedGroupPart.all (conspiracyRefersTo.contains ·) = true := by",
    "  decide",
    "",
    "/-- Wordings of the linear read of the first half of the Code. -/",
    "theorem linear_read_first_half :",
    "    arrestPerPrisonDay = [1] ∧ restrictionNotAppliedTo = [14] ∧ releaseFromRestrictionOf = [7] ∧ enforcementBracketOne = [1] ∧",
    "      enforcementBracketTwo = [2] ∧ battalionInLadder = [10] ∧ fundsOfWhat = [2] ∧ noteDefinesFundsOf = [9] ∧",
    "      closeRelativesUsedIn.all (fun a => !closeRelativesDefinedFor.contains a) = true := by",
    "  decide",
    "",
]


ANCHOR_RE = re.compile(r'^<a id="n(\d+)"></a>\s*$')
INNER_RE = re.compile(r"\[([^\]]*)\]\(#n(\d+)\)")
STRUCK_NOTE_RE = re.compile(r"^> \{Стат(?:тю|ті|тя) (\d+(?:\s*-\s*\d+)*) (?:виключено|втратила чинність)")
STRUCK_TITLE_RE = re.compile(r"виключено|втратил[аи] чинність")
ARTICLE_IN_TEXT_RE = re.compile(r"стат\S+ (\d+(?:-\d+)*)")
BARE_RE = re.compile(r"^\d+(?:-\d+)*$")
PART_WORD_RE = re.compile(r"^(?:частин|пункт|підпункт|абзац|реченн)")
PART_NAMED_RE = re.compile(r"частин\S* ([а-яіїєґ']+)")
PART_AT_RE = re.compile(r"^(\d+)\\?\. ")
POINT_LABEL_RE = re.compile(r"^(\d+(?:-\d+)?)\\?\) ")
POINT_AT_RE = re.compile(r"^(?:\d+(?:-\d+)?\\?\)|[а-яіїєґ](?:-\d+)?\\?\)|\\?- |\*\*примітк|примітк)", re.I)
ORDINALS = {
    "перш": 1, "друг": 2, "трет": 3, "четверт": 4, "п'ят": 5, "шост": 6, "сьом": 7, "восьм": 8,
    "дев'ят": 9, "десят": 10, "одинадцят": 11, "дванадцят": 12, "тринадцят": 13, "чотирнадцят": 14,
    "п'ятнадцят": 15, "шістнадцят": 16, "сімнадцят": 17, "вісімнадцят": 18, "дев'ятнадцят": 19, "двадцят": 20,
}


def ordinal_of(word: str) -> int | None:
    for stem in sorted(ORDINALS, key=len, reverse=True):
        if word.startswith(stem) and len(word) - len(stem) <= 3:
            return ORDINALS[stem]
    return None


def lowered(text: str) -> str:
    text = text.replace("’", "'").replace("‘", "'").replace("ʼ", "'").replace("`", "'").replace("\\", "")
    return re.sub(r"\s+", " ", text).strip().lower()


def split_token(token: str, known: set) -> tuple | None:
    """«41-1» is an article, «39-41» is a run of articles: the headings decide. None: neither."""
    whole = tuple(int(piece) for piece in token.split("-"))
    if whole in known:
        return whole, whole
    runs = [(whole[:cut], whole[cut:]) for cut in range(1, len(whole))]
    runs = [(a, b) for a, b in runs if a in known and b in known and a < b]
    if len(runs) == 1:
        return runs[0]
    return None


def walk_references(lines: list[str], title_on_next_line: bool, body_notes: frozenset = frozenset()) -> dict:
    """Every link of the text to an anchor of the same text: the article and the part its words
    name, and the article and the part its anchor stands in.

    A part is the number a paragraph starts with («2. …»). In an article that numbers no
    paragraph, it is the count of paragraphs, without the points of a list and without notes."""
    headings: list[dict] = []
    anchors: dict[int, dict] = {}
    links: list[dict] = []
    struck_notes: set = set()
    article: dict | None = None
    seen: dict = defaultdict(int)
    pending: list[int] = []
    skip_title = False
    struck_block = False
    self_refs: list[dict] = []
    duplicates: list[dict] = []
    for line_no, line in enumerate(lines, 1):
        opening = "/\\*" in line
        closing = "\\*/" in line
        inside = struck_block or opening
        struck_block = inside and not closing
        anchor = ANCHOR_RE.match(line)
        if anchor:
            pending.append(int(anchor.group(1)))
            continue
        if not line.strip():
            continue
        heading = HEADING_RE.match(line)
        note = line.lstrip().startswith(">") and line_no not in body_notes
        text = line.lstrip("> ") if line_no in body_notes else line
        if heading:
            key = parse_key(heading.group(1))
            seen[key] += 1
            title = heading.group(2).strip()
            article = {
                "key": key, "code": code_of(key), "line": line_no, "headingOrdinal": seen[key],
                "excluded": bool(STRUCK_TITLE_RE.search(title.lower())),
                "numbered": False, "paragraphs": 0, "part": 0, "anchors": [],
                "points": defaultdict(set), "pending": [], "list": set(),
            }
            headings.append(article)
            skip_title = title_on_next_line and not title
            if title and not title_on_next_line:
                article["paragraphs"] = 1
                article["part"] = 1
        elif SECTION_RE.match(line):
            article = None
        struck = STRUCK_NOTE_RE.match(line)
        if struck:
            struck_notes.add(parse_key(struck.group(1)))
        if article is not None and not heading and not note and not inside:
            if skip_title:
                skip_title = False
            else:
                numbered = PART_AT_RE.match(text)
                if numbered:
                    article["numbered"] = True
                    article["part"] = int(numbered.group(1))
                elif not POINT_AT_RE.match(lowered(text)):
                    article["paragraphs"] += 1
                    if not article["numbered"]:
                        article["part"] = article["paragraphs"]
                label = POINT_LABEL_RE.match(text)
                if label and label.group(1) == "1":
                    article["list"] = set()
                if label:
                    if label.group(1) in article["list"]:
                        duplicates.append({"line": line_no, "article": article["code"], "part": article["part"], "point": label.group(1)})
                    article["points"][article["part"]].add(label.group(1))
                    article["list"].add(label.group(1))
                article["pending"].append((line_no, article["part"], lowered(INNER_RE.sub(r"\1", text))))
        for number in pending:
            if number in anchors:
                raise ParseError(f"line {line_no}: anchor n{number} twice")
            anchors[number] = {
                "line": line_no,
                "code": article["code"] if article else 0,
                "kind": "heading" if heading else "note" if note else "body",
                "struck": code_of(parse_key(struck.group(1))) if struck else 0,
                "part": article["part"] if article and not note else 0,
                "article": article,
            }
        pending = []
        if note or heading or inside:
            continue
        for found in INNER_RE.finditer(line):
            links.append({"line": line_no, "from": article["code"] if article else 0, "text": found.group(1), "anchor": int(found.group(2))})
    in_force = {h["key"] for h in headings if not h["excluded"]}
    known = {h["key"] for h in headings}
    references = [reference_of(link, anchors, known, in_force, struck_notes) for link in links]
    by_key = {h["key"]: h for h in headings if not h["excluded"]}
    for h in headings:
        for line_no, part, text in h["pending"]:
            if h["numbered"]:
                self_refs.extend(self_references(h, line_no, part, text))
            self_refs.extend(cross_references(h, line_no, text, by_key))
    for h in headings:
        h["parts"] = sorted(k for k in h["points"] if k) if h["numbered"] else []
        del h["anchors"], h["part"], h["points"], h["pending"], h["list"]
    return {
        "headings": headings, "struckNotes": sorted(code_of(k) for k in struck_notes),
        "references": references, "selfReferences": self_refs, "duplicatePoints": duplicates,
    }


ORD = "(?:" + "|".join(sorted(ORDINALS, key=len, reverse=True)) + r")[а-яіїєґ']{0,3}"
SELF_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) цієї статті")
SELF_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) (?:частини (" + ORD + r") цієї статті|цієї частини)")


def self_references(article: dict, line_no: int, part: int, text: str) -> list[dict]:
    """«частиною другою цієї статті», «пунктом 2 частини першої цієї статті», «пунктами 1, 4 цієї
    частини»: does the article have that part, does the part have that point."""
    found: list[dict] = []
    parts = {k for k in article["points"] if k} | {p for _, p, _ in article["pending"] if p}
    for match in SELF_PARTS_RE.finditer(text):
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "part", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in SELF_POINTS_RE.finditer(text):
        target = ordinal_of(match.group(2)) if match.group(2) else part
        labels = article["points"].get(target or 0, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "point", "part": target or 0,
                              "point": label, "exists": label in labels})
    return found


CROSS_PARTS_RE = re.compile(r"частин[а-яіїє]* ((?:" + ORD + r"(?:, | і | та | або | - )?)+) статті (\d+(?:-\d+)*) цього кодексу")
CROSS_POINTS_RE = re.compile(r"пункт[а-яіїє]* ((?:\d+(?:-\d+)?(?:, | і | та | або | - )?)+) частини (" + ORD + r") статті (\d+(?:-\d+)*) цього кодексу")


def cross_references(article: dict, line_no: int, text: str, by_key: dict) -> list[dict]:
    """«частиною третьою статті 545 цього Кодексу», «пунктом 5 частини шостої статті 100 цього
    Кодексу»: does the article named have that part, does the part have that point. Only for
    an article in force that numbers its parts."""
    found: list[dict] = []
    for match in CROSS_PARTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(2).split("-")))
        if not target or not target["numbered"]:
            continue
        parts = {k for k in target["points"] if k} | {p for _, p, _ in target["pending"] if p}
        for word in re.split(r", | і | та | або | - ", match.group(1).strip()):
            number = ordinal_of(word)
            found.append({"line": line_no, "article": article["code"], "kind": "crossPart", "part": number or 0,
                          "point": "", "exists": bool(number) and number in parts})
    for match in CROSS_POINTS_RE.finditer(text):
        target = by_key.get(tuple(int(piece) for piece in match.group(3).split("-")))
        if not target or not target["numbered"]:
            continue
        number = ordinal_of(match.group(2)) or 0
        labels = target["points"].get(number, set())
        for piece in re.split(r", | і | та | або ", match.group(1).strip()):
            for label in resolve_labels(piece.strip(), labels):
                found.append({"line": line_no, "article": article["code"], "kind": "crossPoint", "part": number,
                              "point": label, "exists": label in labels})
    return found


def resolve_labels(piece: str, labels: set) -> list[str]:
    """«4-1» is a point if the part has it; otherwise «1-3» is a run and its two ends are checked."""
    piece = piece.replace(" - ", "-")
    if piece in labels or "-" not in piece:
        return [piece]
    ends = piece.split("-")
    if len(ends) == 2 and int(ends[0]) < int(ends[1]):
        return ends
    return [piece]


def reference_of(link: dict, anchors: dict, known: set, in_force: set, struck_notes: set) -> dict:
    plain = lowered(link["text"])
    at = anchors.get(link["anchor"])
    record = {
        "line": link["line"], "from": link["from"], "text": link["text"], "anchor": link["anchor"],
        "kind": "other", "named": 0, "namedHigh": 0, "state": "none",
        "anchorLine": at["line"] if at else 0, "anchorAt": at["code"] if at else 0,
        "anchorKind": at["kind"] if at else "missing", "anchorStruck": at["struck"] if at else 0,
        "partNamed": 0, "partAt": at["part"] if at else 0,
        "partsNumbered": bool(at and at["article"] and at["article"]["numbered"]),
    }
    token = None
    in_text = ARTICLE_IN_TEXT_RE.findall(plain.replace(" - ", "-"))
    bare = plain.replace(" ", "")
    if len(in_text) == 1:
        record["kind"], token = "article", in_text[0]
    elif len(in_text) > 1:
        record["kind"] = "several"
    elif BARE_RE.match(bare):
        if at and (at["kind"] == "heading" or at["struck"]):
            record["kind"], token = "bareArticle", bare
        else:
            record["kind"] = "point"
    elif PART_WORD_RE.match(plain):
        record["kind"] = "part"
    if token is not None:
        whole = tuple(int(piece) for piece in token.split("-"))
        run = split_token(token, known | struck_notes)
        lo, hi = run if run else (whole, whole)
        if len(lo) > 3 or len(hi) > 3:
            raise ParseError(f"line {link['line']}: article token {token}")
        record["named"], record["namedHigh"] = code_of(lo), code_of(hi)
        states = ["inForce" if k in in_force else "excluded" if (k in known or k in struck_notes) else "absent" for k in (lo, hi)]
        record["state"] = states[0] if states[0] != "inForce" else states[1]
    named_parts = PART_NAMED_RE.findall(plain)
    before_article = plain.split("стат")[0]
    if len(named_parts) == 1 and plain.startswith("частин") and not re.search(r"\d| - |,| і | та ", before_article):
        record["partNamed"] = ordinal_of(named_parts[0]) or 0
    return record


def reference_tallies(references: list[dict], self_refs: list[dict], duplicates: list[dict]) -> dict:
    by_kind: dict[str, int] = defaultdict(int)
    for r in references:
        by_kind[r["kind"]] += 1
    numbered = [r for r in references if r["kind"] in ("article", "bareArticle")]
    return {
        "byKind": dict(sorted(by_kind.items())),
        "notInForce": [[r["line"], r["named"] if r["named"] == r["namedHigh"] or r["state"] != "inForce" else r["namedHigh"]] for r in numbered if r["state"] != "inForce"],
        "anchorMissing": [r["line"] for r in references if r["anchorKind"] == "missing"],
        "anchorElsewhere": [[r["line"], r["named"], r["anchorAt"]] for r in numbered
                            if r["state"] == "inForce" and r["anchorKind"] != "missing" and r["anchorAt"] != r["named"]],
        "partElsewhere": [[r["line"], r["partNamed"], r["partAt"]] for r in references
                          if r["partNamed"] and r["partAt"] and r["anchorKind"] == "body" and r["partNamed"] != r["partAt"]
                          and r["kind"] in ("part", "article") and (r["kind"] == "part" or r["anchorAt"] == r["named"])],
        "selfChecked": len(self_refs),
        "selfMissing": [[r["line"], r["part"], r["point"]] for r in self_refs if not r["exists"]],
        "duplicatePoints": [[r["line"], r["point"]] for r in duplicates],
    }


class ParseError(ValueError):
    pass


def parse_key(raw: str) -> tuple[int, ...]:
    parts = tuple(int(piece) for piece in re.split(r"\s*-\s*", raw) if piece)
    if not parts or len(parts) > 3 or any(part <= 0 for part in parts):
        raise ParseError(f"article key: {raw}")
    return parts


def code_of(key: tuple[int, ...]) -> int:
    a = key[0]
    b = key[1] if len(key) > 1 else 0
    c = key[2] if len(key) > 2 else 0
    if b >= 100 or c >= 100:
        raise ParseError(f"article key does not fit the code: {key}")
    return a * 10000 + b * 100 + c


def soften(line: str) -> str:
    text = (
        line.replace("’", "'")
        .replace("‘", "'")
        .replace("ʼ", "'")
        .replace("`", "'")
    )
    text = LINK_RE.sub(r"\1", text)
    text = re.sub(r"<[^>]+>", " ", text)
    text = text.replace("\\", "")
    text = text.lower()
    text = re.sub(r"[^0-9a-zа-яіїєґ'\s]", " ", text)
    return re.sub(r"\s+", " ", text).strip()


def git_head(path: Path) -> str:
    result = subprocess.run(
        ["git", "-C", str(path), "rev-parse", "HEAD"], check=True, capture_output=True, text=True
    )
    return result.stdout.strip()


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def number_pins(lines: list[str]) -> list[dict]:
    """Pinned wordings: the softened line must match, and the words it captures must be the pinned ones."""
    found: list[dict] = []
    for line_no, name, wording, words, values in PINS:
        soft = soften(lines[line_no - 1])
        match = re.search(wording, soft)
        if not match:
            raise ParseError(f"line {line_no}: {name} is worded differently: {soft}")
        if list(match.groups()) != list(words):
            raise ParseError(f"line {line_no}: {name} captured {match.groups()}")
        found.append({"line": line_no, "name": name, "words": list(words), "values": list(values)})
    return found


def check_guards(lines: list[str]) -> list[dict]:
    """A wording that must stand on exactly the pinned lines of the text, notes aside."""
    found: list[dict] = []
    for name, wording, expected in GUARDS:
        hits = [n for n, line in enumerate(lines, 1) if not line.lstrip().startswith(">") and re.search(wording, soften(line))]
        if hits != list(expected):
            raise ParseError(f"guard {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def check_blocks(lines: list[str]) -> list[dict]:
    """The body lines between two lines of the text, notes and anchors aside, are exactly the pinned ones."""
    found: list[dict] = []
    for name, first, last, expected in globals().get("BLOCKS", []):
        hits = [
            n for n in range(first, last + 1)
            if lines[n - 1].strip() and not lines[n - 1].lstrip().startswith(">") and not ANCHOR_RE.match(lines[n - 1])
        ]
        if hits != list(expected):
            raise ParseError(f"block {name}: lines {hits}")
        found.append({"name": name, "lines": hits})
    return found


def tallies(data: dict) -> dict:
    return reference_tallies(data["references"], data["selfReferences"], data["duplicatePoints"])


def check_corpus(data: dict) -> None:
    if data["counts"] != EXPECTED_COUNTS:
        raise ParseError(f"counts changed: {data['counts']}")
    if data["tallies"] != EXPECTED_TALLIES:
        raise ParseError(f"tallies changed: {data['tallies']}")


def self_test() -> None:
    known = {(41,), (41, 1), (39,)}
    assert split_token("41-1", known) == ((41, 1), (41, 1))
    assert split_token("39-41", known) == ((39,), (41,))
    assert split_token("7-9", known) is None
    assert ordinal_of("третьою") == 3 and ordinal_of("дванадцятій") == 12 and ordinal_of("цієї") is None
    text = [
        "###### Стаття 1. Перша",
        '<a id="n1"></a>',
        "1\\. Частина перша.",
        '<a id="n2"></a>',
        "2\\. Частина друга, [частиною першою](#n2) цієї статті, [статті 3](#n9), пунктом 2 частини першої цієї статті.",
        '<a id="n9"></a>',
        "> {Статтю 3 виключено на підставі Закону}",
    ]
    walked = walk_references(text, True)
    first, second = walked["references"]
    assert (first["partNamed"], first["partAt"]) == (1, 2)
    assert (second["named"], second["state"], second["anchorStruck"]) == (30000, "excluded", 30000)
    assert [(r["kind"], r["exists"]) for r in walked["selfReferences"]] == [("part", True), ("part", True), ("point", False)]


STATE = {"inForce": "inForce", "excluded": "excluded", "absent": "absent", "none": "none"}


def lean_bool(value: bool) -> str:
    return "true" if value else "false"


def lean_list(values: list) -> str:
    return "[" + ", ".join(str(v) for v in values) + "]"


def lean_pairs(values: list) -> str:
    return "[" + ", ".join("(" + ", ".join(str(x) for x in v) + ")" for v in values) + "]"


def emit_lean(data: dict) -> str:
    t = data["tallies"]
    missing = [[line, part] for line, part, _ in t["selfMissing"]]
    lines = [
        f"import {LIB}.Basic",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 100000",
        "",
        f"namespace {LIB}.Generated",
        "",
        f"open {LIB}",
        "",
        f"/- Corpus commit `{data['corpusCommit']}`. -/",
        "",
        "/-- Every link of the text to an anchor of the same text. `named`: the article the words of",
        "the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands",
        "in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/",
        "def references : List Ref := [",
        *[
            f"  {{ line := {r['line']}, source := {r['from']}, kind := .{r['kind']}, named := {r['named']}, "
            f"state := .{r['state']}, anchorAt := {r['anchorAt']}, anchorBody := {lean_bool(r['anchorKind'] == 'body')}, "
            f"partNamed := {r['partNamed']}, partAt := {r['partAt']}, counted := {lean_bool(not r['partsNumbered'])} }},"
            for r in data["references"]
        ],
        "]",
        "",
        "/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї",
        "частини», and the same about another article («… статті N цього Кодексу», `other`), where",
        "the article spoken of numbers its parts: does the part, or the point, exist. -/",
        "def selfReferences : List SelfRef := [",
        *[
            f"  {{ line := {r['line']}, article := {r['article']}, part := {r['part']}, point := {lean_bool(r['kind'] in ('point', 'crossPoint'))}, other := {lean_bool(r['kind'].startswith('cross'))}, "
            f"found := {lean_bool(r['exists'])} }},"
            for r in data["selfReferences"]
        ],
        "]",
        "",
        "/-- Lines where a part has a second point with a number it already has. -/",
        f"def duplicatePoints : List Nat := {lean_list([line for line, _ in t['duplicatePoints']])}",
        "",
        *[
            x
            for pin in data["pins"]
            for x in (f"/-- Line {pin['line']}: {' / '.join(pin['words'])}. -/", f"def {pin['name']} : List Nat := {lean_list(pin['values'])}")
        ],
        *([""] if data["pins"] else []),
        f"theorem reference_count : references.length = {len(data['references'])} := rfl",
        f"theorem self_reference_count : selfReferences.length = {len(data['selfReferences'])} := rfl",
        "",
        "/-- Links whose words name an article that is not in force: the line and the article. -/",
        "theorem named_articles_not_in_force :",
        "    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =",
        f"      {lean_pairs(t['notInForce'])} := by",
        "  decide",
        "",
        "/-- Links whose words name an article in force while the anchor stands in another article. -/",
        "theorem anchors_in_another_article :",
        "    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =",
        f"      {lean_pairs(t['anchorElsewhere'])} := by",
        "  decide",
        "",
        "/-- Links whose words name one part while the anchor stands in another: the line, the part",
        "named, the part the anchor stands in. Only articles that number their parts. -/",
        "theorem parts_elsewhere :",
        "    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =",
        f"      {lean_pairs([x for x, r in zip(t['partElsewhere'], data['partElsewhereCounted']) if not r])} := by",
        "  decide",
        "",
        "/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/",
        "theorem parts_elsewhere_by_count :",
        "    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =",
        f"      {sum(1 for r in data['partElsewhereCounted'] if r)} := by",
        "  decide",
        "",
        "/-- Self-references to a part or a point the article does not have: the line and the part. -/",
        "theorem self_references_missing :",
        "    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =",
        f"      {lean_pairs(missing)} := by",
        "  decide",
        "",
        *EXTRA_LEAN,
        f"end {LIB}.Generated",
        "",
    ]
    return "\n".join(lines)


def build(corpus: Path, skeleton: Path) -> dict:
    self_test()
    if git_head(corpus) != CORPUS_COMMIT:
        raise SystemExit("source-of-truth HEAD is not the pinned commit")
    if git_head(skeleton) != SKELETON_COMMIT:
        raise SystemExit("skeleton HEAD is not the pinned commit")
    act = corpus / "acts" / ACT_DIR
    meta = json.loads((act / "meta.json").read_text(encoding="utf-8"))
    if sha256(act / "source.htm") != SOURCE_SHA256 or meta["sha256"] != SOURCE_SHA256:
        raise SystemExit("source.htm hash does not match the pin")
    if meta["nreg"] != NREG or meta["edition_date"] != EDITION_DATE:
        raise SystemExit("meta.json does not match the pin")
    text_path = act / "text.md"
    lines = text_path.read_text(encoding="utf-8").splitlines()
    parsed = walk_references(lines, TITLE_ON_NEXT_LINE, BODY_NOTES)
    if len(parsed["headings"]) != EXPECTED_ARTICLES:
        raise ParseError(f"heading count {len(parsed['headings'])}")
    check_headings_against_skeleton(parsed["headings"], skeleton)
    for r in parsed["references"]:
        del r["text"]
    data = {
        "corpusCommit": CORPUS_COMMIT,
        "skeletonCommit": SKELETON_COMMIT,
        "nreg": NREG,
        "editionDate": EDITION_DATE,
        "sourceSha256": SOURCE_SHA256,
        "textSha256": sha256(text_path),
        "articleCount": len(parsed["headings"]),
        "struckNotes": parsed["struckNotes"],
        "references": parsed["references"],
        "selfReferences": parsed["selfReferences"],
        "duplicatePoints": parsed["duplicatePoints"],
        "pins": number_pins(lines),
        "guards": check_guards(lines),
        "blocks": check_blocks(lines),
    }
    data["counts"] = {
        "reference": len(data["references"]),
        "selfReference": len(data["selfReferences"]),
        "pin": len(data["pins"]),
    }
    data["tallies"] = tallies(data)
    by_line = defaultdict(list)
    for r in data["references"]:
        by_line[r["line"]].append(r)
    data["partElsewhereCounted"] = [
        next(not r["partsNumbered"] for r in by_line[line] if r["partNamed"] == named and r["partAt"] == at)
        for line, named, at in data["tallies"]["partElsewhere"]
    ]
    check_corpus(data)
    return data


def check_headings_against_skeleton(headings: list[dict], skeleton: Path) -> None:
    """The headings of the text are the articles of the skeleton, in order, with the same codes."""
    saved = json.loads((skeleton / "data" / "skeleton.json").read_text(encoding="utf-8"))
    act = next(item for item in saved["acts"] if item["slug"] == SKELETON_SLUG)
    if act["lean"] != SKELETON_LEAN or [a["code"] for a in act["articles"]] != [h["code"] for h in headings]:
        raise ParseError("the headings are not the articles of the skeleton")


def write_outputs(data: dict) -> None:
    data_path = ROOT / "data" / "references.json"
    lean_path = ROOT / LIB / "Generated.lean"
    data_path.parent.mkdir(parents=True, exist_ok=True)
    data_path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lean_path.write_text(emit_lean(data), encoding="utf-8")


def main() -> None:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_CORPUS
    skeleton = Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_SKELETON
    data = build(corpus, skeleton)
    write_outputs(data)
    print(data["counts"])
    print(data["tallies"])


if __name__ == "__main__":
    main()
