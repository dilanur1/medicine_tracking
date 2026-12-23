// lib/app_strings.dart
import 'package:flutter/material.dart';

class AppStrings {
  final Locale locale;
  AppStrings(this.locale);

  String get _lang {
    final langCode = locale.languageCode;
    return langCode;
  }



  String get appTitle {
    switch (_lang) {
      case 'tr': return 'İlaç Takibi';
      case 'es': return 'Control de Medicamentos';
      case 'de': return 'Medikamenten-Tracker';
      case 'fr': return 'Suivi des Médicaments';
      case 'it': return 'Monitoraggio Farmaci';
      case 'ru': return 'Контроль лекарств';
      case 'zh': return '服药提醒';
      case 'ja': return '服薬管理';
      case 'ar': return 'متابعة الأدوية';
      default: return 'Medicine Tracker';
    }
  }

  String get dailyDoses {
    switch (_lang) {
      case 'tr': return 'Günlük Dozlar';
      case 'es': return 'Dosis Diarias';
      case 'de': return 'Tägliche Dosen';
      case 'fr': return 'Doses Quotidiennes';
      case 'it': return 'Dosi Giornaliere';
      case 'ru': return 'Ежедневные дозы';
      case 'zh': return '每日剂量';
      case 'ja': return '毎日の服用量';
      case 'ar': return 'الجرعات اليومية';
      default: return 'Daily Doses';
    }
  }

  String get myMedicines {
    switch (_lang) {
      case 'tr': return 'İlaçlarım';
      case 'es': return 'Mis Medicamentos';
      case 'de': return 'Meine Medikamente';
      case 'fr': return 'Mes Médicaments';
      case 'it': return 'I Miei Farmaci';
      case 'ru': return 'Мои лекарства';
      case 'zh': return '我的药物';
      case 'ja': return 'マイ薬';
      case 'ar': return 'أدويتي';
      default: return 'My Medicines';
    }
  }

  // AppStrings sınıfına eklenecekler:
  String get everyDay {
    switch (_lang) {
      case 'tr': return 'Her Gün';
      case 'es': return 'Todos los días';
      case 'de': return 'Jeden Tag';
      case 'fr': return 'Tous les jours';
      case 'it': return 'Ogni giorno';
      case 'ru': return 'Каждый день';
      case 'zh': return '每天';
      case 'ja': return '毎日';
      case 'ar': return 'كل يوم';
      default: return 'Every Day';
    }
  }

  String get customInterval {
    switch (_lang) {
      case 'tr': return 'Belirli Aralıklarla (X günde bir)';
      case 'es': return 'Intervalo personalizado (Cada X días)';
      case 'de': return 'Benutzerdefiniertes Intervall (Alle X Tage)';
      case 'fr': return 'Intervalle personnalisé (Tous les X jours)';
      case 'it': return 'Intervallo personalizzato (Ogni X giorni)';
      case 'ru': return 'Каждые X дней';
      case 'zh': return '自定义间隔（每隔X天）';
      case 'ja': return 'カスタム間隔（X日ごと）';
      case 'ar': return 'فترة مخصصة (كل X أيام)';
      default: return 'Custom Interval (Every X days)';
    }
  }

  String get intervalDaysLabel {
    switch (_lang) {
      case 'tr': return 'Kaç günde bir içilecek?';
      case 'es': return '¿Cada cuántos días se tomará?';
      case 'de': return 'Alle wie viele Tage einzunehmen?';
      case 'fr': return "Quel est l'intervalle de combien de jours ?";
      case 'it': return "Qual è l'intervallo di giorni?";
      case 'ru': return 'Какой интервал в днях?';
      case 'zh': return '間隔多少天？';
      case 'ja': return '何日おきですか？';
      case 'ar': return 'ما هي الفترة الفاصلة بالأيام؟';
      default: return 'How many days interval?';
    }
  }

  String get today {
    switch (_lang) {
      case 'tr': return 'Bugün';
      case 'es': return 'Hoy';
      case 'de': return 'Heute';
      case 'fr': return 'Aujourd\'hui';
      case 'it': return 'Oggi';
      case 'ru': return 'Сегодня';
      case 'zh': return '今天';
      case 'ja': return '今日';
      case 'ar': return 'اليوم';
      default: return 'Today';
    }
  }

  String get yesterday {
    switch (_lang) {
      case 'tr': return 'Dün';
      case 'es': return 'Ayer';
      case 'de': return 'Gestern';
      case 'fr': return 'Hier';
      case 'it': return 'Ieri';
      case 'ru': return 'Вчера';
      case 'zh': return '昨天';
      case 'ja': return '昨日';
      case 'ar': return 'أمس';
      default: return 'Yesterday';
    }
  }

  String get tomorrow {
    switch (_lang) {
      case 'tr': return 'Yarın';
      case 'es': return 'Mañana';
      case 'de': return 'Morgen';
      case 'fr': return 'Demain';
      case 'it': return 'Domani';
      case 'ru': return 'Завтра';
      case 'zh': return '明天';
      case 'ja': return '明日';
      case 'ar': return 'غدا';
      default: return 'Tomorrow';
    }
  }

  String get addMedicine {
    switch (_lang) {
      case 'tr': return 'İlaç Ekle';
      case 'es': return 'Añadir Medicamento';
      case 'de': return 'Medikament hinzufügen';
      case 'fr': return 'Ajouter un Médicament';
      case 'it': return 'Aggiungi Farmaco';
      case 'ru': return 'Добавить лекарство';
      case 'zh': return '添加药物';
      case 'ja': return '薬を追加';
      case 'ar': return 'إضافة دواء';
      default: return 'Add Medicine';
    }
  }

  String get navDaily {
    switch (_lang) {
      case 'tr': return 'Günlük';
      case 'es': return 'Diario';
      case 'de': return 'Täglich';
      case 'fr': return 'Quotidien';
      case 'it': return 'Giornaliero';
      case 'ru': return 'Ежедневно';
      case 'zh': return '日常';
      case 'ja': return 'デイリー';
      case 'ar': return 'يومي';
      default: return 'Daily';
    }
  }

  String get delete {
    switch (_lang) {
      case 'tr': return 'Sil';
      case 'es': return 'Eliminar';
      case 'de': return 'Löschen';
      case 'fr': return 'Supprimer';
      case 'it': return 'Elimina';
      case 'ru': return 'Удалить';
      case 'zh': return '删除';
      case 'ja': return '削除';
      case 'ar': return 'حذف';
      default: return 'Delete';
    }
  }

  String get deleteMedicine {
    switch (_lang) {
      case 'tr': return 'İlacı sil';
      case 'es': return 'Eliminar medicamento';
      case 'de': return 'Medikament löschen';
      case 'fr': return 'Supprimer le médicament';
      case 'it': return 'Elimina farmaco';
      case 'ru': return 'Удалить лекарство';
      case 'zh': return '删除药物';
      case 'ja': return '薬を削除';
      case 'ar': return 'حذف الدواء';
      default: return 'Delete medicine';
    }
  }

  String get deleteConfirmation {
    switch (_lang) {
      case 'tr': return 'Bu ilacı silmek istediğinize emin misiniz?';
      case 'es': return '¿Estás seguro de que deseas eliminar este medicamento?';
      case 'de': return 'Möchten Sie dieses Medikament wirklich löschen?';
      case 'fr': return 'Êtes-vous sûr de vouloir supprimer ce médicament ?';
      case 'it': return 'Sei sicuro di voler eliminare questo medicinale?';
      case 'ru': return 'Вы уверены, что хотите удалить это лекарство?';
      case 'zh': return '您確定要刪除這種藥物嗎？';
      case 'ja': return 'この薬を削除してもよろしいですか？';
      case 'ar': return 'هل أنت متأكد من أنك تريد حذف هذا الدواء؟';
      default: return 'Are you sure you want to delete this medicine?';
    }
  }

