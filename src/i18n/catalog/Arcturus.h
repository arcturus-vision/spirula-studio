#pragma once
#include "i18n/BeginCatalog.h"
namespace spirula {
namespace i18n {
namespace msg {
namespace arcturus {
SS_MSG(radial_mask,
    EN("Mask above radius (degrees)"), JA("半径を超える範囲をマスク（度）"),
    ZH_HANS("遮罩半径以外区域（度）"), ZH_HANT("遮罩半徑以外區域（度）"),
    KO("반경 밖 마스크 (도)"), DE("Außerhalb des Radius maskieren (Grad)"),
    FR("Masquer au-delà du rayon (degrés)"), ES("Enmascarar fuera del radio (grados)"),
    PT("Mascarar além do raio (graus)"), IT("Maschera oltre il raggio (gradi)"),
    NL("Buiten straal maskeren (graden)"), RU("Маска за радиусом (градусы)"),
    TR("Yarıçap dışını maskele (derece)"));
SS_MSG(radial_mask_help,
    EN("Full field of view around the calibrated optical axis (1–360°). Used for matching and training in all Arcturus videos. Default: 130°."),
    JA("校正光軸の周りに保持する全画角（1～360度）。すべての Arcturus 動画のマッチングと学習に使用。既定値：130度。"),
    ZH_HANS("标定光轴周围保留的完整视场角（1–360°）。用于所有 Arcturus 视频的匹配和训练。默认：130°。"),
    ZH_HANT("校正光軸周圍保留的完整視場角（1–360°）。用於所有 Arcturus 影片的比對和訓練。預設：130°。"),
    KO("보정 광축 주위의 전체 시야각(1–360도). 모든 Arcturus 영상의 매칭과 학습에 사용합니다. 기본값: 130도."),
    DE("Volles Sichtfeld um die kalibrierte optische Achse (1–360°). Für Matching und Training aller Arcturus-Videos. Standard: 130°."),
    FR("Champ total autour de l’axe optique calibré (1–360°). Pour l’appariement et l’entraînement de toutes les vidéos Arcturus. Défaut : 130°."),
    ES("Campo total alrededor del eje óptico calibrado (1–360°). Para emparejar y entrenar todos los vídeos Arcturus. Por defecto: 130°."),
    PT("Campo total ao redor do eixo óptico calibrado (1–360°). Para correspondência e treino de todos os vídeos Arcturus. Padrão: 130°."),
    IT("Campo totale attorno all’asse ottico calibrato (1–360°). Per abbinamento e addestramento di tutti i video Arcturus. Predefinito: 130°."),
    NL("Volledig beeldveld rond de gekalibreerde optische as (1–360°). Voor matching en training van alle Arcturus-video’s. Standaard: 130°."),
    RU("Полное поле зрения вокруг калиброванной оптической оси (1–360°). Для сопоставления и обучения всех видео Arcturus. По умолчанию: 130°."),
    TR("Kalibre optik eksen çevresindeki tam görüş alanı (1–360°). Tüm Arcturus videolarında eşleştirme ve eğitim içindir. Varsayılan: 130°."));
SS_MSG(mask_applied,
    EN("Applied the calibrated Arcturus Vision Camera radial mask: {0} degrees."),
    JA("校正された Arcturus Vision Camera の放射状マスクを適用しました：{0}度。"),
    ZH_HANS("已应用标定的 Arcturus Vision Camera 径向遮罩：{0}度。"),
    ZH_HANT("已套用校正的 Arcturus Vision Camera 徑向遮罩：{0}度。"),
    KO("보정된 Arcturus Vision Camera 방사형 마스크 적용: {0}도."),
    DE("Kalibrierte radiale Arcturus Vision Camera-Maske angewendet: {0} Grad."),
    FR("Masque radial calibré Arcturus Vision Camera appliqué : {0} degrés."),
    ES("Máscara radial calibrada de Arcturus Vision Camera aplicada: {0} grados."),
    PT("Máscara radial calibrada da Arcturus Vision Camera aplicada: {0} graus."),
    IT("Maschera radiale calibrata Arcturus Vision Camera applicata: {0} gradi."),
    NL("Gekalibreerd radiaal Arcturus Vision Camera-masker toegepast: {0} graden."),
    RU("Применена калиброванная радиальная маска Arcturus Vision Camera: {0} градусов."),
    TR("Kalibre edilmiş Arcturus Vision Camera radyal maskesi uygulandı: {0} derece."));
SS_MSG_EN(mask_failed, "Could not create or combine the calibrated Arcturus Vision Camera mask.");
SS_MSG(use_dataset_poses,
    EN("Use dataset poses to speed up image-pair selection"),
    JA("データセットの姿勢で画像ペア選択を高速化"),
    ZH_HANS("使用数据集位姿加速像对选择"),
    ZH_HANT("使用資料集姿態加速影像對選擇"),
    KO("데이터셋 포즈로 이미지 쌍 선택 가속"),
    DE("Bildpaarauswahl mit Datensatzposen beschleunigen"),
    FR("Accélérer la sélection des paires avec les poses du jeu de données"),
    ES("Acelerar la selección de pares con las poses del conjunto de datos"),
    PT("Acelerar a seleção de pares com as poses do conjunto de dados"),
    IT("Accelera la selezione delle coppie con le pose del dataset"),
    NL("Beeldpaarselectie versnellen met datasetposities"),
    RU("Ускорить отбор пар изображений с помощью поз набора данных"),
    TR("Veri kümesi pozlarıyla görüntü çifti seçimini hızlandır"));
SS_MSG_EN(missing_pose, "(not available: poses were missing for {0} frame in this dataset)");
SS_MSG_EN(missing_poses, "(not available: poses were missing for {0} frames in this dataset)");
SS_MSG(use_dataset_poses_help,
    EN("Uses recorded positions and directions to shortlist pairs. Missing or invalid poses trigger visual search. For pair-selection mode."),
    JA("記録された位置と方向で画像ペアを絞り込みます。姿勢がない場合や無効な場合は画像検索を使用。ペア選択モードに適用。"),
    ZH_HANS("根据记录的位置和方向筛选像对。位姿缺失或无效时使用视觉搜索。适用于像对选择模式。"),
    ZH_HANT("根據記錄的位置和方向篩選影像對。姿態缺失或無效時使用視覺搜尋。適用於影像對選擇模式。"),
    KO("기록된 위치와 방향으로 이미지 쌍을 선별합니다. 포즈가 없거나 유효하지 않으면 시각 검색을 사용합니다. 쌍 선택 모드에 적용됩니다."),
    DE("Wählt Paare anhand erfasster Positionen und Richtungen vor. Fehlende oder ungültige Posen lösen visuelle Suche aus. Für den Paarauswahlmodus."),
    FR("Présélection par positions et directions enregistrées. Recherche visuelle si les poses manquent ou sont invalides. En mode sélection de paires."),
    ES("Preselecciona pares por posiciones y direcciones grabadas. Busca visualmente si faltan poses o no son válidas. En modo de selección de pares."),
    PT("Pré-seleciona pares por posições e direções gravadas. Usa busca visual se faltarem poses ou forem inválidas. No modo de seleção de pares."),
    IT("Preseleziona coppie per posizioni e direzioni registrate. Ricerca visiva se le pose mancano o non sono valide. In modalità selezione coppie."),
    NL("Selecteert paren via opgenomen posities en richtingen. Visueel zoeken bij ontbrekende of ongeldige poses. Voor paarselectiemodus."),
    RU("Отбор пар по записанным положениям и направлениям. При отсутствии или ошибках поз — визуальный поиск. Для режима отбора пар."),
    TR("Kayıtlı konum ve yönlerle çiftleri önceden seçer. Pozlar eksik veya geçersizse görsel arama kullanır. Çift seçimi modu içindir."));
SS_MSG(both_eyes,
    EN("Both"),
    JA("両眼"),
    ZH_HANS("双目"),
    ZH_HANT("雙目"),
    KO("양쪽"),
    DE("Beide"),
    FR("Les deux"),
    ES("Ambos"),
    PT("Ambos"),
    IT("Entrambi"),
    NL("Beide"),
    RU("Оба"),
    TR("İkisi"));
SS_MSG(left_eye,
    EN("Left"),
    JA("左眼"),
    ZH_HANS("左目"),
    ZH_HANT("左目"),
    KO("왼쪽"),
    DE("Links"),
    FR("Gauche"),
    ES("Izquierdo"),
    PT("Esquerdo"),
    IT("Sinistro"),
    NL("Links"),
    RU("Левый"),
    TR("Sol"));
SS_MSG(right_eye,
    EN("Right"),
    JA("右眼"),
    ZH_HANS("右目"),
    ZH_HANT("右目"),
    KO("오른쪽"),
    DE("Rechts"),
    FR("Droit"),
    ES("Derecho"),
    PT("Direito"),
    IT("Destro"),
    NL("Rechts"),
    RU("Правый"),
    TR("Sağ"));

SS_MSG(reconstruction_eyes,
    EN("Eyes to include"),
    JA("含める眼"),
    ZH_HANS("包含的眼睛"),
    ZH_HANT("包含的眼睛"),
    KO("포함할 눈"),
    DE("Einzuschließende Augen"),
    FR("Yeux à inclure"),
    ES("Ojos a incluir"),
    PT("Olhos a incluir"),
    IT("Occhi da includere"),
    NL("Op te nemen ogen"),
    RU("Включаемые ракурсы"),
    TR("Dahil edilecek gözler"));
SS_MSG(reconstruction_eyes_help,
    EN("Choose both eyes or one for import, matching, reconstruction and training. Both keeps stereo coverage. Pair selection always uses one eye."),
    JA("取り込み・マッチング・再構成・学習に両眼か片眼を選択。両眼はステレオ範囲を保持します。ペア選択は常に片眼を使用。"),
    ZH_HANS("选择导入、匹配、重建和训练使用双目或单目。双目保留立体覆盖。像对选择始终只用单目。"),
    ZH_HANT("選擇匯入、比對、重建和訓練使用雙目或單目。雙目保留立體覆蓋。影像對選擇始終只用單目。"),
    KO("가져오기, 매칭, 재구성, 학습에 양쪽 또는 한쪽 눈을 선택합니다. 양쪽은 스테레오 범위를 유지합니다. 쌍 선택은 항상 한쪽 눈만 사용합니다."),
    DE("Beide Augen oder eines für Import, Matching, Rekonstruktion und Training wählen. Beide erhält die Stereoabdeckung. Die Paarauswahl nutzt immer ein Auge."),
    FR("Choisir deux yeux ou un pour importer, apparier, reconstruire et entraîner. Deux conserve la couverture stéréo. La sélection des paires utilise un seul œil."),
    ES("Elija dos ojos o uno para importar, emparejar, reconstruir y entrenar. Ambos conserva cobertura estéreo. La selección de pares usa un solo ojo."),
    PT("Escolha dois olhos ou um para importar, corresponder, reconstruir e treinar. Ambos mantém a cobertura estéreo. A seleção de pares usa sempre um olho."),
    IT("Scegli due occhi o uno per importare, abbinare, ricostruire e addestrare. Entrambi mantiene la copertura stereo. La selezione coppie usa sempre un occhio."),
    NL("Kies beide ogen of één voor import, matching, reconstructie en training. Beide behoudt stereodekking. Paarselectie gebruikt altijd één oog."),
    RU("Выберите оба ракурса или один для импорта, сопоставления, реконструкции и обучения. Оба сохраняет стереопокрытие. Отбор пар всегда использует один ракурс."),
    TR("İçe aktarma, eşleştirme, yeniden oluşturma ve eğitim için iki göz veya birini seçin. İkisi stereo kapsamını korur. Çift seçimi daima tek göz kullanır."));
SS_MSG(extracting_single,
    EN("Arcturus images: {0} / {1}"),
    JA("Arcturus 画像: {0} / {1}"),
    ZH_HANS("Arcturus 图像：{0} / {1}"),
    ZH_HANT("Arcturus 影像：{0} / {1}"),
    KO("Arcturus 이미지: {0} / {1}"),
    DE("Arcturus-Bilder: {0} / {1}"),
    FR("Images Arcturus : {0} / {1}"),
    ES("Imágenes Arcturus: {0} / {1}"),
    PT("Imagens Arcturus: {0} / {1}"),
    IT("Immagini Arcturus: {0} / {1}"),
    NL("Arcturus-beelden: {0} / {1}"),
    RU("Изображения Arcturus: {0} / {1}"),
    TR("Arcturus görüntüleri: {0} / {1}"));
SS_MSG(keyframe_selected_single,
    EN("Selected I-frame images: {1}"),
    JA("選択した I フレーム画像: {1}"),
    ZH_HANS("已选择 I 帧图像：{1}"),
    ZH_HANT("已選擇 I 影格影像：{1}"),
    KO("선택한 I 프레임 이미지: {1}"),
    DE("Ausgewählte I-Frame-Bilder: {1}"),
    FR("Images I sélectionnées : {1}"),
    ES("Imágenes I seleccionadas: {1}"),
    PT("Imagens I selecionadas: {1}"),
    IT("Immagini I selezionate: {1}"),
    NL("Geselecteerde I-framebeelden: {1}"),
    RU("Выбрано I-кадров: {1}"),
    TR("Seçilen I-kare görüntüleri: {1}"));
SS_MSG(images_estimate_key,
    EN("Up to {0} images (I-frames only)"),
    JA("最大 {0} 画像（I フレームのみ）"),
    ZH_HANS("最多 {0} 张图像（仅 I 帧）"),
    ZH_HANT("最多 {0} 張影像（僅 I 影格）"),
    KO("최대 {0}개 이미지(I 프레임만)"),
    DE("Bis zu {0} Bilder (nur I-Frames)"),
    FR("Jusqu’à {0} images (images I uniquement)"),
    ES("Hasta {0} imágenes (solo fotogramas I)"),
    PT("Até {0} imagens (somente quadros I)"),
    IT("Fino a {0} immagini (solo fotogrammi I)"),
    NL("Maximaal {0} beelden (alleen I-frames)"),
    RU("До {0} изображений (только I-кадры)"),
    TR("En fazla {0} görüntü (yalnızca I-kareler)"));
SS_MSG(tracking_selected,
    EN("Tracking shortlist: {0} image pairs, including {1} independent audit pairs"),
    JA("追跡候補: {0} 画像ペア（独立監査 {1} ペアを含む）"),
    ZH_HANS("跟踪候选：{0} 个像对，包括 {1} 个独立检查像对"),
    ZH_HANT("追蹤候選：{0} 個影像對，包含 {1} 個獨立檢查影像對"),
    KO("추적 후보: 이미지 쌍 {0}개, 독립 검사 쌍 {1}개 포함"),
    DE("Tracking-Auswahl: {0} Bildpaare, darunter {1} unabhängige Prüfpaare"),
    FR("Présélection du suivi : {0} paires, dont {1} paires de contrôle indépendantes"),
    ES("Preselección por seguimiento: {0} pares, incluidos {1} pares de control independientes"),
    PT("Pré-seleção por rastreamento: {0} pares, incluindo {1} pares de verificação independentes"),
    IT("Preselezione da tracking: {0} coppie, incluse {1} coppie di verifica indipendenti"),
    NL("Trackingselectie: {0} beeldparen, inclusief {1} onafhankelijke controleparen"),
    RU("Отбор по трекингу: {0} пар, включая {1} независимых проверочных пар"),
    TR("Takip seçimi: {1} bağımsız denetim çifti dahil {0} görüntü çifti"));
SS_MSG(tracking_expand,
    EN("Tracking selection did not pass quality checks; expanding to full visual search"),
    JA("追跡選択が品質検査を通過しませんでした。画像の全探索に拡張します"),
    ZH_HANS("跟踪选择未通过质量检查；扩展到完整视觉搜索"),
    ZH_HANT("追蹤選擇未通過品質檢查；擴展至完整視覺搜尋"),
    KO("추적 선택이 품질 검사를 통과하지 못해 전체 시각 검색으로 확장합니다"),
    DE("Tracking-Auswahl besteht die Qualitätsprüfung nicht; vollständige Bildsuche wird gestartet"),
    FR("La sélection du suivi échoue aux contrôles qualité ; extension à la recherche visuelle complète"),
    ES("La selección por seguimiento no superó los controles de calidad; se amplía a la búsqueda visual completa"),
    PT("A seleção por rastreamento não passou nas verificações de qualidade; ampliando para busca visual completa"),
    IT("La selezione da tracking non supera i controlli qualità; avvio della ricerca visiva completa"),
    NL("Trackingselectie voldoet niet aan kwaliteitscontroles; uitbreiding naar volledige visuele zoekactie"),
    RU("Отбор по трекингу не прошёл проверку качества; выполняется полный визуальный поиск"),
    TR("Takip seçimi kalite denetimini geçemedi; tam görsel aramaya genişletiliyor"));
SS_MSG(pairs_estimate,
    EN("About {0} stereo pairs → {1} images"),
    JA("約 {0} ステレオペア → {1} 画像"),
    ZH_HANS("约 {0} 个立体对 → {1} 张图像"),
    ZH_HANT("約 {0} 個立體對 → {1} 張影像"),
    KO("약 {0}개 스테레오 쌍 → 이미지 {1}개"),
    DE("Etwa {0} Stereopaare → {1} Bilder"),
    FR("Environ {0} paires stéréo → {1} images"),
    ES("Unos {0} pares estéreo → {1} imágenes"),
    PT("Cerca de {0} pares estéreo → {1} imagens"),
    IT("Circa {0} coppie stereo → {1} immagini"),
    NL("Ongeveer {0} stereoparen → {1} beelden"),
    RU("Около {0} стереопар → {1} изображений"),
    TR("Yaklaşık {0} stereo çift → {1} görüntü"));
SS_MSG(pairs_estimate_key,
    EN("Up to {0} stereo pairs → {1} images; limited by I-frames"),
    JA("最大 {0} ステレオペア → {1} 画像（I フレーム数で制限）"),
    ZH_HANS("最多 {0} 个立体对 → {1} 张图像；受 I 帧数量限制"),
    ZH_HANT("最多 {0} 個立體對 → {1} 張影像；受 I 影格數量限制"),
    KO("최대 {0}개 스테레오 쌍 → 이미지 {1}개; I 프레임 수로 제한"),
    DE("Bis zu {0} Stereopaare → {1} Bilder; durch I-Frames begrenzt"),
    FR("Jusqu’à {0} paires stéréo → {1} images ; selon les images I"),
    ES("Hasta {0} pares estéreo → {1} imágenes; limitado por fotogramas I"),
    PT("Até {0} pares estéreo → {1} imagens; limitado por quadros I"),
    IT("Fino a {0} coppie stereo → {1} immagini; limitato dai fotogrammi I"),
    NL("Tot {0} stereoparen → {1} beelden; beperkt door I-frames"),
    RU("До {0} стереопар → {1} изображений; ограничено I-кадрами"),
    TR("En fazla {0} stereo çift → {1} görüntü; I karelerle sınırlı"));
SS_MSG(preset,
    EN("Arcturus Vision"),
    JA("Arcturus Vision"),
    ZH_HANS("Arcturus Vision"),
    ZH_HANT("Arcturus Vision"),
    KO("Arcturus Vision"),
    DE("Arcturus Vision"),
    FR("Arcturus Vision"),
    ES("Arcturus Vision"),
    PT("Arcturus Vision"),
    IT("Arcturus Vision"),
    NL("Arcturus Vision"),
    RU("Arcturus Vision"),
    TR("Arcturus Vision"));
SS_MSG(preset_dataset_help,
    EN("Both eyes, I-frames only, a 130-degree mask, pose-assisted selection, and distortion locked to MP4 metadata."),
    JA("両眼、I フレームのみ、130 度のマスク、姿勢による選択、歪みをMP4メタデータに固定。"),
    ZH_HANS("双眼、仅 I 帧、130 度遮罩、位姿辅助选择，畸变锁定为MP4元数据中的值。"),
    ZH_HANT("雙眼、僅 I 影格、130 度遮罩、姿態輔助選擇，畸變鎖定為MP4中繼資料中的值。"),
    KO("양쪽 눈, I 프레임만, 130도 마스크, 포즈 기반 선택 및 MP4 메타데이터 값으로 왜곡 고정."),
    DE("Beide Augen, nur I-Frames, 130-Grad-Maske, posengestützte Auswahl und auf die MP4-Metadaten fixierte Verzerrung."),
    FR("Les deux yeux, images I uniquement, masque de 130 degrés, sélection assistée par les poses et distorsion verrouillée sur les métadonnées MP4."),
    ES("Ambos ojos, solo fotogramas I, máscara de 130 grados, selección asistida por poses y distorsión fijada a los metadatos MP4."),
    PT("Ambos os olhos, apenas quadros I, máscara de 130 graus, seleção assistida por poses e distorção fixada nos metadados MP4."),
    IT("Entrambi gli occhi, solo fotogrammi I, maschera di 130 gradi, selezione assistita dalle pose e distorsione bloccata sui metadati MP4."),
    NL("Beide ogen, alleen I-frames, masker van 130 graden, posegestuurde selectie en vervorming vastgezet op de MP4-metadata."),
    RU("Оба глаза, только I-кадры, маска 130 градусов, выбор с учётом поз и искажение, зафиксированное по метаданным MP4."),
    TR("Her iki göz, yalnızca I kareleri, 130 derecelik maske, poz destekli seçim ve MP4 meta verilerine sabitlenmiş distorsiyon."));
SS_MSG(preset_train_help,
    EN("Sets SH0 (color does not vary with viewing direction), a 1.5 million Gaussian limit, and half image width and height."),
    JA("SH0（視線方向によって色を変えない）、ガウス数上限150万、画像の幅と高さを半分に設定します。"),
    ZH_HANS("设置为SH0（颜色不随观察方向变化）、150万个高斯上限及图像宽高减半。"),
    ZH_HANT("設定為SH0（顏色不隨觀察方向改變）、150萬個高斯上限及影像寬高減半。"),
    KO("SH0(시선 방향에 따라 색상이 변하지 않음), 가우시안 한도 150만, 이미지 너비와 높이를 절반으로 설정합니다."),
    DE("Setzt SH0 (Farbe unabhängig von der Blickrichtung), maximal 1,5 Millionen Gauß-Punkte und halbe Bildbreite und -höhe."),
    FR("Définit SH0 (couleur indépendante de la direction de vue), une limite de 1,5 million de gaussiennes et une largeur et une hauteur divisées par deux."),
    ES("Establece SH0 (color independiente de la dirección de vista), un límite de 1,5 millones de gaussianas y ancho y alto a la mitad."),
    PT("Define SH0 (cor independente da direção de visualização), limite de 1,5 milhão de gaussianas e largura e altura pela metade."),
    IT("Imposta SH0 (colore indipendente dalla direzione di vista), un limite di 1,5 milioni di gaussiane e larghezza e altezza dimezzate."),
    NL("Stelt SH0 in (kleur onafhankelijk van de kijkrichting), maximaal 1,5 miljoen Gaussianen en halve beeldbreedte en -hoogte."),
    RU("Задаёт SH0 (цвет не зависит от направления взгляда), лимит 1,5 миллиона гауссиан и половину ширины и высоты изображений."),
    TR("SH0 (renk bakış yönüne göre değişmez), 1,5 milyon Gaussian sınırı ve yarı görüntü genişliği ve yüksekliği ayarlar."));
SS_MSG(keyframes,
    EN("Only use I-frames"),
    JA("I フレームのみ使用"),
    ZH_HANS("仅使用 I 帧"),
    ZH_HANT("僅使用 I 影格"),
    KO("I 프레임만 사용"),
    DE("Nur I-Frames verwenden"),
    FR("Utiliser uniquement les images I"),
    ES("Usar solo fotogramas I"),
    PT("Usar apenas quadros I"),
    IT("Usa solo fotogrammi I"),
    NL("Alleen I-frames gebruiken"),
    RU("Использовать только I-кадры"),
    TR("Yalnızca I karelerini kullan"));
SS_MSG(keyframes_help,
    EN("Arcturus recordings:\n- Paired codec I-keyframes with tracking.\n- FPS limits rate; maximum counts stereo pairs.\n- Adaptive spacing and sharpness are ignored.\n- Other videos use normal sampling."),
    JA("Arcturus 録画：\n- 追跡姿勢付きの同期 I キーフレーム。\n- FPS は抽出頻度、最大数はステレオペア数を制限。\n- 適応間隔と鮮明度は無視します。\n- 通常の動画は従来どおり抽出します。"),
    ZH_HANS("Arcturus 录像：\n- 成对编码 I 关键帧，带跟踪位姿。\n- FPS 限制采样率，最大数量按立体对计。\n- 忽略自适应间隔和清晰度。\n- 普通视频使用常规采样。"),
    ZH_HANT("Arcturus 錄影：\n- 成對編碼 I 關鍵影格，帶追蹤姿態。\n- FPS 限制取樣率，最大數量按立體對計。\n- 忽略自適應間隔和清晰度。\n- 一般影片使用常規取樣。"),
    KO("Arcturus 녹화:\n- 추적 포즈가 있는 코덱 I 키프레임 쌍.\n- FPS는 추출 빈도, 최대 개수는 스테레오 쌍을 제한.\n- 적응 간격과 선명도는 무시합니다.\n- 일반 영상은 기본 샘플링을 사용합니다."),
    DE("Arcturus-Aufnahmen:\n- Gepaarte Codec-I-Keyframes mit Posen.\n- FPS begrenzt die Rate; die Höchstzahl zählt Stereopaare.\n- Adaptiver Abstand und Schärfe werden ignoriert.\n- Andere Videos werden wie üblich abgetastet."),
    FR("Vidéos Arcturus :\n- Images clés I du codec appariées avec poses.\n- FPS limite la fréquence ; le maximum compte les paires stéréo.\n- Espacement adaptatif et netteté ignorés.\n- Autres vidéos : échantillonnage habituel."),
    ES("Grabaciones Arcturus:\n- Fotogramas clave I del códec con poses, emparejados.\n- FPS limita la frecuencia; el máximo cuenta pares estéreo.\n- Se ignoran el espaciado adaptativo y la nitidez.\n- Otros vídeos usan el muestreo habitual."),
    PT("Gravações Arcturus:\n- Quadros-chave I do codec com poses, emparelhados.\n- FPS limita a frequência; o máximo conta pares estéreo.\n- Espaçamento adaptativo e nitidez são ignorados.\n- Outros vídeos usam a amostragem habitual."),
    IT("Video Arcturus:\n- Fotogrammi chiave I del codec abbinati con pose.\n- FPS limita la frequenza; il massimo conta le coppie stereo.\n- Spaziatura adattiva e nitidezza ignorate.\n- Gli altri video usano il campionamento normale."),
    NL("Arcturus-opnamen:\n- Gekoppelde codec-I-keyframes met poses.\n- FPS begrenst de snelheid; het maximum telt stereoparen.\n- Adaptieve afstand en scherpte worden genegeerd.\n- Andere video’s gebruiken de normale selectie."),
    RU("Записи Arcturus:\n- Парные ключевые I-кадры кодека с позами.\n- FPS ограничивает частоту; максимум считает стереопары.\n- Адаптивный интервал и резкость игнорируются.\n- Остальные видео: обычная выборка."),
    TR("Arcturus kayıtları:\n- Pozlu, eşlenmiş kodek I anahtar kareleri.\n- FPS hızı sınırlar; üst sınır stereo çiftleri sayar.\n- Uyarlamalı aralık ve keskinlik yok sayılır.\n- Diğer videolarda normal örnekleme kullanılır."));
SS_MSG_EN(estimate_scanning, "Reading frame selection...");
SS_MSG_EN(estimate_frames, "Estimated selection: {0} instants x {1} eyes = {2} images");
SS_MSG_EN(estimate_unavailable, "Frame estimate unavailable: could not read paired I-frame timestamps with ffprobe.");
SS_MSG_EN(keyframe_scan, "Finding recorded stereo keyframes...");
SS_MSG(keyframe_selected,
    EN("Stereo pairs: {0} → images: {1} (available keyframes: {2} / {3})"),
    JA("ステレオペア: {0} → 画像: {1}（利用可能なキーフレーム: {2} / {3}）"),
    ZH_HANS("立体对：{0} → 图像：{1}（可用关键帧：{2} / {3}）"),
    ZH_HANT("立體對：{0} → 影像：{1}（可用關鍵影格：{2} / {3}）"),
    KO("스테레오 쌍: {0} → 이미지: {1} (사용 가능한 키프레임: {2} / {3})"),
    DE("Stereopaare: {0} → Bilder: {1} (verfügbare Keyframes: {2} / {3})"),
    FR("Paires stéréo : {0} → images : {1} (images clés disponibles : {2} / {3})"),
    ES("Pares estéreo: {0} → imágenes: {1} (fotogramas clave disponibles: {2} / {3})"),
    PT("Pares estéreo: {0} → imagens: {1} (quadros-chave disponíveis: {2} / {3})"),
    IT("Coppie stereo: {0} → immagini: {1} (fotogrammi chiave disponibili: {2} / {3})"),
    NL("Stereoparen: {0} → beelden: {1} (beschikbare sleutelframes: {2} / {3})"),
    RU("Стереопары: {0} → изображения: {1} (доступные ключевые кадры: {2} / {3})"),
    TR("Stereo çift: {0} → görüntü: {1} (mevcut anahtar kareler: {2} / {3})"));
SS_MSG_EN(keyframe_scan_failed, "Could not read video keyframes with FFmpeg");
SS_MSG(keyframe_rate,
    EN("Invalid keyframe sampling rate"),
    JA("キーフレームの抽出頻度が無効です"),
    ZH_HANS("关键帧采样率无效"),
    ZH_HANT("關鍵影格取樣率無效"),
    KO("잘못된 키프레임 샘플링 속도"),
    DE("Ungültige Keyframe-Abtastrate"),
    FR("Fréquence des images clés invalide"),
    ES("Frecuencia de muestreo de fotogramas clave no válida"),
    PT("Taxa de amostragem de quadros-chave inválida"),
    IT("Frequenza dei fotogrammi chiave non valida"),
    NL("Ongeldige bemonsteringsfrequentie voor sleutelframes"),
    RU("Недопустимая частота ключевых кадров"),
    TR("Geçersiz anahtar kare örnekleme hızı"));
SS_MSG_EN(keyframe_times, "Keyframe timestamps are invalid or not increasing");
SS_MSG_EN(visual_pose_count, "Selected stereo pairs without tracking: {0} of {1}. Using image matching.");
SS_MSG_EN(visual_alignment, "Too few usable tracking anchors. Keeping the visual reconstruction in its own coordinates.");
SS_MSG_EN(keyframe_pose, "A stereo keyframe has no matching tracking pose");
SS_MSG(keyframe_count,
    EN("At least three stereo keyframe pairs are required; increase FPS or the maximum count"),
    JA("ステレオキーフレームが 3 ペア以上必要です。FPS または最大数を増やしてください"),
    ZH_HANS("至少需要三个立体关键帧对；请提高 FPS 或最大数量"),
    ZH_HANT("至少需要三個立體關鍵影格對；請提高 FPS 或最大數量"),
    KO("스테레오 키프레임 쌍이 3개 이상 필요합니다. FPS 또는 최대 개수를 높이세요"),
    DE("Mindestens drei Stereo-Keyframe-Paare nötig; FPS oder Höchstzahl erhöhen"),
    FR("Au moins trois paires clés stéréo sont requises ; augmentez FPS ou le maximum"),
    ES("Se requieren al menos tres pares clave estéreo; aumente FPS o el máximo"),
    PT("São necessários pelo menos três pares-chave estéreo; aumente FPS ou o máximo"),
    IT("Servono almeno tre coppie chiave stereo; aumenta FPS o il massimo"),
    NL("Minstens drie stereo-sleutelframeparen nodig; verhoog FPS of het maximum"),
    RU("Нужно не менее трёх стереопар ключевых кадров; увеличьте FPS или максимум"),
    TR("En az üç stereo anahtar kare çifti gerekir; FPS veya üst sınırı artırın"));
SS_MSG_EN(keyframe_decode, "Decoded image is not the requested keyframe");
SS_MSG_EN(polar_grid, "Unsupported KBPolarSpline grid; expected 5 by 5");
SS_MSG_EN(polar_scale, "Invalid KBPolarSpline scale");
SS_MSG_EN(polar_coefficients, "Invalid KBPolarSpline coefficient count");
SS_MSG_EN(err_arcturus_import_requires_ffmpeg_set_its_location,
          "Arcturus import requires FFmpeg; set its location in Tools");
SS_MSG_EN(err_arcturus_recording_must_have_exactly_two_video,
          "Arcturus recording must have exactly two video tracks");
SS_MSG_EN(err_arcturus_output_contains_images_from_another_import,
          "Arcturus output contains images from another import; choose a new dataset folder");
SS_MSG_EN(err_arcturus_import_cancelled, "Arcturus import cancelled");
SS_MSG_EN(err_arcturus_video_frame_is_missing_near_its,
          "Arcturus video frame is missing near its tracking timestamp");
SS_MSG_EN(err_invalid_decoded_arcturus_image_size, "Invalid decoded Arcturus image size");
SS_MSG_EN(err_cannot_read_decoded_arcturus_image, "Cannot read decoded Arcturus image");
SS_MSG_EN(err_cannot_read_decoded_arcturus_frame, "Cannot read decoded Arcturus frame");
SS_MSG_EN(err_cannot_save_arcturus_image, "Cannot save Arcturus image");
SS_MSG_EN(err_arcturus_stereo_video_tracks_are_not_synchronized,
          "Arcturus stereo video tracks are not synchronized");
SS_MSG_EN(err_cannot_save_arcturus_calibration_and_poses,
          "Cannot save Arcturus calibration and poses");
SS_MSG_EN(err_arcturus_metadata_contains_an_invalid_number,
          "Arcturus metadata contains an invalid number");
SS_MSG_EN(err_arcturus_metadata_has_an_invalid_pose_vector,
          "Arcturus metadata has an invalid pose vector");
SS_MSG_EN(err_arcturus_metadata_has_an_invalid_pose_matrix,
          "Arcturus metadata has an invalid pose matrix");
SS_MSG_EN(err_arcturus_pose_has_a_zero_axis, "Arcturus pose has a zero axis");
SS_MSG_EN(err_arcturus_pose_axes_are_parallel, "Arcturus pose axes are parallel");
SS_MSG_EN(err_arcturus_capture_requires_two_calibrated_cameras,
          "Arcturus capture requires two calibrated cameras");
SS_MSG_EN(err_arcturus_camera_calibration_has_invalid_dimensions_or,
          "Arcturus camera calibration has invalid dimensions or focal lengths");
SS_MSG_EN(err_arcturus_camera_has_no_public_kb4_calibration,
          "Arcturus camera has no supported KB4 or KBPolarSpline calibration");
SS_MSG_EN(err_truncated_arcturus_metadata_packet, "Truncated Arcturus metadata packet");
SS_MSG_EN(err_unsupported_or_incomplete_arcturus_metadata_envelope,
          "Unsupported or incomplete Arcturus metadata envelope");
SS_MSG_EN(err_missing_arcturus_metadata_envelope, "Missing Arcturus metadata envelope");
SS_MSG_EN(err_arcturus_capture_has_insufficient_tracked_frames,
          "Arcturus capture has insufficient tracked frames");
SS_MSG_EN(err_invalid_arcturus_frame_count, "Invalid Arcturus frame count");
SS_MSG_EN(err_arcturus_sampling_selected_duplicate_timestamps,
          "Arcturus sampling selected duplicate timestamps");
SS_MSG_EN(err_unsupported_arcturus_display_rotation, "Unsupported Arcturus display rotation");
SS_MSG_EN(err_cannot_determine_arcturus_xr_starting_heading,
          "Cannot determine Arcturus XR starting heading");
SS_MSG_EN(err_incomplete_arcturus_pose_file, "Incomplete Arcturus pose file");
SS_MSG_EN(err_arcturus_reconstruction_registered_fewer_than_half_the,
          "Arcturus reconstruction registered fewer than half the views or has no sparse points");
SS_MSG_EN(err_arcturus_reconstruction_did_not_preserve_the_fisheye,
          "Arcturus reconstruction did not preserve the fisheye camera model");
SS_MSG_EN(err_arcturus_reconstruction_changed_fixed_principal_point_or,
          "Arcturus reconstruction changed fixed principal point or distortion calibration");
SS_MSG_EN(err_arcturus_tracking_alignment_requires_noncollinear_camera_positions,
          "Arcturus tracking alignment requires noncollinear camera positions");
SS_MSG_EN(err_arcturus_tracking_alignment_is_degenerate,
          "Arcturus tracking alignment is degenerate");
SS_MSG_EN(err_cannot_write_arcturus_alignment_or_xr_starting,
          "Cannot write Arcturus alignment or XR starting view");
SS_MSG_EN(err_cannot_write_arcturus_completion_marker, "Cannot write Arcturus completion marker");
SS_MSG_EN(missing_metadata, "Arcturus metadata missing {0}");
SS_MSG_EN(unexpected_image, "Arcturus reconstruction contains an unexpected image: {0}");
SS_MSG_EN(decode_failed, "Arcturus frame decoding failed at {0}");
SS_MSG_EN(require_builtin,
          "Select Built-in reconstruction to preserve Arcturus calibration and tracking");
SS_MSG_EN(cpu_fallback, "Hardware video decoding failed; retrying on CPU.");
SS_MSG_EN(import_help,
          "Uses recorded calibration and tracking. Choose Built-in reconstruction. "
          "Frame rate controls sampling; lens and sharpness settings are ignored.");
SS_MSG(recorded_lens, EN("{0} - From ArcVisCam"), JA("{0} - ArcVisCamから"),
       ZH_HANS("{0} - 来自 ArcVisCam"), ZH_HANT("{0} - 來自 ArcVisCam"),
       KO("{0} - ArcVisCam에서"), DE("{0} - Von ArcVisCam"), FR("{0} - Depuis ArcVisCam"),
       ES("{0} - De ArcVisCam"), PT("{0} - Da ArcVisCam"), IT("{0} - Da ArcVisCam"),
       NL("{0} - Uit ArcVisCam"), RU("{0} - Из ArcVisCam"), TR("{0} - ArcVisCam’den"));
SS_MSG(calibrated, EN("Arcturus Vision Camera: calibrated stereo + tracking"),
       JA("Arcturus Vision Camera: 校正済みステレオ + トラッキング"),
       ZH_HANS("Arcturus Vision Camera：已标定立体图像 + 跟踪"),
       ZH_HANT("Arcturus Vision Camera：已校正立體影像 + 追蹤"),
       KO("Arcturus Vision Camera: 보정된 스테레오 + 추적"),
       DE("Arcturus Vision Camera: kalibriertes Stereo + Tracking"),
       FR("Arcturus Vision Camera : stéréo calibrée + suivi"),
       ES("Arcturus Vision Camera: estéreo calibrado + seguimiento"),
       PT("Arcturus Vision Camera: estéreo calibrado + rastreamento"),
       IT("Arcturus Vision Camera: stereo calibrato + tracciamento"),
       NL("Arcturus Vision Camera: gekalibreerde stereo + tracking"),
       RU("Arcturus Vision Camera: калиброванное стерео + отслеживание"),
       TR("Arcturus Vision Camera: kalibre stereo + takip"));
SS_MSG(extracting,
    EN("Stereo pairs: {0} / {1}; images: {2} / {3}"),
    JA("ステレオペア: {0} / {1}；画像: {2} / {3}"),
    ZH_HANS("立体对：{0} / {1}；图像：{2} / {3}"),
    ZH_HANT("立體對：{0} / {1}；影像：{2} / {3}"),
    KO("스테레오 쌍: {0} / {1}; 이미지: {2} / {3}"),
    DE("Stereopaare: {0} / {1}; Bilder: {2} / {3}"),
    FR("Paires stéréo : {0} / {1} ; images : {2} / {3}"),
    ES("Pares estéreo: {0} / {1}; imágenes: {2} / {3}"),
    PT("Pares estéreo: {0} / {1}; imagens: {2} / {3}"),
    IT("Coppie stereo: {0} / {1}; immagini: {2} / {3}"),
    NL("Stereoparen: {0} / {1}; beelden: {2} / {3}"),
    RU("Стереопары: {0} / {1}; изображения: {2} / {3}"),
    TR("Stereo çift: {0} / {1}; görüntü: {2} / {3}"));
} // namespace arcturus
} // namespace msg
} // namespace i18n
} // namespace spirula
#include "i18n/EndCatalog.h"
