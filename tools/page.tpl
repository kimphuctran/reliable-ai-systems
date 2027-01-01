<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>@@TOPIC@@ · Book labs · Kim Phuc Tran</title>
<meta name="description" content="@@QUESTION@@ An interactive companion to @@NAME@@">
<style>
*{box-sizing:border-box}
:root{--subheading:#226E93;--ink:#142d3b;--acc:#006e67;--ground:#f7f5ef;--soft:#526569;--line:#d5dad6;--gold:#ffcf80;--terra:#ad4a2a}
body{margin:0;color:var(--ink);background:var(--ground);font:16px/1.5 system-ui,-apple-system,'Segoe UI',sans-serif}
button,select,input{font:inherit;color:inherit;cursor:pointer;accent-color:var(--acc)}
button,select{border:1px solid #b6c4c0;background:white;font-size:14px;padding:8px 13px;border-radius:6px}
button:hover,select:hover{border-color:var(--acc);background:#eff8f5}
a{color:var(--acc);text-underline-offset:4px}a:hover{text-decoration-thickness:2px}
:focus-visible{outline:3px solid #cc7e2b;outline-offset:3px}
.wrap{width:min(1180px,91%);margin:auto}
header{background:var(--ink);color:#fffdf6;border-top:4px solid #7fd0bf}
nav,.line,.actions,.pills,footer{display:flex;align-items:center;gap:12px;flex-wrap:wrap}
nav,.line,footer{justify-content:space-between}
nav{min-height:60px;border-bottom:1px solid #44616d;font-size:14px;padding:12px 0}
nav a,.book a{color:inherit;text-decoration:none}
nav a:hover,.book a:hover{text-decoration:underline}
nav strong{font:600 19px Georgia,serif}nav .actions{gap:20px}
.hero{display:grid;grid-template-columns:1.55fr 1fr;gap:6%;padding:33px 0 36px;align-items:center}
.kicker{font-weight:680;letter-spacing:1.7px;font-size:11px;text-transform:uppercase;color:var(--subheading)}
.hero .kicker{color:#97decf}
h1,h2,p{margin:0}
h1{font:normal clamp(33px,3.55vw,52px)/1.07 Georgia,'Times New Roman',serif;letter-spacing:-.9px;margin:9px 0 0;text-wrap:balance}
.book{border-left:2px solid var(--gold);padding-left:21px}
.book a{display:block;font:normal 20px/1.25 Georgia,serif;margin:7px 0 9px}
.book p{font-size:13px;color:#d4e5e9}
.book .kicker{color:var(--gold);letter-spacing:1.1px}
.intro{font-size:16px;color:#324d56;padding:16px 0;max-width:1060px}
.intro strong{font-size:14px;color:var(--subheading);margin-right:5px}
.intro .purpose{color:var(--ink);font-weight:550}
.grid{display:grid;grid-template-columns:325px minmax(0,1fr);align-items:start;gap:22px}
.panel,details{border:1px solid var(--line);border-radius:11px;background:#fff}
.panel{padding:21px 23px}
h2{color:var(--subheading);font:normal 25px/1.15 Georgia,serif;letter-spacing:-.3px}
#reset{border:none;background:none;text-decoration:underline;text-underline-offset:4px;padding:3px 0;color:var(--acc)}
.control{display:block;font-size:14px;font-weight:600;margin-top:19px;border-top:1px solid #e6e9e5;padding-top:16px}
.control output{font-size:16px;font-weight:700;color:var(--acc);font-variant-numeric:tabular-nums}
input[type=range]{width:100%;margin:12px 0 2px;height:20px;display:block}
.ends{font-size:11px;color:var(--soft);font-weight:500}
.pills{gap:5px;margin-top:10px}
.pills button{padding:6px 10px;font-size:13px}
.pills button[aria-pressed=true],.primary{background:var(--acc);border-color:var(--acc);color:white}
.primary:hover,.pills button[aria-pressed=true]:hover{background:#005750}
.prompt{background:#e5efea;border-radius:9px;padding:17px 20px;margin-top:15px}
.prompt p{font:normal 18px/1.4 Georgia,serif;margin-top:6px}
.rhead{margin-bottom:20px}.rhead h2{margin-top:5px}.rhead select{max-width:100%}
.bar{display:grid;grid-template-columns:minmax(108px,25%) 1fr 99px;gap:12px;align-items:center;font-size:14px;padding:8px 0;font-weight:560}
.bar .val{text-align:right;font-size:15px;font-variant-numeric:tabular-nums}
.track{background:#e8eeed;min-width:0;height:20px;border-radius:3px;position:relative}
.track i{display:block;height:100%;background:#167f77;border-radius:3px}
.bar.alt i{background:#30526b}
.bar.mark i{background:#ad4a2a}
.track em{position:absolute;height:calc(100% + 6px);top:-3px;border-left:2px solid #192327;box-shadow:0 0 0 1px #fff}
#readout{margin:16px -1px 14px;padding:14px 16px;font-size:15px;border-left:3px solid var(--acc);background:#eff6f2}
#notes{font-size:13px;color:var(--soft)}
#pinned{display:block;color:#264855;font-size:13px;line-height:1.4;margin-bottom:8px}
.actions{gap:9px}
.panel .actions{padding-top:17px;margin-top:16px;border-top:1px solid #e1e6e2}
details{margin-top:15px;overflow:hidden}
summary{color:var(--subheading);padding:14px 18px;cursor:pointer;font-size:14px;font-weight:650}
.scroll{overflow:auto;max-height:360px;margin:0 12px 14px}
table{width:100%;border-collapse:collapse;font-variant-numeric:tabular-nums;font-size:13px}
td,th{padding:8px 11px;text-align:right;border-bottom:1px solid var(--line);white-space:nowrap}td:first-child,th:first-child{text-align:left}
th{background:#edf4f2;position:sticky;top:0}
.run{padding:0 18px 17px;color:var(--soft);font-size:14px}
code{display:block;font-size:13px;white-space:pre-wrap;word-break:break-word;background:#142d3b;color:white;padding:13px;margin:10px 0;border-radius:5px}
footer{padding:24px 0 31px;margin-top:15px;color:var(--soft);font-size:13px}
@media(max-width:900px){.grid{grid-template-columns:270px minmax(0,1fr);gap:14px}.panel{padding:17px}.bar{grid-template-columns:108px 1fr 86px;gap:8px;font-size:13px}.bar .val{font-size:13px}.book a{font-size:18px}}
@media(max-width:735px){.hero,.grid{display:block}.hero{padding:22px 0}.book{margin:20px 0 0;padding-left:13px}.book a{font-size:17px}.intro{font-size:15px}.prompt{margin:12px 0}.prompt p{font-size:16px}nav{gap:8px;font-size:13px}nav strong{font-size:17px}nav .actions{gap:13px}.bar{grid-template-columns:92px 1fr 79px}.track{height:16px}.kicker{letter-spacing:1px}.pills{gap:8px}.panel{padding:16px}.book p{font-size:12px}}
@media(max-width:355px){.bar{grid-template-columns:82px 1fr 71px;gap:5px}.bar,.bar .val{font-size:12px}.wrap{width:94%}}

#language{font:500 14px/1.4 system-ui,sans-serif;color:var(--ink);border:1px solid #b6c4c0;background:#fff;border-radius:6px;padding:7px 10px;cursor:pointer;max-width:100%}
#language:focus-visible{outline:3px solid #cc7e2b;outline-offset:3px}

nav .actions{gap:10px 16px}
.bar>span, .hero, h2{overflow-wrap:anywhere}
.bar .val{white-space:nowrap}
.control label{column-gap:6px}
.rhead select{width:auto;text-overflow:ellipsis}
@media(max-width:735px){nav .actions{width:100%;gap:8px 13px}#language{margin-left:auto}}
@media(max-width:520px){.bar{grid-template-columns:1fr max-content;gap:6px 10px}.bar .track{grid-row:2;grid-column:1/-1}.bar .val{grid-column:2;grid-row:1}.rhead select{width:100%}.rhead select,.panel button{white-space:normal}}

.aims{display:grid;grid-template-columns:1fr 1.15fr 1fr;gap:22px;border-block:1px solid var(--line);margin:0 0 20px;padding:14px 0;font-size:14px;line-height:1.45;overflow-wrap:anywhere}
.aims>div+div{padding-left:22px;border-left:1px solid var(--line)}
.aims dt{font-weight:700;color:var(--subheading);margin-bottom:4px}
.aims dd{margin:0}
.aims details{background:none;border:0;box-shadow:none;padding:0;margin:6px 0 0;overflow:visible}
.aims summary{font-size:14px;font-weight:600;padding:3px 0;cursor:pointer}
.aims p{margin-top:5px}
@media(max-width:800px){.aims{grid-template-columns:1fr;gap:10px;padding:12px 0;margin-bottom:14px}.aims>div+div{padding:0;border:0}.aims dt{margin:0 5px 0 0}.aims dt,.aims dd{display:inline}.aims details{margin-top:3px}}
</style>
</head>
<body>
<header><div class="wrap">
<nav><a href="https://kimphuctran.github.io/book-labs/"><strong>Book labs</strong>　/　Kim Phuc Tran</a><div class="actions"><a href="https://kimphuctran.github.io/book-labs/">All books</a><a href="@@GIT@@">GitHub ↗</a><select id="language" aria-label="Language">
<option lang="en" value="en">English</option>
<option lang="fr" value="fr">Français</option>
<option lang="nl" value="nl">Nederlands</option>
<option lang="vi" value="vi">Tiếng Việt</option>
</select></div></nav>
<div class="hero"><div><div class="kicker">Lab @@NUM@@　 /　@@TOPIC@@</div><h1>@@QUESTION@@</h1></div>
<div class="book"><div class="kicker">@@PUB@@ · @@DATE@@</div><a lang="en" href="@@URL@@">@@NAME@@ ↗</a><p>@@CREDIT@@</p></div></div>
</div></header>
<main class="wrap">
<p class="intro"><strong>Purpose</strong> <span class="purpose">Decide which forecasting model to take to a new factory.</span> @@DESC@@</p>
<dl class="aims">
<div><dt>Learning objective</dt> <dd>Test how a change in cooling affects the accuracy of two temperature forecasts at a new site.</dd></div>
<div><dt>First comparison</dt> <dd>Keep site D at +12 °C. Pin the comparison at cooling factor 1, then try 1.5. Which model has the lower RMSE each time?
<details class="solution"><summary>Check your result</summary><p>At D, the heat model wins at 1 (0.182 vs 1.328 °C). At 1.5 the raw model wins (0.830 vs 1.491 °C).</p></details></dd></div>
<div><dt>Why it matters</dt> <dd>A model that handles warmer air can still lose accuracy when the machine sheds heat at a different rate.</dd></div>
</dl>
<div class="grid"><aside><div class="panel"><div class="line"><h2>Experiment</h2><button id="reset">Reset</button></div><div id="inputs"></div></div>
<div class="prompt"><div class="kicker">Try this</div><p>@@STUDY@@</p></div></aside>
<div>
<section class="panel"><div class="line rhead"><div><div class="kicker">Synthetic data</div><h2 id="heading">Comparison</h2></div><select id="measure" aria-label="Measure"></select></div>
<div id="pinned"></div><div id="bars"></div><p id="readout" role="status"></p><p id="notes"></p>
<div class="actions"><button id="pin">Pin comparison</button><button class="primary" id="export">Export CSV ↓</button><a href="@@EXERCISES@@" style="font-size:14px;margin-left:auto">Exercises ↗</a></div>
</section>
<details><summary>Inspect all values</summary><div class="scroll"><table id="values"></table></div></details>
<details><summary>Reproduce this setting in Python</summary><div class="run">Each setting uses the output of the accompanying Python script. Open a terminal in this book’s folder and run<code id="command"></code><a href="@@SRC@@">View the model</a> · <a href="@@GIT@@">Download instructions</a></div></details>
</div></div>
</main>
<footer class="wrap"><span>Independent teaching example · Synthetic results · Runs offline</span><a href="@@URL@@">@@PUB@@ · ISBN @@ISBN@@ ↗</a></footer>
<script>
'use strict';
const slug='@@SLUG@@', model=@@DATA@@;

// All translations are local so the saved HTML also works offline.
const strings={
  "Purpose": ["But de l’expérience","Mục đích","Doel van de proef"],
  "Decide which forecasting model to take to a new factory.": ["Choisir le modèle de prévision à utiliser dans une nouvelle usine.","Chọn mô hình dự báo cho một nhà máy mới.","Kies een voorspelmodel voor een nieuwe fabriek."],
  "Learning objective": ["Objectif pédagogique","Mục tiêu học tập","Leerdoel"],
  "First comparison": ["Première comparaison","So sánh đầu tiên","Eerste vergelijking"],
  "Why it matters": ["Enjeu pratique","Ý nghĩa thực tiễn","Waarom dit telt"],
  "Check your result": ["Vérifier le résultat","Đối chiếu kết quả","Controleer je uitkomst"],
  "Test how a change in cooling affects the accuracy of two temperature forecasts at a new site.": ["Évaluer l’effet d’un changement de refroidissement sur la précision de deux prévisions de température dans une nouvelle usine.","Đánh giá tác động của sự thay đổi tốc độ làm mát đến độ chính xác của hai mô hình dự báo nhiệt độ ở nhà máy mới.","Onderzoek hoe een andere koeling de nauwkeurigheid van twee temperatuurvoorspellingen in een nieuwe fabriek beïnvloedt."],
  "Keep site D at +12 °C. Pin the comparison at cooling factor 1, then try 1.5. Which model has the lower RMSE each time?": ["À D, gardez un écart de +12 °C. Fixez la référence avec un facteur de refroidissement de 1, puis essayez 1,5. Quel modèle minimise la RMSE dans chaque cas ?","Giữ mức tăng nhiệt độ ở D là 12 °C. Ghim kết quả khi hệ số làm mát bằng 1, rồi thử 1,5. Ở mỗi mức, mô hình nào có RMSE thấp hơn?","Houd het verschil bij D op +12 °C. Zet de vergelijking vast bij koelfactor 1 en kies daarna 1,5. Welk model heeft telkens de laagste RMSE?"],
  "A model that handles warmer air can still lose accuracy when the machine sheds heat at a different rate.": ["Un modèle qui s’adapte à un air plus chaud peut perdre en précision si la machine dissipe la chaleur à un autre rythme.","Mô hình có thể dự báo tốt khi không khí ấm lên nhưng kém chính xác khi tốc độ tản nhiệt của máy thay đổi.","Een model dat warmere lucht goed aankan, kan minder nauwkeurig worden als de machine anders afkoelt."],
  "At D, the heat model wins at 1 (0.182 vs 1.328 °C). At 1.5 the raw model wins (0.830 vs 1.491 °C).": ["À D, le modèle thermique est plus précis à 1 (0,182 contre 1,328 °C). À 1,5, le modèle sur données brutes l’emporte (0,830 contre 1,491 °C).","Ở D, mô hình nhiệt có sai số thấp hơn khi hệ số bằng 1 (0,182 so với 1,328 °C). Khi hệ số bằng 1,5, mô hình dữ liệu thô tốt hơn (0,830 so với 1,491 °C).","Bij D is het warmtemodel nauwkeuriger bij 1 (0,182 tegen 1,328 °C). Bij 1,5 wint het model met ruwe gegevens (0,830 tegen 1,491 °C)."],
  "Language": ["Langue","Ngôn ngữ","Taal"],
  "All books": ["Tous les livres","Tất cả sách","Alle boeken"],
  "Editor": ["Sous la direction de","Chủ biên","Redacteur"],
  "Editors": ["Sous la direction de","Đồng chủ biên","Redacteuren"],
  "Author": ["Auteur","Tác giả","Auteur"],
  "28 February 2027": ["28 février 2027","28 tháng 2 năm 2027","28 februari 2027"],
  "24 May 2027": ["24 mai 2027","24 tháng 5 năm 2027","24 mei 2027"],
  "Forthcoming": ["À paraître","Sắp xuất bản","Te verschijnen"],
  "Book labs": ["Ateliers des livres","Thực hành theo sách","Boekpractica"],
  "Lab": ["Atelier","Bài thực hành","Practicum"],
  "An interactive companion to": ["Atelier interactif associé à l’ouvrage","Bài thực hành tương tác đi kèm sách","Een interactief practicum bij"],
  "Experiment": ["Expérience","Thí nghiệm","Experiment"],
  "Reset": ["Réinitialiser","Đặt lại","Herstellen"],
  "Try this": ["À vous de jouer","Hãy thử","Probeer zelf"],
  "Synthetic data": ["Données synthétiques","Dữ liệu mô phỏng","Synthetische gegevens"],
  "Comparison": ["Comparaison","So sánh","Vergelijking"],
  "Measure": ["Indicateur","Chỉ số","Maatstaf"],
  "Pin comparison": ["Fixer la référence","Ghim để so sánh","Vergelijking vastzetten"],
  "Clear comparison": ["Effacer la référence","Bỏ ghim","Vergelijking wissen"],
  "Pinned": ["Référence","Đã ghim","Vastgezet"],
  "Black ticks show matching rows at": ["Les traits noirs indiquent les valeurs de référence des lignes correspondantes pour","Các vạch đen cho biết giá trị đã ghim của các dòng tương ứng với","Zwarte streepjes tonen de waarden van de overeenkomstige rijen bij"],
  "Export CSV ↓": ["Exporter en CSV ↓","Xuất CSV ↓","CSV exporteren ↓"],
  "Exercises ↗": ["Exercices ↗","Bài tập ↗","Oefeningen ↗"],
  "Inspect all values": ["Afficher toutes les valeurs","Xem tất cả giá trị","Alle waarden bekijken"],
  "Reproduce this setting in Python": ["Reproduire cette configuration en Python","Tái hiện cấu hình này bằng Python","Deze instellingen in Python reproduceren"],
  "Each setting uses the output of the accompanying Python script. Open a terminal in this book’s folder and run": ["Les résultats de chaque configuration proviennent du script Python fourni. Ouvrez un terminal dans le dossier du livre et exécutez la commande suivante.","Kết quả của từng cấu hình được tạo bằng mã Python đi kèm. Mở cửa sổ dòng lệnh trong thư mục của sách và chạy lệnh sau.","De resultaten voor elke instelling zijn afkomstig van het bijbehorende Python-script. Open een terminal in de map van dit boek en voer de volgende opdracht uit."],
  "View the model": ["Voir le modèle","Xem mô hình","Model bekijken"],
  "Download instructions": ["Instructions de téléchargement","Hướng dẫn tải xuống","Downloadinstructies"],
  "Independent teaching example · Synthetic results · Runs offline": ["Exemple pédagogique indépendant · Résultats simulés · Fonctionne hors ligne","Ví dụ giảng dạy độc lập · Kết quả mô phỏng · Dùng được ngoại tuyến","Onafhankelijk lesvoorbeeld · Gesimuleerde resultaten · Werkt offline"],
  "Federated thermal prediction": ["Prévision thermique fédérée","Dự báo nhiệt độ bằng học liên kết","Gefedereerde temperatuurvoorspelling"],
  "Will a temperature model travel to a warmer factory?": ["Un modèle de température reste-t-il valable dans une usine plus chaude ?","Mô hình dự báo nhiệt độ có dùng được ở nhà máy nóng hơn không?","Werkt een temperatuurmodel ook in een warmere fabriek?"],
  "Three sites share regression summaries to fit two models for the next minute. At a fourth site, change the air temperature or cooling rate and compare each model with carrying the last reading forward.": ["Trois sites partagent des statistiques de régression pour ajuster deux modèles de prévision à une minute. Sur un quatrième site, modifiez la température de l’air ou la vitesse de refroidissement et comparez chaque modèle à une prévision qui reprend la dernière mesure.","Ba cơ sở chia sẻ các thống kê tóm tắt của hồi quy để ước lượng hai mô hình dự báo cho phút tiếp theo. Tại cơ sở thứ tư, thay đổi nhiệt độ không khí hoặc tốc độ làm mát và so sánh từng mô hình với dự báo giữ nguyên giá trị đo gần nhất.","Drie locaties delen samenvattende regressiestatistieken om twee modellen voor de volgende minuut te schatten. Verander op een vierde locatie de luchttemperatuur of de koelsnelheid en vergelijk elk model met een voorspelling die de laatste meting overneemt."],
  "Compare site D with A–C. Change cooling while holding the ambient shift fixed. Which physical assumption has stopped transferring?": ["Comparez le site D aux sites A à C. Modifiez le refroidissement sans changer l’écart de température ambiante. Quelle hypothèse physique n’est plus valable sur ce site ?","So sánh cơ sở D với A–C. Thay đổi mức làm mát và giữ nguyên độ dịch chuyển nhiệt độ môi trường. Giả định vật lý nào không còn đúng ở cơ sở mới?","Vergelijk locatie D met A–C. Wijzig de koeling en houd de verandering in omgevingstemperatuur constant. Welke natuurkundige aanname geldt hier niet meer?"],
  "Each site has 80 test readings. Lower root mean squared error (RMSE) means a closer one-minute forecast. The heat model uses the difference between ambient and machine temperature.": ["Chaque site dispose de 80 mesures de test. Plus la racine de l’erreur quadratique moyenne (RMSE) est faible, plus la prévision à une minute est précise. Le modèle thermique utilise l’écart entre la température ambiante et celle de la machine.","Mỗi cơ sở có 80 phép đo kiểm thử. Căn bậc hai của sai số bình phương trung bình (RMSE) càng nhỏ, dự báo trước một phút càng chính xác. Mô hình nhiệt sử dụng chênh lệch giữa nhiệt độ môi trường và nhiệt độ máy.","Elke locatie heeft 80 testmetingen. Hoe kleiner de wortel van de gemiddelde kwadratische fout (RMSE), hoe nauwkeuriger de voorspelling één minuut vooruit. Het warmtemodel gebruikt het verschil tussen de omgevingstemperatuur en de machinetemperatuur."],
  "Ambient change at D (°C)": ["Variation de température ambiante en D (°C)","Thay đổi nhiệt độ môi trường tại D (°C)","Verandering omgevingstemperatuur bij D (°C)"],
  "Cooling multiplier at D": ["Facteur de refroidissement en D","Hệ số nhân tốc độ làm mát tại D","Koelfactor bij D"],
  "Heat model RMSE": ["RMSE du modèle thermique","RMSE của mô hình nhiệt","RMSE warmtemodel"],
  "Raw model RMSE": ["RMSE du modèle sur données brutes","RMSE của mô hình dữ liệu thô","RMSE model met ruwe gegevens"],
  "Persistence RMSE": ["RMSE de la persistance","RMSE khi giữ nguyên giá trị","RMSE persistentiemodel"],
  "site": ["site","cơ sở","locatie"],
  "test cases": ["mesures de test","phép đo kiểm thử","testmetingen"],
  "persistence rmse": ["RMSE de la persistance","RMSE giữ nguyên giá trị","RMSE persistentiemodel"],
  "raw rmse": ["RMSE sur données brutes","RMSE dữ liệu thô","RMSE ruwe gegevens"],
  "heat rmse": ["RMSE du modèle thermique","RMSE mô hình nhiệt","RMSE warmtemodel"],
  "Site": ["Site","Cơ sở","Locatie"],
  "Pooled": ["Ensemble","Gộp chung","Samengevoegd"],
  "At site D the raw model has an RMSE of {0} °C. With the heat balance it is {1} °C.": ["Sur le site D, la RMSE du modèle sur données brutes est de {0} °C. Avec le bilan thermique, elle est de {1} °C.","Tại cơ sở D, mô hình dùng dữ liệu thô có RMSE là {0} °C. Khi xét cân bằng nhiệt, RMSE là {1} °C.","Op locatie D heeft het model met ruwe gegevens een RMSE van {0} °C. Met de warmtebalans is dat {1} °C."],
  "Federated thermal prediction · Book labs · Kim Phuc Tran": ["Prévision thermique fédérée · Ateliers des livres · Kim Phuc Tran","Dự báo nhiệt độ bằng học liên kết · Thực hành theo sách · Kim Phuc Tran","Gefedereerde temperatuurvoorspelling · Boekpractica · Kim Phuc Tran"],
  "Will a temperature model travel to a warmer factory? An interactive companion to Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence": ["Un modèle de température reste-t-il valable dans une usine plus chaude ? Atelier interactif associé à l’ouvrage Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence","Mô hình dự báo nhiệt độ có dùng được ở nhà máy nóng hơn không? Bài thực hành tương tác đi kèm sách Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence","Werkt een temperatuurmodel ook in een warmere fabriek? Een interactief practicum bij Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence"],
  "Lab 02　 /　Federated thermal prediction": ["Atelier 02　 /　Prévision thermique fédérée","Bài thực hành 02　 /　Dự báo nhiệt độ bằng học liên kết","Practicum 02　 /　Gefedereerde temperatuurvoorspelling"],
  "Springer · Forthcoming 24 May 2027": ["Springer · À paraître 24 mai 2027","Springer · Sắp xuất bản 24 tháng 5 năm 2027","Springer · Te verschijnen 24 mei 2027"],
  "Editor · Kim Phuc Tran": ["Sous la direction de · Kim Phuc Tran","Chủ biên · Kim Phuc Tran","Redacteur · Kim Phuc Tran"]
};
const language=document.getElementById('language');
const supported=['en','fr','vi','nl'];
const requested=new URL(location.href).searchParams.get('lang');
let locale=supported.includes(requested)?requested:'en';
function t(key,...args){
 const translated=strings[key]?.[supported.indexOf(locale)-1]??key;
 return args.length ? translated.replace(/\{(\d+)\}/g,(_,i)=>args[i]) : translated;
}
// Keep the English originals for repeated switches without rebuilding the page.
const localize=[];
const walker=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);
for(let node=walker.nextNode();node;node=walker.nextNode()){
 const raw=node.data,key=raw.trim();
 if(Object.hasOwn(strings,key))localize.push(()=>{node.data=raw.replace(key,t(key))});
}
for(const node of document.querySelectorAll('[aria-label],[placeholder],meta[name="description"],title')){
 for(const attr of ['aria-label','placeholder','content']){
  const original=node.getAttribute(attr);
  if(original && Object.hasOwn(strings,original))localize.push(()=>node.setAttribute(attr,t(original)));
 }
}
const originalTitle=document.title;
const related=Array.from(document.querySelectorAll('a[href^="https://kimphuctran.github.io/"]'),a=>[a,a.href]);
function setLanguage(next,manual=false){
 locale=next;
 language.value=locale;
 document.documentElement.lang=locale;
 document.title=t(originalTitle);
 localize.forEach(update=>update());
 if(manual){
  try{
   const url=new URL(location.href);
   url.searchParams.set('lang',locale);
   history.replaceState(history.state,'',url);
  }catch{}
 }
 related.forEach(([a,original])=>{
  const url=new URL(original);
  if(manual||locale!=='en'||supported.includes(requested))url.searchParams.set('lang',locale);
  a.href=url.href;
 });
 redraw();
}
language.addEventListener('change',()=>setLanguage(language.value,true));

// Localize numbers only on screen. Keep the CSV, commands and model unchanged.
function display(value){
 const str=String(value);
 return locale==='en'?str:str.replace(/^(\-?\d+)\./,'$1,');
}
function tableValue(value){
 if(value==='')return '—';
 return display(t(value));
}
const el=id=>document.getElementById(id);
const {axes,metrics,label,context,header,table}=model;
let pos=axes.map(a=>a[2].indexOf(a[3])), pin=null;
const point=()=>pos.map((j,i)=>axes[i][2][j]);
const rows=()=>table[pos.join(',')].map(r=>Object.fromEntries(header.map((h,j)=>[h,r[j]])));
function nameOf(r){
 return r.site==='Pooled'?t('Pooled'):t('Site')+' '+r.site;
}
function takeaway(a){
 const d=(s,k=2)=>display(Number(s).toFixed(k));
 return t("At site D the raw model has an RMSE of {0} °C. With the heat balance it is {1} °C.",
   d(a[3].raw_rmse,3),
   d(a[3].heat_rmse,3));
}
function controls(){
 el('inputs').innerHTML=axes.map(([key,title,v],i)=>'<div class="control"><label class="line" for="x'+i+'">'+t(title)+' <output id="v'+i+'"></output></label><input id="x'+i+'" type="range" min="0" max="'+(v.length-1)+'" step="1" value="'+pos[i]+'"><div class="line ends"><span>'+display(v[0])+'</span><span>'+display(v[v.length-1])+'</span></div></div>').join('');
 axes.forEach((a,i)=>el('x'+i).oninput=e=>{pos[i]=+e.target.value;render()});
}
function render(){
 const a=rows(),values=point(),[key,title,rawUnit,mult,dp]=metrics[+el('measure').value];
 const unit=rawUnit==='%'&&locale==='fr'?' %':t(rawUnit);
 values.forEach((v,i)=>{el('v'+i).textContent=display(v);el('x'+i).setAttribute('aria-valuetext',display(v))});
 const old=pin?new Map(pin.rows.map(r=>[nameOf(r),Number(r[key])*mult])):new Map();
 const vals=a.map(r=>Number(r[key])*mult),maximum=Math.max(...vals,...old.values())||1;
 el('heading').textContent=t(title);
 el('pinned').textContent=pin?t('Black ticks show matching rows at')+' '+pin.values.map((n,i)=>t(axes[i][1])+' '+display(n)).join(' · ')+'.':'';
 el('bars').innerHTML=a.map((r,j)=>{
  const nm=nameOf(r),val=vals[j],v=old.get(nm);
  const marker=v===undefined?'':'<em title="'+t('Pinned')+' '+display(v.toFixed(dp))+unit+'" style="left:'+100*v/maximum+'%"></em>';
  return '<div class="bar '+(r.alert==='True'?'mark':(j%2?'alt':''))+'"><span>'+nm+'</span><div class="track"><i style="width:'+100*val/maximum+'%"></i>'+marker+'</div><b class="val">'+display(val.toFixed(dp))+unit+'</b></div>';
 }).join('');
 el('readout').textContent=takeaway(a);
 el('notes').textContent=t(context);
 el('command').textContent='python lab.py '+values.map((v,i)=>'--'+axes[i][0]+' '+v).join(' ')+' --csv results.csv';
 el('values').innerHTML='<thead><tr>'+header.map(h=>'<th scope="col">'+t(h.replaceAll('_',' '))+'</th>').join('')+'</tr></thead><tbody>'+a.map(r=>'<tr>'+header.map(h=>'<td>'+tableValue(r[h])+'</td>').join('')+'</tr>').join('')+'</tbody>';
 el('pin').textContent=t(pin?'Clear comparison':'Pin comparison');
 el('pin').setAttribute('aria-pressed',String(!!pin));
}
function redraw(){
 const previous=el('measure').value||'0';
 el('measure').innerHTML=metrics.map((m,i)=>'<option value="'+i+'">'+t(m[1])+'</option>').join('');
 el('measure').value=previous;
 controls();render();
}
el('measure').onchange=render;
el('pin').onclick=()=>{pin=pin?null:{values:point(),rows:rows()};render()};
el('reset').onclick=()=>{pin=null;pos=axes.map(a=>a[2].indexOf(a[3]));el('measure').value='0';controls();render()};
el('export').onclick=()=>{
 const lines=[header,...table[pos.join(',')]].map(row=>row.map(c=>/[",\n\r]/.test(c)?'"'+c.replaceAll('"','""')+'"':c).join(',')).join('\r\n')+'\r\n';
 const url=URL.createObjectURL(new Blob([lines],{type:'text/csv;charset=utf-8'}));
 const a=document.createElement('a');a.href=url;a.download=slug+'-'+point().join('_')+'.csv';document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),2000);
};
setLanguage(locale);
</script>
</body></html>