  String get navMedicines {
    switch (_lang) {
      case 'tr': return 'İlaçlar';
      case 'es': return 'Medicamentos';
      case 'de': return 'Medikamente';
      case 'fr': return 'Médicaments';
      case 'it': return 'Farmaci';
      case 'ru': return 'Лекарства';
      case 'zh': return '药物';
      case 'ja': return '薬';
      case 'ar': return 'الأدوية';
      default: return 'Medicines';
    }
  }

  String get noDoses {
    switch (_lang) {
      case 'tr': return 'Bugün için doz bulunmuyor.';
      case 'es': return 'No hay dosis para este día.';
      case 'de': return 'Keine Dosen für diesen Tag.';
      case 'fr': return 'Aucune dose pour ce jour.';
      case 'it': return 'Nessuna dose per questo giorno.';
      case 'ru': return 'На этот день доз нет.';
      case 'zh': return '今天没有剂量。';
      case 'ja': return 'この日の用量はありません。';
      case 'ar': return 'لا توجد جرعات لهذا اليوم.';
      default: return 'No doses for this day.';
    }
  }

  String get noMedicine {
    switch (_lang) {
      case 'tr': return 'Henüz ilaç eklemediniz.';
      case 'es': return 'Aún no has añadido medicamentos.';
      case 'de': return 'Du hast noch keine Medikamente hinzugefügt.';
      case 'fr': return 'Vous n’avez pas encore ajouté de médicament.';
      case 'it': return 'Non hai ancora aggiunto farmaci.';
      case 'ru': return 'Вы ещё не добавили лекарства.';
      case 'zh': return '您还没有添加药物。';
      case 'ja': return 'まだ薬を追加していません。';
      case 'ar': return 'لم تقم بإضافة أي دواء بعد.';
      default: return 'No medicines added yet.';
    }
  }

  String get missed {
    switch (_lang) {
      case 'tr': return 'Kaçırıldı';
      case 'es': return 'Perdido';
      case 'de': return 'Verpasst';
      case 'fr': return 'Manqué';
      case 'it': return 'Saltato';
      case 'ru': return 'Пропущено';
      case 'zh': return '已错过';
      case 'ja': return '逃した';
      case 'ar': return 'فائتة';
      default: return 'Missed';
    }
  }

  String get notTakenYet {
    switch (_lang) {
      case 'tr': return 'Henüz alınmadı';
      case 'es': return 'No tomado aún';
      case 'de': return 'Noch nicht eingenommen';
      case 'fr': return 'Pas encore pris';
      case 'it': return 'Non ancora preso';
      case 'ru': return 'Еще не принято';
      case 'zh': return '尚未服用';
      case 'ja': return 'まだ服用していません';
      case 'ar': return 'لم يُؤخذ بعد';
      default: return 'Not taken yet';
    }
  }

  String takenOf(int taken, int total) {
    switch (_lang) {
      case 'tr': return 'Alınan: $taken / $total';
      case 'es': return 'Tomado: $taken / $total';
      case 'de': return 'Eingenommen: $taken / $total';
      case 'fr': return 'Pris : $taken / $total';
      case 'it': return 'Presi: $taken / $total';
      case 'ru': return 'Принято: $taken / $total';
      case 'zh': return '已服用: $taken / $total';
      case 'ja': return '服用済み: $taken / $total';
      case 'ar': return 'المأخوذ: $taken / $total';
      default: return 'Taken: $taken / $total';
    }
  }

  String get newMedicine {
    switch (_lang) {
      case 'tr': return 'Yeni İlaç';
      case 'es': return 'Nuevo Medicamento';
      case 'de': return 'Neues Medikament';
      case 'fr': return 'Nouveau Médicament';
      case 'it': return 'Nuovo Farmaco';
      case 'ru': return 'Новое лекарство';
      case 'zh': return '新药物';
      case 'ja': return '新しい薬';
      case 'ar': return 'دواء جديد';
      default: return 'New Medicine';
    }
  }

  String get medicineName {
    switch (_lang) {
      case 'tr': return 'İlaç Adı';
      case 'es': return 'Nombre del Medicamento';
      case 'de': return 'Medikamentenname';
      case 'fr': return 'Nom du Médicament';
      case 'it': return 'Nome del Farmaco';
      case 'ru': return 'Название лекарства';
      case 'zh': return '药物名称';
      case 'ja': return '薬の名前';
      case 'ar': return 'اسم الدواء';
      default: return 'Medicine Name';
    }
  }

String get settings {
    switch (_lang) {
      case 'tr': return 'Ayarlar';
      case 'es': return 'Ajustes';
      case 'de': return 'Einstellungen';
      case 'fr': return 'Paramètres';
      case 'it': return 'Impostazioni';
      case 'ru': return 'Настройки';
      case 'zh': return '设置';
      case 'ja': return '設定';
      case 'ar': return 'الإعدادات';
      default: return 'Settings';
    }
  }

  String get language {
    switch (_lang) {
      case 'tr': return 'Dil';
      case 'es': return 'Idioma';
      case 'de': return 'Sprache';
      case 'fr': return 'Langue';
      case 'it': return 'Lingua';
      case 'ru': return 'Язык';
      case 'zh': return '语言';
      case 'ja': return '言語';
      case 'ar': return 'اللغة';
      default: return 'Language';
    }
  }

  String get snooze15 {
    switch (_lang) {
      case 'tr': return '15 Dk Ertele';
      case 'es': return 'Posponer 15m';
      case 'de': return '15 Min. verschieben';
      case 'fr': return 'Reporter de 15 min';
      case 'it': return 'Posticipa di 15m';
      case 'ru': return 'Отложить на 15 мин';
      case 'zh': return '推迟15分钟';
      case 'ja': return '15分スヌーズ';
      case 'ar': return 'تأجيل لمدة 15 دقيقة';
      default: return 'Snooze 15m';
    }
  }

  String get take {
    switch (_lang) {
      case 'tr': return 'İçtim';
      case 'es': return 'Tomar';
      case 'de': return 'Eingenommen';
      case 'fr': return 'Prendre';
      case 'it': return 'Prendi';
      case 'ru': return 'Принять';
      case 'zh': return '服用';
      case 'ja': return '服用する';
      case 'ar': return 'تم الأخذ';
      default: return 'Taken';
    }
  }

  String get editMedicine {
    switch (_lang) {
      case 'tr': return 'İlacı Düzenle';
      case 'es': return 'Editar Medicamento';
      case 'de': return 'Medikament bearbeiten';
      case 'fr': return 'Modifier le Médicament';
      case 'it': return 'Modifica Farmaco';
      case 'ru': return 'Редактировать лекарство';
      case 'zh': return '编辑药物';
      case 'ja': return '薬を編集';
      case 'ar': return 'تعديل الدواء';
      default: return 'Edit Medicine';
    }
  }

  String get update {
    switch (_lang) {
      case 'tr': return 'Güncelle';
      case 'es': return 'Actualizar';
      case 'de': return 'Aktualisieren';
      case 'fr': return 'Mettre à jour';
      case 'it': return 'Aggiorna';
      case 'ru': return 'Обновить';
      case 'zh': return '更新';
      case 'ja': return '更新';
      case 'ar': return 'تحديث';
      default: return 'Update';
    }
  }

  String get doseHint {
    switch (_lang) {
      case 'tr': return 'Doz miktarı (isteğe bağlı)';
      case 'es': return 'Cantidad de dosis (opcional)';
      case 'de': return 'Dosis (optional)';
      case 'fr': return 'Quantité de dose (facultatif)';
      case 'it': return 'Quantità della dose (facoltativa)';
      case 'ru': return 'Количество дозы (необязательно)';
      case 'zh': return '剂量（选填）';
      case 'ja': return '服用量（任意）';
      case 'ar': return 'كمية الجرعة (اختياري)';
      default: return 'Dose amount (optional)';
    }
  }

