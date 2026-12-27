"""Settings rows for controls supplied by the 11.3 port."""

from pathlib import Path
from xml.sax.saxutils import escape as xml_escape

from port_113_features import HELPER, HELPER_PACKAGE, PHOTO_VIEWER, replace_once

PREF = "Landroidx/preference/Preference;"
GROUP = "Landroidx/preference/PreferenceGroup;"
CATEGORY = "Landroidx/preference/PreferenceCategory;"
SWITCH = "Landroidx/preference/SwitchPreferenceCompat;"
LIST = "Landroidx/preference/ListPreference;"
DESCRIBED_LIST = "Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;"
CTX = "Landroid/content/Context;"
SETTINGS = f"L{HELPER_PACKAGE}/TomteCameraSettings;"
LISTENER = f"L{HELPER_PACKAGE}/TomteTimestampVisibility;"
TEXT = "Ljava/lang/CharSequence;"
STRING = "Ljava/lang/String;"
BOOLEAN = "Ljava/lang/Boolean;"
DATE_ICON_ID = 0x7F0806A8
ICONS = {
    "brightness": 0x7F0802BC,
    "detail": 0x7F0802DF,
    "quality": 0x7F080310,
    "camera": 0x7F08033C,
    "photo_viewer": 0x7F08033D,  # gs_photo_library_vd_24
    "raw": 0x7F080340,
    "colors": 0x7F0802D5,
    "texture": 0x7F080368,
    "time": 0x7F080378,
    "stabilization": 0x7F080382,
    "video": 0x7F080384,
    "model": 0x7F08054D,
    "info": 0x7F0805D2,
    "date": DATE_ICON_ID,
}
PHOTO_CATEGORY = "pref_category_resolution_camera"
VIDEO_CATEGORY = "pref_category_resolution_video"
RESTART_TUNING_KEYS = (
    "pref_camera_noise_reduction_key",
    "pref_camera_sharpness_key",
    "pref_video_sharpness_key",
    "pref_video_noise_reduction_key",
    "pref_video_bitrate_key",
    "pref_video_stabilization_mode_key",
    "pref_motion_photo_res_key",
    "pref_motion_photo_bitrate_key",
    "pref_motion_photo_pre_key",
    "pref_motion_photo_post_key",
    "pref_motion_photo_stab_key",
    "pref_extra_hdr_raw_clean_key",
)

