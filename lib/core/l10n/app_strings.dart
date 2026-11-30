import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/presentation/controllers/settings_controller.dart';

final stringsProvider = Provider<AppStrings>(
  (ref) => AppStrings(ref.watch(settingsControllerProvider.select((s) => s.language))),
);

class AppStrings {
  const AppStrings(this.language);

  final String language;

  bool get isSpanish => language == 'es';

  String _t(String en, String es) => isSpanish ? es : en;

  String get tagline => _t('Drop letters. Spell words. Chain cascades.', 'Suelta letras. Forma palabras. Encadena cascadas.');
  String get play => _t('Play', 'Jugar');
  String get tutorial => _t('How to play', 'Cómo jugar');
  String get wordSets => _t('Word sets', 'Diccionarios');
  String get achievements => _t('Achievements', 'Logros');
  String get settings => _t('Settings', 'Ajustes');
  String get best => _t('Best', 'Récord');
  String get score => _t('Score', 'Puntos');
  String get level => _t('Level', 'Nivel');
  String get words => _t('Words', 'Palabras');
  String get lines => _t('Lines', 'Líneas');
  String get cascades => _t('Cascades', 'Cascadas');
  String get hold => _t('Hold', 'Reserva');
  String get next => _t('Next', 'Siguiente');
  String get recentWords => _t('Recent words', 'Palabras recientes');
  String get noWordsYet => _t('Spell a word with 3 or more letters to clear it.', 'Forma una palabra de 3 o más letras para borrarla.');
  String get controls => _t('Controls', 'Controles');
  String get pause => _t('Pause', 'Pausa');
  String get paused => _t('Paused', 'En pausa');
  String get resume => _t('Resume', 'Continuar');
  String get restart => _t('Restart', 'Reiniciar');
  String get mute => _t('Mute', 'Silenciar');
  String get unmute => _t('Unmute', 'Activar sonido');
  String get mainMenu => _t('Main menu', 'Menú principal');
  String get playAgain => _t('Play again', 'Jugar de nuevo');
  String get gameOver => _t('Game over', 'Fin del juego');
  String get newHighScore => _t('New high score', 'Nuevo récord');
  String get bestWord => _t('Best word', 'Mejor palabra');
  String get matchSummary => _t('Match summary', 'Resumen');
  String get loading => _t('Loading dictionary', 'Cargando diccionario');
  String get back => _t('Back', 'Volver');

  String get gameplay => _t('Gameplay', 'Juego');
  String get feel => _t('Feel', 'Sensación');
  String get languageLabel => _t('Language', 'Idioma');
  String get minWordLength => _t('Minimum word length', 'Longitud mínima');
  String get horizontalWords => _t('Horizontal words', 'Palabras horizontales');
  String get verticalWords => _t('Vertical words', 'Palabras verticales');
  String get ghostPiece => _t('Ghost piece', 'Pieza fantasma');
  String get animations => _t('Animations', 'Animaciones');
  String get sound => _t('Sound effects', 'Efectos de sonido');
  String get haptics => _t('Haptics', 'Vibración');
  String get rotation => _t('Tap rotation', 'Rotación al tocar');
  String get clockwise => _t('Clockwise', 'Horario');
  String get counterClockwise => _t('Counter', 'Antihorario');
  String get touchSensitivity => _t('Swipe sensitivity', 'Sensibilidad de deslizamiento');
  String get touchControls => _t('On-screen buttons', 'Botones en pantalla');
  String get resetControls => _t('Reset keys', 'Restablecer teclas');
  String get pressAKey => _t('Press a key', 'Pulsa una tecla');
  String get cancel => _t('Cancel', 'Cancelar');
  String get create => _t('Create', 'Crear');
  String get delete => _t('Delete', 'Eliminar');
  String get newSet => _t('New set', 'Nuevo');
  String get newWordSet => _t('New word set', 'Nuevo diccionario');
  String get name => _t('Name', 'Nombre');
  String get wordsHint => _t('Separate with spaces or commas', 'Separa con espacios o comas');
  String get nameRequired => _t('Give the set a name.', 'Ponle un nombre.');
  String get wordsRequired => _t('Add at least one word with 3 to 10 letters.', 'Añade al menos una palabra de 3 a 10 letras.');
  String wordCount(int n) => _t('$n words', '$n palabras');
  String get officialSet => _t('English tournament list (ENABLE1)', 'Lista de torneo en inglés (ENABLE1)');
  String unlockedOf(int a, int b) => _t('$a of $b unlocked', '$a de $b desbloqueados');