  String get repeatEvery {
    switch (_lang) {
      case 'tr': return 'Saat aralığıyla tekrarla';
      case 'es': return 'Repetir por intervalo de horas';
      case 'de': return 'In Stundenabständen wiederholen';
      case 'fr': return 'Répéter à intervalle d’heures';
      case 'it': return 'Ripeti a intervalli di ore';
      case 'ru': return 'Повторять через заданное число часов';
      case 'zh': return '按小时间隔重复';
      case 'ja': return '時間間隔で繰り返す';
      case 'ar': return 'التكرار بفاصل ساعات';
      default: return 'Repeat at hourly intervals';
    }
  }

  String firstDose(String time) {
    switch (_lang) {
      case 'tr': return 'İlk saat: $time';
      case 'es': return 'Primera Dosis: $time';
      case 'de': return 'Erste Dosis: $time';
      case 'fr': return 'Première Dose : $time';
      case 'it': return 'Prima Dose: $time';
      case 'ru': return 'Первая доза: $time';
      case 'zh': return '首剂时间: $time';
      case 'ja': return '最初の用量: $time';
      case 'ar': return 'الجرعة الأولى: $time';
      default: return 'First Dose: $time';
    }
  }

  String get every {
    switch (_lang) {
      case 'tr': return 'Her ';
      case 'es': return 'Cada ';
      case 'de': return 'Alle ';
      case 'fr': return 'Chaque ';
      case 'it': return 'Ogni ';
      case 'ru': return 'Каждые ';
      case 'zh': return '每 ';
      case 'ja': return '毎 ';
      case 'ar': return 'كل ';
      default: return 'Every ';
    }
  }

  String get hoursSuffix {
    switch (_lang) {
      case 'tr': return ' saatte bir';
      case 'es': return ' horas';
      case 'de': return ' Stunden';
      case 'fr': return ' heures';
      case 'it': return ' ore';
      case 'ru': return ' часов';
      case 'zh': return ' 小时';
      case 'ja': return ' 時間ごと';
      case 'ar': return ' ساعات';
      default: return ' hours';
    }
  }

  String reminders(String r) {
    switch (_lang) {
      case 'tr': return 'Hatırlatıcılar: $r';
      case 'es': return 'Recordatorios: $r';
      case 'de': return 'Erinnerungen: $r';
      case 'fr': return 'Rappels : $r';
      case 'it': return 'Promemoria: $r';
      case 'ru': return 'Напоминания: $r';
      case 'zh': return '提醒时间: $r';
      case 'ja': return 'リマインダー: $r';
      case 'ar': return 'التذكيرات: $r';
      default: return 'Reminders: $r';
    }
  }

  String get addReminderTime {
    switch (_lang) {
      case 'tr': return 'Saat';
      case 'es': return 'Hora';
      case 'de': return 'Uhrzeit';
      case 'fr': return 'Heure';
      case 'it': return 'Orario';
      case 'ru': return 'Время';
      case 'zh': return '时间';
      case 'ja': return '時刻';
      case 'ar': return 'الوقت';
      default: return 'Add reminder time';
    }
  }

  String get addTime {
    switch (_lang) {
      case 'tr': return 'Saat ekle';
      case 'es': return 'Añadir hora';
      case 'de': return 'Uhrzeit hinzufügen';
      case 'fr': return 'Ajouter une heure';
      case 'it': return 'Aggiungi orario';
      case 'ru': return 'Добавить время';
      case 'zh': return '添加时间';
      case 'ja': return '時刻を追加';
      case 'ar': return 'إضافة وقت';
      default: return 'Add medication time';
    }
  }

  String get enterName {
    switch (_lang) {
      case 'tr': return 'Lütfen bir ilaç adı girin';
      case 'es': return 'Por favor ingrese un nombre';
      case 'de': return 'Bitte geben Sie einen Namen ein';
      case 'fr': return 'Veuillez entrer un nom';
      case 'it': return 'Inserisci un nome';
      case 'ru': return 'Введите название';
      case 'zh': return '请输入药物名称';
      case 'ja': return '薬の名前を入力してください';
      case 'ar': return 'الرجاء إدخال اسم الدواء';
      default: return 'Please enter a medicine name';
    }
  }

  String get addAtLeastOne {
    switch (_lang) {
      case 'tr': return 'Lütfen en az bir saat ekleyin';
      case 'es': return 'Por favor, añade al menos una hora';
      case 'de': return 'Bitte fügen Sie mindestens eine Uhrzeit hinzu';
      case 'fr': return 'Veuillez ajouter au moins une heure';
      case 'it': return 'Aggiungi almeno un orario';
      case 'ru': return 'Пожалуйста, добавьте хотя бы одно время';
      case 'zh': return '请至少添加一个时间';
      case 'ja': return '少なくとも1つの時間を追加してください';
      case 'ar': return 'يرجى إضافة وقت واحد على الأقل';
      default: return 'Please add at least one time';
    }
  }

  String get cancel {
    switch (_lang) {
      case 'tr': return 'İptal';
      case 'es': return 'Cancelar';
      case 'de': return 'Abbrechen';
      case 'fr': return 'Annuler';
      case 'it': return 'Annulla';
      case 'ru': return 'Отмена';
      case 'zh': return '取消';
      case 'ja': return 'キャンセル';
      case 'ar': return 'إلغاء';
      default: return 'Cancel';
    }
  }

  String get save {
    switch (_lang) {
      case 'tr': return 'Kaydet';
      case 'es': return 'Guardar';
      case 'de': return 'Speichern';
      case 'fr': return 'Enregistrer';
      case 'it': return 'Salva';
      case 'ru': return 'Сохранить';
      case 'zh': return '保存';
      case 'ja': return '保存';
      case 'ar': return 'حفظ';
      default: return 'Save';
    }
  }

  String get channelName {
    switch (_lang) {
      case 'tr': return 'İlaç Hatırlatıcıları';
      case 'es': return 'Recordatorios de Medicamentos';
      case 'de': return 'Medikamenten-Erinnerungen';
      case 'fr': return 'Rappels de Médicaments';
      case 'it': return 'Promemoria Farmaci';
      case 'ru': return 'Напоминания о лекарствах';
      case 'zh': return '服药提醒';
      case 'ja': return '服薬リマインダー';
      case 'ar': return 'تذكيرات الأدوية';
      default: return 'Medicine Reminders';
    }
  }

  String get channelDesc {
    switch (_lang) {
      case 'tr': return 'İlaç zamanı bildirimleri';
      case 'es': return 'Notificaciones de hora de medicamentos';
      case 'de': return 'Benachrichtigungen für Medikamentenzeiten';
      case 'fr': return 'Notifications pour l\'heure des médicaments';
      case 'it': return 'Notifiche per l\'orario dei farmaci';
      case 'ru': return 'Уведомления о времени приема лекарств';
      case 'zh': return '服药时间通知';
      case 'ja': return '服薬時間の通知';
      case 'ar': return 'إشعارات أوقات الأدوية';
      default: return 'Notifications for medicine times';
    }
  }

  String get notifTitle {
    switch (_lang) {
      case 'tr': return 'İlaç Zamanı! 💊';
      case 'es': return '¡Hora de la medicina! 💊';
      case 'de': return 'Medikamentenzeit! 💊';
      case 'fr': return 'Heure du médicament ! 💊';
      case 'it': return 'È ora della medicina! 💊';
      case 'ru': return 'Время принимать лекарство! 💊';
      case 'zh': return '服药时间到！💊';
      case 'ja': return 'お薬の時間です！ 💊';
      case 'ar': return 'وقت الدواء! 💊';
      default: return 'Medicine Time! 💊';
    }
  }

  // ───── Aç/tok, kalan hap ve tedavi bitiş tarihi ─────

  // Yemekle ilişki: 0 = aç veya tok, 1 = aç, 2 = tok
  String get meal {
    switch (_lang) {
      case 'tr': return 'Yemekle ilişkisi';
      case 'es': return 'Relación con las comidas';
      case 'de': return 'Einnahme zum Essen';
      case 'fr': return 'Rapport aux repas';
      case 'it': return 'Rapporto con i pasti';
      case 'ru': return 'Связь с приёмом пищи';
      case 'zh': return '与进餐的关系';
      case 'ja': return '食事との関係';
      case 'ar': return 'العلاقة بالطعام';
      default: return 'Relation to meals';
    }
  }