# Native Android string resources injected into res/values/strings.xml (default EN)
# and res/values-ru/strings.xml (RU). Resolved via Resources.getIdentifier -> getString.
SETTINGS_STRINGS = (
    ("tomte_lut_intensity", "Intensity", "Интенсивность"),
    ("tomte_lut_intensity_slider_desc", "Intensity %1$d", "Интенсивность %1$d"),
    ("tomte_pref_photo_viewer_title", "Photo viewer", "Просмотр фото"),
    ("tomte_pref_photo_viewer_default", "Google Photos (default)", "Google Фото (по умолчанию)"),
    (
        "tomte_pref_photo_viewer_desc",
        "Choose the app that opens photos and videos from the camera thumbnail",
        "Выберите приложение для открытия фото и видео из миниатюры камеры",
    ),
    ("tomte_pref_custom_looks_title", "Custom looks", "Пользовательские стили"),
    (
        "tomte_pref_custom_looks_empty",
        "Add color looks for Camera Looks and photos",
        "Добавить цветовые стили (.cube) для Камеры и фото",
    ),
    (
        "tomte_pref_custom_looks_count_fmt",
        "%1$d added · Rename or remove looks",
        "Добавлено: %1$d · Переименуйте или удалите стили",
    ),
    ("tomte_pref_max_brightness_title", "Max display brightness", "Максимальная яркость экрана"),
    (
        "tomte_pref_max_brightness_desc",
        "Set display backlight to 100% in viewfinder for accurate low-light exposure preview",
        "Устанавливать яркость подсветки на 100% в видоискателе для точной оценки экспозиции",
    ),
    ("tomte_cat_advanced_photo", "Advanced photo settings", "Расширенные настройки фото"),
    ("tomte_pref_jpeg_quality_title", "JPEG Quality", "Качество JPEG"),
    ("tomte_pref_jpeg_quality_l0", "Maximum (100%)", "Максимальное (100%)"),
    ("tomte_pref_jpeg_quality_l1", "High (98%)", "Высокое (98%)"),
    ("tomte_pref_jpeg_quality_l2", "Camera default (95%)", "По умолчанию (95%)"),
    (
        "tomte_pref_jpeg_quality_d0",
        "Keeps the most detail and uses the most storage.",
        "Сохраняет максимум деталей, но занимает больше места.",
    ),
    (
        "tomte_pref_jpeg_quality_d1",
        "Keeps more detail with a smaller file than Maximum.",
        "Сохраняет больше деталей при меньшем размере файла, чем Максимальное.",
    ),
    (
        "tomte_pref_jpeg_quality_d2",
        "Uses the camera’s usual JPEG settings.",
        "Использует стандартные настройки JPEG камеры.",
    ),
    ("tomte_pref_photo_nr_title", "Photo noise reduction", "Шумоподавление фото"),
    ("tomte_pref_photo_nr_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_photo_nr_l1", "Light", "Лёгкое"),
    ("tomte_pref_photo_nr_l2", "Off", "Выкл."),
    (
        "tomte_pref_photo_nr_d0",
        "Uses the camera’s usual smoothing.",
        "Использует стандартное сглаживание камеры.",
    ),
    (
        "tomte_pref_photo_nr_d1",
        "Gently smooths noise in flat areas of saved photos while preserving edges.",
        "Мягко сглаживает шум на однородных участках фото, сохраняя контуры.",
    ),
    (
        "tomte_pref_photo_nr_d2",
        "Keeps more texture. Noise may be more visible, especially in low light.",
        "Сохраняет больше текстур. Шум может быть заметнее, особенно при слабом освещении.",
    ),
    ("tomte_pref_photo_sharp_title", "Photo sharpness", "Резкость фото"),
    ("tomte_pref_photo_sharp_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_photo_sharp_l1", "Natural", "Естественная"),
    ("tomte_pref_photo_sharp_l2", "Soft", "Мягкая"),
    (
        "tomte_pref_photo_sharp_d0",
        "Uses the camera’s usual sharpening.",
        "Использует стандартное повышение резкости камеры.",
    ),
    (
        "tomte_pref_photo_sharp_d1",
        "Softens hard outlines slightly.",
        "Слегка смягчает жёсткие контуры.",
    ),
    (
        "tomte_pref_photo_sharp_d2",
        "Softens hard outlines for a gentler look.",
        "Сильнее смягчает контуры для более мягкой картинки.",
    ),
    ("tomte_pref_focal_cycle_title", "More zoom choices at 1×", "Доп. фокусные расстояния на 1×"),
    (
        "tomte_pref_focal_cycle_desc",
        "Tap 1× again to switch between three framings (24, 28, and 35 mm).",
        "Повторное нажатие 1× переключает между тремя фокусными расстояниями (24, 28 и 35 мм).",
    ),
    ("tomte_pref_uncompressed_raw_title", "Uncompressed RAW", "RAW без сжатия"),
    (
        "tomte_pref_uncompressed_raw_desc",
        "Saves larger, uncompressed DNG files when on and smaller, compressed files when off. Applies when RAW capture is enabled.",
        "Сохраняет более крупные несжатые файлы DNG при включении и сжатые при выключении. Действует при съёмке в RAW.",
    ),
    ("tomte_pref_raw_folder_title", "Separate folder for RAW photos", "Отдельная папка для RAW"),
    (
        "tomte_pref_raw_folder_desc",
        "Saves RAW photos in Pictures/Raw so you can manage them separately.",
        "Сохраняет RAW-фото в Pictures/Raw для отдельного управления ими.",
    ),
    ("tomte_pref_remove_raw_preview_title", "Remove RAW embedded preview", "Удалять превью из RAW"),
    (
        "tomte_pref_remove_raw_preview_desc",
        "Strip the embedded JPEG preview from DNG files so gallery apps decode the actual RAW",
        "Удаляет встроенное JPEG-превью из DNG, чтобы галерея декодировала сам RAW",
    ),
    ("tomte_qa_3a_lock_title", "AE / AF / WB Lock", "Блокировка AE / AF / WB"),
    ("tomte_pref_brightness_offset_title", "Brightness exposure offset", "Яркость как смещение экспозиции"),
    (
        "tomte_pref_brightness_offset_desc",
        "Keep auto-exposure adapting when adjusting the Brightness slider instead of locking AE",
        "Сохранять адаптацию автоэкспозиции при сдвиге ползунка яркости вместо блокировки AE",
    ),
    ("tomte_pref_disable_face_bright_title", "Disable automatic face brightening", "Отключить осветление лиц"),
    (
        "tomte_pref_disable_face_bright_desc",
        "Turns off Real Tone / HDR+ automatic face brightening while keeping face autofocus",
        "Отключает автоматическое осветление лиц в HDR+ и Портрете, сохраняя автофокус по лицам",
    ),
    ("tomte_pref_extra_hdr_clean_title", "Disable extra HDR+ denoising & sharpening", "Отключить доп. шумодав и резкость HDR+"),
    (
        "tomte_pref_extra_hdr_clean_desc",
        "Turns off remaining Shasta, Pecan v2, Motion EF, and generative zoom sharpening in HDR+ photos",
        "Отключает Shasta, Pecan v2, Motion EF и генеративную резкость зума в HDR+ фото",
    ),
    ("tomte_pref_mp_tilt_stop_title", "Stop on abrupt tilt / movement", "Останавливать при наклоне камеры"),
    (
        "tomte_pref_mp_tilt_stop_desc",
        "Stop Motion Photo post-shutter recording early when tilting the camera downward or moving abruptly",
        "Останавливать запись Живого фото раньше при резком наклоне камеры вниз или движении",
    ),
    ("tomte_pref_video_audio_src_title", "Video audio source", "Источник звука видео"),
    ("tomte_pref_video_audio_src_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_video_audio_src_l1", "Unprocessed (raw mic)", "Без обработки (Unprocessed)"),
    ("tomte_pref_video_audio_src_l2", "Camcorder", "Видеокамера (Camcorder)"),
    ("tomte_pref_video_audio_src_l3", "Standard mic", "Обычный микрофон"),
    ("tomte_pref_video_audio_src_l4", "Voice recognition", "Распознавание речи"),
    (
        "tomte_pref_video_audio_src_d0",
        "Use Pixel Camera’s default video audio source.",
        "Использовать стандартный источник звука Pixel Camera.",
    ),
    (
        "tomte_pref_video_audio_src_d1",
        "Raw microphone audio without Android AGC or noise suppression (best for music/ambient).",
        "Необработанный звук микрофона без АРУ и шумоподавления Android (лучше для музыки и окружения).",
    ),
    (
        "tomte_pref_video_audio_src_d2",
        "Tuned for video recording with camera-facing mic.",
        "Микрофон, настроенный для видеосъёмки.",
    ),
    (
        "tomte_pref_video_audio_src_d3",
        "Standard primary microphone input.",
        "Стандартный основной микрофон.",
    ),
    (
        "tomte_pref_video_audio_src_d4",
        "Voice-tuned microphone input.",
        "Микрофон с оптимизацией для речи.",
    ),
    ("tomte_cat_advanced_video", "Advanced video settings", "Расширенные настройки видео"),
    ("tomte_pref_video_sharp_title", "Video sharpness", "Резкость видео"),
    ("tomte_pref_video_sharp_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_video_sharp_l1", "Fast", "Быстрая"),
    ("tomte_pref_video_sharp_l2", "Off", "Выкл."),
    (
        "tomte_pref_video_sharp_d0",
        "Uses the camera’s usual sharpening.",
        "Использует стандартное повышение резкости камеры.",
    ),
    (
        "tomte_pref_video_sharp_d1",
        "Uses the camera’s faster sharpening mode.",
        "Использует более быстрый режим повышения резкости.",
    ),
    (
        "tomte_pref_video_sharp_d2",
        "Turns off added sharpening where supported.",
        "Отключает дополнительную резкость, где это поддерживается.",
    ),
    ("tomte_pref_video_nr_title", "Video noise reduction", "Шумоподавление видео"),
    ("tomte_pref_video_nr_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_video_nr_l1", "Fast", "Быстрое"),
    ("tomte_pref_video_nr_l2", "Off", "Выкл."),
    (
        "tomte_pref_video_nr_d0",
        "Uses the camera’s usual smoothing.",
        "Использует стандартное сглаживание камеры.",
    ),
    (
        "tomte_pref_video_nr_d1",
        "Uses the camera’s faster smoothing mode.",
        "Использует более быстрый режим сглаживания.",
    ),
    (
        "tomte_pref_video_nr_d2",
        "Turns off added smoothing where supported. Grain may be more visible.",
        "Отключает дополнительное сглаживание, где это поддерживается. Зернистость может быть заметнее.",
    ),
    ("tomte_pref_video_quality_title", "Video quality", "Качество видео"),
    ("tomte_pref_video_quality_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_video_quality_l1", "High", "Высокое"),
    ("tomte_pref_video_quality_l2", "Ultra", "Ультра"),
    (
        "tomte_pref_video_quality_d0",
        "Uses the camera’s usual recording quality and file size.",
        "Использует стандартное качество записи и размер файла.",
    ),
    (
        "tomte_pref_video_quality_d1",
        "Keeps more detail in motion and uses more storage.",
        "Сохраняет больше деталей в движении и занимает больше места.",
    ),
    (
        "tomte_pref_video_quality_d2",
        "Uses the highest available quality setting and the most storage.",
        "Использует максимальный доступный битрейт и занимает больше всего места.",
    ),
    ("tomte_pref_video_stab_title", "Video stabilization", "Стабилизация видео"),
    ("tomte_pref_video_stab_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_video_stab_l1", "Lens only", "Только оптика (OIS)"),
    ("tomte_pref_video_stab_l2", "Off", "Выкл."),
    (
        "tomte_pref_video_stab_d0",
        "Uses the stabilization mode selected in the camera.",
        "Использует режим стабилизации, выбранный в камере.",
    ),
    (
        "tomte_pref_video_stab_d1",
        "Uses the lens to reduce shake where supported.",
        "Использует оптическую стабилизацию объектива, где это поддерживается.",
    ),
    (
        "tomte_pref_video_stab_d2",
        "Turns off shake reduction where supported.",
        "Отключает стабилизацию изображения, где это поддерживается.",
    ),
    ("tomte_pref_video_selfie_mirror_title", "Save selfie videos as previewed", "Сохранять селфи-видео как на экране"),
    (
        "tomte_pref_video_selfie_mirror_desc",
        "Save front camera videos mirrored as they appear on screen.",
        "Сохранять видео с фронтальной камеры в зеркальном отображении, как на превью.",
    ),
    ("tomte_pref_ts_enabled_title", "Photo timestamp", "Водяной знак на фото"),
    (
        "tomte_pref_ts_enabled_desc",
        "Stamp saved photos with the details you choose",
        "Добавлять выбранные данные на сохранённые фотографии",
    ),
    ("tomte_pref_ts_model_title", "Phone model", "Модель телефона"),
    ("tomte_pref_ts_date_title", "Date", "Дата"),
    ("tomte_pref_ts_time_title", "Time", "Время"),
    ("tomte_pref_ts_look_title", "Look name", "Название стиля"),
    ("tomte_pref_ts_date_fmt_title", "Date format", "Формат даты"),
    ("tomte_pref_ts_date_fmt_l0", "System default", "Системный"),
    ("tomte_pref_ts_date_fmt_l1", "10/12/26 (DD/MM/YY)", "10/12/26 (ДД/ММ/ГГ)"),
    ("tomte_pref_ts_date_fmt_l2", "12/10/26 (MM/DD/YY)", "12/10/26 (ММ/ДД/ГГ)"),
    ("tomte_pref_ts_date_fmt_l3", "2026-12-10 (YYYY-MM-DD)", "2026-12-10 (ГГГГ-ММ-ДД)"),
    ("tomte_pref_ts_date_fmt_l4", "10 Dec 2026 (DD Mon YYYY)", "10 дек 2026 (Д МММ ГГГГ)"),
    (
        "tomte_pref_ts_date_fmt_d0",
        "Uses your device’s default full date format.",
        "Использует стандартный полный формат даты устройства.",
    ),
    (
        "tomte_pref_ts_date_fmt_d1",
        "Short day/month/year format (e.g. 10/12/26).",
        "Короткий формат день/месяц/год (например, 10/12/26).",
    ),
    (
        "tomte_pref_ts_date_fmt_d2",
        "Short month/day/year format (e.g. 12/10/26).",
        "Короткий формат месяц/день/год (например, 12/10/26).",
    ),
    (
        "tomte_pref_ts_date_fmt_d3",
        "ISO year-month-day format (e.g. 2026-12-10).",
        "Формат ISO год-месяц-день (например, 2026-12-10).",
    ),
    (
        "tomte_pref_ts_date_fmt_d4",
        "Compact day, month, and year format (e.g. 10 Dec 2026).",
        "Компактный формат день, месяц и год (например, 10 дек 2026).",
    ),
    ("tomte_pref_ts_sig_title", "Custom signature", "Своя подпись"),
    (
        "tomte_pref_ts_sig_desc",
        "Optional name or signature at the end",
        "Необязательное имя или подпись в конце",
    ),
    ("tomte_cat_about", "About", "О приложении"),
    ("tomte_pref_about_version_fmt", "version %1$s (v%2$s)", "версия %1$s (v%2$s)"),
    ("tomte_restart_on_exit_toast", "Changes will apply when leaving Settings", "Изменения применятся при выходе из настроек"),
    ("tomte_cat_motion_photo", "Motion Photo settings", "Настройки живых фото"),
    ("tomte_pref_mp_audio_title", "Record audio", "Запись звука"),
    (
        "tomte_pref_mp_audio_desc",
        "Capture stereo sound before and after the shutter, like iPhone Live Photos. Shows the mic indicator in Photo mode.",
        "Записывать стереозвук до и после нажатия на спуск, как в Live Photos. В режиме «Фото» будет виден индикатор микрофона.",
    ),
    ("tomte_pref_mp_res_title", "Video resolution", "Разрешение видео"),
    ("tomte_pref_mp_res_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_mp_res_l1", "HD (720p)", "HD (720p)"),
    ("tomte_pref_mp_res_l2", "Full HD (1080p)", "Full HD (1080p)"),
    ("tomte_pref_mp_res_l3", "4K", "4K"),
    ("tomte_pref_mp_res_l4", "12 MP", "12 МП"),
    (
        "tomte_pref_mp_res_d0",
        "Uses the camera’s standard Motion Photo resolution.",
        "Использует стандартное разрешение живых фото камеры.",
    ),
    (
        "tomte_pref_mp_res_d1",
        "Smaller files with basic clip detail.",
        "Меньший размер файлов с базовой детализацией.",
    ),
    (
        "tomte_pref_mp_res_d2",
        "Balanced clarity and storage use.",
        "Баланс чёткости и размера файлов.",
    ),
    (
        "tomte_pref_mp_res_d3",
        "Sharp 4K Motion Photo clips. Uses more storage.",
        "Чёткие клипы живых фото в 4K. Занимают больше места.",
    ),
    (
        "tomte_pref_mp_res_d4",
        "Full 12 MP frames for the highest clip detail and largest files.",
        "Полные кадры 12 МП для максимальной детализации и самого большого размера файлов.",
    ),
    ("tomte_pref_mp_bitrate_title", "Video bitrate", "Битрейт видео"),
    ("tomte_pref_mp_bitrate_l0", "Camera default", "По умолчанию"),
    ("tomte_pref_mp_bitrate_l1", "12 Mbps", "12 Мбит/с"),
    ("tomte_pref_mp_bitrate_l2", "38 Mbps", "38 Мбит/с"),
    ("tomte_pref_mp_bitrate_l3", "60 Mbps", "60 Мбит/с"),
    (
        "tomte_pref_mp_bitrate_d0",
        "Uses the camera’s standard Motion Photo bitrate.",
        "Использует стандартный битрейт живых фото камеры.",
    ),
    (
        "tomte_pref_mp_bitrate_d1",
        "Compact clip size for lighter storage use.",
        "Компактный размер клипов для экономии памяти.",
    ),
    (
        "tomte_pref_mp_bitrate_d2",
        "High detail with smoother motion.",
        "Высокая детализация и более плавное движение.",
    ),
    (
        "tomte_pref_mp_bitrate_d3",
        "Maximum quality and detail. Uses the most storage.",
        "Максимальное качество и детализация. Занимает больше всего места.",
    ),
    ("tomte_pref_mp_pre_title", "Before shutter", "До нажатия спуска"),
    ("tomte_pref_mp_pre_l0", "Camera default (1.5 s)", "По умолчанию (1,5 с)"),
    ("tomte_pref_mp_pre_l1", "1.0 second", "1,0 сек."),
    ("tomte_pref_mp_pre_l2", "2.0 seconds", "2,0 сек."),
    ("tomte_pref_mp_pre_l3", "3.0 seconds", "3,0 сек."),
    (
        "tomte_pref_mp_pre_d0",
        "Records about 1.5 seconds before you press the shutter.",
        "Записывает около 1,5 секунды до нажатия на кнопку спуска.",
    ),
    (
        "tomte_pref_mp_pre_d1",
        "Shorter lead-in clip before the photo.",
        "Короткий фрагмент перед снимком.",
    ),
    (
        "tomte_pref_mp_pre_d2",
        "Captures more action leading up to the photo.",
        "Захватывает больше действия перед снимком.",
    ),
    (
        "tomte_pref_mp_pre_d3",
        "Longest lead-in clip before the photo. Uses more memory and storage.",
        "Максимальный фрагмент перед снимком. Требует больше памяти и места.",
    ),
    ("tomte_pref_mp_post_title", "After shutter", "После нажатия спуска"),
    ("tomte_pref_mp_post_l0", "Camera default (1.5 s)", "По умолчанию (1,5 с)"),
    ("tomte_pref_mp_post_l1", "1.0 second", "1,0 сек."),
    ("tomte_pref_mp_post_l2", "2.0 seconds", "2,0 сек."),
    ("tomte_pref_mp_post_l3", "3.0 seconds", "3,0 сек."),
    (
        "tomte_pref_mp_post_d0",
        "Records about 1.5 seconds after you press the shutter.",
        "Записывает около 1,5 секунды после нажатия на кнопку спуска.",
    ),
    (
        "tomte_pref_mp_post_d1",
        "Shorter clip ending after the photo.",
        "Короткий фрагмент после снимка.",
    ),
    (
        "tomte_pref_mp_post_d2",
        "Captures more action after the photo.",
        "Захватывает больше действия после снимка.",
    ),
    (
        "tomte_pref_mp_post_d3",
        "Longest clip ending after the photo. Uses more memory and storage.",
        "Максимальный фрагмент после снимка. Требует больше памяти и места.",
    ),
    ("tomte_pref_mp_stab_title", "Motion Photo stabilization", "Стабилизация живых фото"),
    ("tomte_pref_mp_stab_l0", "Camera default (EIS + OIS)", "По умолчанию (EIS + OIS)"),
    ("tomte_pref_mp_stab_l1", "Optical only (OIS)", "Только оптика (OIS)"),
    ("tomte_pref_mp_stab_l2", "Off", "Выкл."),
    (
        "tomte_pref_mp_stab_d0",
        "Uses electronic pre-stabilization and lens stabilization.",
        "Использует электронную и оптическую стабилизацию.",
    ),
    (
        "tomte_pref_mp_stab_d1",
        "Uses lens stabilization only, without electronic crop or warping.",
        "Использует только оптическую стабилизацию без обрезки и искажений.",
    ),
    (
        "tomte_pref_mp_stab_d2",
        "Turns off both electronic and optical stabilization for Motion Photos.",
        "Отключает электронную и оптическую стабилизацию для живых фото.",
    ),
    ("tomte_pref_mp_rapid_title", "Keep on rapid shots", "Сохранять при быстрой съёмке"),
    (
        "tomte_pref_mp_rapid_desc",
        "Keep Motion Photo clips when tapping the shutter quickly or capturing short, still scenes.",
        "Сохранять видеоклипы при быстрых повторных снимках, а также в коротких и статичных сценах.",
    ),
)

