import 'package:material_ui/material_ui.dart';

import '../models/local_study_session.dart';
import '../services/local_study_database.dart';
import '../services/settings_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_text_styles.dart';

/// Offline CRUD screen backed by SQLite. Sessions remain on this device.
class LocalStudySessionsScreen extends StatefulWidget {
  const LocalStudySessionsScreen({super.key});

  @override
  State<LocalStudySessionsScreen> createState() => _LocalStudySessionsScreenState();
}

class _LocalStudySessionsScreenState extends State<LocalStudySessionsScreen> {
  List<LocalStudySession> _sessions = [];
  bool _loading = true;
  String _error = '';

  static const _translations = <String, Map<String, String>>{
    'fr': {'title': "Sessions d'étude", 'add': 'Ajouter une session', 'activity': 'Activité', 'activityHint': 'Ex. : Révision du vocabulaire', 'duration': 'Durée (minutes)', 'save': 'Enregistrer', 'cancel': 'Annuler', 'edit': 'Modifier', 'delete': 'Supprimer', 'empty': 'Aucune session locale. Ajoute ta première session.', 'minutes': 'min', 'deleteTitle': 'Supprimer cette session ?', 'retry': 'Réessayer'},
    'en': {'title': 'Study sessions', 'add': 'Add a session', 'activity': 'Activity', 'activityHint': 'E.g. Vocabulary revision', 'duration': 'Duration (minutes)', 'save': 'Save', 'cancel': 'Cancel', 'edit': 'Edit', 'delete': 'Delete', 'empty': 'No local sessions yet. Add your first session.', 'minutes': 'min', 'deleteTitle': 'Delete this session?', 'retry': 'Retry'},
    'ar': {'title': 'جلسات الدراسة', 'add': 'إضافة جلسة', 'activity': 'النشاط', 'activityHint': 'مثال: مراجعة المفردات', 'duration': 'المدة (دقائق)', 'save': 'حفظ', 'cancel': 'إلغاء', 'edit': 'تعديل', 'delete': 'حذف', 'empty': 'لا توجد جلسات محلية. أضف جلستك الأولى.', 'minutes': 'د', 'deleteTitle': 'حذف هذه الجلسة؟', 'retry': 'إعادة المحاولة'},
    'de': {'title': 'Lernsitzungen', 'add': 'Sitzung hinzufügen', 'activity': 'Aktivität', 'activityHint': 'z. B. Wortschatz wiederholen', 'duration': 'Dauer (Minuten)', 'save': 'Speichern', 'cancel': 'Abbrechen', 'edit': 'Bearbeiten', 'delete': 'Löschen', 'empty': 'Noch keine lokalen Sitzungen. Füge deine erste hinzu.', 'minutes': 'Min.', 'deleteTitle': 'Diese Sitzung löschen?', 'retry': 'Erneut versuchen'},
    'es': {'title': 'Sesiones de estudio', 'add': 'Añadir sesión', 'activity': 'Actividad', 'activityHint': 'Ej.: Repaso de vocabulario', 'duration': 'Duración (minutos)', 'save': 'Guardar', 'cancel': 'Cancelar', 'edit': 'Editar', 'delete': 'Eliminar', 'empty': 'Todavía no hay sesiones. Añade la primera.', 'minutes': 'min', 'deleteTitle': '¿Eliminar esta sesión?', 'retry': 'Reintentar'},
    'it': {'title': 'Sessioni di studio', 'add': 'Aggiungi sessione', 'activity': 'Attività', 'activityHint': 'Es.: Ripasso del vocabolario', 'duration': 'Durata (minuti)', 'save': 'Salva', 'cancel': 'Annulla', 'edit': 'Modifica', 'delete': 'Elimina', 'empty': 'Nessuna sessione. Aggiungi la prima.', 'minutes': 'min', 'deleteTitle': 'Eliminare questa sessione?', 'retry': 'Riprova'},
    'pt': {'title': 'Sessões de estudo', 'add': 'Adicionar sessão', 'activity': 'Atividade', 'activityHint': 'Ex.: Revisão de vocabulário', 'duration': 'Duração (minutos)', 'save': 'Guardar', 'cancel': 'Cancelar', 'edit': 'Editar', 'delete': 'Eliminar', 'empty': 'Ainda não há sessões. Adiciona a primeira.', 'minutes': 'min', 'deleteTitle': 'Eliminar esta sessão?', 'retry': 'Tentar novamente'},
    'ru': {'title': 'Учебные занятия', 'add': 'Добавить занятие', 'activity': 'Занятие', 'activityHint': 'Например: повторение слов', 'duration': 'Длительность (минуты)', 'save': 'Сохранить', 'cancel': 'Отмена', 'edit': 'Изменить', 'delete': 'Удалить', 'empty': 'Занятий пока нет. Добавьте первое.', 'minutes': 'мин', 'deleteTitle': 'Удалить это занятие?', 'retry': 'Повторить'},
    'tr': {'title': 'Çalışma oturumları', 'add': 'Oturum ekle', 'activity': 'Etkinlik', 'activityHint': 'Örn. Kelime tekrarı', 'duration': 'Süre (dakika)', 'save': 'Kaydet', 'cancel': 'İptal', 'edit': 'Düzenle', 'delete': 'Sil', 'empty': 'Henüz oturum yok. İlk oturumunu ekle.', 'minutes': 'dk', 'deleteTitle': 'Bu oturum silinsin mi?', 'retry': 'Yeniden dene'},
    'ja': {'title': '学習セッション', 'add': 'セッションを追加', 'activity': '学習内容', 'activityHint': '例：語彙の復習', 'duration': '時間（分）', 'save': '保存', 'cancel': 'キャンセル', 'edit': '編集', 'delete': '削除', 'empty': 'セッションはありません。最初のセッションを追加しましょう。', 'minutes': '分', 'deleteTitle': 'このセッションを削除しますか？', 'retry': '再試行'},
    'zh': {'title': '学习记录', 'add': '添加记录', 'activity': '学习活动', 'activityHint': '例如：复习词汇', 'duration': '时长（分钟）', 'save': '保存', 'cancel': '取消', 'edit': '编辑', 'delete': '删除', 'empty': '暂无学习记录。添加第一条记录吧。', 'minutes': '分钟', 'deleteTitle': '删除这条记录吗？', 'retry': '重试'},
  };