  String get mealEmpty {
    switch (_lang) {
      case 'tr': return 'Aç';
      case 'es': return 'En ayunas'; // İspanyolca "Açken/Oruçlu" kısa kullanımı
      case 'de': return 'Nüchtern';  // Almanca açlık/aç karın durumunun doğrudan karşılığı
      case 'fr': return 'À jeun';    // Fransızca "Açken" kısa etiketi
      case 'it': return 'A digiuno'; // İtalyanca "Açken" kısa etiketi
      case 'ru': return 'Натощак';   // Rusça "Açken" kısa etiketi
      case 'zh': return '空腹';       // Çince "Aç karın / Açlık"
      case 'ja': return '空腹';       // Japonca "Açlık"
      case 'ar': return 'صائم';       // Arapça "Aç/Beslenmemiş"
      default: return 'Fasting';    // İngilizce "Aç/Aç karnına" kısa karşılığı
    }
  }

  String get mealFull {
    switch (_lang) {
      case 'tr': return 'Tok';
      case 'es': return 'Saciado';     // İspanyolca (Beslenmiş / Tok)
      case 'de': return 'Satt';        // Almanca (Karnı tok / Beslenmiş)
      case 'fr': return 'Rassasié';    // Fransızca (Tok)
      case 'it': return 'Sazio';       // İtalyanca (Tok)
      case 'ru': return 'Сытый';       // Rusça (Tok / Beslenmiş)
      case 'zh': return '饱腹';        // Çince (Karnı tok / Yemek sonrası tok durumu)
      case 'ja': return '満腹';        // Japonca (Tok / Doymuş)
      case 'ar': return 'شبعان';       // Arapça (Tok)
      default: return 'Full';         // İngilizce (Tok)
    }
  }

  String get mealAny {
    switch (_lang) {
      case 'tr': return 'Fark etmez';
      case 'es': return 'Da igual';
      case 'de': return 'Egal';
      case 'fr': return 'Peu importe';
      case 'it': return 'Indifferente';
      case 'ru': return 'Не важно';
      case 'zh': return '无所谓';
      case 'ja': return 'どちらでも';
      case 'ar': return 'لا يهم';
      default: return 'Doesn\'t matter';
    }
  }

  String mealLabel(int m) =>
      m == 1 ? mealEmpty : (m == 2 ? mealFull : mealAny);

  String get doseExample {
    switch (_lang) {
      case 'tr': return 'örn: 1 hap, 5 ml';
      case 'es': return 'p. ej.: 1 pastilla, 5 ml';
      case 'de': return 'z. B. 1 Tablette, 5 ml';
      case 'fr': return 'ex. : 1 comprimé, 5 ml';
      case 'it': return 'es.: 1 compressa, 5 ml';
      case 'ru': return 'напр.: 1 таблетка, 5 мл';
      case 'zh': return '例如：1 片，5 毫升';
      case 'ja': return '例：1錠、5ml';
      case 'ar': return 'مثال: حبة واحدة، 5 مل';
      default: return 'e.g. 1 pill, 5 ml';
    }
  }

  String get addFirstDose {
    switch (_lang) {
      case 'tr': return 'İlk doz saatini seç';
      case 'es': return 'Seleccionar hora de la primera dosis';
      case 'de': return 'Zeit der ersten Dosis wählen';
      case 'fr': return 'Choisir l’heure de la première dose';
      case 'it': return 'Seleziona l’orario della prima dose';
      case 'ru': return 'Выбрать время первой дозы';
      case 'zh': return '选择首次服药时间';
      case 'ja': return '最初の服用時刻を選択';
      case 'ar': return 'اختيار وقت الجرعة الأولى';
      default: return 'Select first dose time';
    }
  }

  String get addFirstDoseError {
    switch (_lang) {
      case 'tr': return 'Lütfen ilk doz saatini seçin';
      case 'es': return 'Por favor, seleccione la hora de la primera dosis';
      case 'de': return 'Bitte wählen Sie die Zeit der ersten Dosis';
      case 'fr': return 'Veuillez choisir l’heure de la première dose';
      case 'it': return 'Seleziona l’orario della prima dose';
      case 'ru': return 'Пожалуйста, выберите время первой дозы';
      case 'zh': return '请选择首次服药时间';
      case 'ja': return '最初の服用時刻を選択してください';
      case 'ar': return 'يرجى اختيار وقت الجرعة الأولى';
      default: return 'Please select the first dose time';
    }
  }

  String get manualTimesUnused {
    switch (_lang) {
      case 'tr': return 'Saat aralığı seçiliyken elle eklenen saatler kullanılmaz';
      case 'es': return 'Las horas añadidas manualmente no se usan con el intervalo de horas';
      case 'de': return 'Manuell hinzugefügte Zeiten werden beim Stundenintervall nicht verwendet';
      case 'fr': return 'Les heures ajoutées manuellement ne sont pas utilisées avec l’intervalle d’heures';
      case 'it': return 'Gli orari aggiunti manualmente non vengono usati con l’intervallo di ore';
      case 'ru': return 'Время, добавленное вручную, не используется при повторе по часам';
      case 'zh': return '启用小时间隔时不使用手动添加的时间';
      case 'ja': return '時間間隔を使う場合、手動で追加した時刻は使われません';
      case 'ar': return 'لا تُستخدم الأوقات المضافة يدويًا عند تفعيل الفاصل بالساعات';
      default: return 'Manually added times are not used while the hourly interval is on';
    }
  }

  String get intervalDaysShort {
    switch (_lang) {
      case 'tr': return 'Kaç günde bir?';
      case 'es': return '¿Cada cuántos días?';
      case 'de': return 'Alle wie viele Tage?';
      case 'fr': return 'Tous les combien de jours ?';
      case 'it': return 'Ogni quanti giorni?';
      case 'ru': return 'Раз в сколько дней?';
      case 'zh': return '每隔几天？';
      case 'ja': return '何日ごと？';
      case 'ar': return 'كل كم يوم؟';
      default: return 'Every how many days?';
    }
  }

  String get endLabel {
    switch (_lang) {
      case 'tr': return 'Tedavi bitiş tarihi (isteğe bağlı)';
      case 'es': return 'Fecha de fin del tratamiento (opcional)';
      case 'de': return 'Ende der Behandlung (optional)';
      case 'fr': return 'Date de fin du traitement (facultatif)';
      case 'it': return 'Data di fine terapia (facoltativo)';
      case 'ru': return 'Дата окончания курса (необязательно)';
      case 'zh': return '疗程结束日期（可选）';
      case 'ja': return '治療の終了日（任意）';
      case 'ar': return 'تاريخ انتهاء العلاج (اختياري)';
      default: return 'Treatment end date (optional)';
    }
  }

  String get endNone {
    switch (_lang) {
      case 'tr': return 'Süresiz';
      case 'es': return 'Sin fecha de fin';
      case 'de': return 'Unbefristet';
      case 'fr': return 'Sans limite';
      case 'it': return 'Senza scadenza';
      case 'ru': return 'Без срока';
      case 'zh': return '无期限';
      case 'ja': return '期限なし';
      case 'ar': return 'بدون تاريخ';
      default: return 'No end date';
    }
  }

  String get endedLabel {
    switch (_lang) {
      case 'tr': return 'Tedavi bitti';
      case 'es': return 'Tratamiento terminado';
      case 'de': return 'Behandlung beendet';
      case 'fr': return 'Traitement terminé';
      case 'it': return 'Terapia terminata';
      case 'ru': return 'Курс завершён';
      case 'zh': return '疗程已结束';
      case 'ja': return '治療終了';
      case 'ar': return 'انتهى العلاج';
      default: return 'Treatment ended';
    }
  }