_EN_BY_NAME = {name: en for name, en, _ in SETTINGS_STRINGS}


def android_xml_str(value):
    escaped = xml_escape(value)
    return escaped.replace("'", "\\'").replace('"', '\\"')


def smali_str(value):
    out = []
    for ch in value:
        code = ord(ch)
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif 0x20 <= code <= 0x7E:
            out.append(ch)
        else:
            out.append(f"\\u{code:04x}")
    return "".join(out)


def _append_strings_xml(path, entries):
    if path.exists():
        text = path.read_text(encoding="utf-8")
    else:
        path.parent.mkdir(parents=True, exist_ok=True)
        text = '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n'
    extra = []
    for sname, svalue in entries:
        if f'name="{sname}"' not in text:
            extra.append(f'    <string name="{sname}">{android_xml_str(svalue)}</string>')
    if extra:
        path.write_text(
            text.replace("</resources>", "\n".join(extra) + "\n</resources>"),
            encoding="utf-8",
        )


def patch_settings_resources(res):
    name = "tomte_settings_calendar_24"
    public = res / "values/public.xml"
    values = public.read_text(encoding="utf-8")
    if f'id="{DATE_ICON_ID:#x}"' in values:
        raise ValueError("Date icon resource ID is already in use")
    public.write_text(values.replace(
        "</resources>",
        f'    <public type="drawable" name="{name}" id="{DATE_ICON_ID:#x}" />\n</resources>',
    ), encoding="utf-8")
    (res / f"drawable/{name}.xml").write_text("""<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:strokeColor="@android:color/white" android:strokeWidth="2"
        android:strokeLineCap="round" android:strokeLineJoin="round"
        android:pathData="M6,5H18Q20,5 20,7V19Q20,21 18,21H6Q4,21 4,19V7Q4,5 6,5Z M8,3V7 M16,3V7 M4,10H20" />
    <path android:fillColor="@android:color/white" android:pathData="M8,13H11V16H8Z" />
</vector>
""", encoding="utf-8")

    # Custom LUT Intensity slider resources (View IDs, Layout XML, Strings)
    pub_text = public.read_text(encoding="utf-8")
    extra_pub = []
    for rtype, rname, rid in (
        ("id", "tomte_lut_intensity_controls", 0x7F0A0670),
        ("id", "tomte_lut_intensity_slider", 0x7F0A0671),
        ("layout", "tomte_lut_intensity_controls", 0x7F0D0280),
        ("string", "tomte_lut_intensity", 0x7F130B20),
        ("string", "tomte_lut_intensity_slider_desc", 0x7F130B21),
    ):
        if f'name="{rname}"' not in pub_text:
            extra_pub.append(f'    <public type="{rtype}" name="{rname}" id="{rid:#x}" />')
    if extra_pub:
        public.write_text(
            pub_text.replace("</resources>", "\n".join(extra_pub) + "\n</resources>"),
            encoding="utf-8",
        )

    ids_path = res / "values/ids.xml"
    ids_text = ids_path.read_text(encoding="utf-8")
    extra_ids = [
        f'    <id name="{n}" />'
        for n in ("tomte_lut_intensity_controls", "tomte_lut_intensity_slider")
        if f'name="{n}"' not in ids_text
    ]
    if extra_ids:
        ids_path.write_text(
            ids_text.replace("</resources>", "\n".join(extra_ids) + "\n</resources>"),
            encoding="utf-8",
        )

    # Inject native Android localized strings into values/strings.xml and values-ru/strings.xml.
    _append_strings_xml(res / "values/strings.xml", [(n, en) for n, en, _ in SETTINGS_STRINGS])
    _append_strings_xml(res / "values-ru/strings.xml", [(n, ru) for n, _, ru in SETTINGS_STRINGS])

    (res / "layout/tomte_lut_intensity_controls.xml").write_text("""<?xml version="1.0" encoding="utf-8"?>
<com.google.android.apps.camera.ui.views.TouchInterceptingLayout android:gravity="center_vertical" android:layout_gravity="center|bottom" android:orientation="horizontal" android:id="@id/tomte_lut_intensity_controls" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content"
  xmlns:android="http://schemas.android.com/apk/res/android">
    <androidx.compose.ui.platform.ComposeView android:id="@id/tomte_lut_intensity_slider" android:layout_width="wrap_content" android:layout_height="wrap_content" />
</com.google.android.apps.camera.ui.views.TouchInterceptingLayout>
""", encoding="utf-8")