  String actionLabel(String action) => switch (action) {
        'moveLeft' => _t('Move left', 'Izquierda'),
        'moveRight' => _t('Move right', 'Derecha'),
        'softDrop' => _t('Soft drop', 'Bajar'),
        'hardDrop' => _t('Hard drop', 'Soltar'),
        'rotateCw' => _t('Rotate right', 'Girar derecha'),
        'rotateCcw' => _t('Rotate left', 'Girar izquierda'),
        'hold' => _t('Hold', 'Reservar'),
        'pause' => _t('Pause', 'Pausa'),
        'restart' => _t('Restart', 'Reiniciar'),
        'mute' => _t('Mute', 'Silenciar'),
        _ => action,
      };

  String get comboWord => _t('COMBO', 'COMBO');

  List<(String, String)> get tutorialPages => isSpanish
      ? const [
          ('Forma palabras', 'Las piezas caen con una letra en cada bloque. Alinea 3 o más letras en horizontal o vertical para formar una palabra del diccionario y se borran al instante.'),
          ('Palabras dentro de palabras', 'No hace falta llenar la fila. Lettris encuentra la palabra más larga dentro de cualquier fila o columna, por ejemplo WORD dentro de QWORDZ.'),
          ('Cascadas', 'Tras borrar, las letras caen por gravedad. Si forman nuevas palabras se borran en cadena con multiplicadores x2, x3 y más.'),
          ('Comodines', 'Las fichas doradas con * valen por cualquier letra. Son raras, úsalas bien.'),
          ('Controles', 'Flechas o WASD para mover, Arriba o X para girar a la derecha, Z para girar a la izquierda, Espacio para soltar, C o Shift para reservar, P o Esc para pausar, R para reiniciar y M para silenciar. En móvil desliza para mover y soltar, toca para girar.'),
        ]
      : const [
          ('Spell words', 'Pieces fall with one letter on each block. Line up 3 or more letters horizontally or vertically to spell a dictionary word and it clears instantly.'),
          ('Words inside words', 'No need to fill the row. Lettris finds the longest word inside any row or column run, like WORD hiding in QWORDZ.'),
          ('Cascades', 'After a clear, letters fall with gravity. If they spell new words those clear too, with x2, x3 and higher multipliers.'),
          ('Wildcards', 'Gold tiles marked * count as any letter. They are rare, so place them well.'),
          ('Controls', 'Arrows or WASD to move, Up or X to rotate right, Z to rotate left, Space to hard drop, C or Shift to hold, P or Esc to pause, R to restart and M to mute. On mobile, swipe to move and drop, tap to rotate.'),
        ];

  String achievementTitle(String id, String fallback) {
    if (!isSpanish) return fallback;
    return _achievementTitlesEs[id] ?? fallback;
  }

  String achievementDescription(String id, String fallback) {
    if (!isSpanish) return fallback;
    return _achievementDescriptionsEs[id] ?? fallback;
  }

  static const _achievementTitlesEs = {
    'words_beginner': 'Principiante',
    'words_intermediate': 'Entusiasta',
    'words_expert': 'Maestro de palabras',
    'perfect_lines_beginner': 'Perfeccionista',
    'perfect_lines_intermediate': 'Experto en líneas',
    'perfect_lines_expert': 'Maestro de líneas',
    'long_words_beginner': 'Artesano',
    'long_words_intermediate': 'Arquitecto',
    'long_words_expert': 'Leyenda',
    'special_words_beginner': 'Cazador',
    'special_words_intermediate': 'Coleccionista',
    'special_words_expert': 'Maestro raro',
    'daily_streak_beginner': 'Jugador diario',
    'daily_streak_intermediate': 'Dedicado',
    'daily_streak_expert': 'Veterano',
  };

  static const _achievementDescriptionsEs = {
    'words_beginner': 'Forma 10 palabras',
    'words_intermediate': 'Forma 50 palabras',
    'words_expert': 'Forma 100 palabras',
    'perfect_lines_beginner': 'Completa 5 líneas',
    'perfect_lines_intermediate': 'Completa 25 líneas',
    'perfect_lines_expert': 'Completa 50 líneas',
    'long_words_beginner': 'Forma una palabra de 6 letras',
    'long_words_intermediate': 'Forma una palabra de 7 letras',
    'long_words_expert': 'Forma una palabra de 8 letras',
    'special_words_beginner': 'Forma 3 palabras con Q, J, X o Z',
    'special_words_intermediate': 'Forma 10 palabras con Q, J, X o Z',
    'special_words_expert': 'Forma 20 palabras con Q, J, X o Z',
    'daily_streak_beginner': 'Juega 3 días seguidos',
    'daily_streak_intermediate': 'Juega 7 días seguidos',
    'daily_streak_expert': 'Juega 30 días seguidos',
  };
}