  String everyNDays(int n) {
    switch (_lang) {
      case 'tr': return 'Her $n günde bir';
      case 'es': return 'Cada $n días';
      case 'de': return 'Alle $n Tage';
      case 'fr': return 'Tous les $n jours';
      case 'it': return 'Ogni $n giorni';
      case 'ru': return 'Каждые $n дн.';
      case 'zh': return '每 $n 天一次';
      case 'ja': return '$n日ごと';
      case 'ar': return 'كل $n أيام';
      default: return 'Every $n days';
    }
  }

  String endsToday(String name) {
    switch (_lang) {
      case 'tr': return '$name: tedavi bugün bitiyor';
      case 'es': return '$name: el tratamiento termina hoy';
      case 'de': return '$name: Behandlung endet heute';
      case 'fr': return '$name : le traitement se termine aujourd\'hui';
      case 'it': return '$name: la terapia termina oggi';
      case 'ru': return '$name: курс заканчивается сегодня';
      case 'zh': return '$name：疗程今天结束';
      case 'ja': return '$name：今日で治療が終わります';
      case 'ar': return '$name: ينتهي العلاج اليوم';
      default: return '$name: treatment ends today';
    }
  }

  String endsIn(String name, int n) {
    // Uyarı yalnızca bitişe 1 gün kala çıktığı için metin "yarın" diyor.
    switch (_lang) {
      case 'tr': return '$name: tedavi yarın bitiyor';
      case 'es': return '$name: el tratamiento termina mañana';
      case 'de': return '$name: Behandlung endet morgen';
      case 'fr': return '$name : le traitement se termine demain';
      case 'it': return '$name: la terapia termina domani';
      case 'ru': return '$name: курс заканчивается завтра';
      case 'zh': return '$name：疗程将于明天结束';
      case 'ja': return '$name：治療は明日で終わります';
      case 'ar': return '$name: ينتهي العلاج غداً';
      default: return '$name: treatment ends tomorrow';
    }
  }

  String endsOn(String date) {
    switch (_lang) {
      case 'tr': return 'Bitiş: $date';
      case 'es': return 'Fin: $date';
      case 'de': return 'Ende: $date';
      case 'fr': return 'Fin : $date';
      case 'it': return 'Fine: $date';
      case 'ru': return 'Окончание: $date';
      case 'zh': return '结束：$date';
      case 'ja': return '終了：$date';
      case 'ar': return 'الانتهاء: $date';
      default: return 'Ends: $date';
    }
  }