def load_res_str(target_reg, res_name=None, literal=None, scratch_reg=5):
    if res_name is None:
        return f'    const-string v{target_reg}, "{smali_str(literal or "")}"\n'
    fallback = _EN_BY_NAME[res_name]
    return (
        f'    const-string v{target_reg}, "{res_name}"\n'
        f'    const-string v{scratch_reg}, "{smali_str(fallback)}"\n'
        f"    invoke-static {{v0, v{target_reg}, v{scratch_reg}}}, {SETTINGS}->str({CTX}{STRING}{STRING}){STRING}\n"
        f"    move-result-object v{target_reg}\n"
    )


def config(key, title_res, desc_res, icon, title_literal=None, desc_literal=None):
    return (
        f'    const-string v2, "{key}"\n'
        + load_res_str(3, res_name=title_res, literal=title_literal, scratch_reg=5)
        + load_res_str(4, res_name=desc_res, literal=desc_literal, scratch_reg=5)
        + f"    const v5, {ICONS[icon]:#x}\n"
        + f"    invoke-static {{v1, v2, v3, v4, v5}}, {SETTINGS}->configure({PREF}{STRING}{TEXT}{TEXT}I)V\n"
    )


def text_array(register, values, is_res_names=False):
    lines = [
        f"    const/16 v2, {len(values):#x}\n",
        "    new-array v2, v2, [Ljava/lang/CharSequence;\n",
    ]
    for index, value in enumerate(values):
        lines.append(f"    const/16 v3, {index:#x}\n")
        if is_res_names:
            lines.append(load_res_str(4, res_name=value, scratch_reg=5))
        else:
            lines.append(f'    const-string v4, "{smali_str(value)}"\n')
        lines.append("    aput-object v4, v2, v3\n")
    if register != 2:
        lines.append(f"    move-object v{register}, v2\n")
    return "".join(lines)


def add_list(key, title_res, icon, label_res_names, values, desc_res_names):
    return (
        f"    new-instance v1, {DESCRIBED_LIST}\n"
        f"    invoke-direct {{v1, v0}}, {DESCRIBED_LIST}-><init>({CTX})V\n"
        + config(key, title_res, None, icon, desc_literal="%s")
        + text_array(2, label_res_names, is_res_names=True)
        + f"    iput-object v2, v1, {LIST}->g:[{TEXT}\n"
        + text_array(2, values, is_res_names=False)
        + f"    iput-object v2, v1, {LIST}->h:[{TEXT}\n"
        + text_array(2, desc_res_names, is_res_names=True)
        + f"    iput-object v2, v1, {DESCRIBED_LIST}->E:[{TEXT}\n"
        + f'    const-string v2, "{values[0]}"\n'
        + f"    iput-object v2, v1, {PREF}->v:Ljava/lang/Object;\n"
        + f"    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V\n\n"
    )


def add_switch(key, title_res, desc_res, icon, default):
    state = "TRUE" if default else "FALSE"
    return (
        f"    new-instance v1, {SWITCH}\n"
        f"    invoke-direct {{v1, v0}}, {SWITCH}-><init>({CTX})V\n"
        + config(key, title_res, desc_res, icon)
        + f"    sget-object v2, {BOOLEAN}->{state}:{BOOLEAN}\n"
        + f"    iput-object v2, v1, {PREF}->v:Ljava/lang/Object;\n"
        + f"    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V\n\n"
    )


def add_category(key, title_res, after, offset):
    return (
        f"    new-instance v6, {CATEGORY}\n"
        f"    invoke-direct {{v6, v0}}, {CATEGORY}-><init>({CTX})V\n"
        f'    const-string v2, "{key}"\n'
        f"    invoke-virtual {{v6, v2}}, {PREF}->J({STRING})V\n"
        + load_res_str(2, res_name=title_res, literal="", scratch_reg=5)
        + f"    invoke-virtual {{v6, v2}}, {PREF}->P({TEXT})V\n"
        f'    const-string v2, "{after}"\n'
        f"    const/4 v3, {offset}\n"
        f"    invoke-static {{p0, v2, v3}}, {SETTINGS}->orderAfter({GROUP}{TEXT}I)I\n"
        "    move-result v2\n"
        f"    invoke-virtual {{v6, v2}}, {PREF}->L(I)V\n"
        f"    invoke-virtual {{p0, v6}}, {GROUP}->ai({PREF})V\n\n"
    )


def check_patch_jump(patch_key, skip_label):
    return (
        f'    const-string v2, "{patch_key}"\n'
        f"    invoke-static {{v2}}, {HELPER}->isPatchEnabled({STRING})Z\n"
        "    move-result v2\n"
        f"    if-eqz v2, :{skip_label}\n\n"
    )


def check_any_patch_jump(patch_keys, enter_label, skip_label):
    lines = []
    for key in patch_keys:
        lines.append(
            f'    const-string v2, "{key}"\n'
            f"    invoke-static {{v2}}, {HELPER}->isPatchEnabled({STRING})Z\n"
            "    move-result v2\n"
            f"    if-nez v2, :{enter_label}\n"
        )
    lines.append(f"    goto :{skip_label}\n\n    :{enter_label}\n")
    return "".join(lines)