  String _t(String key) {
    final code = SettingsController.instance.localeCode;
    return _translations[code]?[key] ?? _translations['en']![key]!;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final sessions = await LocalStudyDatabase.instance.getSessions();
      if (!mounted) return;
      setState(() { _sessions = sessions; _loading = false; _error = ''; });
    } catch (error) {
      if (!mounted) return;
      setState(() { _loading = false; _error = error.toString(); });
    }
  }

  Future<void> _editSession([LocalStudySession? session]) async {
    final title = TextEditingController(text: session?.title ?? '');
    final duration = TextEditingController(text: session?.durationMinutes.toString() ?? '15');
    final formKey = GlobalKey<FormState>();
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(session == null ? _t('add') : _t('edit')),
        content: Form(
          key: formKey,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              controller: title,
              autofocus: true,
              maxLength: 70,
              decoration: InputDecoration(labelText: _t('activity'), hintText: _t('activityHint')),
              validator: (value) => value == null || value.trim().isEmpty ? _t('activity') : null,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: duration,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: _t('duration')),
              validator: (value) {
                final minutes = int.tryParse(value ?? '');
                return minutes == null || minutes < 1 || minutes > 600 ? '1–600' : null;
              },
            ),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(_t('cancel'))),
          FilledButton(onPressed: () {
            if (formKey.currentState!.validate()) Navigator.pop(dialogContext, true);
          }, child: Text(_t('save'))),
        ],
      ),
    );
    if (saved == true) {
      final item = LocalStudySession(
        id: session?.id,
        title: title.text.trim(),
        durationMinutes: int.parse(duration.text),
        createdAt: session?.createdAt ?? DateTime.now(),
      );
      if (session == null) {
        await LocalStudyDatabase.instance.insertSession(item);
      } else {
        await LocalStudyDatabase.instance.updateSession(item);
      }
      await _load();
    }
    title.dispose();
    duration.dispose();
  }

  Future<void> _deleteSession(LocalStudySession session) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_t('deleteTitle')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(_t('cancel'))),
          TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(_t('delete'))),
        ],
      ),
    );
    if (confirmed == true) {
      await LocalStudyDatabase.instance.deleteSession(session.id!);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(_t('title'))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editSession(),
        icon: const Icon(Icons.add),
        label: Text(_t('add')),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
              ? Center(child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.storage_rounded, size: 42),
                    const SizedBox(height: 12),
                    Text(_error, textAlign: TextAlign.center),
                    TextButton(onPressed: _load, child: Text(_t('retry'))),
                  ]),
                ))
              : _sessions.isEmpty
                  ? Center(child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.menu_book_outlined, size: 54, color: palette.textSecondary),
                        const SizedBox(height: 14),
                        Text(_t('empty'), textAlign: TextAlign.center, style: AppTextStyles.bodySecondary),
                      ]),
                    ))
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                      itemCount: _sessions.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final session = _sessions[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.primaryLight,
                              child: const Icon(Icons.menu_book_rounded, color: AppColors.primary),
                            ),
                            title: Text(session.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                            subtitle: Text('${session.durationMinutes} ${_t('minutes')} • ${session.createdAt.toLocal().toString().substring(0, 16)}'),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') _editSession(session);
                                if (value == 'delete') _deleteSession(session);
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(value: 'edit', child: Text(_t('edit'))),
                                PopupMenuItem(value: 'delete', child: Text(_t('delete'))),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}