  String prettyDate(DateTime d) {
    if (_lang == 'tr') {
      const months = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];
      return '${d.day} ${months[d.month - 1]} ${d.year}';
    } else {
      const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
      return '${months[d.month - 1]} ${d.day}, ${d.year}';
    }
  }

  // ───── Yayın / Premium / Uyarı metinleri ─────

  String get disclaimerTitle {
    switch (_lang) {
      case 'tr': return 'Önemli Uyarı';
      case 'es': return 'Aviso importante';
      case 'de': return 'Wichtiger Hinweis';
      case 'fr': return 'Avis important';
      case 'it': return 'Avviso importante';
      case 'ru': return 'Важное уведомление';
      case 'zh': return '重要提示';
      case 'ja': return '重要なお知らせ';
      case 'ar': return 'تنبيه هام';
      default: return 'Important Notice';
    }
  }

  String get disclaimerBody {
    switch (_lang) {
      case 'tr': return 'Bu uygulama ilaçlarınızı hatırlatmaya yardımcı olur; tıbbi tavsiye veya tedavi sunmaz. Doktorunuzun talimatlarına uyun; bildirimler gecikebilir veya gelmeyebilir ve verileriniz yalnızca cihazınızda saklanır.';
      case 'es': return 'Esta aplicación te ayuda a recordar tus medicamentos, pero no ofrece asesoramiento médico ni tratamiento. Sigue las indicaciones de tu profesional sanitario; los recordatorios pueden retrasarse o no llegar y tus datos solo se guardan en este dispositivo.';
      case 'de': return 'Diese App erinnert dich an deine Medikamente, bietet aber keine medizinische Beratung oder Behandlung. Befolge die Anweisungen medizinischer Fachkräfte; Erinnerungen können verspätet oder gar nicht erscheinen und deine Daten bleiben auf diesem Gerät.';
      case 'fr': return 'Cette application vous aide à vous souvenir de vos médicaments, mais ne fournit aucun conseil médical ni traitement. Suivez les instructions de votre professionnel de santé ; les rappels peuvent être retardés ou ne pas arriver et vos données restent sur cet appareil.';
      case 'it': return 'Questa app ti aiuta a ricordare i farmaci, ma non offre consigli medici né trattamenti. Segui le indicazioni del personale sanitario; i promemoria possono arrivare in ritardo o non arrivare e i dati restano su questo dispositivo.';
      case 'ru': return 'Это приложение помогает не забывать о лекарствах, но не даёт медицинских советов и не назначает лечение. Следуйте указаниям врача; напоминания могут задерживаться или не приходить, а данные хранятся только на этом устройстве.';
      case 'zh': return '本应用帮助您记得服药，但不提供医疗建议或治疗。请遵循医护人员的指导；提醒可能延迟或无法送达，您的数据仅保存在此设备上。';
      case 'ja': return 'このアプリは服薬を思い出すためのもので、医療上の助言や治療は提供しません。医療従事者の指示に従ってください。通知が遅れたり届かなかったりする場合があり、データはこの端末内にのみ保存されます。';
      case 'ar': return 'يساعدك هذا التطبيق على تذكّر أدويتك، لكنه لا يقدم نصائح طبية أو علاجًا. اتبع تعليمات مقدم الرعاية الصحية؛ فقد تتأخر التذكيرات أو لا تصل، وتُحفظ بياناتك على هذا الجهاز فقط.';
      default: return 'This app helps you remember your medicines, but it does not provide medical advice or treatment. Follow your healthcare professional’s instructions; reminders may be delayed or missed, and your data is stored only on this device.';
    }
  }

  String get disclaimerAccept {
    switch (_lang) {
      case 'tr': return 'Anladım';
      case 'es': return 'Entendido';
      case 'de': return 'Verstanden';
      case 'fr': return 'Compris';
      case 'it': return 'Ho capito';
      case 'ru': return 'Понятно';
      case 'zh': return '我明白了';
      case 'ja': return '了解しました';
      case 'ar': return 'فهمت';
      default: return 'I Understand';
    }
  }

  String get privacyPolicy {
    switch (_lang) {
      case 'tr': return 'Gizlilik Politikası';
      case 'es': return 'Política de privacidad';
      case 'de': return 'Datenschutzerklärung';
      case 'fr': return 'Politique de confidentialité';
      case 'it': return 'Informativa sulla privacy';
      case 'ru': return 'Политика конфиденциальности';
      case 'zh': return '隐私政策';
      case 'ja': return 'プライバシーポリシー';
      case 'ar': return 'سياسة الخصوصية';
      default: return 'Privacy Policy';
    }
  }

  String get notifHelpTitle {
    switch (_lang) {
      case 'tr': return 'Bildirimler gelmiyor mu?';
      case 'es': return '¿No recibes recordatorios?';
      case 'de': return 'Keine Erinnerungen?';
      case 'fr': return 'Pas de rappels ?';
      case 'it': return 'Non ricevi i promemoria?';
      case 'ru': return 'Не приходят напоминания?';
      case 'zh': return '收不到提醒？';
      case 'ja': return '通知が届かない場合';
      case 'ar': return 'لا تصلك التذكيرات؟';
      default: return 'Not getting reminders?';
    }
  }

  String get notifHelpBody {
    switch (_lang) {
      case 'tr': return 'Bazı telefonlar pil tasarrufu için uygulamaları arka planda durdurur. Hatırlatmaların zamanında gelmesi için:\n\n1. Ayarlar > Uygulamalar > bu uygulama > Bildirimler bölümünden bildirimlerin açık olduğundan emin olun.\n2. Ayarlar > Uygulamalar > bu uygulama > Pil bölümünde “Kısıtlanmamış” seçeneğini seçin (veya pil optimizasyonunu kapatın).\n3. Telefon isterse bu uygulama için “Alarmlar ve hatırlatıcılar” iznini verin.\n4. Xiaomi, Huawei, Oppo, Vivo ve Samsung telefonlarda ayrıca “Otomatik başlatma” / “Arka planda çalışma” iznini verin.';
      case 'es': return 'Algunos teléfonos detienen las aplicaciones en segundo plano para ahorrar batería. Para que los recordatorios lleguen a tiempo:\n\n1. Abre Ajustes > Aplicaciones > esta aplicación > Notificaciones y comprueba que estén activadas.\n2. En Ajustes > Aplicaciones > esta aplicación > Batería, elige “Sin restricciones” (o desactiva la optimización de batería).\n3. Permite “Alarmas y recordatorios” si el teléfono lo solicita.\n4. En teléfonos Xiaomi, Huawei, Oppo, Vivo y Samsung, permite también “Inicio automático” / “Ejecutar en segundo plano”.';
      case 'de': return 'Manche Smartphones beenden Apps im Hintergrund, um Akku zu sparen. Damit Erinnerungen pünktlich ankommen:\n\n1. Öffne Einstellungen > Apps > diese App > Benachrichtigungen und stelle sicher, dass sie aktiviert sind.\n2. Wähle unter Einstellungen > Apps > diese App > Akku die Option „Unbeschränkt“ (oder deaktiviere die Akkuoptimierung).\n3. Erlaube „Wecker & Erinnerungen“ für diese App, falls das Telefon danach fragt.\n4. Erlaube bei Xiaomi-, Huawei-, Oppo-, Vivo- und Samsung-Geräten zusätzlich „Autostart“ / „Im Hintergrund ausführen“.';
      case 'fr': return 'Certains téléphones arrêtent les applications en arrière-plan pour économiser la batterie. Pour que les rappels arrivent à l’heure :\n\n1. Ouvrez Paramètres > Applications > cette application > Notifications et vérifiez qu’elles sont activées.\n2. Dans Paramètres > Applications > cette application > Batterie, choisissez « Sans restriction » (ou désactivez l’optimisation de la batterie).\n3. Autorisez « Alarmes et rappels » si le téléphone le demande.\n4. Sur les téléphones Xiaomi, Huawei, Oppo, Vivo et Samsung, autorisez aussi « Démarrage automatique » / « Exécution en arrière-plan ».';
      case 'it': return 'Alcuni telefoni chiudono le app in background per risparmiare batteria. Per ricevere i promemoria in orario:\n\n1. Apri Impostazioni > App > questa app > Notifiche e verifica che siano attive.\n2. In Impostazioni > App > questa app > Batteria scegli “Senza restrizioni” (o disattiva l’ottimizzazione della batteria).\n3. Consenti “Sveglie e promemoria” se il telefono lo chiede.\n4. Su telefoni Xiaomi, Huawei, Oppo, Vivo e Samsung consenti anche “Avvio automatico” / “Esecuzione in background”.';
      case 'ru': return 'Некоторые телефоны останавливают приложения в фоне для экономии заряда. Чтобы напоминания приходили вовремя:\n\n1. Откройте Настройки > Приложения > это приложение > Уведомления и убедитесь, что они включены.\n2. В разделе Настройки > Приложения > это приложение > Батарея выберите «Без ограничений» (или отключите оптимизацию батареи).\n3. Разрешите «Будильники и напоминания», если телефон попросит.\n4. На телефонах Xiaomi, Huawei, Oppo, Vivo и Samsung также разрешите «Автозапуск» / «Работу в фоне».';
      case 'zh': return '部分手机为省电会在后台停止应用运行。为确保提醒准时送达：\n\n1. 打开“设置 > 应用 > 本应用 > 通知”，确认已开启通知。\n2. 在“设置 > 应用 > 本应用 > 电池”中选择“无限制”（或关闭电池优化）。\n3. 如果手机提示，请允许本应用使用“闹钟和提醒”。\n4. 小米、华为、OPPO、vivo 和三星手机还需允许“自启动”/“后台运行”。';
      case 'ja': return 'バッテリー節約のため、バックグラウンドでアプリを停止する端末があります。通知を時間どおりに受け取るには：\n\n1. 「設定 > アプリ > このアプリ > 通知」で通知がオンになっていることを確認してください。\n2. 「設定 > アプリ > このアプリ > バッテリー」で「制限なし」を選択してください（またはバッテリー最適化をオフにします）。\n3. 端末から求められたら「アラームとリマインダー」を許可してください。\n4. Xiaomi、Huawei、Oppo、Vivo、Samsung の端末では「自動起動」/「バックグラウンド実行」も許可してください。';
      case 'ar': return 'تقوم بعض الهواتف بإيقاف التطبيقات في الخلفية لتوفير البطارية. لضمان وصول التذكيرات في وقتها:\n\n1. افتح الإعدادات > التطبيقات > هذا التطبيق > الإشعارات وتأكد من تفعيلها.\n2. في الإعدادات > التطبيقات > هذا التطبيق > البطارية اختر "غير مقيّد" (أو أوقف تحسين البطارية).\n3. اسمح بـ"المنبهات والتذكيرات" إذا طلب الهاتف ذلك.\n4. في هواتف Xiaomi وHuawei وOppo وVivo وSamsung اسمح أيضًا بـ"التشغيل التلقائي" / "التشغيل في الخلفية".';
      default: return 'Some phones stop apps in the background to save battery. To make sure reminders arrive on time:\n\n1. Open Settings > Apps > this app > Notifications and make sure they are on.\n2. Open Settings > Apps > this app > Battery and choose “Unrestricted” (or turn off battery optimization).\n3. Allow “Alarms & reminders” for this app if your phone asks.\n4. On Xiaomi, Huawei, Oppo, Vivo and Samsung phones, also allow “Autostart” / “Run in background”.';
    }
  }

  String get premiumTitle {
    switch (_lang) {
      case 'tr': return 'Premium';
      case 'es': return 'Premium';
      case 'de': return 'Premium';
      case 'fr': return 'Premium';
      case 'it': return 'Premium';
      case 'ru': return 'Премиум';
      case 'zh': return '高级版';
      case 'ja': return 'プレミアム';
      case 'ar': return 'بريميوم';
      default: return 'Premium';
    }
  }

  String get premiumActiveText {
    switch (_lang) {
      case 'tr': return 'Premium aktif. Teşekkürler!';
      case 'es': return 'Premium activo. ¡Gracias!';
      case 'de': return 'Premium ist aktiv. Danke!';
      case 'fr': return 'Premium est actif. Merci !';
      case 'it': return 'Premium attivo. Grazie!';
      case 'ru': return 'Премиум активен. Спасибо!';
      case 'zh': return '高级版已激活，谢谢！';
      case 'ja': return 'プレミアムが有効です。ありがとうございます！';
      case 'ar': return 'تم تفعيل بريميوم. شكرًا لك!';
      default: return 'Premium is active. Thank you!';
    }
  }

  String premiumInactiveSubtitle(int limit) {
    switch (_lang) {
      case 'tr': return 'Ücretsiz sürümde en fazla ${limit} ilaç. Sınırsız için Premium’a geç.';
      case 'es': return 'La versión gratuita permite hasta ${limit} medicamentos. Pásate a Premium para ilimitados.';
      case 'de': return 'Die kostenlose Version erlaubt bis zu ${limit} Medikamente. Mit Premium unbegrenzt.';
      case 'fr': return 'La version gratuite permet jusqu’à ${limit} médicaments. Passez à Premium pour un nombre illimité.';
      case 'it': return 'La versione gratuita consente fino a ${limit} farmaci. Passa a Premium per averne senza limiti.';
      case 'ru': return 'В бесплатной версии до ${limit} лекарств. Перейдите на Премиум, чтобы снять ограничение.';
      case 'zh': return '免费版最多可添加 ${limit} 种药物，升级高级版即可无限添加。';
      case 'ja': return '無料版では最大${limit}種類まで登録できます。プレミアムで無制限になります。';
      case 'ar': return 'تتيح النسخة المجانية حتى ${limit} أدوية. انتقل إلى بريميوم لعدد غير محدود.';
      default: return 'Free version allows up to ${limit} medicines. Go Premium for unlimited.';
    }
  }

  String get paywallTitle {
    switch (_lang) {
      case 'tr': return 'Ücretsiz sınıra ulaştınız';
      case 'es': return 'Has alcanzado el límite gratuito';
      case 'de': return 'Kostenloses Limit erreicht';
      case 'fr': return 'Limite gratuite atteinte';
      case 'it': return 'Limite gratuito raggiunto';
      case 'ru': return 'Достигнут лимит бесплатной версии';
      case 'zh': return '已达到免费版上限';
      case 'ja': return '無料版の上限に達しました';
      case 'ar': return 'وصلت إلى حد النسخة المجانية';
      default: return 'Free limit reached';
    }
  }

  String paywallBody(int limit) {
    switch (_lang) {
      case 'tr': return 'Ücretsiz sürümde en fazla ${limit} ilaç ekleyebilirsiniz. Tek seferlik ödemeyle sınırsız ilaç ekleyin. Hatırlatmalar her zaman ücretsiz kalır.';
      case 'es': return 'La versión gratuita permite hasta ${limit} medicamentos. Desbloquea medicamentos ilimitados con un pago único. Los recordatorios siempre son gratuitos.';
      case 'de': return 'Die kostenlose Version erlaubt bis zu ${limit} Medikamente. Schalte mit einem Einmalkauf unbegrenzt viele frei. Erinnerungen bleiben immer kostenlos.';
      case 'fr': return 'La version gratuite permet jusqu’à ${limit} médicaments. Débloquez un nombre illimité avec un achat unique. Les rappels restent toujours gratuits.';
      case 'it': return 'La versione gratuita consente fino a ${limit} farmaci. Sblocca farmaci illimitati con un acquisto una tantum. I promemoria restano sempre gratuiti.';
      case 'ru': return 'В бесплатной версии можно добавить до ${limit} лекарств. Откройте неограниченное количество разовой покупкой. Напоминания всегда остаются бесплатными.';
      case 'zh': return '免费版最多可添加 ${limit} 种药物。一次性购买即可解锁无限添加。提醒功能始终免费。';
      case 'ja': return '無料版では最大${limit}種類まで登録できます。1回のお支払いで無制限になります。リマインダーは常に無料です。';
      case 'ar': return 'تتيح النسخة المجانية إضافة ${limit} أدوية كحد أقصى. افتح عددًا غير محدود بعملية شراء لمرة واحدة. تبقى التذكيرات مجانية دائمًا.';
      default: return 'The free version allows up to ${limit} medicines. Unlock unlimited medicines with a one-time purchase. Reminders always stay free.';
    }
  }

  String buyFor(String price) {
    switch (_lang) {
      case 'tr': return 'Satın al · ${price}';
      case 'es': return 'Comprar · ${price}';
      case 'de': return 'Kaufen · ${price}';
      case 'fr': return 'Acheter · ${price}';
      case 'it': return 'Acquista · ${price}';
      case 'ru': return 'Купить · ${price}';
      case 'zh': return '购买 · ${price}';
      case 'ja': return '購入 · ${price}';
      case 'ar': return 'شراء · ${price}';
      default: return 'Buy · ${price}';
    }
  }

  String get restorePurchases {
    switch (_lang) {
      case 'tr': return 'Satın alımları geri yükle';
      case 'es': return 'Restaurar compras';
      case 'de': return 'Käufe wiederherstellen';
      case 'fr': return 'Restaurer les achats';
      case 'it': return 'Ripristina acquisti';
      case 'ru': return 'Восстановить покупки';
      case 'zh': return '恢复购买';
      case 'ja': return '購入を復元';
      case 'ar': return 'استعادة المشتريات';
      default: return 'Restore purchases';
    }
  }

  String get storeUnavailable {
    switch (_lang) {
      case 'tr': return 'Mağaza şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';
      case 'es': return 'La tienda no está disponible ahora. Inténtalo de nuevo más tarde.';
      case 'de': return 'Der Store ist derzeit nicht verfügbar. Bitte versuche es später erneut.';
      case 'fr': return 'La boutique est indisponible pour le moment. Veuillez réessayer plus tard.';
      case 'it': return 'Lo store non è al momento disponibile. Riprova più tardi.';
      case 'ru': return 'Магазин сейчас недоступен. Попробуйте позже.';
      case 'zh': return '商店暂时不可用，请稍后再试。';
      case 'ja': return 'ストアは現在ご利用いただけません。後でもう一度お試しください。';
      case 'ar': return 'المتجر غير متاح حاليًا. يرجى المحاولة لاحقًا.';
      default: return 'The store is currently unavailable. Please try again later.';
    }
  }

  String get closeBtn {
    switch (_lang) {
      case 'tr': return 'Kapat';
      case 'es': return 'Cerrar';
      case 'de': return 'Schließen';
      case 'fr': return 'Fermer';
      case 'it': return 'Chiudi';
      case 'ru': return 'Закрыть';
      case 'zh': return '关闭';
      case 'ja': return '閉じる';
      case 'ar': return 'إغلاق';
      default: return 'Close';
    }
  }

  String get removeAdsNote {
    switch (_lang) {
      case 'tr': return 'Premium aynı zamanda reklamları da kaldırır.';
      case 'es': return 'Premium también elimina todos los anuncios.';
      case 'de': return 'Premium entfernt außerdem alle Werbung.';
      case 'fr': return 'Premium supprime également toutes les publicités.';
      case 'it': return 'Premium rimuove anche tutta la pubblicità.';
      case 'ru': return 'Премиум также убирает всю рекламу.';
      case 'zh': return '高级版同时会移除所有广告。';
      case 'ja': return 'プレミアムでは広告もすべて非表示になります。';
      case 'ar': return 'يزيل بريميوم جميع الإعلانات أيضًا.';
      default: return 'Premium also removes all ads.';
    }
  }

  String get adPrivacyOptions {
    switch (_lang) {
      case 'tr': return 'Reklam gizlilik ayarları';
      case 'es': return 'Ajustes de privacidad de anuncios';
      case 'de': return 'Datenschutzeinstellungen für Werbung';
      case 'fr': return 'Paramètres de confidentialité des annonces';
      case 'it': return 'Impostazioni privacy annunci';
      case 'ru': return 'Настройки конфиденциальности рекламы';
      case 'zh': return '广告隐私设置';
      case 'ja': return '広告のプライバシー設定';
      case 'ar': return 'إعدادات خصوصية الإعلانات';
      default: return 'Ad privacy settings';
    }
  }


  // ───── Kullanım kolaylığı / sadeleştirilmiş ekran metinleri ─────

  String get scheduleType {
    switch (_lang) {
      case 'tr': return 'Hatırlatma düzeni';
      case 'es': return 'Tipo de recordatorio';
      case 'de': return 'Erinnerungsart';
      case 'fr': return 'Type de rappel';
      case 'it': return 'Tipo di promemoria';
      case 'ru': return 'Тип напоминания';
      case 'zh': return '提醒方式';
      case 'ja': return 'リマインダーの種類';
      case 'ar': return 'نوع التذكير';
      default: return 'Reminder schedule';
    }
  }

  String get specificTimes {
    switch (_lang) {
      case 'tr': return 'Belirli saatlerde';
      case 'es': return 'A horas concretas';
      case 'de': return 'Zu festen Uhrzeiten';
      case 'fr': return 'À des heures précises';
      case 'it': return 'A orari specifici';
      case 'ru': return 'В определённое время';
      case 'zh': return '指定时间';
      case 'ja': return '決まった時刻';
      case 'ar': return 'في أوقات محددة';
      default: return 'At specific times';
    }
  }

  String get hourlyInterval {
    switch (_lang) {
      case 'tr': return 'Her X saatte bir';
      case 'es': return 'Cada X horas';
      case 'de': return 'Alle X Stunden';
      case 'fr': return 'Toutes les X heures';
      case 'it': return 'Ogni X ore';
      case 'ru': return 'Каждые X часов';
      case 'zh': return '每隔 X 小时';
      case 'ja': return 'X時間ごと';
      case 'ar': return 'كل X ساعات';
      default: return 'Every X hours';
    }
  }

  String get moreOptions {
    switch (_lang) {
      case 'tr': return 'Daha fazla seçenek';
      case 'es': return 'Más opciones';
      case 'de': return 'Weitere Optionen';
      case 'fr': return 'Plus d’options';
      case 'it': return 'Altre opzioni';
      case 'ru': return 'Дополнительные параметры';
      case 'zh': return '更多选项';
      case 'ja': return 'その他の設定';
      case 'ar': return 'المزيد من الخيارات';
      default: return 'More options';
    }
  }

  String get addFirstMedicine {
    switch (_lang) {
      case 'tr': return 'İlk ilacı ekle';
      case 'es': return 'Añadir el primer medicamento';
      case 'de': return 'Erstes Medikament hinzufügen';
      case 'fr': return 'Ajouter le premier médicament';
      case 'it': return 'Aggiungi il primo farmaco';
      case 'ru': return 'Добавить первое лекарство';
      case 'zh': return '添加第一种药物';
      case 'ja': return '最初の薬を追加';
      case 'ar': return 'أضف الدواء الأول';
      default: return 'Add your first medicine';
    }
  }

  String get reminderOn {
    switch (_lang) {
      case 'tr': return 'Hatırlatma açık';
      case 'es': return 'Recordatorio activado';
      case 'de': return 'Erinnerung an';
      case 'fr': return 'Rappel activé';
      case 'it': return 'Promemoria attivo';
      case 'ru': return 'Напоминание включено';
      case 'zh': return '提醒已开启';
      case 'ja': return '通知オン';
      case 'ar': return 'التذكير مفعّل';
      default: return 'Reminder on';
    }
  }

  String get reminderOff {
    switch (_lang) {
      case 'tr': return 'Hatırlatma kapalı';
      case 'es': return 'Recordatorio desactivado';
      case 'de': return 'Erinnerung aus';
      case 'fr': return 'Rappel désactivé';
      case 'it': return 'Promemoria disattivato';
      case 'ru': return 'Напоминание выключено';
      case 'zh': return '提醒已关闭';
      case 'ja': return '通知オフ';
      case 'ar': return 'التذكير متوقف';
      default: return 'Reminder off';
    }
  }

  String get notYetTime {
    switch (_lang) {
      case 'tr': return 'Henüz vakti gelmedi';
      case 'es': return 'Aún no es la hora';
      case 'de': return 'Die Zeit ist noch nicht gekommen';
      case 'fr': return 'Ce n’est pas encore l’heure';
      case 'it': return 'Non è ancora il momento';
      case 'ru': return 'Время ещё не наступило';
      case 'zh': return '时间还未到';
      case 'ja': return 'まだ時間になっていません';
      case 'ar': return 'لم يحن الوقت بعد';
      default: return 'Not time yet';
    }
  }

  String get about {
    switch (_lang) {
      case 'tr': return 'Hakkında';
      case 'es': return 'Acerca de';
      case 'de': return 'Über';
      case 'fr': return 'À propos';
      case 'it': return 'Informazioni';
      case 'ru': return 'О приложении';
      case 'zh': return '关于';
      case 'ja': return 'アプリについて';
      case 'ar': return 'حول التطبيق';
      default: return 'About';
    }
  }

  String get endReminderTitle {
    switch (_lang) {
      case 'tr': return 'Tedavi bitişi yaklaşıyor';
      case 'es': return 'El tratamiento está por terminar';
      case 'de': return 'Die Behandlung endet bald';
      case 'fr': return 'La fin du traitement approche';
      case 'it': return 'Il trattamento sta per terminare';
      case 'ru': return 'Скоро окончание курса';
      case 'zh': return '疗程即将结束';
      case 'ja': return '治療終了日が近づいています';
      case 'ar': return 'اقترب موعد انتهاء العلاج';
      default: return 'Treatment is ending soon';
    }
  }

  String firstReminderToday(String time) {
    switch (_lang) {
      case 'tr': return 'Eklendi. İlk hatırlatma bugün $time.';
      case 'es': return 'Añadido. Primer recordatorio hoy a las $time.';
      case 'de': return 'Hinzugefügt. Erste Erinnerung heute um $time.';
      case 'fr': return 'Ajouté. Premier rappel aujourd’hui à $time.';
      case 'it': return 'Aggiunto. Primo promemoria oggi alle $time.';
      case 'ru': return 'Добавлено. Первое напоминание сегодня в $time.';
      case 'zh': return '已添加。今天 $time 首次提醒。';
      case 'ja': return '追加しました。最初の通知は今日 $time です。';
      case 'ar': return 'تمت الإضافة. أول تذكير اليوم الساعة $time.';
      default: return 'Added. First reminder today at $time.';
    }
  }

  String firstReminderTomorrow(String time) {
    switch (_lang) {
      case 'tr': return 'Eklendi. İlk hatırlatma yarın $time.';
      case 'es': return 'Añadido. Primer recordatorio mañana a las $time.';
      case 'de': return 'Hinzugefügt. Erste Erinnerung morgen um $time.';
      case 'fr': return 'Ajouté. Premier rappel demain à $time.';
      case 'it': return 'Aggiunto. Primo promemoria domani alle $time.';
      case 'ru': return 'Добавлено. Первое напоминание завтра в $time.';
      case 'zh': return '已添加。明天 $time 首次提醒。';
      case 'ja': return '追加しました。最初の通知は明日 $time です。';
      case 'ar': return 'تمت الإضافة. أول تذكير غدًا الساعة $time.';
      default: return 'Added. First reminder tomorrow at $time.';
    }
  }

  String firstReminderOn(String date, String time) {
    switch (_lang) {
      case 'tr': return 'Eklendi. İlk hatırlatma $date $time.';
      case 'es': return 'Añadido. Primer recordatorio: $date a las $time.';
      case 'de': return 'Hinzugefügt. Erste Erinnerung: $date um $time.';
      case 'fr': return 'Ajouté. Premier rappel : $date à $time.';
      case 'it': return 'Aggiunto. Primo promemoria: $date alle $time.';
      case 'ru': return 'Добавлено. Первое напоминание: $date в $time.';
      case 'zh': return '已添加。首次提醒：$date $time。';
      case 'ja': return '追加しました。最初の通知：$date $time。';
      case 'ar': return 'تمت الإضافة. أول تذكير: $date الساعة $time.';
      default: return 'Added. First reminder: $date at $time.';
    }
  }

  String get noUpcomingReminder {
    switch (_lang) {
      case 'tr': return 'İlaç eklendi ancak seçilen tarihlerde yaklaşan bir hatırlatma yok.';
      case 'es': return 'Medicamento añadido, pero no hay próximos recordatorios en las fechas seleccionadas.';
      case 'de': return 'Medikament hinzugefügt, aber für die ausgewählten Tage gibt es keine bevorstehende Erinnerung.';
      case 'fr': return 'Médicament ajouté, mais aucun rappel à venir aux dates choisies.';
      case 'it': return 'Farmaco aggiunto, ma non ci sono promemoria imminenti nelle date selezionate.';
      case 'ru': return 'Лекарство добавлено, но на выбранные даты ближайших напоминаний нет.';
      case 'zh': return '药物已添加，但所选日期没有即将到来的提醒。';
      case 'ja': return '薬を追加しましたが、選択した日付に今後の通知はありません。';
      case 'ar': return 'تمت إضافة الدواء، ولكن لا توجد تذكيرات قادمة في التواريخ المحددة.';
      default: return 'Medicine added, but there are no upcoming reminders on the selected dates.';
    }
  }


  static AppStrings of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return AppStrings(locale);
  }

  static AppStrings forLocale(Locale locale) {
    return AppStrings(locale);
  }
}