def patch_settings(decoded, stock_version, patch_version):
    list_preference = decoded / "smali_classes2/androidx/preference/ListPreference.smali"
    setter = f".method public final o({STRING})V"
    # Preserve the initialized flag from before the write. Preference setup
    # also calls this setter to restore the saved value or set the default.
    replace_once(
        list_preference, "    .locals 2\n",
        f"    .locals 3\n\n    iget-boolean v2, p0, {LIST}->E:Z\n",
        setter,
    )
    notify = f"    invoke-virtual {{p0}}, {PREF}->d()V"
    replace_once(
        list_preference, notify,
        notify + "\n\n    if-eqz v2, :cond_1\n\n"
        f"    invoke-static {{p0}}, {SETTINGS}->restartForTuning({PREF})V",
        setter,
    )

    fragment = decoded / "smali_classes2/rix.smali"
    # Stock adjusts category orders at runtime. Read the resulting hierarchy
    # after those adjustments and before the settings fragment handles deep links.
    entry = "    iget-object v0, p0, Lbc;->o:Landroid/os/Bundle;"
    replace_once(fragment, entry, (
        "    invoke-virtual {p0}, Lgeh;->m()Landroidx/preference/PreferenceScreen;\n"
        "    move-result-object v0\n"
        f"    invoke-static {{v0}}, {SETTINGS}->addPreferences({GROUP})V\n\n" + entry
    ), ".method public final ar()V")

    desc_target = f"    check-cast v0, {DESCRIBED_LIST}\n\n    iget-object v1, v0, {PREF}->r:Ljava/lang/String;"
    replace_once(
        fragment,
        desc_target,
        f"    check-cast v0, {DESCRIBED_LIST}\n\n"
        f"    invoke-static {{v0}}, {HELPER}->loadOptionDescriptions({DESCRIBED_LIST})V\n\n"
        f"    iget-object v1, v0, {PREF}->r:Ljava/lang/String;",
        f".method public final an({PREF})V",
    )

    brightness_ctrl = decoded / "smali/tfp.smali"
    replace_once(
        brightness_ctrl,
        ".method public final g(F)V\n    .locals 1\n\n    iget-object p0, p0, Ltfp;->b:Ljava/lang/Object;",
        ".method public final g(F)V\n"
        "    .locals 1\n\n"
        f"    invoke-static {{p1}}, {HELPER}->filterBrightness(F)F\n\n"
        "    move-result p1\n\n"
        "    iget-object p0, p0, Ltfp;->b:Ljava/lang/Object;",
    )

    settings_act = decoded / "smali_classes2/com/google/android/apps/camera/settings/activity/CameraGm3SettingsActivity.smali"
    replace_once(
        settings_act,
        "    invoke-super {p0}, Lhll;->onResume()V\n\n    return-void",
        "    invoke-super {p0}, Lhll;->onResume()V\n\n"
        f"    invoke-static {{p0}}, {HELPER}->applyDisplayBrightness(Landroid/app/Activity;)V\n\n"
        "    return-void",
        ".method protected final onResume()V",
    )
    replace_once(
        settings_act,
        "    invoke-super {p0}, Lhll;->onPause()V\n\n    return-void",
        "    invoke-super {p0}, Lhll;->onPause()V\n\n"
        f"    invoke-static {{p0}}, {SETTINGS}->applyPendingRestart(Landroid/app/Activity;)V\n\n"
        "    return-void",
        ".method protected final onPause()V",
    )

    pref_store = decoded / "smali/rgx.smali"
    replace_once(
        pref_store,
        ".method public final k(Ljava/lang/String;Z)V\n    .locals 4\n\n    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
        ".method public final k(Ljava/lang/String;Z)V\n"
        "    .locals 4\n\n"
        '    const-string v0, "pref_camera_max_brightness_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_skip_bright\n\n"
        f"    invoke-static {{p2}}, {HELPER}->onBrightnessPrefChanged(Z)V\n\n"
        "    :cond_skip_bright\n"
        '    const-string v0, "pref_camera_raw_compression_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stock_raw_set\n\n"
        f"    invoke-static {{p2}}, {HELPER}->setUncompressedRaw(Z)V\n\n"
        "    return-void\n\n"
        "    :cond_stock_raw_set\n"
        "    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
    )
    replace_once(
        pref_store,
        ".method public final l(Ljava/lang/String;)Z\n    .locals 2\n\n    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
        ".method public final l(Ljava/lang/String;)Z\n"
        "    .locals 2\n\n"
        '    const-string v0, "pref_camera_raw_compression_key"\n\n'
        "    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_stock_raw_get\n\n"
        "    const/4 v0, 0x1\n\n"
        f"    invoke-static {{v0}}, {HELPER}->filterCompressDng(Z)Z\n\n"
        "    move-result v0\n\n"
        "    xor-int/lit8 v0, v0, 0x1\n\n"
        "    return v0\n\n"
        "    :cond_stock_raw_get\n"
        "    iget-object v0, p0, Lrgx;->b:Ljava/lang/Object;",
    )

    tuning_checks = "".join(
        f'    const-string v1, "{key}"\n'
        f"    invoke-virtual {{v1, v0}}, {STRING}->equals(Ljava/lang/Object;)Z\n"
        "    move-result v1\n"
        "    if-nez v1, :restart\n"
        for key in RESTART_TUNING_KEYS
    )
    prefs = f""".class public final {SETTINGS}
.super Ljava/lang/Object;

.field private static sPendingRestart:Z

.method public static restartForTuning({PREF})V
    .locals 3
    iget-object v0, p0, {PREF}->r:{STRING}
{tuning_checks}
    return-void

    :restart
    sget-boolean v0, {SETTINGS}->sPendingRestart:Z
    if-nez v0, :done
    const/4 v0, 0x1
    sput-boolean v0, {SETTINGS}->sPendingRestart:Z
    :try_start_0
    iget-object v0, p0, {PREF}->j:{CTX}
    if-eqz v0, :done
    const-string v1, "tomte_restart_on_exit_toast"
    const-string v2, "Changes will apply when leaving Settings"
    invoke-static {{v0, v1, v2}}, {SETTINGS}->str({CTX}{STRING}{STRING}){STRING}
    move-result-object v1
    const/4 v2, 0x0
    invoke-static {{v0, v1, v2}}, Landroid/widget/Toast;->makeText({CTX}{TEXT}I)Landroid/widget/Toast;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{v0}}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    :done
    return-void
.end method

.method public static applyPendingRestart(Landroid/app/Activity;)V
    .locals 3
    sget-boolean v0, {SETTINGS}->sPendingRestart:Z
    if-eqz v0, :done
    if-eqz p0, :done
    invoke-virtual {{p0}}, Landroid/app/Activity;->isFinishing()Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x0
    sput-boolean v0, {SETTINGS}->sPendingRestart:Z
    :try_start_0
    invoke-virtual {{p0}}, {CTX}->getPackageName(){STRING}
    move-result-object v0
    const-string v1, "com.android.camera.CameraLauncher"
    new-instance v2, Landroid/content/ComponentName;
    invoke-direct {{v2, v0, v1}}, Landroid/content/ComponentName;-><init>({STRING}{STRING})V
    invoke-static {{v2}}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    :done
    return-void
.end method

.method public static str({CTX}{STRING}{STRING}){STRING}
    .locals 3
    :try_start_0
    if-eqz p0, :fallback
    invoke-virtual {{p0}}, {CTX}->getResources()Landroid/content/res/Resources;
    move-result-object v0
    if-eqz v0, :fallback
    const-string v1, "string"
    invoke-virtual {{p0}}, {CTX}->getPackageName(){STRING}
    move-result-object v2
    invoke-virtual {{v0, p1, v1, v2}}, Landroid/content/res/Resources;->getIdentifier({STRING}{STRING}{STRING})I
    move-result v1
    if-eqz v1, :fallback
    invoke-virtual {{v0, v1}}, Landroid/content/res/Resources;->getString(I){STRING}
    move-result-object v0
    if-eqz v0, :fallback
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    :fallback
    return-object p2
.end method

.method private static aboutSummary({CTX}{STRING}{STRING}){STRING}
    .locals 4
    :try_start_0
    if-eqz p0, :fallback
    invoke-virtual {{p0}}, {CTX}->getResources()Landroid/content/res/Resources;
    move-result-object v0
    if-eqz v0, :fallback
    const-string v1, "tomte_pref_about_version_fmt"
    const-string v2, "string"
    invoke-virtual {{p0}}, {CTX}->getPackageName(){STRING}
    move-result-object v3
    invoke-virtual {{v0, v1, v2, v3}}, Landroid/content/res/Resources;->getIdentifier({STRING}{STRING}{STRING})I
    move-result v1
    if-eqz v1, :fallback
    const/4 v2, 0x2
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0x0
    aput-object p1, v2, v3
    const/4 v3, 0x1
    aput-object p2, v2, v3
    invoke-virtual {{v0, v1, v2}}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;){STRING}
    move-result-object v0
    if-eqz v0, :fallback
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {{:try_start_0 .. :try_end_0}} :catch_0
    :catch_0
    :fallback
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "version "
    invoke-direct {{v0, v1}}, Ljava/lang/StringBuilder;-><init>({STRING})V
    invoke-virtual {{v0, p1}}, Ljava/lang/StringBuilder;->append({STRING})Ljava/lang/StringBuilder;
    const-string v1, " (v"
    invoke-virtual {{v0, v1}}, Ljava/lang/StringBuilder;->append({STRING})Ljava/lang/StringBuilder;
    invoke-virtual {{v0, p2}}, Ljava/lang/StringBuilder;->append({STRING})Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {{v0, v1}}, Ljava/lang/StringBuilder;->append({STRING})Ljava/lang/StringBuilder;
    invoke-virtual {{v0}}, Ljava/lang/StringBuilder;->toString(){STRING}
    move-result-object v0
    return-object v0
.end method

.method private static configure({PREF}{STRING}{TEXT}{TEXT}I)V
    .locals 4
    invoke-virtual {{p0, p1}}, {PREF}->J({STRING})V
    invoke-virtual {{p0, p2}}, {PREF}->P({TEXT})V
    invoke-virtual {{p0, p3}}, {PREF}->n({TEXT})V
    invoke-virtual {{p0, p4}}, {PREF}->H(I)V
    invoke-virtual {{p0}}, {PREF}->r()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{v0}}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget-object v2, p0, {PREF}->j:{CTX}
    const v3, 0x1010429
    filled-new-array {{v3}}, [I
    move-result-object v1
    invoke-virtual {{v2, v1}}, {CTX}->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {{v2, v3}}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual {{v2}}, Landroid/content/res/TypedArray;->recycle()V
    if-eqz v1, :done
    invoke-virtual {{v0, v1}}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
    :done
    return-void
.end method

.method private static migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    .locals 2
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    if-eqz v0, :done
    invoke-interface {{v0, p1}}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :done
    instance-of v1, v0, Ljava/lang/Boolean;
    if-nez v1, :done

    instance-of v1, v0, {STRING}
    if-eqz v1, :check_num
    check-cast v0, {STRING}
    const-string v1, "1"
    invoke-virtual {{v1, v0}}, {STRING}->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true_val
    const-string v1, "true"
    invoke-virtual {{v1, v0}}, {STRING}->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true_val
    const-string v1, "uncompressed"
    invoke-virtual {{v1, v0}}, {STRING}->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true_val
    goto :false_val

    :check_num
    instance-of v1, v0, Ljava/lang/Number;
    if-eqz v1, :remove_val
    check-cast v0, Ljava/lang/Number;
    invoke-virtual {{v0}}, Ljava/lang/Number;->intValue()I
    move-result v0
    if-eqz v0, :false_val

    :true_val
    const/4 v0, 0x1
    goto :write_val

    :false_val
    const/4 v0, 0x0

    :write_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1, v0}}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void

    :remove_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1}}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method private static migrateMotionPhotoStabPref(Landroid/content/SharedPreferences;{STRING})V
    .locals 2
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    if-eqz v0, :done
    invoke-interface {{v0, p1}}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :done
    instance-of v1, v0, {STRING}
    if-nez v1, :done

    instance-of v1, v0, Ljava/lang/Boolean;
    if-eqz v1, :remove_val
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual {{v0}}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :off_val
    const-string v0, "soft"
    goto :write_val

    :off_val
    const-string v0, "off"

    :write_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1, v0}}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void

    :remove_val
    invoke-interface {{p0}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1, p1}}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {{v1}}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method private static migrateRawPreference({GROUP})V
    .locals 2
    iget-object v0, p0, {PREF}->k:Lgep;
    if-eqz v0, :done
    invoke-virtual {{v0}}, Lgep;->d()Landroid/content/SharedPreferences;
    move-result-object v0
    if-eqz v0, :done
    const-string v1, "pref_camera_raw_compression_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_max_brightness_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_focal_length_cycling_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_raw_separate_folder_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_remove_raw_preview_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_enabled_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_model_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_date_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_time_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_camera_timestamp_look_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_video_selfie_mirror_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_motion_photo_audio_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_motion_photo_stab_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateMotionPhotoStabPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_motion_photo_rapid_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_brightness_offset_mode_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_disable_face_brightening_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_extra_hdr_raw_clean_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    const-string v1, "pref_motion_photo_stop_on_tilt_key"
    invoke-static {{v0, v1}}, {SETTINGS}->migrateBoolPref(Landroid/content/SharedPreferences;{STRING})V
    :done
    return-void
.end method

.method private static reserveSectionOrders({GROUP})V
    .locals 5
    iget-object v0, p0, {GROUP}->b:Ljava/util/List;
    invoke-static {{v0}}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    const/4 v1, 0x0
    invoke-interface {{v0}}, Ljava/util/List;->size()I
    move-result v2
    :next
    if-ge v1, v2, :done
    invoke-interface {{v0, v1}}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, {PREF}
    shl-int/lit8 v4, v1, 0x2
    invoke-virtual {{v3, v4}}, {PREF}->L(I)V
    add-int/lit8 v1, v1, 0x1
    goto :next
    :done
    return-void
.end method

.method private static orderAfter({GROUP}{TEXT}I)I
    .locals 1
    invoke-virtual {{p0, p1}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v0
    if-eqz v0, :append
    iget v0, v0, {PREF}->p:I
    add-int/2addr p2, v0
    return p2
    :append
    const v0, 0x7ffffff8
    add-int/2addr p2, v0
    return p2
.end method

.method private static removeRow({GROUP}{TEXT})V
    .locals 1
    invoke-virtual {{p0, p1}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {{p0, v0}}, {GROUP}->ag({PREF})Z
    :done
    return-void
.end method

.method public static addPreferences({GROUP})V
    .locals 9
    if-nez p0, :has_preferences
    return-void
    :has_preferences
    invoke-static {{p0}}, {SETTINGS}->migrateRawPreference({GROUP})V
    invoke-static {{p0}}, {SETTINGS}->reserveSectionOrders({GROUP})V
    iget-object v0, p0, {PREF}->j:{CTX}

"""
    prefs += check_patch_jump("photo_viewer", "skip_photo_viewer")
    prefs += f"""    const-string v2, "pref_category_general"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-eqz v6, :skip_photo_viewer
    new-instance v1, {LIST}
    invoke-direct {{v1, v0}}, {LIST}-><init>({CTX})V
"""
    prefs += config(
        "pref_camera_photo_viewer",
        "tomte_pref_photo_viewer_title",
        "tomte_pref_photo_viewer_desc",
        "photo_viewer",
    )
    prefs += f"""    invoke-static {{v1}}, {PHOTO_VIEWER}->populate({LIST})V
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V

    :skip_photo_viewer
"""
    prefs += check_patch_jump("max_brightness", "skip_max_brightness")
    prefs += f"""    const-string v2, "pref_advanced_capture"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-nez v6, :add_max_brightness
    const-string v2, "pref_category_general"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-eqz v6, :skip_max_brightness

    :add_max_brightness
"""
    prefs += add_switch(
        "pref_camera_max_brightness_key",
        "tomte_pref_max_brightness_title",
        "tomte_pref_max_brightness_desc",
        "brightness",
        False,
    )
    prefs += f"""    const/4 v2, 0x3
    invoke-virtual {{v1, v2}}, {PREF}->L(I)V

    :skip_max_brightness
"""
    prefs += check_any_patch_jump(
        (
            "camera_looks",
            "photo_quality",
            "zoom_10x",
            "raw_options",
            "remove_raw_preview",
            "brightness_offset_mode",
            "disable_face_brightening",
            "extra_hdr_denoise",
        ),
        "enter_advanced_photo",
        "skip_advanced_photo",
    )
    prefs += add_category("pref_category_advanced_settings", "tomte_cat_advanced_photo", PHOTO_CATEGORY, 1)
    prefs += check_patch_jump("camera_looks", "skip_lut_manager")
    prefs += f"    invoke-static {{v6}}, {HELPER}->addLutManagerPreference({CATEGORY})V\n\n    :skip_lut_manager\n"
    prefs += check_patch_jump("photo_quality", "skip_photo_quality")
    prefs += add_list(
        "pref_camera_jpeg_quality_key",
        "tomte_pref_jpeg_quality_title",
        "quality",
        ("tomte_pref_jpeg_quality_l0", "tomte_pref_jpeg_quality_l1", "tomte_pref_jpeg_quality_l2"),
        ("100", "98", "95"),
        ("tomte_pref_jpeg_quality_d0", "tomte_pref_jpeg_quality_d1", "tomte_pref_jpeg_quality_d2"),
    )
    prefs += add_list(
        "pref_camera_noise_reduction_key",
        "tomte_pref_photo_nr_title",
        "texture",
        ("tomte_pref_photo_nr_l0", "tomte_pref_photo_nr_l1", "tomte_pref_photo_nr_l2"),
        ("stock", "minimal", "off"),
        ("tomte_pref_photo_nr_d0", "tomte_pref_photo_nr_d1", "tomte_pref_photo_nr_d2"),
    )
    prefs += add_list(
        "pref_camera_sharpness_key",
        "tomte_pref_photo_sharp_title",
        "detail",
        ("tomte_pref_photo_sharp_l0", "tomte_pref_photo_sharp_l1", "tomte_pref_photo_sharp_l2"),
        ("standard", "natural", "soft"),
        ("tomte_pref_photo_sharp_d0", "tomte_pref_photo_sharp_d1", "tomte_pref_photo_sharp_d2"),
    )
    prefs += "    :skip_photo_quality\n"
    prefs += check_patch_jump("zoom_10x", "skip_focal_cycle")
    prefs += add_switch(
        "pref_camera_focal_length_cycling_key",
        "tomte_pref_focal_cycle_title",
        "tomte_pref_focal_cycle_desc",
        "camera",
        False,
    )
    prefs += "    :skip_focal_cycle\n"
    prefs += check_patch_jump("raw_options", "skip_raw_options")
    prefs += add_switch(
        "pref_camera_raw_compression_key",
        "tomte_pref_uncompressed_raw_title",
        "tomte_pref_uncompressed_raw_desc",
        "raw",
        False,
    )
    prefs += add_switch(
        "pref_camera_raw_separate_folder_key",
        "tomte_pref_raw_folder_title",
        "tomte_pref_raw_folder_desc",
        "raw",
        False,
    )
    prefs += "    :skip_raw_options\n"
    prefs += check_patch_jump("remove_raw_preview", "skip_remove_raw_preview")
    prefs += add_switch(
        "pref_remove_raw_preview_key",
        "tomte_pref_remove_raw_preview_title",
        "tomte_pref_remove_raw_preview_desc",
        "raw",
        False,
    )
    prefs += "    :skip_remove_raw_preview\n"
    prefs += check_patch_jump("brightness_offset_mode", "skip_brightness_offset")
    prefs += add_switch(
        "pref_brightness_offset_mode_key",
        "tomte_pref_brightness_offset_title",
        "tomte_pref_brightness_offset_desc",
        "brightness",
        False,
    )
    prefs += "    :skip_brightness_offset\n"
    prefs += check_patch_jump("disable_face_brightening", "skip_disable_face_bright")
    prefs += add_switch(
        "pref_disable_face_brightening_key",
        "tomte_pref_disable_face_bright_title",
        "tomte_pref_disable_face_bright_desc",
        "colors",
        False,
    )
    prefs += "    :skip_disable_face_bright\n"
    prefs += check_patch_jump("extra_hdr_denoise", "skip_extra_hdr_denoise")
    prefs += add_switch(
        "pref_extra_hdr_raw_clean_key",
        "tomte_pref_extra_hdr_clean_title",
        "tomte_pref_extra_hdr_clean_desc",
        "texture",
        False,
    )
    prefs += "    :skip_extra_hdr_denoise\n    :skip_advanced_photo\n"

    prefs += check_any_patch_jump(
        ("video_tuning", "selfie_video_mirror", "video_audio_source"),
        "enter_advanced_video",
        "skip_advanced_video",
    )
    prefs += add_category("pref_category_advanced_video", "tomte_cat_advanced_video", VIDEO_CATEGORY, 1)
    prefs += check_patch_jump("video_tuning", "skip_video_tuning")
    prefs += add_list(
        "pref_video_sharpness_key",
        "tomte_pref_video_sharp_title",
        "detail",
        ("tomte_pref_video_sharp_l0", "tomte_pref_video_sharp_l1", "tomte_pref_video_sharp_l2"),
        ("stock", "reduced", "off"),
        ("tomte_pref_video_sharp_d0", "tomte_pref_video_sharp_d1", "tomte_pref_video_sharp_d2"),
    )
    prefs += add_list(
        "pref_video_noise_reduction_key",
        "tomte_pref_video_nr_title",
        "texture",
        ("tomte_pref_video_nr_l0", "tomte_pref_video_nr_l1", "tomte_pref_video_nr_l2"),
        ("stock", "minimal", "off"),
        ("tomte_pref_video_nr_d0", "tomte_pref_video_nr_d1", "tomte_pref_video_nr_d2"),
    )
    prefs += add_list(
        "pref_video_bitrate_key",
        "tomte_pref_video_quality_title",
        "video",
        ("tomte_pref_video_quality_l0", "tomte_pref_video_quality_l1", "tomte_pref_video_quality_l2"),
        ("stock", "high", "ultra"),
        ("tomte_pref_video_quality_d0", "tomte_pref_video_quality_d1", "tomte_pref_video_quality_d2"),
    )
    prefs += add_list(
        "pref_video_stabilization_mode_key",
        "tomte_pref_video_stab_title",
        "stabilization",
        ("tomte_pref_video_stab_l0", "tomte_pref_video_stab_l1", "tomte_pref_video_stab_l2"),
        ("standard", "ois_only", "off"),
        ("tomte_pref_video_stab_d0", "tomte_pref_video_stab_d1", "tomte_pref_video_stab_d2"),
    )
    prefs += "    :skip_video_tuning\n"
    prefs += check_patch_jump("selfie_video_mirror", "skip_video_selfie_mirror")
    prefs += add_switch(
        "pref_video_selfie_mirror_key",
        "tomte_pref_video_selfie_mirror_title",
        "tomte_pref_video_selfie_mirror_desc",
        "camera",
        False,
    )
    prefs += "    :skip_video_selfie_mirror\n"
    prefs += check_patch_jump("video_audio_source", "skip_video_audio_source")
    prefs += add_list(
        "pref_video_audio_source_key",
        "tomte_pref_video_audio_src_title",
        "video",
        (
            "tomte_pref_video_audio_src_l0",
            "tomte_pref_video_audio_src_l1",
            "tomte_pref_video_audio_src_l2",
            "tomte_pref_video_audio_src_l3",
            "tomte_pref_video_audio_src_l4",
        ),
        ("stock", "unprocessed", "camcorder", "mic", "voice"),
        (
            "tomte_pref_video_audio_src_d0",
            "tomte_pref_video_audio_src_d1",
            "tomte_pref_video_audio_src_d2",
            "tomte_pref_video_audio_src_d3",
            "tomte_pref_video_audio_src_d4",
        ),
    )
    prefs += "    :skip_video_audio_source\n    :skip_advanced_video\n"

    prefs += check_any_patch_jump(
        (
            "motion_photo_audio",
            "motion_photo_quality",
            "motion_photo_length",
            "motion_photo_stabilization",
            "motion_photo_rapid_shots",
            "motion_photo_tilt_stop",
        ),
        "enter_motion_photo",
        "skip_motion_photo",
    )
    prefs += add_category("pref_category_motion_photo", "tomte_cat_motion_photo", PHOTO_CATEGORY, 2)
    prefs += check_patch_jump("motion_photo_audio", "skip_mp_audio")
    prefs += add_switch(
        "pref_motion_photo_audio_key",
        "tomte_pref_mp_audio_title",
        "tomte_pref_mp_audio_desc",
        "video",
        False,
    )
    prefs += "    :skip_mp_audio\n"
    prefs += check_patch_jump("motion_photo_quality", "skip_mp_quality")
    prefs += add_list(
        "pref_motion_photo_res_key",
        "tomte_pref_mp_res_title",
        "quality",
        (
            "tomte_pref_mp_res_l0",
            "tomte_pref_mp_res_l1",
            "tomte_pref_mp_res_l2",
            "tomte_pref_mp_res_l3",
            "tomte_pref_mp_res_l4",
        ),
        ("stock", "hd", "fhd", "4k", "12mp"),
        (
            "tomte_pref_mp_res_d0",
            "tomte_pref_mp_res_d1",
            "tomte_pref_mp_res_d2",
            "tomte_pref_mp_res_d3",
            "tomte_pref_mp_res_d4",
        ),
    )
    prefs += add_list(
        "pref_motion_photo_bitrate_key",
        "tomte_pref_mp_bitrate_title",
        "detail",
        (
            "tomte_pref_mp_bitrate_l0",
            "tomte_pref_mp_bitrate_l1",
            "tomte_pref_mp_bitrate_l2",
            "tomte_pref_mp_bitrate_l3",
        ),
        ("stock", "12m", "38m", "60m"),
        (
            "tomte_pref_mp_bitrate_d0",
            "tomte_pref_mp_bitrate_d1",
            "tomte_pref_mp_bitrate_d2",
            "tomte_pref_mp_bitrate_d3",
        ),
    )
    prefs += "    :skip_mp_quality\n"
    prefs += check_patch_jump("motion_photo_length", "skip_mp_length")
    prefs += add_list(
        "pref_motion_photo_pre_key",
        "tomte_pref_mp_pre_title",
        "time",
        (
            "tomte_pref_mp_pre_l0",
            "tomte_pref_mp_pre_l1",
            "tomte_pref_mp_pre_l2",
            "tomte_pref_mp_pre_l3",
        ),
        ("stock", "1.0", "2.0", "3.0"),
        (
            "tomte_pref_mp_pre_d0",
            "tomte_pref_mp_pre_d1",
            "tomte_pref_mp_pre_d2",
            "tomte_pref_mp_pre_d3",
        ),
    )
    prefs += add_list(
        "pref_motion_photo_post_key",
        "tomte_pref_mp_post_title",
        "time",
        (
            "tomte_pref_mp_post_l0",
            "tomte_pref_mp_post_l1",
            "tomte_pref_mp_post_l2",
            "tomte_pref_mp_post_l3",
        ),
        ("stock", "1.0", "2.0", "3.0"),
        (
            "tomte_pref_mp_post_d0",
            "tomte_pref_mp_post_d1",
            "tomte_pref_mp_post_d2",
            "tomte_pref_mp_post_d3",
        ),
    )
    prefs += "    :skip_mp_length\n"
    prefs += check_patch_jump("motion_photo_stabilization", "skip_mp_stab")
    prefs += add_list(
        "pref_motion_photo_stab_key",
        "tomte_pref_mp_stab_title",
        "stabilization",
        (
            "tomte_pref_mp_stab_l0",
            "tomte_pref_mp_stab_l1",
            "tomte_pref_mp_stab_l2",
        ),
        ("soft", "optical", "off"),
        (
            "tomte_pref_mp_stab_d0",
            "tomte_pref_mp_stab_d1",
            "tomte_pref_mp_stab_d2",
        ),
    )
    prefs += "    :skip_mp_stab\n"
    prefs += check_patch_jump("motion_photo_rapid_shots", "skip_mp_rapid")
    prefs += add_switch(
        "pref_motion_photo_rapid_key",
        "tomte_pref_mp_rapid_title",
        "tomte_pref_mp_rapid_desc",
        "camera",
        True,
    )
    prefs += "    :skip_mp_rapid\n"
    prefs += check_patch_jump("motion_photo_tilt_stop", "skip_mp_tilt_stop")
    prefs += add_switch(
        "pref_motion_photo_stop_on_tilt_key",
        "tomte_pref_mp_tilt_stop_title",
        "tomte_pref_mp_tilt_stop_desc",
        "stabilization",
        True,
    )
    prefs += "    :skip_mp_tilt_stop\n    :skip_motion_photo\n\n"

    prefs += check_patch_jump("photo_timestamp", "skip_photo_timestamp")
    prefs += add_category("pref_category_photo_timestamp", None, PHOTO_CATEGORY, 3)
    prefs += add_switch(
        "pref_camera_timestamp_enabled_key",
        "tomte_pref_ts_enabled_title",
        "tomte_pref_ts_enabled_desc",
        "camera",
        False,
    )
    prefs += "    move-object v7, v1\n    const/4 v8, 0x6\n    new-array v8, v8, [Landroidx/preference/Preference;\n\n"
    for index, (key, title_res, icon, default) in enumerate((
        ("model", "tomte_pref_ts_model_title", "model", True),
        ("date", "tomte_pref_ts_date_title", "date", True),
        ("time", "tomte_pref_ts_time_title", "time", False),
        ("look", "tomte_pref_ts_look_title", "colors", False),
    )):
        prefs += add_switch(f"pref_camera_timestamp_{key}_key", title_res, None, icon, default)
        prefs += f"    const/4 v2, {index}\n    aput-object v1, v8, v2\n\n"
    prefs += add_list(
        "pref_camera_timestamp_date_format_key",
        "tomte_pref_ts_date_fmt_title",
        "date",
        (
            "tomte_pref_ts_date_fmt_l0",
            "tomte_pref_ts_date_fmt_l1",
            "tomte_pref_ts_date_fmt_l2",
            "tomte_pref_ts_date_fmt_l3",
            "tomte_pref_ts_date_fmt_l4",
        ),
        ("auto", "dmy_slash", "mdy_slash", "ymd_dash", "d_mmm_y"),
        (
            "tomte_pref_ts_date_fmt_d0",
            "tomte_pref_ts_date_fmt_d1",
            "tomte_pref_ts_date_fmt_d2",
            "tomte_pref_ts_date_fmt_d3",
            "tomte_pref_ts_date_fmt_d4",
        ),
    )
    prefs += "    const/4 v2, 0x4\n    aput-object v1, v8, v2\n\n"
    prefs += f"""    new-instance v1, {PREF}
    invoke-direct {{v1, v0}}, {PREF}-><init>({CTX})V
"""
    prefs += config(
        "pref_camera_timestamp_signature_key",
        "tomte_pref_ts_sig_title",
        "tomte_pref_ts_sig_desc",
        "detail",
    )
    prefs += f"""    invoke-static {{v0}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->getSignatureSummary({CTX}){STRING}
    move-result-object v2
    invoke-virtual {{v1, v2}}, {PREF}->n({TEXT})V
    new-instance v2, L{HELPER_PACKAGE}/TomteTimestampSignature;
    invoke-direct {{v2, v1}}, L{HELPER_PACKAGE}/TomteTimestampSignature;-><init>({PREF})V
    iput-object v2, v1, {PREF}->o:Lgdy;
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V
    const/4 v2, 0x5
    aput-object v1, v8, v2

"""
    prefs += f"""    new-instance v1, {LISTENER}
    invoke-direct {{v1, v8}}, {LISTENER}-><init>([{PREF})V
    invoke-virtual {{v7, v1}}, {PREF}->K(Lgdx;)V
    iget-boolean v2, v7, Landroidx/preference/TwoStatePreference;->a:Z
    invoke-virtual {{v1, v2}}, {LISTENER}->show(Z)V

    :skip_photo_timestamp
"""
    prefs += f"""

    const-string v2, "pref_category_help_and_feedback"
    invoke-virtual {{p0, v2}}, {GROUP}->l({TEXT}){PREF}
    move-result-object v6
    check-cast v6, {CATEGORY}
    if-nez v6, :show_about
    new-instance v6, {CATEGORY}
    invoke-direct {{v6, v0}}, {CATEGORY}-><init>({CTX})V

    :show_about
    const-string v2, "pref_launch_help"
    invoke-static {{v6, v2}}, {SETTINGS}->removeRow({GROUP}{TEXT})V
    const-string v2, "pref_launch_feedback"
    invoke-static {{v6, v2}}, {SETTINGS}->removeRow({GROUP}{TEXT})V
    const-string v2, "pref_category_about"
    invoke-virtual {{v6, v2}}, {PREF}->J({STRING})V
""" + load_res_str(2, res_name="tomte_cat_about", scratch_reg=5) + f"""    invoke-virtual {{v6, v2}}, {PREF}->P({TEXT})V
    const v2, 0x7ffffffe
    invoke-virtual {{v6, v2}}, {PREF}->L(I)V
    const/4 v2, 0x1
    invoke-virtual {{v6, v2}}, {PREF}->Q(Z)V
    invoke-virtual {{p0, v6}}, {GROUP}->ai({PREF})V

    new-instance v1, {PREF}
    invoke-direct {{v1, v0}}, {PREF}-><init>({CTX})V
    const-string v2, "pref_about_key"
    const-string v3, "Pixel Camera"
    const-string v4, "{stock_version}"
    const-string v5, "{patch_version}"
    invoke-static {{v0, v4, v5}}, {SETTINGS}->aboutSummary({CTX}{STRING}{STRING}){STRING}
    move-result-object v4
    const v5, {ICONS["info"]:#x}
    invoke-static {{v1, v2, v3, v4, v5}}, {SETTINGS}->configure({PREF}{STRING}{TEXT}{TEXT}I)V
    const/4 v2, 0x0
    invoke-virtual {{v1, v2}}, {PREF}->L(I)V
    invoke-virtual {{v6, v1}}, {GROUP}->ai({PREF})V
    return-void
.end method
"""
    listener = f""".class public final {LISTENER}
.super Ljava/lang/Object;
.implements Lgdx;

.field private final children:[{PREF}

.method public constructor <init>([{PREF})V
    .locals 0
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, {LISTENER}->children:[{PREF}
    return-void
.end method

.method public show(Z)V
    .locals 4
    iget-object v0, p0, {LISTENER}->children:[{PREF}
    array-length v1, v0
    const/4 v2, 0x0
    :next
    if-ge v2, v1, :done
    aget-object v3, v0, v2
    invoke-virtual {{v3, p1}}, {PREF}->Q(Z)V
    add-int/lit8 v2, v2, 0x1
    goto :next
    :done
    return-void
.end method

.method public b({PREF}Ljava/lang/Object;)Z
    .locals 0
    check-cast p2, {BOOLEAN}
    invoke-virtual {{p2}}, {BOOLEAN}->booleanValue()Z
    move-result p2
    invoke-virtual {{p0, p2}}, {LISTENER}->show(Z)V
    const/4 p2, 0x1
    return p2
.end method
"""
    sig_listener = f""".class public final L{HELPER_PACKAGE}/TomteTimestampSignature;
.super Ljava/lang/Object;
.implements Lgdy;
.implements Ljava/lang/Runnable;

.field private final pref:{PREF}

.method public constructor <init>({PREF})V
    .locals 0
    invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    return-void
.end method

.method public a({PREF})Z
    .locals 1
    iget-object v0, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    iget-object v0, v0, {PREF}->j:{CTX}
    invoke-static {{v0, p0}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->showSignatureDialog({CTX}Ljava/lang/Runnable;)V
    const/4 v0, 0x1
    return v0
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, L{HELPER_PACKAGE}/TomteTimestampSignature;->pref:{PREF}
    iget-object v1, v0, {PREF}->j:{CTX}
    invoke-static {{v1}}, L{HELPER_PACKAGE}/TomtePhotoTimestamp;->getSignatureSummary({CTX}){STRING}
    move-result-object v1
    invoke-virtual {{v0, v1}}, {PREF}->n({TEXT})V
    return-void
.end method
"""
    helper_dir = decoded / "smali_classes3" / HELPER_PACKAGE
    (helper_dir / "TomteCameraSettings.smali").write_text(prefs, encoding="utf-8")
    (helper_dir / "TomteTimestampVisibility.smali").write_text(listener, encoding="utf-8")
    (helper_dir / "TomteTimestampSignature.smali").write_text(sig_listener, encoding="utf-8")
    viewer = Path(__file__).with_name("photo_viewer_113.smali").read_text(encoding="utf-8")
    (helper_dir / "TomtePhotoViewer.smali").write_text(viewer, encoding="utf-8")
