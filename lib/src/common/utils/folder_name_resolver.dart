abstract class FolderNameResolver {
  const FolderNameResolver._();

  static const _folderNames = {
    4256: 'Входящие',
    317719: 'Завершено',
    318201: 'В работе',
    318020: 'Разработка',
    318131: 'Планирование',
    317898: 'Операционные задачи',
    317963: 'Личные вопросы',
    318198: 'ТЗ и Документация',
    318133: 'Сайт и Интеграции',
    318155: 'Обучение и Найм',
    318192: 'Клиенты и Продажи',
    318139: 'Процессы и Развитие',
    318019: 'Технические задачи',
    318200: 'Бухгалтерия',
  };

  static String resolve(int folderId) => _folderNames[folderId] ?? '#$folderId';

  static bool isKnownFolder(int folderId) => _folderNames.containsKey(folderId);

  static Iterable<int> get knownFolderIds => _folderNames.keys;
}