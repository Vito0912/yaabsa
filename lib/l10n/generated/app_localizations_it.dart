// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionSave => 'Salva';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionOk => 'OK';

  @override
  String get settingsAppearanceTitle => 'Impostazioni aspetto';

  @override
  String get settingsDisplayTitle => 'Schermo';

  @override
  String get themeSettingsTitle => 'Tema';

  @override
  String get themeSettingsSubtitle => 'Modalità tema, tavolozza predefinita e colore principale personalizzato';

  @override
  String get navigationSettingsTitle => 'Navigazione';

  @override
  String get navigationSettingsSubtitle => 'Configura le schede visualizzate, il loro ordine e la vista predefinita';

  @override
  String get settingsOtherTitle => 'Altro';

  @override
  String get fieldLanguage => 'Lingua';

  @override
  String get fieldNote => 'Nota';

  @override
  String get optionSystemDefault => 'Predefinito di sistema';

  @override
  String get fieldModel => 'Modello';

  @override
  String get fieldVoice => 'Voce';

  @override
  String get fieldVoiceId => 'ID voce';

  @override
  String get actionShow => 'Mostra';

  @override
  String get actionHide => 'Nascondi';

  @override
  String get localeEnglishName => 'Inglese';

  @override
  String get localeItalianName => 'Italiano';

  @override
  String get localeGermanName => 'Tedesco';

  @override
  String get startupAudioServiceStatus => 'Avvio del servizio audio…';

  @override
  String get startupUnableToStartTitle => 'Impossibile avviare yaabsa';

  @override
  String get startupAudioServiceError => 'Impossibile avviare il servizio audio. Chiudi e riavvia l’app';

  @override
  String get byteUnitBytes => 'B';

  @override
  String get byteUnitKilobytes => 'KB';

  @override
  String get byteUnitMegabytes => 'MB';

  @override
  String get byteUnitGigabytes => 'GB';

  @override
  String get byteUnitTerabytes => 'TB';

  @override
  String byteSize(String value, String unit) {
    return '$value $unit';
  }

  @override
  String byteTransferProgress(String transferred, String total) {
    return '$transferred / $total';
  }

  @override
  String durationHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ore',
      one: '$countString ora',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString min',
      one: '$countString min',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sec',
      one: '$countString sec',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hoursString ore',
      one: '$hoursString ora',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString min',
      one: '$minutesString min',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String bookCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString libri', one: '1 libro');
    return '$_temp0';
  }

  @override
  String seriesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString serie', one: '1 serie');
    return '$_temp0';
  }

  @override
  String get statusNoBooksForAuthor => 'Nessun libro trovato per questo autore';

  @override
  String trackCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString tracce', one: '1 traccia');
    return '$_temp0';
  }

  @override
  String episodeCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString episodi', one: '1 episodio');
    return '$_temp0';
  }

  @override
  String get libraryItems => 'Elementi della libreria';

  @override
  String get navSeries => 'Serie';

  @override
  String get navAuthors => 'Autori';

  @override
  String get optionAutomatic => 'Automatico';

  @override
  String get optionHidden => 'Nascosto';

  @override
  String get librarySubtitleModeChooseFields => 'Scegli campi';

  @override
  String get librarySubtitleModeAutomaticDescription => 'Mostra le informazioni in base all’ordinamento attuale';

  @override
  String get librarySubtitleModeHiddenDescription => 'Nasconde le informazioni del sottotitolo';

  @override
  String get librarySubtitleModeChooseFieldsDescription =>
      'Scegli fino a tre dettagli da mostrare sotto gli elementi della libreria, le serie o gli autori';

  @override
  String get fieldAuthor => 'Autore';

  @override
  String get fieldDuration => 'Durata';

  @override
  String get fieldSize => 'Dimensione';

  @override
  String get fieldTracks => 'Tracce';

  @override
  String get fieldAddedDate => 'Data di aggiunta';

  @override
  String get fieldPublishedYear => 'Anno di pubblicazione';

  @override
  String get fieldNarrator => 'Narratore';

  @override
  String get fieldFileBirthDate => 'Data di creazione file';

  @override
  String get fieldFileModifiedDate => 'Data di modifica file';

  @override
  String get fieldBooks => 'Libri';

  @override
  String get fieldTotalDuration => 'Durata totale';

  @override
  String get fieldUpdatedDate => 'Data di aggiornamento';

  @override
  String get dateAdded => 'Aggiunto';

  @override
  String get dateModified => 'Modificato';

  @override
  String get dateUpdated => 'Aggiornato';

  @override
  String get dateToday => 'Oggi';

  @override
  String get dateYesterday => 'Ieri';

  @override
  String get playbackTitle => 'Riproduzione';

  @override
  String get playbackPause => 'Pausa';

  @override
  String get playbackPlay => 'Riproduci';

  @override
  String get playbackStop => 'Interrompi';

  @override
  String get playbackNext => 'Successivo';

  @override
  String get playbackPrevious => 'Precedente';

  @override
  String get playbackFastForward => 'Avanti veloce';

  @override
  String get playbackRewind => 'Riavvolgi';

  @override
  String get playbackPlayLastPlayed => 'Riproduci ultimo ascoltato';

  @override
  String get trayQuitApp => 'Esci dall’app';

  @override
  String get aaosInactiveStatus => 'L’integrazione con Android Automotive non è attiva';

  @override
  String get aaosAndroidOnlyStatus => 'Android Automotive è disponibile solo su Android';

  @override
  String get aaosDetectedStatus => 'Android Automotive OS rilevato';

  @override
  String get aaosNotDetectedStatus => 'Android Automotive OS non rilevato su questo dispositivo';

  @override
  String get downloadLocationDefault => 'Posizione predefinita';

  @override
  String get downloadLocationUnsupportedWeb => 'Non supportato sul Web';

  @override
  String downloadLocationSystemDownloads(String path) {
    return 'Download di sistema ($path)';
  }

  @override
  String get downloadLocationDocumentsFallback => 'Cartella documenti dell’app (alternativa)';

  @override
  String get downloadLocationPrivateDocuments => 'Cartella documenti dell’app (archiviazione privata)';

  @override
  String get downloadLocationSandboxedDocuments => 'Cartella documenti dell’app (isolata dal sistema)';

  @override
  String get downloadLocationAppDocuments => 'Cartella documenti dell’app';

  @override
  String get downloadNotSupportedWeb => 'I download non sono supportati sul Web';

  @override
  String get downloadLocationUnavailableAndroid =>
      'La cartella Android selezionata non è più accessibile. Selezionala di nuovo';

  @override
  String get downloadLocationMustBeLocal =>
      'La posizione di download deve essere una cartella locale su questa piattaforma';

  @override
  String get changelogUpdates => 'Aggiornamenti';

  @override
  String get playbackPlayFromHere => 'Riproduci da qui';

  @override
  String get shelfContinueListening => 'Continua ad ascoltare';

  @override
  String get navLibraries => 'Librerie';

  @override
  String get navDownloads => 'Download';

  @override
  String get actionMore => 'Altro';

  @override
  String get downloadedMedia => 'Contenuti scaricati';

  @override
  String get untitledEpisode => 'Episodio senza titolo';

  @override
  String get statusUnableToLoadRetry => 'Impossibile caricare. Seleziona per riprovare';

  @override
  String get statusMayTakeTimeToLoad => 'Il caricamento potrebbe richiedere un po’ di tempo';

  @override
  String get statusLoadingContent => 'Caricamento contenuti';

  @override
  String get statusLoadingLibrary => 'Caricamento libreria';

  @override
  String get errorBrowseNotReady => 'La navigazione di Android Automotive non è pronta';

  @override
  String get errorAuthenticationRequired => 'Autenticazione richiesta';

  @override
  String get errorNoContentSignedOut => 'Nessun contenuto disponibile senza accesso';

  @override
  String get authSignInThroughSettings => 'Accedi tramite le impostazioni';

  @override
  String get errorAndroidAutoConnectionRequired => 'Connettiti ad Android Auto per sfogliare';

  @override
  String itemCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString elementi', one: '1 elemento');
    return '$_temp0';
  }

  @override
  String get filterAll => 'Tutti';

  @override
  String get shelfRecentlyAdded => 'Aggiunti di recente';

  @override
  String get shelfLatestEpisodes => 'Ultimi episodi';

  @override
  String get navCollections => 'Raccolte';

  @override
  String get navPlaylists => 'Playlist';

  @override
  String get navDiscovery => 'Esplora';

  @override
  String get shelfContinueSeries => 'Continua la serie';

  @override
  String get navNarrators => 'Narratori';

  @override
  String listRangeTitle(String listName, int start, int end) {
    final intl.NumberFormat startNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String startString = startNumberFormat.format(start);
    final intl.NumberFormat endNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String endString = endNumberFormat.format(end);

    return '$listName da $startString a $endString';
  }

  @override
  String get statusDownloaded => 'Scaricato';

  @override
  String get readerReadAloud => 'Lettura ad alta voce';

  @override
  String get readerBookNarration => 'Narrazione del libro';

  @override
  String get playbackNextChapter => 'Capitolo successivo';

  @override
  String get playbackPreviousChapter => 'Capitolo precedente';

  @override
  String transferRatePerSecond(String rate) {
    return '$rate/s';
  }

  @override
  String durationCompactHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}h';
  }

  @override
  String durationCompactMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}m';
  }

  @override
  String durationCompactSeconds(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}s';
  }

  @override
  String durationCompactHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '${hoursString}h ${minutesString}m';
  }

  @override
  String durationCompactMinutesSeconds(int minutes, int seconds) {
    final intl.NumberFormat minutesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat secondsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '${minutesString}m ${secondsString}s';
  }

  @override
  String readerReadAloudEstimatedTime(String time) {
    return 'Lettura ad alta voce · $time rimanenti';
  }

  @override
  String get homeShelf => 'Scaffale';

  @override
  String get mediaTypeAudiobook => 'Audiolibro';

  @override
  String get mediaTypePodcast => 'Podcast';

  @override
  String get shelfContinueReading => 'Continua a leggere';

  @override
  String get shelfPinned => 'Fissati';

  @override
  String get shelfListenAgain => 'Ascolta di nuovo';

  @override
  String get shelfDiscover => 'Scopri';

  @override
  String get shelfRecentlyAddedSeries => 'Serie aggiunte di recente';

  @override
  String get shelfRecentlyAddedAuthors => 'Autori aggiunti di recente';

  @override
  String get sleepTimerStopPlayback => 'Interrompi riproduzione';

  @override
  String get seekBarMarkersChapters => 'Solo capitoli';

  @override
  String get seekBarMarkersBookmarks => 'Solo segnalibri';

  @override
  String get seekBarMarkersBoth => 'Segnalibri e capitoli';

  @override
  String get liveUpdateCurrentTime => 'Mostra ora attuale';

  @override
  String get liveUpdateRemainingTime => 'Mostra tempo rimanente';

  @override
  String get liveUpdateSleepTimer => 'Mostra timer di spegnimento';

  @override
  String get liveUpdateProgressPercentage => 'Mostra percentuale di avanzamento';

  @override
  String get readerDeviceVoices => 'Voci del dispositivo';

  @override
  String get validationRequestHeadersRequired => 'Nome e valore dell’intestazione sono obbligatori';

  @override
  String get validationRequestHeadersInvalid => 'Inserisci un nome e un valore validi per l’intestazione';

  @override
  String get actionAdd => 'Aggiungi';

  @override
  String get navLibrary => 'Libreria';

  @override
  String get statusDownloadComplete => 'Download completato';

  @override
  String get statusDownloadCanceled => 'Download annullato';

  @override
  String get statusDownloadFailed => 'Download non riuscito';

  @override
  String get statusDownloadPaused => 'Download in pausa';

  @override
  String get errorNotificationsPermissionRequired => 'Consenti le notifiche per scaricare file in background';

  @override
  String get errorDownloadsUnavailableWeb => 'I download non sono supportati sul Web';

  @override
  String get errorUserRequired => 'Accedi prima di scaricare contenuti';

  @override
  String get errorDownloadMediaNotFound => 'Il contenuto selezionato non è più disponibile';

  @override
  String get errorDownloadMediaUnavailable => 'I file multimediali non sono disponibili sul server';

  @override
  String get errorPodcastEpisodeRequired => 'Scegli un episodio del podcast da scaricare';

  @override
  String get errorServerUnavailable => 'Il server non è disponibile per i download';

  @override
  String get errorDownloadQueueUnavailable =>
      'Impossibile aggiungere il download alla coda. Controlla la connessione e riprova';

  @override
  String get errorDownloadQueueIncomplete => 'Impossibile aggiungere tutti i file alla coda di download. Riprova';

  @override
  String get errorAudioFileCountRequired => 'Scegli almeno un file audio';

  @override
  String get errorSafFolderUnavailable =>
      'Impossibile preparare la cartella Android selezionata per il download. Selezionala di nuovo e riprova';

  @override
  String get errorNoDownloadableFiles => 'Nessun file scaricabile trovato';

  @override
  String downloadNotificationRunningTitle(String displayName) {
    return 'Download di $displayName';
  }

  @override
  String downloadNotificationSingleRunningBody(
    String progress,
    String timeRemaining,
    String networkSpeed,
    String filename,
  ) {
    return '$progress ($timeRemaining · $networkSpeed) · $filename';
  }

  @override
  String downloadNotificationBatchRunningBody(String numFinished, String numTotal, String progress) {
    return '$numFinished di $numTotal · Avanzamento $progress';
  }

  @override
  String downloadNotificationCompleteBody(String displayName, String filename) {
    return '$displayName ($filename)\nTutti i file scaricati';
  }

  @override
  String downloadNotificationCanceledBody(String displayName, String filename) {
    return '$displayName ($filename)\nDownload annullato';
  }

  @override
  String downloadNotificationFailedBody(String displayName, String filename) {
    return '$displayName ($filename)\nDownload non riuscito';
  }

  @override
  String downloadNotificationPausedBody(String displayName, String progress, String networkSpeed) {
    return '$displayName\nAvanzamento $progress · Velocità $networkSpeed';
  }

  @override
  String downloadNotificationBatchCompleteBody(String displayName) {
    return '$displayName\nTutti i file scaricati';
  }

  @override
  String downloadNotificationBatchCanceledBody(String displayName) {
    return '$displayName\nDownload annullato';
  }

  @override
  String downloadNotificationBatchFailedBody(String displayName) {
    return '$displayName\nDownload non riuscito';
  }

  @override
  String downloadNotificationBatchPausedBody(String displayName, String progress) {
    return '$displayName\nAvanzamento $progress';
  }

  @override
  String get audioFileModeAll => 'Tutti i file';

  @override
  String get audioFileModeFromCurrent => 'Tutti i file a partire da quello attuale';

  @override
  String get errorDownloadSessionChanged => 'L’account connesso è cambiato. Riprova il download';

  @override
  String errorDownloadMediaIssue(String issue) {
    return 'I file multimediali non sono disponibili sul server. $issue';
  }

  @override
  String get playbackKeepAliveQuiet => 'Silenzioso';

  @override
  String get playbackKeepAliveMedium => 'Medio';

  @override
  String get playbackKeepAliveStronger => 'Più forte';

  @override
  String get actionDone => 'Fine';

  @override
  String get actionSet => 'Imposta';

  @override
  String get actionUnselectAll => 'Deseleziona tutto';

  @override
  String get actionDeleteSelected => 'Elimina selezionati';

  @override
  String get actionRefresh => 'Aggiorna';

  @override
  String get actionOpen => 'Apri';

  @override
  String get actionBack => 'Indietro';

  @override
  String get actionDismissWarning => 'Ignora avviso';

  @override
  String get actionViewRelease => 'Visualizza versione';

  @override
  String get actionLater => 'Più tardi';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldDescription => 'Descrizione';

  @override
  String get fieldHours => 'Ore';

  @override
  String get fieldMinutes => 'Minuti';

  @override
  String get fieldSeconds => 'Secondi';

  @override
  String get fieldUser => 'Utente';

  @override
  String get fieldDevice => 'Dispositivo';

  @override
  String get fieldDate => 'Data';

  @override
  String get fieldTime => 'Ora';

  @override
  String get fieldProgress => 'Avanzamento';

  @override
  String get inputOptional => 'Facoltativo';

  @override
  String selectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selezionati',
      one: '1 selezionato',
    );
    return '$_temp0';
  }

  @override
  String sessionCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString sessioni', one: '1 sessione');
    return '$_temp0';
  }

  @override
  String get sessionCloseSuccess => 'Sessione chiusa';

  @override
  String get sessionCloseFailure => 'Impossibile chiudere la sessione';

  @override
  String get sessionNoSharedSessions => 'Nessuna sessione condivisa trovata';

  @override
  String get sessionSignInRequired => 'Nessun utente attivo. Accedi per gestire le sessioni';

  @override
  String get sessionFilterUser => 'Filtra per utente';

  @override
  String get headingOpenSessions => 'Sessioni aperte';

  @override
  String get headingSharedSessions => 'Sessioni condivise';

  @override
  String get statusNoOptionsAvailable => 'Nessuna opzione disponibile';

  @override
  String sessionDeleteSuccess(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sessioni eliminate',
      one: '1 sessione eliminata',
    );
    return '$_temp0';
  }

  @override
  String sessionDeleteFailure(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile eliminare $countString sessioni. Controlla i log per i dettagli',
      one: 'Impossibile eliminare 1 sessione. Controlla i log per i dettagli',
    );
    return '$_temp0';
  }

  @override
  String sessionDeletePrompt(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare le $countString sessioni selezionate? L’operazione non può essere annullata',
      one: 'Eliminare questa sessione? L’operazione non può essere annullata',
    );
    return '$_temp0';
  }

  @override
  String get sessionDeleteTitle => 'Elimina sessioni selezionate';

  @override
  String get sessionFilterEpisode => 'Filtra per episodio';

  @override
  String get sessionAllEpisodes => 'Tutti gli episodi';

  @override
  String get errorCouldNotLoadUser => 'Impossibile caricare l’utente';

  @override
  String get paginationPerPage => 'Per pagina';

  @override
  String paginationTotal(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Totale $countString';
  }

  @override
  String paginationPage(int page, int pages) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat pagesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Pagina $pageString di $pagesString';
  }

  @override
  String get paginationPreviousPage => 'Pagina precedente';

  @override
  String get paginationNextPage => 'Pagina successiva';

  @override
  String get changelogTitle => 'Registro delle modifiche';

  @override
  String get changelogWhatsNew => 'Novità';

  @override
  String changelogVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get changelogSponsors => 'Sponsor';

  @override
  String get changelogErrorLoad => 'Impossibile caricare il registro delle modifiche';

  @override
  String get changelogNoReleaseNotes => 'Nessuna nota di rilascio disponibile per questa versione';

  @override
  String get changelogDontShowAgain => 'Non mostrare più';

  @override
  String get changelogErrorSavePreference => 'Impossibile salvare la preferenza. Riprova';

  @override
  String get changelogErrorSponsorOpen => 'Impossibile aprire GitHub Sponsors. Riprova';

  @override
  String get errorConnectionUnavailable => 'Nessuna connessione al server disponibile';

  @override
  String get errorAdminLibraryStatistics =>
      'Le statistiche dell’intera libreria sono disponibili solo per gli amministratori';

  @override
  String get promptSignInToViewLibraryStatistics => 'È necessario un account amministratore attivo';

  @override
  String get errorRefreshLists => 'Impossibile aggiornare gli elenchi. Riprova';

  @override
  String get searchBooks => 'Cerca libri';

  @override
  String get searchBooksTitleAuthorSeries => 'Titolo, autore o serie';

  @override
  String get deleteFromServerOnlyTitle => 'Elimina solo da Audiobookshelf';

  @override
  String get deleteFromServerOnlySubtitle =>
      'Rimuove la voce dal server e mantiene i file multimediali sul disco. Potrebbe riapparire dopo una nuova scansione della libreria';

  @override
  String get deleteFromServerAndFilesTitle => 'Elimina da Audiobookshelf e dal file system';

  @override
  String get deleteFromServerAndFilesSubtitle => 'Rimuove definitivamente la voce e i relativi file multimediali';

  @override
  String get errorPdfReadingLinuxOnly => 'La lettura dei PDF è attualmente supportata solo su Linux';

  @override
  String get filesystemParentFolder => 'Cartella superiore';

  @override
  String get filesystemUseCurrentFolder => 'Usa cartella corrente';

  @override
  String get appUpdateAvailableTitle => 'Nuova versione di yaabsa';

  @override
  String appUpdateAvailableMessage(String latestVersion, String currentVersion) {
    return 'È disponibile la versione $latestVersion. Stai usando la $currentVersion';
  }

  @override
  String get serverUpdateAvailableTitle => 'Aggiornamento server disponibile';

  @override
  String serverUpdateAvailableMessage(String version) {
    return 'È disponibile un nuovo aggiornamento, versione $version, per il tuo server Audiobookshelf';
  }

  @override
  String get sessionDeleteSingleTitle => 'Elimina sessione';

  @override
  String get sessionDeleteSharedTitle => 'Elimina sessione condivisa';

  @override
  String get sessionDeleteSharedPrompt =>
      'Eliminare definitivamente questa sessione condivisa? L’operazione non può essere annullata';

  @override
  String get sessionSharedTitle => 'Sessione condivisa';

  @override
  String get sessionCloseAction => 'Chiudi sessione';

  @override
  String get fieldSessionId => 'ID sessione';

  @override
  String get unknownMediaItem => 'Elemento sconosciuto';

  @override
  String get sessionNoResults => 'Nessuna sessione di ascolto trovata';

  @override
  String get sessionNoOpenSessions => 'Nessuna sessione aperta trovata';

  @override
  String get actionOpenDownloads => 'Apri download';

  @override
  String get booksNoneSelected => 'Nessun libro selezionato';

  @override
  String deleteAudiobookTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare gli audiolibri?',
      one: 'Eliminare l’audiolibro?',
    );
    return '$_temp0';
  }

  @override
  String deleteAudiobookWarning(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questa azione rimuoverà $countString audiolibri da Audiobookshelf e non può essere annullata',
      one: 'Questa azione rimuoverà l’audiolibro da Audiobookshelf e non può essere annullata',
    );
    return '$_temp0';
  }

  @override
  String get deleteModePrompt => 'Scegli un’opzione di eliminazione';

  @override
  String deleteSkippedNonAudiobooks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi selezionati non sono audiolibri e verranno ignorati',
      one: '1 elemento selezionato non è un audiolibro e verrà ignorato',
    );
    return '$_temp0';
  }

  @override
  String get filesystemRoot => 'Radice';

  @override
  String get filesystemNoDirectories => 'Nessuna cartella disponibile';

  @override
  String get browseServerFolders => 'Sfoglia cartelle del server';

  @override
  String get errorUnableToLoadContent => 'Impossibile caricare il contenuto';

  @override
  String get errorRetryCheckConnection => 'Riprova. Se il problema persiste, controlla la connessione al server';

  @override
  String get errorSectionRequiresServerConnection =>
      'Questa sezione richiede una connessione attiva al server. Riconnettiti e riprova';

  @override
  String get actionLoadMore => 'Carica altro';

  @override
  String get errorLoadMoreRetry => 'Impossibile caricare altri elementi. Riprova';

  @override
  String get fieldTitle => 'Titolo';

  @override
  String serverUpdateAvailableShort(String version) {
    return 'Aggiornamento $version';
  }

  @override
  String get errorSettingsBackupTooLarge => 'Il backup delle impostazioni è troppo grande';

  @override
  String get errorChooseSettingsBackup => 'Scegli un backup delle impostazioni di yaabsa';

  @override
  String get errorSettingsBackupVersion => 'Questa versione del backup delle impostazioni non è supportata';

  @override
  String get errorSettingsBackupAccounts => 'Il backup delle impostazioni contiene una sezione account non valida';

  @override
  String get errorSettingsBackupMissingSection => 'Nel backup delle impostazioni manca una sezione';

  @override
  String get errorSettingsBackupInvalidValue => 'Il backup delle impostazioni contiene un valore non valido';

  @override
  String get errorCredentialsRequired => 'Inserisci nome utente e password';

  @override
  String get errorAccountSessionInvalid => 'Il server non ha restituito una sessione account valida';

  @override
  String get errorWearPlaybackFailed => 'Riproduzione non riuscita. Controlla la connessione o usa un download';

  @override
  String get errorMediaCannotPlay => 'Questo elemento non può essere riprodotto';

  @override
  String get filterAllAudiobooks => 'Tutti gli audiolibri';

  @override
  String get cacheLibrariesList => 'Elenco librerie';

  @override
  String get cacheLibraryDetails => 'Dettagli libreria';

  @override
  String get cacheItemDetails => 'Dettagli elemento';

  @override
  String get cacheItemResource => 'Risorsa elemento';

  @override
  String get cacheLibraryFilterData => 'Filtri libreria';

  @override
  String get cacheLibrarySeries => 'Serie della libreria';

  @override
  String get cacheCurrentUserProfile => 'Profilo utente attuale';

  @override
  String get errorElevenLabsApiKeyRejected =>
      'ElevenLabs ha rifiutato la chiave API. Controllala nelle impostazioni di lettura ad alta voce';

  @override
  String get errorElevenLabsModelsReadPermission =>
      'Questa chiave non può elencare i modelli. Abilita l’autorizzazione di lettura Modelli o usa un modello disponibile';

  @override
  String get errorElevenLabsVoicesReadPermission =>
      'Questa chiave non può elencare le voci. Abilita l’autorizzazione di lettura Voci o inserisci un ID voce';

  @override
  String get errorElevenLabsSpeechPermission => 'Abilita l’autorizzazione Sintesi vocale per questa chiave ElevenLabs';

  @override
  String get errorElevenLabsNoCredits => 'Il tuo account ElevenLabs non ha crediti vocali disponibili';

  @override
  String get errorElevenLabsBillingIssue => 'Controlla la fatturazione e i crediti vocali disponibili su ElevenLabs';

  @override
  String get errorElevenLabsVoiceOrModelNotFound => 'La voce o il modello ElevenLabs selezionato non è stato trovato';

  @override
  String get errorElevenLabsCharacterLimit =>
      'Questo testo supera il limite di caratteri del modello ElevenLabs selezionato';

  @override
  String get errorElevenLabsPlanRequired => 'La voce o il modello ElevenLabs selezionato richiede un piano diverso';

  @override
  String get errorElevenLabsUnauthorized =>
      'ElevenLabs non ha potuto autorizzare questa richiesta. Controlla la chiave API e le relative autorizzazioni';

  @override
  String get errorElevenLabsNotAllowed => 'La tua chiave o il tuo account ElevenLabs non consente questa operazione';

  @override
  String get errorElevenLabsRateLimited =>
      'ElevenLabs è occupato o ha raggiunto il limite di richieste. Riprova tra poco';

  @override
  String get errorElevenLabsSpeechSettingsRejected =>
      'ElevenLabs ha rifiutato le impostazioni vocali. Controlla modello, lingua e ID voce';

  @override
  String get errorElevenLabsUnavailable => 'Impossibile raggiungere ElevenLabs. Controlla la connessione e riprova';

  @override
  String get errorSecureStorageUnavailable =>
      'Impossibile accedere all’archivio sicuro. Sblocca il portachiavi e riprova';

  @override
  String get errorElevenLabsApiKeyMissing =>
      'Aggiungi la tua chiave API ElevenLabs nelle impostazioni di lettura ad alta voce';

  @override
  String get errorElevenLabsModelListInvalid => 'ElevenLabs ha restituito un elenco modelli non valido';

  @override
  String get errorElevenLabsVoiceListInvalid => 'ElevenLabs ha restituito un elenco voci non valido';

  @override
  String get errorElevenLabsVoicePageInvalid => 'ElevenLabs ha restituito una paginazione voci non valida';

  @override
  String get errorElevenLabsVoiceRequired =>
      'Scegli una voce ElevenLabs o inserisci il suo ID nelle impostazioni di lettura ad alta voce';

  @override
  String get errorReaderLanguageCodeInvalid =>
      'Inserisci un codice lingua preferito valido nelle impostazioni di lettura ad alta voce';

  @override
  String get errorElevenLabsModelRequired => 'Scegli un modello ElevenLabs v2 o v4';

  @override
  String get errorElevenLabsRequestIdMissing => 'ElevenLabs non ha restituito un ID richiesta per l’audio combinato';

  @override
  String get errorElevenLabsSpeechAudioMissing => 'ElevenLabs non ha restituito alcun audio vocale';

  @override
  String get errorElevenLabsSpeechAudioInvalid => 'ElevenLabs ha restituito un audio vocale non valido';

  @override
  String get errorReaderSpeechAudioUnavailable => 'Impossibile riprodurre l’audio narrato';

  @override
  String get errorReaderSpeechProviderUnavailable => 'Il fornitore vocale selezionato non è disponibile';

  @override
  String get errorDeviceSpeechUnavailable => 'Il dispositivo non ha potuto avviare la sintesi vocale';

  @override
  String get errorCastConnectionBusy => 'È già in corso la preparazione di una connessione Cast';

  @override
  String get errorCastNoAudio => 'Nessun audio disponibile per la trasmissione';

  @override
  String get errorCastPlaybackChanged => 'La riproduzione è cambiata durante la connessione al ricevitore';

  @override
  String get errorCastCancelled => 'La trasmissione è stata annullata';

  @override
  String get errorCastTrackUnknown => 'Impossibile determinare la traccia attuale';

  @override
  String get errorCastServerConnectionRequired => 'Connettiti al server prima di trasmettere questo elemento';

  @override
  String get errorCastStreamUnavailable => 'Impossibile preparare uno stream audio per la trasmissione';

  @override
  String get errorCastTrackUnavailable => 'Il server non ha fornito una traccia audio riproducibile';

  @override
  String get errorCastPlayableUrlUnavailable => 'Il server non ha fornito un indirizzo audio riproducibile';

  @override
  String get errorCastNoDeviceConnected => 'Nessun dispositivo Cast connesso';

  @override
  String get errorCastDeviceGone => 'Questo dispositivo Cast non è più disponibile';

  @override
  String get errorChromecastUnavailable => 'Chromecast non è disponibile su questo dispositivo';

  @override
  String get errorChromecastGone => 'Questo Chromecast non è più disponibile';

  @override
  String get errorCastReceiverLoadFailed => 'Il ricevitore non ha potuto caricare questo audio';

  @override
  String get errorCastReceiverLoadUnconfirmed => 'Il ricevitore non ha confermato il caricamento di questo audio';

  @override
  String get errorCastSeekFailed => 'Il ricevitore non ha potuto spostarsi alla posizione richiesta';

  @override
  String get errorCastPlaybackStartFailed =>
      'Il ricevitore non ha avviato la riproduzione. Controlla il supporto audio e l’uscita';

  @override
  String get errorCastPlaybackStalled =>
      'Il ricevitore ha interrotto l’avanzamento della riproduzione. Controlla il supporto audio e l’uscita';

  @override
  String get errorCastReceiverReportedError => 'Il ricevitore ha segnalato un errore di riproduzione';

  @override
  String get errorCastReceiverCannotPlay => 'Il ricevitore non ha potuto riprodurre questo audio';

  @override
  String get errorCastReceiverUnresponsive => 'Il ricevitore ha smesso di rispondere';

  @override
  String get errorCastVolumeUnsupported => 'Questo ricevitore non supporta il controllo del volume';

  @override
  String get errorCastSpeedUnavailable => 'La velocità di riproduzione non è disponibile su questo ricevitore';

  @override
  String get actionSelectAll => 'Seleziona tutto';

  @override
  String get actionClearAll => 'Cancella tutto';

  @override
  String get actionApply => 'Applica';

  @override
  String get actionDisconnect => 'Disconnetti';

  @override
  String get actionResume => 'Riprendi';

  @override
  String get fieldVolume => 'Volume';

  @override
  String get fieldYear => 'Anno';

  @override
  String get fieldFiles => 'File';

  @override
  String get fieldListeningTime => 'Tempo di ascolto';

  @override
  String get fieldTotalListening => 'Ascolto totale';

  @override
  String get fieldSessions => 'Sessioni';

  @override
  String get fieldAverageSession => 'Sessione media';

  @override
  String get fieldMedianSession => 'Sessione mediana';

  @override
  String get fieldLongestSession => 'Sessione più lunga';

  @override
  String get fieldLongestStreak => 'Serie più lunga';

  @override
  String get fieldBookListening => 'Ascolto libri';

  @override
  String get fieldPodcastListening => 'Ascolto podcast';

  @override
  String get fieldUniqueItems => 'Elementi unici';

  @override
  String get fieldUniqueAuthors => 'Autori unici';

  @override
  String get fieldFavoriteWeekday => 'Giorno preferito';

  @override
  String get fieldFavoriteHour => 'Ora preferita';

  @override
  String get fieldFirstSession => 'Prima sessione';

  @override
  String get fieldLatestSession => 'Ultima sessione';

  @override
  String get fieldAverageActiveDay => 'Media giorni attivi';

  @override
  String get fieldPeakMonth => 'Mese di punta';

  @override
  String get fieldBooksFinished => 'Libri terminati';

  @override
  String get fieldBooksListened => 'Libri ascoltati';

  @override
  String get fieldActiveDays => 'Giorni attivi';

  @override
  String authorCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString autori', one: '1 autore');
    return '$_temp0';
  }

  @override
  String dayCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString giorni', one: '1 giorno');
    return '$_temp0';
  }

  @override
  String fileCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString file', one: '1 file');
    return '$_temp0';
  }

  @override
  String get headingTopItems => 'Elementi principali';

  @override
  String get headingTopAuthors => 'Autori principali';

  @override
  String get headingTopGenres => 'Generi principali';

  @override
  String get headingTopNarrators => 'Narratori principali';

  @override
  String get headingWeekdayBreakdown => 'Ripartizione settimanale';

  @override
  String get headingBusiestHours => 'Ore più attive';

  @override
  String get headingTopMonths => 'Mesi principali';

  @override
  String get headingListeningConsistency => 'Costanza di ascolto';

  @override
  String headingYearRewind(int year) {
    final intl.NumberFormat yearNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String yearString = yearNumberFormat.format(year);

    return 'Riepilogo $yearString';
  }

  @override
  String statsLastDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ultimi $countString giorni',
      one: 'Ultimo giorno',
    );
    return '$_temp0';
  }

  @override
  String get statsDailyAverage => 'Media giornaliera';

  @override
  String get statsOverallRuntime => 'Durata complessiva';

  @override
  String get statsTotalSize => 'Dimensione totale';

  @override
  String get statsLibraryOverview => 'Panoramica libreria';

  @override
  String get statsLongestItems => 'Elementi più lunghi';

  @override
  String get statsLargestItems => 'Elementi più grandi';

  @override
  String get statsNoGenreInformation => 'Nessuna informazione sui generi disponibile';

  @override
  String get statsNoAuthorInformation => 'Nessuna informazione sugli autori disponibile';

  @override
  String get statsNoItemDurationInformation => 'Nessuna informazione sulla durata degli elementi disponibile';

  @override
  String get statsNoItemSizeInformation => 'Nessuna informazione sulla dimensione degli elementi disponibile';

  @override
  String get statsLibraryLoadError => 'Impossibile caricare le statistiche della libreria';

  @override
  String get statsPeakDay => 'Giorno di punta';

  @override
  String get statsListeningUnavailable => 'Totali di ascolto non disponibili';

  @override
  String get statsActivityUnavailable => 'Impossibile caricare l’attività di ascolto';

  @override
  String get statsAdvancedUnavailable => 'Impossibile calcolare le analisi avanzate';

  @override
  String get statsYearUnavailable => 'Nessun dato di riepilogo annuale disponibile per quest’anno';

  @override
  String get statsNoWeekdayData => 'Nessun dato di ascolto settimanale disponibile';

  @override
  String get statsNoRecentSessions => 'Nessuna sessione recente disponibile';

  @override
  String get statsNoTopAuthorsYear => 'Nessun autore principale disponibile per quest’anno';

  @override
  String get statsNoTopGenresYear => 'Nessun genere principale disponibile per quest’anno';

  @override
  String get weekdayMonday => 'Lunedì';

  @override
  String get weekdayTuesday => 'Martedì';

  @override
  String get weekdayWednesday => 'Mercoledì';

  @override
  String get weekdayThursday => 'Giovedì';

  @override
  String get weekdayFriday => 'Venerdì';

  @override
  String get weekdaySaturday => 'Sabato';

  @override
  String get weekdaySunday => 'Domenica';

  @override
  String get sleepTimerQuickStart => 'Avvio rapido';

  @override
  String get sleepTimerEndOfChapter => 'Fine del capitolo';

  @override
  String get sleepTimerAddChapter => 'Aggiungi capitolo';

  @override
  String sleepTimerAddMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Aggiungi $countString min';
  }

  @override
  String sleepTimerChaptersRemaining(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString capitoli rimanenti',
      one: '1 capitolo rimanente',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerNoChapterAvailable => 'Nessun capitolo disponibile nella posizione attuale';

  @override
  String get validationPositiveNumberRequired => 'Inserisci un numero maggiore di zero';

  @override
  String get speedCustomValue => 'Valore personalizzato';

  @override
  String speedRangeHint(double minimum, double maximum) {
    final intl.NumberFormat minimumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minimumString = minimumNumberFormat.format(minimum);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return '$minimumString–$maximumString';
  }

  @override
  String get playbackSpeedLoading => 'Caricamento riproduzione';

  @override
  String get playbackSpeed => 'Velocità di riproduzione';

  @override
  String playerVolumeTooltip(int volume) {
    final intl.NumberFormat volumeNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String volumeString = volumeNumberFormat.format(volume);

    return 'Volume $volumeString%';
  }

  @override
  String get castDevices => 'Dispositivi Cast';

  @override
  String get playerSearchAgain => 'Cerca di nuovo';

  @override
  String get playerBookmarkInReader => 'Usa il lettore per aggiungere un segnalibro a un passaggio';

  @override
  String get playerNoMediaToBookmark => 'Nessun contenuto attivo a cui aggiungere un segnalibro';

  @override
  String get playerSleepTimerStart => 'Torna all’inizio del timer di spegnimento';

  @override
  String get uploadAutoFetchMetadata => 'Recupero automatico metadati';

  @override
  String get uploadAutoAcceptMetadata => 'Accettazione automatica metadati';

  @override
  String get uploadAutocompleteEntities => 'Completamento automatico serie e autori';

  @override
  String get uploadRequiresAdmin => 'Richiede il ruolo di amministratore';

  @override
  String get uploadBulkMetadata => 'Aggiornamento in blocco metadati in coda';

  @override
  String get uploadApplyAuthor => 'Applica autore';

  @override
  String get uploadApplySeries => 'Applica serie';

  @override
  String get uploadNoMetadataResult => 'Nessun metadato trovato per questo elemento';

  @override
  String get uploadMetadataLookupFailed => 'Ricerca metadati non riuscita';

  @override
  String get uploadNoApiSession => 'Nessuna sessione API disponibile';

  @override
  String get uploadCanceled => 'Caricamento annullato';

  @override
  String get uploadCheckingDestination => 'Controllo percorso di destinazione…';

  @override
  String get uploadQueueEmpty => 'La coda è vuota';

  @override
  String get uploadPathIssuesTitle => 'Rilevati problemi nel controllo percorso';

  @override
  String get uploadPathIssuesPrompt =>
      'Alcuni elementi presentano conflitti di destinazione o errori nel controllo del percorso. Continuare comunque?';

  @override
  String get uploadCancelUploads => 'Annulla caricamenti';

  @override
  String get uploadStart => 'Avvia caricamento';

  @override
  String get uploadFetchMetadata => 'Recupera metadati';

  @override
  String get fieldItemsListened => 'Elementi ascoltati';

  @override
  String get rangeLess => 'Meno';

  @override
  String get rangeMore => 'Di più';

  @override
  String statsTotalOverDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Totale negli ultimi $countString giorni';
  }

  @override
  String statsDateRange(DateTime start, DateTime end) {
    final intl.DateFormat startDateFormat = intl.DateFormat.yMMMd(localeName);
    final String startString = startDateFormat.format(start);
    final intl.DateFormat endDateFormat = intl.DateFormat.yMMMd(localeName);
    final String endString = endDateFormat.format(end);

    return 'Dal $startString al $endString';
  }

  @override
  String statsDateAndListeningTime(DateTime date, String duration) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString · $duration';
  }

  @override
  String get statsNoTopNarratorsYear => 'Nessun narratore principale disponibile per quest’anno';

  @override
  String get statsLoadingAnalytics => 'Caricamento analisi avanzate…';

  @override
  String statsLoadingAnalyticsProgress(String pages, String sessions) {
    return 'Caricamento analisi avanzate · $pages · $sessions';
  }

  @override
  String durationCompactDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}g';
  }

  @override
  String durationCompactDaysHours(int days, int hours) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);
    final intl.NumberFormat hoursNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '${daysString}g ${hoursString}h';
  }

  @override
  String durationCompactYears(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}a';
  }

  @override
  String get fieldRange => 'Intervallo';

  @override
  String statsPeakMonthValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get statsYearLoadError => 'Impossibile caricare le statistiche del riepilogo annuale';

  @override
  String get unknownAuthor => 'Autore sconosciuto';

  @override
  String get unknownGenre => 'Genere sconosciuto';

  @override
  String get fieldCurrentStreak => 'Serie di ascolto';

  @override
  String get mediaTypeAudiobooks => 'Audiolibri';

  @override
  String get mediaTypePodcasts => 'Podcast';

  @override
  String get fieldPages => 'Pagine';

  @override
  String progressCountLoaded(String loaded, String total, String unit) {
    return '$loaded di $total $unit';
  }

  @override
  String get statusUnknown => 'Sconosciuto';

  @override
  String get playbackSleepTimer => 'Timer di spegnimento';

  @override
  String get statsAchievementFirstHour => 'Prima ora';

  @override
  String get statsAchievementAllDayListener => 'Ascoltatore tutto il giorno';

  @override
  String get statsAchievementCenturyClub => 'Club dei cento';

  @override
  String get statsAchievementTimeTraveler => 'Viaggiatore nel tempo';

  @override
  String get statsAchievementListeningLegend => 'Leggenda dell’ascolto';

  @override
  String get statsAchievementMasterOfTime => 'Signore del tempo';

  @override
  String get statsAchievementFirstDiscovery => 'Prima scoperta';

  @override
  String get statsAchievementCuriousListener => 'Ascoltatore curioso';

  @override
  String get statsAchievementShelfExplorer => 'Esploratore di scaffali';

  @override
  String get statsAchievementLibraryRegular => 'Abitué della libreria';

  @override
  String get statsAchievementCatalogConqueror => 'Conquistatore del catalogo';

  @override
  String get statsAchievementWorldOfStories => 'Mondo di storie';

  @override
  String get statsAchievementDayOne => 'Primo giorno';

  @override
  String get statsAchievementWeekOfStories => 'Una settimana di storie';

  @override
  String get statsAchievementMonthlyHabit => 'Abitudine mensile';

  @override
  String get statsAchievementDedicatedListener => 'Ascoltatore appassionato';

  @override
  String get statsAchievementYearRoundListener => 'Ascoltatore tutto l’anno';

  @override
  String get statsAchievementEverydayExplorer => 'Esploratore quotidiano';

  @override
  String get statsAchievementBackForMore => 'Di nuovo qui';

  @override
  String get statsAchievementOnARoll => 'Inarrestabile';

  @override
  String get statsAchievementPerfectWeek => 'Settimana perfetta';

  @override
  String get statsAchievementFortnightFocus => 'Due settimane di costanza';

  @override
  String get statsAchievementUnstoppable => 'Senza sosta';

  @override
  String get statsAchievementStoryMarathon => 'Maratona di storie';

  @override
  String get statsAchievementPressPlay => 'Premi play';

  @override
  String get statsAchievementGettingComfortable => 'Primi passi';

  @override
  String get statsAchievementRegularListener => 'Ascoltatore abituale';

  @override
  String get statsAchievementSessionSpecialist => 'Specialista delle sessioni';

  @override
  String get statsAchievementAlwaysListening => 'Sempre in ascolto';

  @override
  String get statsAchievementPlaybackMaster => 'Maestro della riproduzione';

  @override
  String get statsAchievementNewVoice => 'Nuova voce';

  @override
  String get statsAchievementAuthorSampler => 'Esploratore di autori';

  @override
  String get statsAchievementLiteraryWanderer => 'Viandante letterario';

  @override
  String get statsAchievementVoiceCollector => 'Collezionista di voci';

  @override
  String get statsAchievementAuthorAuthority => 'Autorità letteraria';

  @override
  String get statsAchievementPantheonOfVoices => 'Pantheon delle voci';

  @override
  String get statsAchievementSettlingIn => 'A proprio agio';

  @override
  String get statsAchievementHalfHourHero => 'Eroe della mezz’ora';

  @override
  String get statsAchievementDeepListener => 'Ascoltatore profondo';

  @override
  String get statsAchievementLostInAStory => 'Perso in una storia';

  @override
  String get statsAchievementEpicSession => 'Sessione epica';

  @override
  String get statsAchievementEnduranceLegend => 'Leggenda di resistenza';

  @override
  String get statsAchievementQuickChapter => 'Capitolo veloce';

  @override
  String get statsAchievementFocusedListener => 'Ascoltatore concentrato';

  @override
  String get statsAchievementInTheZone => 'Nel flusso';

  @override
  String get statsAchievementLongformLover => 'Amante delle lunghe durate';

  @override
  String get statsAchievementImmersiveListener => 'Ascoltatore immersivo';

  @override
  String get statsAchievementBookBeginner => 'Principiante dei libri';

  @override
  String get statsAchievementChapterChaser => 'Cacciatore di capitoli';

  @override
  String get statsAchievementBookworm => 'Topo di biblioteca';

  @override
  String get statsAchievementAudioBibliophile => 'Audiobibliofilo';

  @override
  String get statsAchievementLivingLibrary => 'Libreria vivente';

  @override
  String get statsAchievementKeeperOfStories => 'Custode di storie';

  @override
  String get statsAchievementFirstEpisode => 'Primo episodio';

  @override
  String get statsAchievementPodcastCurious => 'Curioso di podcast';

  @override
  String get statsAchievementEpisodeExplorer => 'Esploratore di episodi';

  @override
  String get statsAchievementFeedFollower => 'Seguace dei feed';

  @override
  String get statsAchievementPodcastPro => 'Esperto di podcast';

  @override
  String get statsAchievementAirwaveArchivist => 'Archivista delle onde';

  @override
  String get statsAchievementJourneyBegins => 'Il viaggio inizia';

  @override
  String get statsAchievementOneWeekIn => 'Una settimana dopo';

  @override
  String get statsAchievementMonthOfStories => 'Un mese di storie';

  @override
  String get statsAchievementSeasonedListener => 'Ascoltatore esperto';

  @override
  String get statsAchievementAnniversary => 'Anniversario';

  @override
  String get statsAchievementLongtimeCompanion => 'Compagno di lunga data';

  @override
  String get fieldItemsExplored => 'Elementi esplorati';

  @override
  String get fieldAuthorsDiscovered => 'Autori scoperti';

  @override
  String get fieldListeningJourney => 'Percorso di ascolto';

  @override
  String get statsAchievementNotUnlocked => 'Non ancora sbloccato';

  @override
  String get statsAchievementHighestReached => 'Traguardo massimo raggiunto';

  @override
  String statsAchievementNext(String label, String value) {
    return 'Prossimo: $label · $value';
  }

  @override
  String get statsLoadingSessionHistory => 'Caricamento cronologia sessioni…';

  @override
  String statsUnlockingAchievements(String sessions) {
    return 'Sblocco obiettivi dettagliati · $sessions';
  }

  @override
  String get statsRetryAchievements => 'Riprova obiettivi dettagliati';

  @override
  String get actionAccept => 'Accetta';

  @override
  String get actionReject => 'Rifiuta';

  @override
  String get fieldSeries => 'Serie';

  @override
  String get fieldLibraryFolder => 'Cartella della libreria';

  @override
  String get fieldMetadataProvider => 'Fornitore metadati';

  @override
  String get statusReady => 'Pronto';

  @override
  String get statusChecking => 'Controllo';

  @override
  String get statusWarning => 'Avviso';

  @override
  String get statusUploading => 'Caricamento';

  @override
  String get statusUploaded => 'Caricato';

  @override
  String get statusSaving => 'Salvataggio';

  @override
  String get statusApplying => 'Applicazione…';

  @override
  String get statusFailed => 'Non riuscito';

  @override
  String get statusCanceled => 'Annullato';

  @override
  String removeNamedItem(String name) {
    return 'Rimuovi $name';
  }

  @override
  String get uploadSuggestedMetadata => 'Metadati suggeriti';

  @override
  String get uploadDropFilesOrFolder => 'Trascina qui file o cartelle, oppure sceglili qui sotto';

  @override
  String get uploadDropFiles => 'Trascina qui i file, oppure sceglili qui sotto';

  @override
  String get uploadChooseFilesOrFolder => 'Scegli file o una cartella qui sotto';

  @override
  String get uploadChooseFilesBelow => 'Scegli i file qui sotto';

  @override
  String get uploadUnsupportedFiles => 'Nessun file supportato trovato nella selezione';

  @override
  String get uploadSelectLibraryFolder => 'Seleziona una cartella della libreria prima di avviare il caricamento';

  @override
  String get uploadNoActiveSession => 'Nessuna sessione API autenticata attiva';

  @override
  String get uploadNothingQueued => 'Nessun elemento in coda per il caricamento';

  @override
  String uploadRetryStarted(int attempt, int maximum) {
    final intl.NumberFormat attemptNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Nuovo tentativo di caricamento ($attemptString/$maximumString)…';
  }

  @override
  String get uploading => 'Caricamento in corso…';

  @override
  String get uploadWaitingForServer => 'Caricamento completato. In attesa dell’elaborazione del server…';

  @override
  String get uploadFailed => 'Caricamento non riuscito';

  @override
  String uploadRetryNetwork(int attempt, int maximum) {
    final intl.NumberFormat attemptNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Interruzione di rete rilevata. Nuovo tentativo ($attemptString/$maximumString)…';
  }

  @override
  String uploadRetryIssue(int attempt, int maximum) {
    final intl.NumberFormat attemptNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Problema di caricamento rilevato. Nuovo tentativo ($attemptString/$maximumString)…';
  }

  @override
  String get uploadCanceledAfterConflictReview => 'Caricamento annullato dopo la verifica dei conflitti di percorso';

  @override
  String get uploadFilesUploadedScanFailed =>
      'File caricati, ma la scansione del libro non è riuscita. Esegui nuovamente la scansione di questo libro';

  @override
  String uploadTargetLibrary(String library) {
    return 'Carica in $library';
  }

  @override
  String uploadAddFilesToItem(String item) {
    return 'Aggiungi file a $item';
  }

  @override
  String uploadItemIdentity(String title, String author, String series) {
    return '$title · $author · $series';
  }

  @override
  String uploadExistingFileConflict(String file) {
    return '$file (esiste già un file con questo nome in questo libro)';
  }

  @override
  String uploadExistingDestination(String item) {
    return '$item (il percorso di destinazione esiste già)';
  }

  @override
  String uploadExistingDestinationAs(String item, String title) {
    return '$item (la destinazione esiste già come “$title”)';
  }

  @override
  String uploadPathCheckFailed(String item) {
    return '$item (controllo percorso non riuscito)';
  }

  @override
  String uploadFinishedSummary(int succeeded, int failed) {
    final intl.NumberFormat succeededNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String succeededString = succeededNumberFormat.format(succeeded);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    return 'Caricamento completato · $succeededString riusciti · $failedString non riusciti o annullati';
  }

  @override
  String get settingsSearchHint => 'Cerca nelle impostazioni';

  @override
  String get actionRemove => 'Rimuovi';

  @override
  String get actionQueueAll => 'Metti tutto in coda';

  @override
  String get actionRemoveFromQueue => 'Rimuovi dalla coda';

  @override
  String settingsControlLoadFailed(String label) {
    return 'Impossibile caricare $label';
  }

  @override
  String playbackSpeedMultiplier(double speed) {
    final intl.NumberFormat speedNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 1,
    );
    final String speedString = speedNumberFormat.format(speed);

    return '$speedString×';
  }

  @override
  String get fieldUsername => 'Nome utente';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldApiKey => 'Chiave API';

  @override
  String get fieldServerAddress => 'Indirizzo del server';

  @override
  String get fieldValue => 'Valore';

  @override
  String get fieldHeaderName => 'Nome intestazione';

  @override
  String get actionImport => 'Importa';

  @override
  String get actionExport => 'Esporta';

  @override
  String get actionCopy => 'Copia';

  @override
  String get actionChange => 'Modifica';

  @override
  String get actionSignIn => 'Accedi';

  @override
  String get actionScanQrCode => 'Scansiona codice QR';

  @override
  String get actionCloseScanner => 'Chiudi scanner';

  @override
  String get headingAdvancedOptions => 'Opzioni avanzate';

  @override
  String get statusCopied => 'Copiato';

  @override
  String get statusServerUnreachable => 'Server unreachable';

  @override
  String get statusServerReachable => 'Server reachable';

  @override
  String get statusCheckingServer => 'Verifica del server…';

  @override
  String serverVersionRequired(String version) {
    return 'Requires $version';
  }

  @override
  String get statusSigningIn => 'Accesso in corso…';

  @override
  String get statusConnected => 'Connesso';

  @override
  String get authGuestPasswordCannotChange => 'La password ospite non può essere modificata';

  @override
  String get authWatchConnected => 'Orologio connesso correttamente';

  @override
  String get authOpenIdRedirect => 'Continua nel browser per completare l’accesso OpenID Connect';

  @override
  String get authSignInWear => 'Accedi per connettere il tuo orologio Wear OS';

  @override
  String get authSignInServer => 'Accedi al tuo server Audiobookshelf';

  @override
  String authSignInNamedServer(String serverName) {
    return 'Sign in to your $serverName server';
  }

  @override
  String get authServerTypeAuto => 'Auto';

  @override
  String get pairingDialogTitle => 'Pair a device';

  @override
  String get pairingTokenExpired => 'Expired';

  @override
  String get pairingScanInstructions => 'Scan this QR code on the other device to sign in';

  @override
  String get pairingCopyToken => 'Copy token';

  @override
  String get pairingTokenCopied => 'Pairing token copied';

  @override
  String get authPairingCodeTitle => 'Pairing code';

  @override
  String get authPairingCodeLabel => 'Invite or recovery code';

  @override
  String get authPairWithCode => 'Pair with code';

  @override
  String get authScanQr => 'Scan QR';

  @override
  String get authScanPairingQrTitle => 'Scan pairing QR code';

  @override
  String authPairingFailed(String error) {
    return 'Pairing failed: $error';
  }

  @override
  String get shelfComingUpInSeries => 'Coming up in your series';

  @override
  String get bookmarkLabelSectionTitle => 'Label';

  @override
  String get bookmarkLabelQuote => 'Quote';

  @override
  String get bookmarkLabelFavourite => 'Favourite';

  @override
  String get bookmarkLabelRelisten => 'Relisten';

  @override
  String get bookmarkLabelFunny => 'Funny';

  @override
  String get bookmarkLabelQuestion => 'Question';

  @override
  String get bookmarkLabelFellAsleep => 'Fell asleep';

  @override
  String get navFolders => 'Folders';

  @override
  String get folderEmpty => 'This folder is empty';

  @override
  String get folderRoot => 'Root';

  @override
  String authorStatFinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count finished', one: '1 finished');
    return '$_temp0';
  }

  @override
  String authorStatListenedDuration(String duration) {
    return '$duration listened';
  }

  @override
  String get authServerAddressHint => 'https://tuo-audiobookshelf.example';

  @override
  String get authHttpHeadersWarning =>
      'Le intestazioni personalizzate verranno inviate senza crittografia su HTTP, quindi altri utenti sulla rete potranno leggerle. Usa HTTPS se il tuo server lo supporta';

  @override
  String authWebSupportNote(String url) {
    return 'Il supporto Web è limitato. Segnala eventuali problemi nella discussione di yaabsa su $url';
  }

  @override
  String get authNoSupportedMethod => 'Nessun metodo di autenticazione supportato è abilitato su questo server';

  @override
  String get authConnectWithApiKey => 'Connetti con chiave API';

  @override
  String get authApiKeyHelp => 'Usa una chiave API invece di nome utente e password';

  @override
  String get authImportCodeTitle => 'Importa codice di autenticazione';

  @override
  String get authCodeHint => 'Incolla qui il codice di autenticazione';

  @override
  String get authCameraUnavailable =>
      'Accesso alla fotocamera non disponibile. Consenti l’accesso nelle impostazioni del dispositivo oppure incolla il codice';

  @override
  String get authScanCodeTitle => 'Scansiona codice di autenticazione';

  @override
  String get authScanCodeInstruction => 'Inquadra il codice QR con la fotocamera';

  @override
  String get authChangeInitialPasswordTitle => 'Modifica la password iniziale';

  @override
  String get authInitialPasswordWarning =>
      'Per la tua sicurezza, la password iniziale di questo codice di autenticazione può essere usata una sola volta';

  @override
  String get authConfirmPassword => 'Conferma nuova password';

  @override
  String get authInitialPasswordRequired => 'Inserisci una nuova password';

  @override
  String get authPasswordsDoNotMatch => 'Le password non corrispondono';

  @override
  String get validationServerAddressRequired => 'Inserisci un indirizzo server valido';

  @override
  String get errorLocalLoginDisabled => 'L’accesso locale è disabilitato su questo server. Usa OpenID Connect';

  @override
  String get validationApiKeyRequired => 'Inserisci una chiave API';

  @override
  String get errorApiKeyInvalidResponse => 'L’accesso con chiave API ha restituito una risposta non valida';

  @override
  String get errorInitialPasswordUnavailable =>
      'La password iniziale non è disponibile. Inserisci manualmente la password dell’account';

  @override
  String get errorGuestPasswordNotRotated => 'Accesso annullato perché la password ospite non può essere modificata';

  @override
  String get errorPasswordChangeRequired => 'Modifica la password dopo aver usato un codice di autenticazione';

  @override
  String get authGuestPasswordWarning =>
      'Audiobookshelf non consente agli utenti ospiti di modificare le password. La password iniziale rimarrà valida dopo questo accesso. Continua solo se accetti questo rischio';

  @override
  String get errorWatchTokenMissing => 'Il server non ha restituito un token di accesso per l’orologio';

  @override
  String get errorWatchCredentialSendFailed =>
      'Impossibile inviare i dati di accesso all’orologio. Assicurati che sia in attesa e riprova';

  @override
  String get errorOpenIdDisabled => 'OpenID Connect non è abilitato su questo server';

  @override
  String errorOpenIdStartFailed(String error) {
    return 'Impossibile avviare l’accesso OpenID Connect: $error';
  }

  @override
  String get authHeaderNameDuplicate => 'Esiste già un’intestazione con questo nome';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionEdit => 'Modifica';

  @override
  String get headingCustomHeaders => 'Intestazioni personalizzate';

  @override
  String get authUseApiKey => 'Usa chiave API';

  @override
  String get fieldAuthenticationCode => 'Codice di autenticazione';

  @override
  String get errorNoLibrarySelected => 'Nessuna libreria selezionata. Selezionane una nel selettore librerie';

  @override
  String get errorBookLibrariesOnly => 'Questa sezione è disponibile solo per le librerie di libri';

  @override
  String errorLoadingNamedContent(String content) {
    return 'Impossibile caricare $content';
  }

  @override
  String get searchNoResults => 'Nessun risultato trovato';

  @override
  String searchNoResultsFor(String query) {
    return 'Nessun risultato trovato per “$query”';
  }

  @override
  String searchResultsFor(String query) {
    return 'Risultati di ricerca per “$query”';
  }

  @override
  String get searchResults => 'Risultati di ricerca';

  @override
  String searchResultCount(String name, String count) {
    return '$name · $count';
  }

  @override
  String get fieldTags => 'Tag';

  @override
  String get fieldGenres => 'Generi';

  @override
  String get fieldCollection => 'Raccolta';

  @override
  String get fieldPlaylist => 'Playlist';

  @override
  String get actionEditBooks => 'Modifica libri';

  @override
  String get actionEditDetails => 'Modifica dettagli';

  @override
  String get actionCreatePlaylist => 'Crea playlist';

  @override
  String get actionCreateCollection => 'Crea raccolta';

  @override
  String editNamedEntity(String entityType) {
    return 'Modifica $entityType';
  }

  @override
  String deleteNamedEntityMessage(String name) {
    return '“$name” verrà rimosso definitivamente';
  }

  @override
  String get errorNoActiveUser => 'Nessun utente attivo';

  @override
  String get offlineLibraryEmptyTitle => 'La tua libreria offline inizia qui';

  @override
  String get offlineLibraryEmptyMessage => 'Scarica un libro o un episodio per ascoltarlo offline';

  @override
  String get statusNoDownloadsInView => 'Nessun download in questa vista';

  @override
  String get statusPodcastNoPlayableEpisodes => 'Questo podcast non ha episodi riproducibili';

  @override
  String get errorPodcastAlreadyInLibrary => 'Questo podcast è già nella tua libreria';

  @override
  String get errorPodcastFeedUrlMissing =>
      'Questo risultato non ha un URL feed RSS. Incolla direttamente l’URL del feed';

  @override
  String get errorPodcastFeedUnreadable => 'Impossibile leggere questo feed RSS. Controlla l’URL e riprova';

  @override
  String get statusCreatingPodcast => 'Creazione podcast…';

  @override
  String statusPodcastAdded(String library) {
    return 'Podcast aggiunto a $library';
  }

  @override
  String get errorPodcastCreateFailed => 'Impossibile creare il podcast';

  @override
  String get errorPodcastLibraryRequired => 'Passa a una libreria di podcast per usare questa sezione';

  @override
  String get errorAdminRequired => 'Questa azione richiede un account amministratore';

  @override
  String get podcastAddTitle => 'Aggiungi podcast';

  @override
  String get podcastSearchHint => 'Cerca podcast o incolla un URL RSS';

  @override
  String get statusNoSearchResultsYet => 'Ancora nessun risultato di ricerca';

  @override
  String get headingYourListening => 'I tuoi ascolti';

  @override
  String get headingRecentPace => 'Ritmo recente';

  @override
  String get headingActivity => 'Attività';

  @override
  String get headingWeekdayRhythm => 'Ritmo settimanale';

  @override
  String get headingRecentSessions => 'Sessioni recenti';

  @override
  String get actionViewAll => 'Mostra tutto';

  @override
  String get headingAchievements => 'Obiettivi';

  @override
  String get statsLoadAdvancedPrompt => 'Caricare le analisi avanzate?';

  @override
  String get actionLoad => 'Carica';

  @override
  String get statsLoadAdvancedAnalytics => 'Carica analisi avanzate';

  @override
  String get statusNoSeriesInLibrary => 'Nessuna serie trovata in questa libreria';

  @override
  String get statusNoAuthorsInLibrary => 'Nessun autore trovato in questa libreria';

  @override
  String get statusNoNarratorsInLibrary => 'Nessun narratore trovato in questa libreria';

  @override
  String get statusNoBooksInSeries => 'Nessun libro trovato in questa serie';

  @override
  String get statusNoRecentEpisodes => 'Nessun episodio recente incompleto trovato';

  @override
  String get errorPlaylistUnavailable => 'Impossibile caricare i dettagli della playlist';

  @override
  String get errorPlaylistMissing => 'La playlist non è più disponibile';

  @override
  String get errorCollectionUnavailable => 'Impossibile caricare i dettagli della raccolta';

  @override
  String get errorCollectionMissing => 'La raccolta non è più disponibile';

  @override
  String get actionPlayRandomItem => 'Riproduzione casuale';

  @override
  String actionSortBy(String value) {
    return 'Ordina per $value';
  }

  @override
  String get statusNoPersonalizedSections => 'Nessuna sezione personalizzata ancora disponibile';

  @override
  String get errorRefreshWhenConnected => 'Scorri verso il basso per aggiornare quando torna la connessione';

  @override
  String get errorRefreshAndTryAgain => 'Scorri verso il basso per aggiornare e riprovare';

  @override
  String get errorQueueVisibleItems => 'Impossibile aggiungere gli elementi visibili alla coda di riproduzione';

  @override
  String get actionClear => 'Svuota';

  @override
  String get actionClearQueue => 'Svuota coda';

  @override
  String get actionExpand => 'Espandi';

  @override
  String get actionCollapse => 'Comprimi';

  @override
  String get actionUpload => 'Carica';

  @override
  String get actionOpenUploader => 'Apri caricamento';

  @override
  String get searchInLibrary => 'Cerca in questa libreria';

  @override
  String get actionSaveBooks => 'Salva libri';

  @override
  String statusNamedEntityUpdated(String entityType) {
    return '$entityType aggiornato';
  }

  @override
  String statusNamedBooksUpdated(String entityType) {
    return 'Libri di $entityType aggiornati';
  }

  @override
  String statusNamedEntityDeleted(String entityType) {
    return '$entityType eliminato';
  }

  @override
  String errorNamedEntityUpdateFailed(String entityType) {
    return 'Impossibile aggiornare $entityType';
  }

  @override
  String errorNamedBooksUpdateFailed(String entityType) {
    return 'Impossibile aggiornare i libri di $entityType';
  }

  @override
  String errorNamedEntityDeleteFailed(String entityType) {
    return 'Impossibile eliminare $entityType';
  }

  @override
  String get actionCreateEmpty => 'Crea vuoto';

  @override
  String get statusNoManagedLists => 'Nessun elenco presente';

  @override
  String get promptCreateManagedList => 'Crea un elenco per raccogliere elementi per dopo';

  @override
  String get headingDeleteManagedList => 'Eliminare questo elenco?';

  @override
  String get statusNoItemsInManagedList => 'Nessun elemento in questo elenco';

  @override
  String get promptAddItemsToManagedList => 'Aggiungi elementi a questo elenco per visualizzarli qui';

  @override
  String get statusListMayBeRemoved => 'Potrebbe essere stato rimosso dalla libreria';

  @override
  String errorLibraryItemsNotLoaded(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString elementi', one: '1 elemento');
    return 'Impossibile caricare $_temp0';
  }

  @override
  String statusNamedEntityCreated(String entityType) {
    return '$entityType creato';
  }

  @override
  String get actionCreate => 'Crea';

  @override
  String errorNamedEntityCreateFailed(String entityType) {
    return 'Impossibile creare $entityType';
  }

  @override
  String get actionSelect => 'Seleziona';

  @override
  String downloadDeletePrompt(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'questi $countString download dall’archivio locale e rimuoverli dai Download?',
      one: 'questo download dall’archivio locale e rimuoverlo dai Download?',
    );
    return 'Eliminare $_temp0';
  }

  @override
  String downloadDeleteSummary(int items, int files) {
    final intl.NumberFormat itemsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);
    final intl.NumberFormat filesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String filesString = filesNumberFormat.format(files);

    String _temp0 = intl.Intl.pluralLogic(items, locale: localeName, other: '$itemsString elementi', one: '1 elemento');
    String _temp1 = intl.Intl.pluralLogic(files, locale: localeName, other: '$filesString file', one: '1 file');
    return 'Eliminati $_temp0, rimossi $_temp1';
  }

  @override
  String downloadDeleteFilesFailed(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile rimuovere $countString file',
      one: 'Impossibile rimuovere 1 file',
    );
    return '$_temp0';
  }

  @override
  String downloadDeleteItemsFailed(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile eliminare $countString elementi',
      one: 'Impossibile eliminare 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String statusPartialDownloads(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Parziali · $countString';
  }

  @override
  String statusOfflineDownloads(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Offline · $countString';
  }

  @override
  String get errorPodcastSearchFailed => 'Ricerca podcast non riuscita';

  @override
  String get statusPodcastLibraryNoFolders =>
      'Aggiungi una cartella a questa libreria nelle impostazioni del server prima di cercare';

  @override
  String get podcastSearchEmptyPrompt =>
      'Cerca per nome del podcast o incolla l’URL di un feed RSS per aggiungerne uno';

  @override
  String get errorAdminAccountRequired => 'È necessario un account amministratore per aggiungere podcast';

  @override
  String get actionSearch => 'Cerca';

  @override
  String get statusConnectionUnstableUsingCachedData =>
      'La connessione al server è instabile. Visualizzazione degli ultimi dati disponibili';

  @override
  String get actionFilter => 'Filtra';

  @override
  String get statusNoItemsInLibrary => 'Nessun elemento trovato in questa libreria';

  @override
  String get statusNoMissingOrIncompleteItems => 'Nessun elemento mancante o incompleto trovato';

  @override
  String get headingListeningSessions => 'Sessioni di ascolto';

  @override
  String get headingYearInRewind => 'Riepilogo dell’anno';

  @override
  String get headingAdvancedAnalytics => 'Analisi avanzate';

  @override
  String get statsAdvancedLoadDescription =>
      'Carica tutte le sessioni di ascolto e potrebbe richiedere più tempo per gli account grandi';

  @override
  String get actionDownload => 'Scarica';

  @override
  String get actionSignOut => 'Esci';

  @override
  String get appName => 'yaabsa';

  @override
  String get headingWelcome => 'Benvenuto';

  @override
  String get playbackNowPlaying => 'In riproduzione';

  @override
  String get playerEmptyPrompt => 'Scegli un contenuto dalle tue librerie o dai download per avviare la riproduzione';

  @override
  String get fieldRewindInterval => 'Intervallo riavvolgimento';

  @override
  String get fieldFastForwardInterval => 'Intervallo avanzamento rapido';

  @override
  String get wearCoverBackground => 'Sfondo copertina';

  @override
  String get wearAmbientTitleAndAuthor => 'Titolo e autore in modalità Ambient';

  @override
  String get wearCoverGrid => 'Griglia copertine';

  @override
  String get wearFlatScrolling => 'Scorrimento piatto';

  @override
  String get wearItemProgress => 'Avanzamento elemento';

  @override
  String get statusOn => 'Attivo';

  @override
  String get statusOff => 'Disattivo';

  @override
  String actionCancelDownloadProgress(String percent) {
    return 'Annulla download · $percent';
  }

  @override
  String get statusNoItems => 'Nessun elemento trovato';

  @override
  String accessibilityPageAnnouncement(String section, int page, int pages) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat pagesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return '$section, pagina $pageString di $pagesString';
  }

  @override
  String get aaosOpenMediaCenter => 'Apri centro multimediale';

  @override
  String get wearPairingNoPhoneConnected => 'Nessun telefono connesso. Connetti l’orologio al telefono e riprova';

  @override
  String get wearPairingNoPhoneResponse =>
      'Nessuna risposta dal telefono. Controlla se sul telefono è presente una notifica di abbinamento';

  @override
  String get wearPairingSubtitle => 'Connetti ad Audiobookshelf';

  @override
  String get wearPairingSignInOnPhone => 'Accedi sul telefono per continuare';

  @override
  String get headingServerHeader => 'Intestazione server';

  @override
  String get statusSigningOut => 'Disconnessione in corso';

  @override
  String get statusOpening => 'Apertura…';

  @override
  String get wearSignOutWarning => 'Dovrai accedere nuovamente per ascoltare in streaming su questo orologio';

  @override
  String get statusFinished => 'Terminato';

  @override
  String get errorCredentialsRejected =>
      'Il server ha rifiutato queste credenziali di accesso. Controlla nome utente e password';

  @override
  String get errorCertificateUnverified => 'Impossibile verificare il certificato del server';

  @override
  String get errorServerNotAudiobookshelf => 'Questo indirizzo non appartiene a un server Audiobookshelf';

  @override
  String get readerBookTitleFallback => 'Il tuo libro';

  @override
  String get readerLoadingEbookFiles => 'Caricamento file e-book…';

  @override
  String get errorMissingEbookToken => 'Token di autenticazione mancante per il caricamento dell’e-book';

  @override
  String get statusNoTableOfContents => 'Questo libro non ha un indice';

  @override
  String get readerContentsTab => 'Indice';

  @override
  String get readerSavedTab => 'Salvati';

  @override
  String get readerContentsAndNotes => 'Indice e note';

  @override
  String get readerSavedPassagesTitle => 'Conserva i passaggi che ami';

  @override
  String get readerSavedPassagesPrompt => 'Seleziona il testo per evidenziarlo o aggiungere una nota';

  @override
  String get readerBookmark => 'Segnalibro';

  @override
  String get actionBookmarkThisPage => 'Aggiungi segnalibro a questa pagina';

  @override
  String get actionRemoveBookmark => 'Rimuovi segnalibro';

  @override
  String get actionRemoveSavedPassage => 'Rimuovi passaggio salvato';

  @override
  String get actionDeleteAnnotation => 'Elimina annotazione';

  @override
  String get actionEditAnnotation => 'Modifica annotazione';

  @override
  String get actionHighlightText => 'Evidenzia';

  @override
  String get actionUnderlineText => 'Sottolinea';

  @override
  String get readerUnderlinedPassage => 'Passaggio sottolineato';

  @override
  String get readerHighlightedPassage => 'Passaggio evidenziato';

  @override
  String get readerNoNote => 'Nessuna nota aggiunta';

  @override
  String readerPageNumber(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pageString = pageNumberFormat.format(page);

    return 'Pagina $pageString';
  }

  @override
  String get untitledChapter => 'Capitolo senza titolo';

  @override
  String get actionCloseBook => 'Chiudi libro';

  @override
  String get actionSearchInBook => 'Cerca nel libro';

  @override
  String get headingReadingPreferences => 'Preferenze di lettura';

  @override
  String get readerAppearance => 'Aspetto';

  @override
  String get headingLayout => 'Layout';

  @override
  String get readerFieldTypeface => 'Carattere';

  @override
  String get readerFieldTextSize => 'Dimensione testo';

  @override
  String get readerFieldLineSpacing => 'Interlinea';

  @override
  String get readerFieldPageLayout => 'Layout pagina';

  @override
  String get fieldTextAlignment => 'Allineamento testo';

  @override
  String get readerFieldLetterSpacing => 'Spaziatura lettere';

  @override
  String get readerFieldPageMargins => 'Margini pagina';

  @override
  String get readerFieldReadingWidth => 'Larghezza lettura';

  @override
  String get readerFieldUnderlineThickness => 'Spessore sottolineatura';

  @override
  String get readerFieldReadingPosition => 'Posizione di lettura';

  @override
  String get readerHideMiniPlayer => 'Nascondi mini player durante la lettura';

  @override
  String get readerTrackReadingTime => 'Registra il tempo di lettura come ascolto';

  @override
  String get readerFieldColor => 'Colore';

  @override
  String get readerSearchEmptyPrompt => 'Trova un passaggio ovunque in questo libro';

  @override
  String get readerSearchMinimumPrompt => 'Digita almeno due caratteri o premi Cerca';

  @override
  String readerSearchQueryPrompt(String query) {
    return 'Ricerca di “$query”';
  }

  @override
  String get readerNoSearchMatches => 'Nessuna corrispondenza trovata. Prova un’altra parola o frase';

  @override
  String get readerSearchFailed => 'Impossibile cercare in questo libro. Riprova';

  @override
  String get readerSearchOpenFailed => 'Impossibile aprire questo risultato. Riprova';

  @override
  String get readerSearchLoading => 'Ricerca nel libro…';

  @override
  String readerSearchFirstResults(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Primi $countString risultati. Affina la ricerca',
      one: 'Primo risultato. Affina la ricerca',
    );
    return '$_temp0';
  }

  @override
  String readerSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString risultati trovati',
      one: '1 risultato trovato',
    );
    return '$_temp0';
  }

  @override
  String get readerNoReadableText => 'Nessun testo leggibile trovato';

  @override
  String get readerAnnotationsSynced => 'Annotazioni sincronizzate';

  @override
  String get errorAnnotationsSyncFailed => 'Impossibile sincronizzare le annotazioni';

  @override
  String get errorAnnotationsLoadFailed => 'Impossibile caricare le annotazioni dal server';

  @override
  String get statusNoAnnotations => 'Nessuna annotazione trovata per questo elemento';

  @override
  String get errorStoredAnnotationsInvalid => 'Le annotazioni salvate non sono valide';

  @override
  String get statusNoValidAnnotations => 'Nessuna annotazione valida trovata per questo elemento';

  @override
  String get statusNoPdfAnnotations => 'Nessuna annotazione PDF trovata per questo elemento';

  @override
  String statusPdfAnnotationsLoaded(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString annotazioni PDF',
      one: '1 annotazione PDF',
    );
    return 'Caricate $_temp0';
  }

  @override
  String get statusNoEpubAnnotations => 'Nessuna annotazione EPUB trovata per questo elemento';

  @override
  String get statusEpubAnnotationsLoaded => 'Annotazioni EPUB caricate';

  @override
  String get optionBookDefault => 'Predefinito del libro';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontSansSerif => 'Sans serif';

  @override
  String get pageLayoutSingle => 'Pagina singola';

  @override
  String get pageLayoutTwoWide => 'Due pagine su schermi larghi';

  @override
  String get pageLayoutScroll => 'Scorrimento';

  @override
  String get textAlignmentStart => 'Allineato a sinistra';

  @override
  String get textAlignmentJustified => 'Giustificato';

  @override
  String get spacingSlight => 'Leggera';

  @override
  String get sizeNarrow => 'Stretta';

  @override
  String get sizeSmall => 'Piccola';

  @override
  String get sizeMedium => 'Media';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeWide => 'Larga';

  @override
  String get sizeExtraWide => 'Molto larga';

  @override
  String get sizeCompact => 'Compatta';

  @override
  String get sizeComfortable => 'Confortevole';

  @override
  String get sizeFull => 'Intera';

  @override
  String get readerThemePaper => 'Carta';

  @override
  String get readerThemeSepia => 'Seppia';

  @override
  String get readerThemeGrey => 'Grigio';

  @override
  String get readerThemeNight => 'Notte';

  @override
  String get actionFocus => 'Concentrazione';

  @override
  String get readerAppearancePreviewLabel => 'Anteprima aspetto lettura';

  @override
  String get readerAppearancePreviewText =>
      'Un momento tranquillo, un nuovo capitolo. Rendi la pagina confortevole per te';

  @override
  String readerPageLabelWithProgress(String page, int pages, String progress) {
    final intl.NumberFormat pagesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pagesString = pagesNumberFormat.format(pages);

    return 'Pagina $page di $pagesString · $progress';
  }

  @override
  String readerPageLabelProgress(String page, String progress) {
    return 'Pagina $page · $progress';
  }

  @override
  String readerLocationProgress(int position, int total, String progress) {
    final intl.NumberFormat positionNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Posizione $positionString di $totalString · $progress';
  }

  @override
  String get readerReading => 'Lettura';

  @override
  String get readerAnnotationNoteHint => 'Aggiungi una nota facoltativa';

  @override
  String readerAnnotationColorLabel(String color) {
    return 'Colore annotazione $color';
  }

  @override
  String get readerColors => 'Colori';

  @override
  String get readerBookmarkAdded => 'Segnalibro aggiunto';

  @override
  String get readerSelectTextFirst => 'Seleziona prima del testo';

  @override
  String get readerAnnotationHighlight => 'Evidenziazione';

  @override
  String get readerAnnotationUnderline => 'Sottolineatura';

  @override
  String readerUnderlineThicknessPixels(String pixels) {
    return '$pixels px';
  }

  @override
  String get readerSearchHint => 'Trova una parola o una frase';

  @override
  String readerPageColorOption(String color) {
    return 'Colore pagina $color';
  }

  @override
  String readerAnnotationTitleWithThickness(String type, String thickness) {
    return '$type ($thickness)';
  }

  @override
  String get readerSettingsTitle => 'Impostazioni lettore';

  @override
  String get readerPlayerIntegration => 'Integrazione player';

  @override
  String get readerChooseFontDescription => 'Scegli un carattere per il testo del libro';

  @override
  String get readerAdjustTextSizeDescription => 'Regola la dimensione del testo del libro';

  @override
  String get readerAdjustLineSpacingDescription => 'Regola lo spazio tra le righe';

  @override
  String get readerChooseTextAlignmentDescription => 'Scegli come allineare il testo del libro';

  @override
  String get readerAdjustLetterSpacingDescription => 'Regola lo spazio tra le lettere';

  @override
  String get readerChoosePageLayoutDescription => 'Scegli come scorrono le pagine durante la lettura';

  @override
  String get readerHideMiniPlayerDescription => 'Nasconde il mini player audio durante la lettura';

  @override
  String get readerTrackReadingTimeDescription => 'Include il tempo di lettura nelle statistiche di ascolto';

  @override
  String get readerSpeechProvider => 'Fornitore vocale';

  @override
  String get readerSpeechProviderDescription => 'Scegli quale servizio legge il libro ad alta voce';

  @override
  String get readerSpeechRate => 'Velocità vocale';

  @override
  String get readerSpeechRateDescription => 'Regola la velocità del testo pronunciato';

  @override
  String get readerSpeechLanguage => 'Lingua vocale';

  @override
  String get readerSpeechLanguageDescription => 'Scegli la lingua per il testo pronunciato';

  @override
  String get readerSpeechVoiceDescription => 'Scegli una voce per il testo pronunciato';

  @override
  String get readerSpeechVoicesUnavailable =>
      'Nessuna voce disponibile. Controlla le impostazioni vocali del dispositivo';

  @override
  String get readerSpeechApiKeyStored => 'Archiviata in modo sicuro su questo dispositivo';

  @override
  String get readerSpeechSaveFailed => 'Impossibile salvare le preferenze vocali';

  @override
  String get readerSpeechPreferencesSaved => 'Preferenze vocali salvate';

  @override
  String get readerSpeechVoiceIdDescription => 'Usa una voce disponibile per il tuo account';

  @override
  String get readerSpeechPreferredLanguage => 'Lingua preferita';

  @override
  String get readerSpeechLanguageHint => 'it, en, fr';

  @override
  String get readerSpeechDetectLanguage => 'Lascia vuoto per rilevare la lingua dal testo';

  @override
  String get readerSpeechDetectsLanguage => 'Questo modello rileva la lingua dal testo';

  @override
  String get readerSpeechLanguageChoose => 'Scegli lingua';

  @override
  String get readerSpeechVoiceChoose => 'Scegli una voce';

  @override
  String readerSpeechVoiceType(String voice, String type) {
    return '$voice ($type)';
  }

  @override
  String get readerSpeechLocalVoice => 'Locale';

  @override
  String get readerSpeechNetworkVoice => 'Rete';

  @override
  String readerSpeechNumberedVoice(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Voce $numberString';
  }

  @override
  String get readerSpeechModelDescription => 'Scegli un modello vocale';

  @override
  String get readerSpeechVoiceInvalid => 'Inserisci un ID voce valido';

  @override
  String get readerSpeechLanguageCodeExample => 'Inserisci un codice lingua come it o en';

  @override
  String get readerSpeechLanguageUnsupported => 'Questo modello non supporta questa lingua';

  @override
  String get errorAnnotationUpdateFailed => 'Impossibile aggiornare l’annotazione';

  @override
  String get errorReaderNarrationUnavailable => 'Impossibile preparare la narrazione del libro';

  @override
  String get actionMoreActions => 'Altre azioni';

  @override
  String get actionQuickMatch => 'Abbinamento rapido';

  @override
  String get actionManualMatch => 'Abbinamento manuale';

  @override
  String get actionMarkAsFinished => 'Segna come terminato';

  @override
  String get actionMarkAsUnfinished => 'Segna come non terminato';

  @override
  String get actionSetProgress => 'Imposta avanzamento';

  @override
  String get actionAddToPlaylist => 'Aggiungi alla playlist';

  @override
  String get actionAddToCollection => 'Aggiungi alla raccolta';

  @override
  String get actionPinToShelf => 'Fissa sullo scaffale';

  @override
  String get actionUnpinFromShelf => 'Rimuovi dallo scaffale';

  @override
  String get actionManagePlaylists => 'Gestisci playlist';

  @override
  String get actionManageCollections => 'Gestisci raccolte';

  @override
  String get navPlayHistory => 'Cronologia di riproduzione';

  @override
  String get actionRead => 'Leggi';

  @override
  String get fieldPublisher => 'Editore';

  @override
  String get fieldPublished => 'Pubblicato';

  @override
  String get fieldChapter => 'Capitolo';

  @override
  String get fieldAudioFiles => 'File audio';

  @override
  String get fieldEbookFiles => 'File e-book';

  @override
  String get fieldLibraryFiles => 'File della libreria';

  @override
  String itemSectionTitleWithCount(String section, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$section ($countString)';
  }

  @override
  String get headingBookDetails => 'Dettagli libro';

  @override
  String get headingAboutThisBook => 'Informazioni su questo libro';

  @override
  String get actionShowLess => 'Mostra meno';

  @override
  String get actionReadMore => 'Leggi di più';

  @override
  String errorLoadNamedItemsRetry(String items) {
    return 'Impossibile caricare $items. Riprova';
  }

  @override
  String statusNamedItemsUnknown(String items) {
    return 'Impossibile verificare alcuni elementi ($items). Riprova';
  }

  @override
  String statusNoNamedItems(String items) {
    return 'Nessun elemento ($items)';
  }

  @override
  String get statusNoSearchMatches => 'Nessun elemento corrisponde alla ricerca o ai filtri';

  @override
  String get entityCollections => 'raccolte';

  @override
  String get entityPlaylists => 'playlist';

  @override
  String get statusDownloadQueued => 'Download aggiunto alla coda';

  @override
  String get errorDownloadStartFailed => 'Impossibile avviare il download';

  @override
  String get statusDeletingDownloadedFiles => 'Eliminazione dei file scaricati…';

  @override
  String downloadFilesDeleteSummary(int deleted, int failed) {
    final intl.NumberFormat deletedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String deletedString = deletedNumberFormat.format(deleted);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    String _temp0 = intl.Intl.pluralLogic(
      deleted,
      locale: localeName,
      other: '$deletedString file eliminati',
      one: '1 file eliminato',
      zero: 'Nessun file eliminato',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: ' · Impossibile rimuovere $failedString file',
      one: ' · Impossibile rimuovere 1 file',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get errorDeleteDownload => 'Impossibile eliminare il download';

  @override
  String get errorUpdatePinned => 'Impossibile aggiornare lo scaffale fissato';

  @override
  String get errorPodcastFeedLoad => 'Impossibile caricare il feed del podcast';

  @override
  String get statusNoDownloadableEpisodes => 'Nessun episodio scaricabile trovato nel feed';

  @override
  String get statusQueuingEpisodeDownloads => 'Accodamento download episodi…';

  @override
  String statusPodcastEpisodesStarted(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString episodi', one: '1 episodio');
    return 'Download avviato per $_temp0';
  }

  @override
  String get headingDownloadEpisodes => 'Scarica episodi';

  @override
  String get actionDownloadNotStartedEpisodes => 'Scarica episodi non iniziati';

  @override
  String get actionDownloadUnfinishedEpisodes => 'Scarica episodi non terminati';

  @override
  String get actionCancelActiveDownloads => 'Annulla download attivi';

  @override
  String statusDownloadsCanceled(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString download annullati',
      one: '1 download annullato',
    );
    return '$_temp0';
  }

  @override
  String get statusNoNewSelectedEpisodes => 'Nessun nuovo episodio da scaricare nella selezione';

  @override
  String get statusPodcastMetadataUnavailable => 'Metadati del podcast non disponibili';

  @override
  String get errorItemNotFound => 'Elemento non trovato';

  @override
  String get statusItemMayHaveMovedOrBeenDeleted => 'Questo elemento potrebbe essere stato spostato o eliminato';

  @override
  String get statusNoDescriptionAvailable => 'Nessuna descrizione disponibile';

  @override
  String get actionFindEpisodes => 'Trova episodi';

  @override
  String get actionClearSelection => 'Cancella selezione';

  @override
  String actionDownloadEpisodes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scarica $countString episodi',
      one: 'Scarica episodio',
      zero: 'Scarica episodi',
    );
    return '$_temp0';
  }

  @override
  String get actionDownloadSelectedEpisodes => 'Scarica episodi selezionati';

  @override
  String get actionDownloadOptions => 'Opzioni di download';

  @override
  String get hintSearchEpisodes => 'Cerca episodi';

  @override
  String get headingEpisodes => 'Episodi';

  @override
  String get headingEpisode => 'Episodio';

  @override
  String statusEpisodeResultsSubset(int visible, int total) {
    final intl.NumberFormat visibleNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String visibleString = visibleNumberFormat.format(visible);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      visible,
      locale: localeName,
      other: '$visibleString di $totalString episodi',
      one: '1 di $totalString episodi',
    );
    return '$_temp0';
  }

  @override
  String statusDownloadsQueued(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString download aggiunti alla coda',
      one: 'Download aggiunto alla coda',
      zero: 'Nessun download aggiunto alla coda',
    );
    return '$_temp0';
  }

  @override
  String statusActiveDownloadCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString download attivi',
      one: '1 download attivo',
    );
    return '$_temp0';
  }

  @override
  String get statusAllEpisodesDownloaded => 'Tutti gli episodi sono già stati scaricati';

  @override
  String get sortNewestFirst => 'Più recenti prima';

  @override
  String get sortOldestFirst => 'Meno recenti prima';

  @override
  String get sortTitleAscending => 'Titolo A-Z';

  @override
  String get sortTitleDescending => 'Titolo Z-A';

  @override
  String get statusComplete => 'Completato';

  @override
  String get statusInProgress => 'In corso';

  @override
  String get statusIncomplete => 'Incompleto';

  @override
  String get statusCurrentlyPlaying => 'In riproduzione';

  @override
  String get statusDownloading => 'Download in corso';

  @override
  String get statusLoading => 'Caricamento';

  @override
  String get actionReplay => 'Riascolta';

  @override
  String get actionAddToQueue => 'Aggiungi alla coda';

  @override
  String get actionDeleteDownload => 'Elimina download';

  @override
  String metadataFieldValue(String field, String value) {
    return '$field · $value';
  }

  @override
  String podcastEpisodeCountAndDuration(String count, String duration) {
    return '$count · $duration';
  }

  @override
  String get optionCustom => 'Personalizzato';

  @override
  String get optionNone => 'Nessuno';

  @override
  String get navBookmarks => 'Segnalibri';

  @override
  String get navCarMode => 'Modalità auto';

  @override
  String get navEqualizer => 'Equalizzatore';

  @override
  String get headingQueue => 'Coda';

  @override
  String get headingQuickSettings => 'Impostazioni rapide';

  @override
  String get optionAdaptive => 'Adattivo';

  @override
  String get optionMinimalistic => 'Minimalista';

  @override
  String get fieldCoverSize => 'Dimensione copertina';

  @override
  String get fieldImmersivePlayerColors => 'Colori player immersivi';

  @override
  String get fieldTimelineMode => 'Modalità barra temporale';

  @override
  String get deviceMobile => 'Telefono';

  @override
  String get deviceTablet => 'Tablet';

  @override
  String get deviceDesktop => 'Desktop';

  @override
  String get alignmentCenter => 'Centro';

  @override
  String get alignmentEnd => 'Fine';

  @override
  String get playerCoverFitHeight => 'Adatta all’altezza';

  @override
  String get playerCoverFitWidth => 'Adatta alla larghezza';

  @override
  String get playerCoverFitBox => 'Riempi riquadro';

  @override
  String get playerSeekTimeInline => 'In linea';

  @override
  String get playerSeekTimeBelowSeekBar => 'Sotto la barra di avanzamento';

  @override
  String get playerSeekTimeUnderAppBar => 'Sotto la barra dell’app';

  @override
  String get playerComponentCover => 'Copertina';

  @override
  String get playerComponentMediaInfo => 'Info elemento';

  @override
  String get playerComponentSeekBar => 'Barra di avanzamento';

  @override
  String get playerComponentControls => 'Controlli';

  @override
  String get playerComponentUtilities => 'Utilità';

  @override
  String get playerComponentSubtitles => 'Sottotitoli';

  @override
  String get optionHideWidget => 'Nascondi widget';

  @override
  String get optionCompactMessage => 'Messaggio compatto';

  @override
  String get optionFullPlaceholder => 'Segnaposto completo';

  @override
  String get actionJump => 'Salta';

  @override
  String get actionSkip => 'Salta brano';

  @override
  String get actionJumpAndSkip => 'Salta intervallo e brano';

  @override
  String playerLayoutEditTitle(String screenSize) {
    return 'Modifica layout $screenSize';
  }

  @override
  String errorPlayerLayoutNoFreeSpace(String component) {
    return 'Nessuno spazio libero nella griglia per $component';
  }

  @override
  String get statusPlayerLayoutConfigCopied => 'Configurazione layout copiata negli appunti';

  @override
  String get statusLoadingNextItem => 'Caricamento elemento successivo…';

  @override
  String get actionEditPlayerLayout => 'Modifica layout player';

  @override
  String get actionMinimizePlayer => 'Riduci player';

  @override
  String get statusPlayerOverlapUnlocked => 'Sovrapposizione sbloccata';

  @override
  String get statusPlayerOverlapLocked => 'Sovrapposizione bloccata';

  @override
  String get confirmClearQueue => 'Svuotare la coda?';

  @override
  String get confirmClearPlaybackQueue =>
      'Rimuovere tutti gli elementi in coda, aggiunti automaticamente e programmati?';

  @override
  String get statusCustomPlayer => 'Player personalizzato';

  @override
  String get actionReset => 'Ripristina';

  @override
  String get actionRestartListeningSession => 'Riavvia sessione di ascolto';

  @override
  String get statusVisible => 'Visibile';

  @override
  String get settingUseCardStyle => 'Usa stile scheda';

  @override
  String settingShowField(String field) {
    return 'Mostra $field';
  }

  @override
  String get fieldScale => 'Scala';

  @override
  String get fieldFontScale => 'Scala carattere';

  @override
  String get fieldSeekBarHeight => 'Altezza barra di avanzamento';

  @override
  String get fieldTimeFontSize => 'Dimensione carattere tempo';

  @override
  String get fieldCoverFitMode => 'Modalità adattamento copertina';

  @override
  String get fieldTimeLabelsPosition => 'Posizione etichette tempo';

  @override
  String get fieldEmptyState => 'Stato vuoto';

  @override
  String settingScaleValue(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 2,
    );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString×';
  }

  @override
  String headingNamedSettings(String name) {
    return 'Impostazioni $name';
  }

  @override
  String get statusNoPlayerComponentsVisible => 'Nessun componente visibile per questo layout';

  @override
  String get directionLeft => 'sinistra';

  @override
  String get directionRight => 'destra';

  @override
  String get directionUp => 'su';

  @override
  String get directionDown => 'giù';

  @override
  String actionMoveDirection(String direction) {
    return 'Sposta a $direction';
  }

  @override
  String get actionNarrower => 'Più stretto';

  @override
  String get actionWider => 'Più largo';

  @override
  String get actionShorter => 'Più basso';

  @override
  String get actionTaller => 'Più alto';

  @override
  String get statusNoChaptersAvailable => 'Nessun capitolo disponibile';

  @override
  String get statusQueueEmpty => 'La coda è vuota';

  @override
  String get statusSubtitlesDisabled => 'I sottotitoli sono disabilitati nelle impostazioni del player';

  @override
  String get hintStartPlaybackForSubtitleReading =>
      'Avvia la riproduzione per usare la modalità di lettura continua dei sottotitoli';

  @override
  String get statusNoSubtitlesAvailable => 'Nessun sottotitolo disponibile per questo titolo';

  @override
  String get statusWaitingForSubtitleCue => 'In attesa della battuta dei sottotitoli';

  @override
  String get headingOnThisDevice => 'Su questo dispositivo';

  @override
  String eventCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString eventi', one: '1 evento');
    return '$_temp0';
  }

  @override
  String get hintSignInToViewActivity => 'Accedi per visualizzare l’attività di riproduzione';

  @override
  String get statusNoPlaybackActivityYet => 'Nessuna attività ancora';

  @override
  String get hintPlaybackActivityWillAppear =>
      'L’attività di riproduzione, timer di spegnimento e sincronizzazione apparirà qui';

  @override
  String get statusNothingToShowYet => 'Niente da mostrare ancora';

  @override
  String get hintOpenHistoryAfterPlayback =>
      'Avvia la riproduzione di un audiolibro o un podcast, poi riapri la cronologia';

  @override
  String get errorStartPlaybackFromPosition => 'Impossibile avviare la riproduzione da questa posizione';

  @override
  String get playbackShuffleQueue => 'Riproduzione casuale coda';

  @override
  String playbackRewindInterval(int seconds) {
    final intl.NumberFormat secondsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Riavvolgi di $secondsString secondi',
      one: 'Riavvolgi di 1 secondo',
    );
    return '$_temp0';
  }

  @override
  String playbackForwardInterval(int seconds) {
    final intl.NumberFormat secondsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Avanza di $secondsString secondi',
      one: 'Avanza di 1 secondo',
    );
    return '$_temp0';
  }

  @override
  String playbackRepeatStatus(String status) {
    return 'Ripetizione $status';
  }

  @override
  String get actionAddBookmark => 'Aggiungi segnalibro';

  @override
  String get statusAddingBookmark => 'Aggiunta';

  @override
  String get errorBookmarkPlaybackRequired => 'Ascolta ancora un po’ prima di creare un segnalibro';

  @override
  String get errorBookmarkCreateFailed => 'Impossibile creare il segnalibro';

  @override
  String statusBookmarkAddedAt(String position) {
    return 'Segnalibro aggiunto a $position';
  }

  @override
  String get errorBookmarkUpdateFailed => 'Impossibile aggiornare il segnalibro';

  @override
  String get statusBookmarkUpdated => 'Segnalibro aggiornato';

  @override
  String get errorBookmarkDeleteFailed => 'Impossibile eliminare il segnalibro';

  @override
  String get statusBookmarkDeleted => 'Segnalibro eliminato';

  @override
  String confirmDeleteBookmarkAt(String position) {
    return 'Rimuovere il segnalibro a $position? L’operazione non può essere annullata';
  }

  @override
  String confirmDeleteBookmarks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $countString segnalibri?',
      one: 'Eliminare 1 segnalibro?',
    );
    return '$_temp0';
  }

  @override
  String statusBookmarksDeleted(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString segnalibri eliminati',
      one: '1 segnalibro eliminato',
    );
    return '$_temp0';
  }

  @override
  String get statusNoBookmarksYet => 'Nessun segnalibro ancora';

  @override
  String get untitledBookmark => 'Segnalibro senza titolo';

  @override
  String get hintBookmarkNote => 'Cosa vuoi ricordare?';

  @override
  String get hintSaveBookmarkToFindAgain =>
      'Salva una nota nella posizione di riproduzione attuale per ritrovarla in seguito';

  @override
  String get historyEventProgressUpdates => 'Aggiornamenti avanzamento';

  @override
  String get historyEventPlaybackStarted => 'Riproduzione avviata';

  @override
  String get historyEventStopped => 'Interrotta';

  @override
  String get historyEventPositionChanged => 'Posizione modificata';

  @override
  String get historyEventSkippedForward => 'Salto in avanti';

  @override
  String get historyEventSkippedBack => 'Salto indietro';

  @override
  String get historyEventSpeedChanged => 'Velocità modificata';

  @override
  String get historyEventSleepTimerStarted => 'Timer di spegnimento avviato';

  @override
  String get historyEventSleepTimerAutoStarted => 'Timer di spegnimento avviato automaticamente';

  @override
  String get historyEventSleepTimerExtended => 'Timer di spegnimento esteso';

  @override
  String get historyEventSleepTimerStopped => 'Timer di spegnimento interrotto';

  @override
  String get historyEventSleepTimerEnded => 'Timer di spegnimento terminato';

  @override
  String get historyEventProgressSynced => 'Avanzamento sincronizzato';

  @override
  String get historyEventOfflineProgressSaved => 'Avanzamento offline salvato';

  @override
  String get historyEventOfflineProgressSynced => 'Avanzamento offline sincronizzato';

  @override
  String historyPausedAt(String position) {
    return 'In pausa a $position';
  }

  @override
  String historyStoppedAt(String position) {
    return 'Interrotta a $position';
  }

  @override
  String historyToPosition(String position) {
    return 'A $position';
  }

  @override
  String historyToChapter(String chapter) {
    return 'A $chapter';
  }

  @override
  String historyPositionRange(String start, String end) {
    return 'Da $start a $end';
  }

  @override
  String historySpeedRange(double previousSpeed, double speed) {
    final intl.NumberFormat previousSpeedNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 2,
    );
    final String previousSpeedString = previousSpeedNumberFormat.format(previousSpeed);
    final intl.NumberFormat speedNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 2,
    );
    final String speedString = speedNumberFormat.format(speed);

    return 'Da $previousSpeedString× a $speedString×';
  }

  @override
  String historyForValue(String value) {
    return 'Per $value';
  }

  @override
  String historyDurationLeft(String duration) {
    return '$duration rimanenti';
  }

  @override
  String get historySleepTimerResumed => 'Ripreso';

  @override
  String get historySleepTimerStarted => 'Avviato';

  @override
  String get historySleepTimerAutoStarted => 'Avviato automaticamente';

  @override
  String historySleepTimerExtended(String additional, String remaining) {
    return '+$additional · $remaining rimanenti';
  }

  @override
  String historySleepTimerRemaining(String action, String remaining) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'pause': 'In pausa con $remaining rimanenti',
      'reset': 'Reimpostato con $remaining rimanenti',
      'other': 'Interrotto con $remaining rimanenti',
    });
    return '$_temp0';
  }

  @override
  String get historySleepTimerStopped => 'Interrotto';

  @override
  String historyPlaybackEndedByTimer(String action) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'pause': 'Riproduzione messa in pausa',
      'other': 'Riproduzione interrotta',
    });
    return '$_temp0';
  }

  @override
  String historyProgressAtPosition(String action, String position) {
    return '$action a $position';
  }

  @override
  String historyTimeAndDescription(String time, String description) {
    return '$time · $description';
  }

  @override
  String chapterCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString capitoli', one: '1 capitolo');
    return '$_temp0';
  }

  @override
  String get statusSynced => 'Sincronizzato';

  @override
  String get statusSaved => 'Salvato';

  @override
  String get playbackFullTimeline => 'Completa';

  @override
  String castProtocolStatus(String protocol, String status) {
    return '$protocol · $status';
  }

  @override
  String get statusSearchingCastDevices => 'Ricerca di dispositivi sulla rete';

  @override
  String get statusNoCastDevicesFound => 'Nessun dispositivo trovato. Verifica che il ricevitore sia sulla stessa rete';

  @override
  String get errorCastStopFailed => 'Impossibile interrompere la riproduzione sul ricevitore';

  @override
  String get errorCastDiscoveryFailed => 'Impossibile cercare i dispositivi Cast';

  @override
  String get errorPlaybackSpeedUnavailable => 'La velocità di riproduzione non è disponibile per questa riproduzione';

  @override
  String get settingsBackupTitle => 'Backup impostazioni';

  @override
  String get settingsBackupDescription => 'Importa o esporta le preferenze dell’app e i layout del player';

  @override
  String get settingRefreshProgressOnResume => 'Aggiorna avanzamento al ripristino';

  @override
  String get settingRefreshProgressOnResumeDescription =>
      'Aggiorna l’avanzamento di libri ed episodi quando l’app torna in primo piano';

  @override
  String get settingDisableFdkAacDecoder => 'Disabilita decoder FDK AAC';

  @override
  String get settingDisableFdkAacDecoderDescription =>
      'Evita arresti anomali nel decoder FDK AAC. Riavvia l’app per applicare';

  @override
  String get settingServerManagement => 'Gestione server';

  @override
  String get settingServerManagementDescription =>
      'Configura la visibilità per raccolte, modifica, eliminazione e caricamento';

  @override
  String get settingTimelineModeDescription =>
      'Scegli se la barra di avanzamento segue un capitolo, l’intero audiolibro o entrambi';

  @override
  String get settingCoverSizeDescription => 'Imposta la dimensione della copertina nel player adattivo';

  @override
  String get settingImmersivePlayerColorsDescription => 'Usa i colori della copertina negli sfondi del player';

  @override
  String get settingTimelineMarkers => 'Indicatori barra temporale';

  @override
  String get settingTimelineMarkersDescription =>
      'Scegli se la barra temporale completa mostra gli indicatori dei capitoli, dei segnalibri, entrambi o nessuno';

  @override
  String get settingFastForwardIntervalDescription => 'Numero di secondi da saltare quando si avanza rapidamente';

  @override
  String get settingRewindIntervalDescription => 'Numero di secondi da saltare quando si riavvolge';

  @override
  String get settingRememberPlaybackSpeedPerBook => 'Ricorda velocità di riproduzione per libro';

  @override
  String get settingRememberPlaybackSpeedPerBookDescription =>
      'Ogni libro ricorda la propria velocità e i nuovi libri iniziano con l’ultima velocità usata';

  @override
  String get settingAutoQueue => 'Coda automatica';

  @override
  String get settingAutoQueueDescription => 'Accoda automaticamente i libri successivi all’avvio della riproduzione';

  @override
  String get settingAutoQueueEverywhere => 'Coda automatica ovunque';

  @override
  String get settingAutoQueueEverywhereDescription =>
      'Accoda automaticamente i libri dalla prima serie collegata anche quando avvii la riproduzione fuori dalla vista serie';

  @override
  String get settingSmartRewind => 'Riavvolgimento intelligente';

  @override
  String get settingSmartRewindDescription =>
      'Alla ripresa dopo una pausa, riavvolge di un intervallo basato sulla durata della pausa';

  @override
  String get settingShortPauseThreshold => 'Soglia pausa breve';

  @override
  String get settingShortPauseThresholdDescription =>
      'Se in pausa fino a questa durata, viene usato il valore di riavvolgimento intelligente breve';

  @override
  String get settingLongPauseThreshold => 'Soglia pausa lunga';

  @override
  String get settingLongPauseThresholdDescription =>
      'Se in pausa oltre la soglia breve e fino a questa durata, viene usato il valore di riavvolgimento intelligente medio';

  @override
  String get settingShortRewindAmount => 'Riavvolgimento pausa breve';

  @override
  String get settingShortRewindAmountDescription => 'Intervallo di riavvolgimento usato per le pause brevi';

  @override
  String get settingMediumRewindAmount => 'Riavvolgimento pausa media';

  @override
  String get settingMediumRewindAmountDescription => 'Intervallo di riavvolgimento usato per le pause medie';

  @override
  String get settingLongRewindAmount => 'Riavvolgimento pausa lunga';

  @override
  String get settingLongRewindAmountDescription => 'Intervallo di riavvolgimento usato per le pause lunghe';

  @override
  String get settingSleepTimerEndAction => 'Azione a fine timer di spegnimento';

  @override
  String get settingSleepTimerEndActionDescription =>
      'Scegli se interrompere o mettere in pausa la riproduzione alla scadenza del timer di spegnimento';

  @override
  String get settingSleepTimerEndRewind => 'Riavvolgimento a fine timer di spegnimento';

  @override
  String get settingSleepTimerEndRewindDescription =>
      'Dopo che il timer di spegnimento interrompe la riproduzione, riavvolgi di questo intervallo al successivo ascolto dello stesso elemento';

  @override
  String get settingFadeAudio => 'Dissolvenza audio';

  @override
  String get settingFadeAudioDescription =>
      'Abbassa gradualmente il volume prima della scadenza del timer di spegnimento';

  @override
  String get settingShowSleepTimerMarker => 'Mostra indicatore timer di spegnimento';

  @override
  String get settingShowSleepTimerMarkerDescription =>
      'Mostra il timer di spegnimento sulla barra temporale del player dopo il termine';

  @override
  String get settingAutoRestartTimerOnPlaybackStart => 'Riavvia automaticamente il timer all’avvio';

  @override
  String get settingAutoRestartTimerOnPlaybackStartDescription =>
      'Avvia automaticamente un nuovo timer di spegnimento con l’ultima durata usata all’avvio della riproduzione';

  @override
  String get settingAutoRestartDuringTimeRange => 'Riavvia automaticamente solo in una fascia oraria';

  @override
  String get settingAutoRestartDuringTimeRangeDescription =>
      'Limita il riavvio automatico del timer di spegnimento a ore specifiche';

  @override
  String get settingAutoRestartRangeStart => 'Inizio fascia riavvio automatico';

  @override
  String get settingAutoRestartRangeStartDescription =>
      'Il riavvio automatico del timer di spegnimento si attiva a quest’ora';

  @override
  String get settingAutoRestartRangeEnd => 'Fine fascia riavvio automatico';

  @override
  String get settingAutoRestartRangeEndDescription =>
      'Il riavvio automatico del timer di spegnimento rimane attivo fino a quest’ora';

  @override
  String get settingEnableSubtitles => 'Abilita sottotitoli';

  @override
  String get settingEnableSubtitlesDescription =>
      'Mostra le tracce dei sottotitoli (.srt e .vtt) durante la riproduzione quando disponibili';

  @override
  String get settingHighlightSpeakerLabels => 'Evidenzia nomi parlanti';

  @override
  String get settingHighlightSpeakerLabelsDescription => 'Evidenzia i nomi dei parlanti nei sottotitoli';

  @override
  String get settingEnableReadAlong => 'Abilita lettura sincronizzata';

  @override
  String get settingEnableReadAlongDescription => 'Evidenzia le parole pronunciate al momento nei sottotitoli';

  @override
  String get settingShakeToResetSleepTimer => 'Scuoti per reimpostare il timer di spegnimento';

  @override
  String get settingShakeToResetSleepTimerDescription =>
      'Scuoti il dispositivo per reimpostare un timer di spegnimento attivo alla durata completa';

  @override
  String get settingShakeToRewind => 'Scuoti per riavvolgere';

  @override
  String get settingShakeToRewindDescription =>
      'Scuoti durante la riproduzione per riavvolgere dell’intervallo configurato';

  @override
  String get settingShakeSensitivity => 'Sensibilità scuotimento';

  @override
  String get settingShakeSensitivityDescription =>
      'Valori più bassi si attivano più facilmente, valori più alti richiedono uno scuotimento più deciso';

  @override
  String get settingShakeVibrationFeedback => 'Vibrazione allo scuotimento';

  @override
  String get settingShakeVibrationFeedbackDescription => 'Vibra quando viene attivata un’azione tramite scuotimento';

  @override
  String get settingShelfSections => 'Sezioni scaffale';

  @override
  String get settingShelfSectionsDescription => 'Scegli quali sezioni dello scaffale sono visibili e il loro ordine';

  @override
  String get settingLibraryGridScale => 'Scala griglia libreria';

  @override
  String get settingLibraryGridScaleDescription => 'Ridimensiona le schede degli elementi in tutte le viste a griglia';

  @override
  String get settingCollapseSeries => 'Raggruppa serie';

  @override
  String get settingCollapseSeriesDescription => 'Raggruppa i libri di una serie in un’unica voce';

  @override
  String get settingRememberLibrarySort => 'Ricorda ordinamento libreria';

  @override
  String get settingRememberLibrarySortDescription =>
      'Mantieni l’ultimo criterio di ordinamento per ciascuna libreria in questo account';

  @override
  String get settingViewSubtitles => 'Visualizza sottotitoli';

  @override
  String get settingViewSubtitlesDescription =>
      'Configura le informazioni aggiuntive mostrate sotto le schede di librerie, serie e autori';

  @override
  String get settingShowShelfPlayButton => 'Mostra pulsante riproduci sullo scaffale';

  @override
  String get settingShowShelfPlayButtonDescription =>
      'Aggiungi un comando Riproduci tutto agli scaffali Continua ad ascoltare e Più recenti';

  @override
  String get settingShowShuffleButton => 'Mostra pulsante riproduzione casuale';

  @override
  String get settingShowShuffleButtonDescription =>
      'Aggiungi un comando di riproduzione casuale a raccolte, playlist e podcast';

  @override
  String get settingCheckServerUpdates => 'Controlla aggiornamenti server';

  @override
  String get settingCheckServerUpdatesDescription =>
      'Controlla le release di Audiobookshelf su GitHub per gli aggiornamenti del server';

  @override
  String get settingDownloadLocation => 'Posizione download';

  @override
  String get settingDownloadLocationDescription => 'Scegli dove archiviare i contenuti scaricati';

  @override
  String get settingDownloadOnlyOnWiFi => 'Scarica solo su Wi-Fi';

  @override
  String get settingDownloadOnlyOnWiFiDescription => 'Limita i download normali e intelligenti alla rete Wi-Fi';

  @override
  String get settingMaximumParallelDownloads => 'Download paralleli massimi';

  @override
  String get settingMaximumParallelDownloadsDescription => 'Limita il numero di file scaricati contemporaneamente';

  @override
  String get settingSmartDownloads => 'Download intelligenti';

  @override
  String get settingSmartDownloadsDescription =>
      'Scarica e rimuovi automaticamente gli elementi in base alle regole di download';

  @override
  String get settingLanguageDescription => 'Configura la lingua di visualizzazione dell’app';

  @override
  String get settingMaxBufferSize => 'Dimensione massima buffer';

  @override
  String get settingMaxBufferSizeDescription =>
      'Dimensione massima del buffer audio in byte (suggerimento per il sistema operativo)';

  @override
  String get settingPreventSleep => 'Impedisci la sospensione';

  @override
  String get settingPreventSleepDescription => 'Mantieni attivo il computer durante la riproduzione';

  @override
  String get settingKeepScreenOn => 'Mantieni schermo acceso';

  @override
  String get settingKeepScreenOnDescription => 'Impedisci lo spegnimento dello schermo durante la riproduzione';

  @override
  String get settingLockMediaNotification => 'Blocca notifica multimediale';

  @override
  String get settingLockMediaNotificationDescription =>
      'Mantieni visibili i controlli multimediali nel pannello delle notifiche di sistema';

  @override
  String get settingMediaNotificationType => 'Tipo notifica multimediale';

  @override
  String get settingMediaNotificationTypeDescription =>
      'Scegli se l’avanzamento nella notifica segue l’intero libro o il capitolo attuale';

  @override
  String get settingMediaNotificationActions => 'Azioni notifica multimediale';

  @override
  String get settingMediaNotificationActionsDescription =>
      'Personalizza le azioni disponibili nella notifica multimediale';

  @override
  String get settingAutoPlayLastPlayedOnAppStart => 'Riproduci automaticamente l’ultimo elemento all’avvio';

  @override
  String get settingAutoPlayLastPlayedOnAppStartDescription =>
      'Riprendi l’ultimo elemento ascoltato all’avvio dell’app se non è terminato';

  @override
  String get settingAlwaysShowMiniPlayer => 'Mostra sempre il mini player';

  @override
  String get settingAlwaysShowMiniPlayerDescription =>
      'Mantieni sempre visibile il mini player per l’elemento riprodotto più di recente';

  @override
  String get settingKeepWebSocketActiveInBackground => 'Mantieni WebSocket attivo in background';

  @override
  String get settingKeepWebSocketActiveInBackgroundDescription =>
      'Mantieni l’app connessa in background per sincronizzare gli aggiornamenti (potrebbe aumentare il consumo della batteria)';

  @override
  String get settingEnableCaching => 'Abilita cache';

  @override
  String get settingEnableCachingDescription =>
      'Abilita la memorizzazione nella cache delle risposte per le richieste API';

  @override
  String get settingSpeedupMode => 'Modalità accelerazione';

  @override
  String get settingSpeedupModeDescription =>
      'Combina la cache con aggiornamenti in background per caricare più velocemente';

  @override
  String get settingRemoveAuthorsWithoutBooksDescription =>
      'Aggiungi un pulsante nella sezione autori per eliminare gli autori senza libri';

  @override
  String get settingForceMetadataRefresh => 'Forza aggiornamento metadati';

  @override
  String get settingMatchAudiobookChapters => 'Abbina capitoli audiolibro';

  @override
  String get settingSplitGenresAndTags => 'Separa generi/tag';

  @override
  String get settingSplitGenresAndTagsDescription =>
      'Aggiungi un comando per separare i valori combinati di generi e tag nelle impostazioni del server';

  @override
  String get settingLogLevel => 'Livello di log';

  @override
  String get settingLogLevelDescription => 'Scegli il livello minimo di gravità dei log da acquisire';

  @override
  String get settingReaderTheme => 'Tema lettore';

  @override
  String get settingReaderThemeDescription => 'Tema di sfondo e colore del testo del lettore';

  @override
  String get settingReaderFontSizeDescription => 'Regola la dimensione del testo del lettore';

  @override
  String get settingReaderLineSpacingDescription => 'Regola l’interlinea del testo del lettore';

  @override
  String get settingReaderLayoutModeDescription => 'Scegli tra colonne impaginate o scorrimento verticale infinito';

  @override
  String get settingStartSessionWhenReading => 'Avvia sessione durante la lettura';

  @override
  String get settingStartSessionWhenReadingDescription =>
      'Registra il tempo di lettura sul server quando usi la riproduzione diretta';

  @override
  String get settingsCategoryApplicationSettings => 'Impostazioni applicazione';

  @override
  String get settingsCategoryPlayer => 'Player';

  @override
  String get settingsCategoryManagement => 'Gestione';

  @override
  String get settingsCategoryGlobalPlayer => 'Player globale';

  @override
  String get settingsCategoryCaching => 'Cache';

  @override
  String get settingsCategoryTools => 'Strumenti';

  @override
  String get settingsCategoryLogs => 'Log';

  @override
  String get settingsCategoryCompatibility => 'Compatibilità';

  @override
  String get settingsCategoryGeneral => 'Generale';

  @override
  String get settingsCategoryShakeControls => 'Controlli scuotimento';

  @override
  String get settingsCategoryAppearance => 'Aspetto';

  @override
  String get settingsCategoryReader => 'Lettore';

  @override
  String settingsCategoryPath(String root, String section, String subsection) {
    String _temp0 = intl.Intl.selectLogic(subsection, {
      'none': '$root › $section',
      'other': '$root › $section › $subsection',
    });
    return '$_temp0';
  }

  @override
  String get settingsActiveAccount => 'Account attivo';

  @override
  String get settingsNoServerAddress => 'Questo account non ha un indirizzo server configurato';

  @override
  String get settingsCreateAuthenticationCode => 'Crea codice di autenticazione';

  @override
  String get settingsServerConnection => 'Connessione server';

  @override
  String get settingsManageAccounts => 'Gestisci account';

  @override
  String get settingsAddAccount => 'Aggiungi account';

  @override
  String settingsAccountPreferences(String username) {
    return 'Preferenze per $username';
  }

  @override
  String get settingsPlayerSettings => 'Impostazioni player';

  @override
  String get settingsCurrentAccount => 'Account attuale';

  @override
  String get settingsOtherAccounts => 'Altri account';

  @override
  String get settingsNoOtherAccounts => 'Nessun altro account disponibile';

  @override
  String settingsSignOutPrompt(String username) {
    return 'Disconnettersi da $username su questo dispositivo?';
  }

  @override
  String get settingsRemoveAccountTitle => 'Rimuovere account?';

  @override
  String settingsRemoveAccountPrompt(String username) {
    return 'Rimuovere l’account salvato per $username da questo dispositivo?';
  }

  @override
  String settingsAccountRemoved(String username) {
    return 'Account per $username rimosso';
  }

  @override
  String settingsAccountRemovalFailed(String username) {
    return 'Impossibile rimuovere l’account per $username';
  }

  @override
  String settingsAccountSwitched(String username) {
    return 'Passato a $username';
  }

  @override
  String get settingsSwitchToUser => 'Passa a questo utente';

  @override
  String settingsOpenLinkFailed(String name) {
    return 'Impossibile aprire $name';
  }

  @override
  String get settingsGitHubRepository => 'repository GitHub';

  @override
  String get settingsIssueTracker => 'tracker dei problemi';

  @override
  String get settingsGitHubSponsors => 'pagina GitHub Sponsors';

  @override
  String get settingsAboutSupport => 'Informazioni e supporto';

  @override
  String get settingsViewOnGitHub => 'Visualizza su GitHub';

  @override
  String get settingsReportIssue => 'Segnala un bug o richiedi una funzionalità';

  @override
  String get settingsSponsor => 'Sponsorizza';

  @override
  String get settingsSponsorDescription => 'Aiuta a coprire i costi attivi e supporta lo sviluppo';

  @override
  String get settingsInformationTitle => 'Informazioni e attribuzioni';

  @override
  String get settingsInformationDescription => 'Versione dell’app, licenze e altre informazioni';

  @override
  String get settingsCarIntegration => 'Integrazione auto';

  @override
  String get settingsAndroidAutomotive => 'Android Automotive';

  @override
  String get settingsAndroidAuto => 'Android Auto';

  @override
  String get settingsCarPlay => 'CarPlay';

  @override
  String get validationReleaseDateFormat => 'Inserisci una data di pubblicazione valida nel formato AAAA-MM-GG';

  @override
  String get validationFeedUrl => 'Inserisci un URL feed HTTP o HTTPS valido';

  @override
  String get statusNoChangesToSave => 'Nessuna modifica da salvare';

  @override
  String get errorSeriesSequencePromptUnavailable => 'Impossibile aprire la finestra per il numero di serie. Riprova';

  @override
  String get fieldSeriesNumber => 'Numero serie';

  @override
  String get fieldSequence => 'Sequenza';

  @override
  String get hintSeriesSequence => 'Ad esempio 1, 2.5 o 03 senza spazi';

  @override
  String get actionSaveAndClose => 'Salva e chiudi';

  @override
  String get fieldSubtitle => 'Sottotitolo';

  @override
  String get fieldReleaseDate => 'Data di pubblicazione';

  @override
  String get fieldIsbn => 'ISBN';

  @override
  String get fieldAsin => 'ASIN';

  @override
  String get fieldFeedUrl => 'URL feed';

  @override
  String get fieldItunesId => 'ID iTunes';

  @override
  String get headingMetadata => 'Metadati';

  @override
  String get fieldAuthors => 'Autori';

  @override
  String get fieldNarrators => 'Narratori';

  @override
  String get hintAddSeries => 'Aggiungi serie';

  @override
  String get fieldExplicit => 'Esplicito';

  @override
  String get fieldAbridged => 'Ridotto';

  @override
  String get fieldDescriptionHint => 'Scrivi una descrizione formattata';

  @override
  String get dateFormatIso => 'AAAA-MM-GG';

  @override
  String get hintPodcastFeedUrlExample => 'https://example.com/feed.xml';

  @override
  String get fieldPodcastType => 'Tipo di podcast';

  @override
  String get podcastTypeEpisodic => 'Episodico';

  @override
  String get podcastTypeSerial => 'Seriale';

  @override
  String get statusNoAudioTracksAvailable => 'Nessuna traccia audio disponibile per la codifica M4B';

  @override
  String get headingM4bEncoder => 'Codificatore M4B';

  @override
  String get optionPresets => 'Preimpostazioni';

  @override
  String get optionAdvanced => 'Avanzate';

  @override
  String get fieldCodec => 'Codec';

  @override
  String get fieldBitrate => 'Bitrate';

  @override
  String get fieldChannels => 'Canali';

  @override
  String get fieldAudioTracks => 'Tracce audio';

  @override
  String get channelMono => 'Mono';

  @override
  String get channelStereo => 'Stereo';

  @override
  String get statusSubmitting => 'Invio in corso…';

  @override
  String get statusRunning => 'In esecuzione…';

  @override
  String get actionStartEncoding => 'Avvia codifica';

  @override
  String get statusCanceling => 'Annullamento…';

  @override
  String encoderProgress(String progress) {
    return 'Avanzamento $progress';
  }

  @override
  String encoderBitrateKbps(int bitrate) {
    final intl.NumberFormat bitrateNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String bitrateString = bitrateNumberFormat.format(bitrate);

    return '$bitrateString kbps';
  }

  @override
  String encoderChannelCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString canali', one: '1 canale');
    return '$_temp0';
  }

  @override
  String get encoderMixedCodecs => 'Codec misti';

  @override
  String get encoderMixedBitrates => 'Bitrate misti';

  @override
  String get encoderMixedChannels => 'Canali misti';

  @override
  String encoderCurrentEncoding(String codec, String bitrate, String channels) {
    return 'Codifica attuale $codec · $bitrate · $channels';
  }

  @override
  String audioTrackMetadata(String codec, String bitrate, String channels, String duration, String size) {
    return '$codec · $bitrate · $channels · $duration · $size';
  }

  @override
  String get navDetails => 'Dettagli';

  @override
  String get navChapters => 'Capitoli';

  @override
  String get navMatch => 'Abbina';

  @override
  String get navEmbedding => 'Incorporamento';

  @override
  String get navEncoder => 'Codificatore';

  @override
  String errorRequestFailed(int statusCode) {
    final intl.NumberFormat statusCodeNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String statusCodeString = statusCodeNumberFormat.format(statusCode);

    return 'Richiesta non riuscita con stato $statusCodeString';
  }

  @override
  String errorOperationFailed(String operation, String details) {
    return '$operation non riuscita. $details';
  }

  @override
  String get operationLoadMetadata => 'Caricamento metadati';

  @override
  String get operationStartEmbedding => 'Avvio incorporamento metadati';

  @override
  String get operationStartEncoding => 'Avvio codifica M4B';

  @override
  String get operationCancelEncoding => 'Annullamento codifica';

  @override
  String get operationSaveItemDetails => 'Salvataggio dettagli elemento';

  @override
  String get operationLookupChapters => 'Ricerca capitoli';

  @override
  String get operationSaveChapters => 'Salvataggio capitoli';

  @override
  String get operationReloadChapters => 'Ricaricamento capitoli';

  @override
  String get statusNoAudioTracksForEmbedding => 'Nessuna traccia audio disponibile per l’incorporamento dei metadati';

  @override
  String get headingMetadataToEmbed => 'Metadati da incorporare';

  @override
  String get headingChaptersToEmbed => 'Capitoli da incorporare';

  @override
  String get settingBackupAudioFilesBeforeEmbedding => 'Esegui backup dei file audio prima dell’incorporamento';

  @override
  String get settingForceChapterEmbedding => 'Forza incorporamento capitoli';

  @override
  String get settingForceChapterEmbeddingDescription =>
      'Sostituisci gli indicatori di capitolo esistenti durante l’incorporamento dei metadati';

  @override
  String get actionRefreshMetadata => 'Aggiorna metadati';

  @override
  String get statusQueued => 'In coda';

  @override
  String get actionStartEmbedding => 'Avvia incorporamento';

  @override
  String get errorMetadataObjectMissing => 'Il server non ha restituito i metadati';

  @override
  String get headingEditItem => 'Modifica elemento';

  @override
  String get actionPreviousItem => 'Elemento precedente';

  @override
  String get actionNextItem => 'Elemento successivo';

  @override
  String get confirmSaveChapterChanges => 'Salvare le modifiche ai capitoli?';

  @override
  String get warningChapterEditsNotSaved => 'Le modifiche ai capitoli non sono state salvate';

  @override
  String get actionKeepEditing => 'Continua a modificare';

  @override
  String get actionDiscardEdits => 'Scarta modifiche';

  @override
  String get actionAddChapters => 'Aggiungi capitoli';

  @override
  String get hintChapterTitlePattern => 'Usa {n} per i numeri dei capitoli';

  @override
  String get chapterTitlePatternExample => 'Capitolo {n}';

  @override
  String get errorEnterTitle => 'Inserisci un titolo';

  @override
  String get fieldChapterCount => 'Numero di capitoli';

  @override
  String get errorChapterCountRange => 'Inserisci un numero da 1 a 5000';

  @override
  String get fieldStartTime => 'Inizio';

  @override
  String fieldChapterNumber(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Capitolo $numberString';
  }

  @override
  String get hintChapterTimeFormat => 'HH:MM:SS o secondi';

  @override
  String get errorValidChapterStart => 'Inserisci un’ora di inizio valida';

  @override
  String get fieldChapterIntervalSeconds => 'Secondi tra i capitoli';

  @override
  String get errorPositiveInterval => 'Inserisci un intervallo positivo';

  @override
  String get headingShiftChapterTimes => 'Sposta tempi dei capitoli';

  @override
  String promptShiftSelectedChapters(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sposta $countString capitoli selezionati',
      one: 'Sposta 1 capitolo selezionato',
    );
    return '$_temp0. Il capitolo a zero resta fermo';
  }

  @override
  String get promptShiftAllChapters => 'Sposta tutti i capitoli successivi al capitolo a zero';

  @override
  String get hintChapterTimeShift => '-10 o 10';

  @override
  String get errorChapterTimeShiftRequired => 'Inserisci un numero positivo o negativo di secondi';

  @override
  String get statusNoChaptersFoundForSearch => 'Nessun capitolo trovato per questo ASIN e questa regione';

  @override
  String get errorInvalidChapterLookupData => 'La ricerca dei capitoli ha restituito dati non validi';

  @override
  String chapterLookupSummary(int foundCount, int bookCount) {
    final intl.NumberFormat foundCountNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String foundCountString = foundCountNumberFormat.format(foundCount);
    final intl.NumberFormat bookCountNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String bookCountString = bookCountNumberFormat.format(bookCount);

    String _temp0 = intl.Intl.pluralLogic(
      foundCount,
      locale: localeName,
      other: '$foundCountString capitoli trovati',
      one: '1 capitolo trovato',
    );
    String _temp1 = intl.Intl.pluralLogic(
      bookCount,
      locale: localeName,
      other: '$bookCountString capitoli',
      one: '1 capitolo',
    );
    return '$_temp0 · Libro attuale $_temp1';
  }

  @override
  String chapterDurationComparison(String foundDuration, String bookDuration) {
    return 'Durata trovata $foundDuration. Durata libro $bookDuration';
  }

  @override
  String get optionApplyChapterTitlesOnly => 'Applica solo i titoli';

  @override
  String get descriptionKeepChapterTimes => 'Mantieni i tempi dei capitoli esistenti';

  @override
  String get actionApplyToDraft => 'Applica alla bozza';

  @override
  String get warningReplaceChapterDraft =>
      'Questo sostituisce la bozza attuale dei capitoli. Le modifiche hanno effetto al salvataggio';

  @override
  String get confirmCreateChaptersFromTracks => 'Creare capitoli dalle tracce audio?';

  @override
  String get confirmReplaceUnsavedChapterEdits => 'Sostituire le modifiche ai capitoli non salvate?';

  @override
  String get confirmDiscardChapterEdits => 'Scartare le modifiche ai capitoli?';

  @override
  String get promptRestoreChapterDraft => 'Ripristina i capitoli attualmente salvati sul server';

  @override
  String get actionReplace => 'Sostituisci';

  @override
  String get statusChaptersSaved => 'Capitoli salvati';

  @override
  String get statusChapterSaveConflict =>
      'I capitoli o le tracce audio sono cambiati sul server. Ricarica prima di salvare';

  @override
  String statusChapterErrors(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString capitoli richiedono attenzione',
      one: '1 capitolo richiede attenzione',
    );
    return '$_temp0';
  }

  @override
  String get statusUnsavedChanges => 'Modifiche non salvate';

  @override
  String get actionChapterTools => 'Strumenti';

  @override
  String get actionFindChapters => 'Trova capitoli';

  @override
  String get fieldRegion => 'Regione';

  @override
  String get statusSearching => 'Ricerca in corso…';

  @override
  String get actionShiftTimes => 'Sposta tempi';

  @override
  String get actionUseAudioTracks => 'Usa tracce audio';

  @override
  String get hintSearchChapters => 'Trova un capitolo per titolo o numero';

  @override
  String get a11ySelectAllVisibleChapters => 'Seleziona tutti i capitoli visibili';

  @override
  String get statusEdited => 'Modificato';

  @override
  String get hintChapterTitle => 'Titolo capitolo';

  @override
  String get tooltipChapterPreview => 'Anteprima fino a 20 secondi. Mette in pausa la riproduzione';

  @override
  String get actionStopPreview => 'Interrompi anteprima';

  @override
  String get errorChapterPreviewUnavailable => 'Impossibile riprodurre l’anteprima di questo capitolo';

  @override
  String get errorBookDurationUnavailable => 'La durata del libro non è disponibile';

  @override
  String get errorFirstChapterMustStartAtZero => 'Il primo capitolo deve iniziare a zero';

  @override
  String get errorChapterStartOutsideBook => 'L’inizio deve essere all’interno del libro';

  @override
  String get errorChapterStartsNotAscending => 'I tempi di inizio devono essere in ordine crescente';

  @override
  String get tooltipChapterActions => 'Azioni capitolo';

  @override
  String get actionInsertChapterBelow => 'Inserisci capitolo sotto';

  @override
  String get actionRemoveChapter => 'Rimuovi capitolo';

  @override
  String get actionRemoveSelected => 'Rimuovi selezionati';

  @override
  String a11ySelectChapter(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Seleziona capitolo $numberString';
  }

  @override
  String get headingSwitchUser => 'Cambia utente';

  @override
  String get promptSwitchUserDuringPlayback =>
      'Sei sicuro di voler cambiare utente? L’avanzamento della riproduzione verrà salvato localmente e sincronizzato con il server al riavvio dell’app';

  @override
  String get actionSwitch => 'Cambia';

  @override
  String get actionAddUser => 'Aggiungi utente';

  @override
  String get actionManageUsers => 'Gestisci utenti';

  @override
  String get labelUsers => 'Utenti';

  @override
  String get errorCouldNotLoadUsers => 'Impossibile caricare gli utenti';

  @override
  String get actionRun => 'Esegui';

  @override
  String get errorNoActiveApiClient => 'Nessun client API attivo';

  @override
  String get errorSelectAtLeastOneLibrary => 'Seleziona almeno una libreria';

  @override
  String get operationLoadLibraries => 'Caricamento librerie';

  @override
  String adminMetadataRefreshSummary(int libraries, int tagged, int updated) {
    final intl.NumberFormat librariesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String librariesString = librariesNumberFormat.format(libraries);
    final intl.NumberFormat taggedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String taggedString = taggedNumberFormat.format(tagged);
    final intl.NumberFormat updatedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    String _temp0 = intl.Intl.pluralLogic(
      libraries,
      locale: localeName,
      other: '$librariesString librerie',
      one: '1 libreria',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tagged,
      locale: localeName,
      other: '$taggedString elementi',
      one: '1 elemento',
    );
    String _temp2 = intl.Intl.pluralLogic(
      updated,
      locale: localeName,
      other: '$updatedString elementi aggiornati',
      one: '1 elemento aggiornato',
    );
    return 'Elaborate $_temp0 ed etichettati $_temp1. Il server ha segnalato $_temp2';
  }

  @override
  String get settingLibraryViews => 'Viste libreria';

  @override
  String get promptSignInToManageSettings => 'Accedi per gestire le impostazioni utente';

  @override
  String get statusNoLibrariesFound => 'Nessuna libreria trovata';

  @override
  String get operationLoadSettings => 'Caricamento impostazioni';

  @override
  String get operationLoadUser => 'Caricamento utente';

  @override
  String operationSaveSubtitlesForView(String view) {
    return 'Salvataggio sottotitoli per $view';
  }

  @override
  String get libraryTypeDefault => 'Predefinita';

  @override
  String get libraryTypeMusic => 'Musica';

  @override
  String actionChangeLibraryType(String type) {
    return 'Cambia tipo in $type';
  }

  @override
  String librarySubtitleChooseInfo(String view) {
    return 'Scegli quali informazioni visualizzare sotto $view';
  }

  @override
  String validationMaxSubtitleFields(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString campi', one: '1 campo');
    return 'Seleziona fino a $_temp0 per i sottotitoli personalizzati';
  }

  @override
  String get actionCopyRaw => 'Copia testo grezzo';

  @override
  String get actionCopyMarkdown => 'Copia Markdown';

  @override
  String get actionExportLogs => 'Esporta log';

  @override
  String get actionScrollToTop => 'Scorri fino all’inizio';

  @override
  String get actionScrollToBottom => 'Scorri fino alla fine';

  @override
  String get statusNoLogsAvailable => 'Nessun log disponibile';

  @override
  String get statusLogsCopied => 'Log copiati negli appunti';

  @override
  String statusLogsExportedToPath(String path) {
    return 'Log esportati in $path';
  }

  @override
  String get statusExporting => 'Esportazione…';

  @override
  String get messageLogsAppearHere => 'I log appariranno qui man mano che vengono generati';

  @override
  String logEntryCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString voci', one: '1 voce');
    return '$_temp0';
  }

  @override
  String logExportSummary(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString voci', one: '1 voce');
    return 'Log ($_temp0)';
  }

  @override
  String get operationExportLogs => 'Esportazione log';

  @override
  String get actionChoose => 'Scegli';

  @override
  String get actionChooseFolder => 'Scegli cartella';

  @override
  String get actionChooseFiles => 'Scegli file';

  @override
  String get actionUseDefaultLocation => 'Usa posizione predefinita';

  @override
  String get headingDownloadBehavior => 'Comportamento download';

  @override
  String get settingDownloadPreference => 'Preferenza download';

  @override
  String get settingDownloadPreferenceDescription =>
      'Scegli quali file multimediali scaricare per impostazione predefinita';

  @override
  String get optionAskEveryTime => 'Chiedi ogni volta';

  @override
  String get optionAudiobookOnly => 'Solo audiolibro';

  @override
  String get optionEbookOnly => 'Solo e-book';

  @override
  String get settingDownloadAllAudioFiles => 'Scarica sempre tutti i file audio';

  @override
  String get settingDownloadAllAudioFilesDescription =>
      'Salta la selezione dei file audio durante il download dei libri';

  @override
  String get statusDownloadLocationUpdated => 'Posizione download aggiornata';

  @override
  String get statusUsingDefaultDownloadLocation => 'Utilizzo della posizione di download predefinita';

  @override
  String get operationSaveDownloadLocation => 'Salvataggio posizione download';

  @override
  String get headingPermissionVisibility => 'Visibilità autorizzazioni';

  @override
  String get permissionCollections => 'Raccolte';

  @override
  String get permissionCollectionsDescription => 'Mostra i controlli per creare e modificare raccolte e playlist';

  @override
  String get permissionEditItems => 'Modifica elementi';

  @override
  String get permissionEditItemsDescription =>
      'Mostra gli strumenti di modifica degli elementi come la modifica in blocco';

  @override
  String get permissionDeleteItems => 'Elimina elementi';

  @override
  String get permissionDeleteItemsDescription => 'Mostra i controlli per eliminare gli elementi';

  @override
  String get permissionEditChapters => 'Modifica capitoli';

  @override
  String get permissionEditChaptersDescription => 'Mostra l’editor dei capitoli';

  @override
  String get permissionUploadDescription => 'Mostra gli strumenti per caricare nuovi elementi';

  @override
  String get permissionMatches => 'Consenti abbinamenti e abbinamenti rapidi';

  @override
  String get permissionMatchesDescription =>
      'Mostra gli strumenti di abbinamento manuale, abbinamento rapido e anteprima';

  @override
  String get permissionRequiresEditItems => 'Richiede l’autorizzazione per modificare gli elementi';

  @override
  String get permissionRequiresDeleteItems => 'Richiede l’autorizzazione per eliminare gli elementi';

  @override
  String get permissionRequiresUpload => 'Richiede l’autorizzazione per caricare';

  @override
  String promptEnableSettingFirst(String setting) {
    return 'Abilita prima \"$setting\"';
  }

  @override
  String get headingServerEndpoints => 'Endpoint server';

  @override
  String get headingAccountCredentials => 'Credenziali account';

  @override
  String get fieldExternalServerUrl => 'URL server esterno';

  @override
  String get fieldLocalServerUrl => 'URL server locale';

  @override
  String get hintLocalServerUrl => 'Facoltativo · http://192.168.1.25:13378';

  @override
  String get validationInvalidExternalServerUrl => 'Inserisci un URL server esterno valido';

  @override
  String get validationInvalidLocalServerUrl => 'Inserisci un URL server locale valido o lascialo vuoto';

  @override
  String get validationUsernameRequired => 'Inserisci un nome utente';

  @override
  String get validationPasswordRequiredForCredentialUpdate =>
      'Inserisci la password per aggiornare nome utente o credenziali';

  @override
  String get statusServerSettingsSaved => 'Impostazioni server salvate';

  @override
  String get messageLocalServerPreferred =>
      'Quando è disponibile un indirizzo locale, l’app lo preferisce e ripiega sull’indirizzo esterno quando necessario';

  @override
  String get hintPasswordCredentialUpdate => 'Necessaria solo quando si modificano le credenziali';

  @override
  String get messageEmptyPasswordKeepsCredentials => 'Lascia vuota la password per mantenere le credenziali attuali';

  @override
  String get actionShowPassword => 'Mostra password';

  @override
  String get actionHidePassword => 'Nascondi password';

  @override
  String get errorCredentialValidationNoData => 'Il server non ha restituito i dati dell’account';

  @override
  String get errorCredentialsForDifferentAccount =>
      'Queste credenziali appartengono a un altro account. Usa invece Aggiungi account';

  @override
  String get operationSaveServerSettings => 'Salvataggio impostazioni server';

  @override
  String get errorUnknown => 'Si è verificato un errore sconosciuto';

  @override
  String get operationReconcileSmartDownloads => 'Riconciliazione download intelligenti';

  @override
  String get actionReconcileSmartDownloads => 'Riconcilia ora';

  @override
  String get headingDownloadRules => 'Regole di download';

  @override
  String get statusNoDownloadRules => 'Nessuna regola di download automatico ancora';

  @override
  String smartDownloadRuleCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString regole attive',
      one: '1 regola attiva',
      zero: 'Nessuna regola attiva',
    );
    return '$_temp0';
  }

  @override
  String smartDownloadProfileSummary(int sources, int items) {
    final intl.NumberFormat sourcesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String sourcesString = sourcesNumberFormat.format(sources);
    final intl.NumberFormat itemsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);

    String _temp0 = intl.Intl.pluralLogic(
      sources,
      locale: localeName,
      other: '$sourcesString fonti',
      one: '1 fonte',
      zero: 'Nessuna fonte',
    );
    String _temp1 = intl.Intl.pluralLogic(items, locale: localeName, other: '$itemsString elementi', one: '1 elemento');
    return '$_temp0 · $_temp1 per fonte';
  }

  @override
  String get headingRemoveProfile => 'Rimuovere il profilo?';

  @override
  String smartDownloadRemoveProfilePrompt(String name) {
    return 'Rimuovere “$name” ed eliminare i relativi download gestiti? I download condivisi con un’altra regola verranno mantenuti';
  }

  @override
  String get headingNewProfile => 'Nuovo profilo';

  @override
  String get headingEditProfile => 'Modifica profilo';

  @override
  String get fieldItemsPerSource => 'Numero elementi per fonte (1–150)';

  @override
  String get fieldMaximumAgeDays => 'Età massima in giorni (facoltativo)';

  @override
  String fieldStorageBudget(String unit) {
    return 'Limite spazio ($unit, facoltativo)';
  }

  @override
  String get fieldKeepFinishedBooksForHours => 'Mantieni libri terminati per (ore)';

  @override
  String get fieldDownloadTypes => 'Tipi di download';

  @override
  String get optionAudiobooksAndEpisodes => 'Audiolibri ed episodi';

  @override
  String get statusEnabled => 'Abilitato';

  @override
  String get headingSelectedSources => 'Fonti selezionate';

  @override
  String smartDownloadSourceName(String source) {
    return 'Fonte $source';
  }

  @override
  String get smartDownloadAfterListening => 'Scarica dopo l’ascolto';

  @override
  String get smartDownloadDefaultProfileName => 'Coda offline';

  @override
  String get headingLibrarySettings => 'Impostazioni libreria';

  @override
  String get settingCheckForAppUpdates => 'Controlla aggiornamenti app';

  @override
  String get settingCheckForAppUpdatesDescription =>
      'Controlla le nuove versioni di yaabsa all’avvio dell’app. Contatta GitHub';

  @override
  String get messageAdditionalToolsInfo =>
      'Questi strumenti facoltativi estendono le funzionalità del server e sono disabilitati per impostazione predefinita';

  @override
  String get headingToolSubpages => 'Sottopagine strumenti';

  @override
  String get headingPathTagGenreUpdate => 'Aggiornamento percorsi, tag e generi';

  @override
  String get headingExperimentalTools => 'Strumenti sperimentali';

  @override
  String get headingAdminServerSettings => 'Impostazioni server amministratore';

  @override
  String adminSettingsForServer(String server) {
    return 'Impostazioni per $server';
  }

  @override
  String get statusUnknownServer => 'Server sconosciuto';

  @override
  String get navServerConfiguration => 'Configurazione server';

  @override
  String get navBackups => 'Backup';

  @override
  String get navApiKeys => 'Chiavi API';

  @override
  String get navRssFeeds => 'Feed RSS';

  @override
  String get navEmailEReader => 'E-mail / e-reader';

  @override
  String get navAuthentication => 'Autenticazione';

  @override
  String get navItemMetadataUtils => 'Utilità metadati elementi';

  @override
  String get navLibraryStats => 'Statistiche libreria';

  @override
  String get messageCachingGeneral => 'Configura la cache delle risposte e la modalità accelerazione';

  @override
  String get messageCacheRouteRules => 'Scegli il comportamento della cache per le route API del server';

  @override
  String get navCacheRouteRules => 'Regole route';

  @override
  String get permissionCachingRequired => 'Abilita la cache per modificare queste opzioni';

  @override
  String get warningCacheMayAffectMultipleDevices =>
      'L’abilitazione può causare comportamenti imprevisti su più dispositivi';

  @override
  String get headingBrowseSettings => 'Impostazioni navigazione';

  @override
  String headingIntegrationSettings(String integration) {
    return 'Impostazioni $integration';
  }

  @override
  String headingIntegrationSectionSettings(String integration, String section) {
    return 'Impostazioni $section $integration';
  }

  @override
  String get navPodcastLibrary => 'Libreria podcast';

  @override
  String get settingGroupListsByFirstLetter => 'Raggruppa elenchi lunghi per lettera iniziale';

  @override
  String get settingAaosGearChangeActions => 'Azioni cambio marcia';

  @override
  String get settingAaosGearChangeActionsDescription =>
      'Esegui azioni automatiche quando si passa tra Parcheggio (P) e Marcia (D)';

  @override
  String get headingAaosOnShiftToDrive => 'Quando si passa a Marcia (D)';

  @override
  String get headingAaosOnShiftToPark => 'Quando si passa a Parcheggio (P)';

  @override
  String get settingAaosActionSyncProgress => 'Sincronizza avanzamento';

  @override
  String get settingAaosActionSyncProgressDescription => 'Invia l’avanzamento della riproduzione al server';

  @override
  String get settingAaosActionRefreshProgress => 'Aggiorna avanzamento';

  @override
  String get settingAaosActionRefreshProgressDescription => 'Recupera l’ultimo avanzamento di riproduzione dal server';

  @override
  String get settingAaosActionResumePlayback => 'Riprendi riproduzione';

  @override
  String get settingAaosActionResumePlaybackDescription => 'Avvia o riprendi l’ultimo elemento riprodotto';

  @override
  String get settingAaosActionPausePlayback => 'Metti in pausa la riproduzione';

  @override
  String get settingAaosActionPausePlaybackDescription => 'Metti in pausa la riproduzione audio attiva';

  @override
  String settingGroupListsByFirstLetterDescription(String integration) {
    return 'Raggruppa le voci in ordine alfabetico per facilitare la navigazione negli elenchi lunghi di $integration';
  }

  @override
  String settingBrowseSortDescription(String contentType, String integration) {
    return 'Scegli come ordinare gli elementi $contentType durante la navigazione in $integration';
  }

  @override
  String get settingSortDescending => 'Ordinamento decrescente';

  @override
  String settingSortDescendingDescription(String contentType) {
    return 'Ordina gli elenchi di $contentType in ordine decrescente';
  }

  @override
  String get fieldSortBy => 'Ordina per';

  @override
  String get sortDateAdded => 'Data di aggiunta';

  @override
  String get operationSaveSortOrder => 'Salvataggio ordinamento';

  @override
  String get headingTransferSettings => 'Trasferisci impostazioni';

  @override
  String get settingsBackupImportPrompt => 'Importare le impostazioni?';

  @override
  String settingsImportConfirmation(int appSettings, int userSettings, int skippedAccounts) {
    String _temp0 = intl.Intl.pluralLogic(
      appSettings,
      locale: localeName,
      other: '$appSettings impostazioni app',
      one: '1 impostazione app',
      zero: 'nessuna impostazione app',
    );
    String _temp1 = intl.Intl.pluralLogic(
      userSettings,
      locale: localeName,
      other: '$userSettings impostazioni account',
      one: '1 impostazione account',
      zero: 'nessuna impostazione account',
    );
    String _temp2 = intl.Intl.pluralLogic(
      skippedAccounts,
      locale: localeName,
      other: '\n\n$skippedAccounts account salvati senza impostazioni utente corrispondenti verranno ignorati.',
      one: '\n\n1 account salvato senza impostazioni utente corrispondenti verrà ignorato.',
      zero: '',
    );
    return 'Verranno ripristinate $_temp0 e $_temp1.\n\nLe impostazioni account verranno ripristinate solo per gli account salvati con ID utente corrispondenti.$_temp2\n\nLe impostazioni corrispondenti verranno sostituite. Le altre verranno mantenute.\n\nRiavvia yaabsa dopo l’importazione per applicare tutte le modifiche.';
  }

  @override
  String get statusSettingsExported => 'Impostazioni esportate';

  @override
  String get statusSettingsImportedRestart => 'Impostazioni importate. Riavvia l’app per applicare tutte le modifiche';

  @override
  String get statusNoMatchingSettingsToImport =>
      'Nessuna impostazione da importare per gli account salvati con ID utente corrispondenti';

  @override
  String get operationTransferSettings => 'Trasferimento impostazioni';

  @override
  String get headingManageUsers => 'Gestisci utenti';

  @override
  String get messagePlayerGeneralSettings =>
      'Imposta comportamento barra temporale, intervalli di salto e accodamento automatico';

  @override
  String get messageSmartRewindSettings => 'Scegli come riavvolgere la riproduzione dopo le pause';

  @override
  String get messageSleepTimerSettings =>
      'Imposta il comportamento allo scadere del timer e il riavvio automatico facoltativo';

  @override
  String get messageEqualizerSettings => 'Regola le bande di frequenza audio';

  @override
  String get messageSubtitleSettings => 'Configura sottotitoli e supporto alla lettura';

  @override
  String get messageShakeControlsSettings => 'Configura gesti di scuotimento e sensibilità';

  @override
  String get statusMotionSensorsRequired => 'Disponibile su dispositivi con sensori di movimento';

  @override
  String get statusShakeControlsUnavailable =>
      'I controlli tramite scuotimento non sono disponibili su questo dispositivo';

  @override
  String get settingsCategoryAccessibilityDevice => 'Accessibilità e dispositivo';

  @override
  String get settingsCategoryBufferAndScreen => 'Buffer e schermo';

  @override
  String get settingsCategoryMediaNotifications => 'Notifica multimediale';

  @override
  String get settingsCategoryStartupAndBackground => 'Avvio e background';

  @override
  String get settingsCategoryAudioDecoding => 'Decodifica audio';

  @override
  String get optionFullAudiobookProgressDescription => 'Mostra l’avanzamento e i dettagli dell’intero audiolibro';

  @override
  String get optionCurrentChapterProgressDescription =>
      'Mostra l’avanzamento e i dettagli del capitolo in riproduzione';

  @override
  String get settingEnableMp3IndexSeeking => 'Abilita ricerca tramite indice MP3';

  @override
  String get settingEnableMp3IndexSeekingDescription =>
      'Migliora la compatibilità dello spostamento nei file MP3. Lo spostamento potrebbe essere più lento e usare più dati. Riavvia l’app per applicare';

  @override
  String permissionEnableSettingToChangeOption(String setting) {
    return 'Abilita $setting per modificare questa opzione';
  }

  @override
  String get permissionMotionSensorsRequired => 'Richiede un dispositivo con sensori di movimento';

  @override
  String get statusCheckingVibrationSupport => 'Verifica supporto vibrazione';

  @override
  String get statusVibrationUnavailable => 'Questo dispositivo non supporta il feedback con vibrazione';

  @override
  String settingShakeSensitivityValue(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 1,
    );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString g';
  }

  @override
  String get settingsCategoryTimerExpiry => 'Comportamento alla scadenza';

  @override
  String get settingsCategoryAutoRestart => 'Opzioni riavvio automatico';

  @override
  String get fieldTimerMode => 'Modalità timer';

  @override
  String get settingTimerModeDescription => 'I timer dei capitoli si avviano solo per gli elementi con capitoli';

  @override
  String get permissionAutomaticRestartRequired => 'Abilita il riavvio automatico per configurare questa opzione';

  @override
  String get permissionTimerRangeRequired =>
      'Abilita il riavvio automatico e seleziona una fascia oraria per configurare questa opzione';

  @override
  String get actionEnable => 'Abilita';

  @override
  String get settingsCategoryTimeline => 'Barra temporale';

  @override
  String get optionChapterTimelineDescription => 'Segui il capitolo attuale';

  @override
  String get optionFullAudiobookTimelineDescription => 'Segui l’intero audiolibro';

  @override
  String get optionCombinedTimelineDescription => 'Segui il capitolo e l’intero audiolibro';

  @override
  String get optionChapterMarkersDescription => 'Mostra indicatori capitoli';

  @override
  String get optionBookmarkMarkersDescription => 'Mostra indicatori segnalibri';

  @override
  String get optionChapterAndBookmarkMarkersDescription => 'Mostra indicatori capitoli e segnalibri';

  @override
  String get optionNoTimelineMarkersDescription => 'Nascondi indicatori barra temporale';

  @override
  String get settingsCategoryOnScreenControls => 'Controlli su schermo';

  @override
  String get settingFullPlayerTransportButtons => 'Pulsanti di controllo player completo';

  @override
  String get playerTypeFull => 'player completo';

  @override
  String get playerTypeMini => 'mini player';

  @override
  String settingTransportModeDescription(String playerType) {
    return 'Scegli se il $playerType mostra salti a tempo, salti di elementi e capitoli, o entrambi';
  }

  @override
  String get settingFullPlayerActions => 'Azioni player completo';

  @override
  String get settingFullPlayerActionsDescription => 'Scegli le azioni disponibili nel player completo';

  @override
  String get settingLeftQuickAction => 'Azione rapida sinistra';

  @override
  String get settingLeftQuickActionDescription => 'Scegli l’azione mostrata in basso a sinistra nel player minimalista';

  @override
  String get settingRightQuickAction => 'Azione rapida destra';

  @override
  String get settingRightQuickActionDescription => 'Scegli l’azione mostrata in basso a destra nel player minimalista';

  @override
  String get settingMiniPlayerTransportButtons => 'Pulsanti di controllo mini player';

  @override
  String get settingMiniPlayerActions => 'Azioni mini player';

  @override
  String get settingMiniPlayerActionsDescription => 'Scegli le azioni disponibili dal menu del mini player';

  @override
  String get settingsCategorySkipIntervals => 'Intervalli di salto';

  @override
  String get settingsCategoryPlaybackBehavior => 'Comportamento riproduzione';

  @override
  String get settingStartPlaybackFromLocalProgress => 'Avvia dall’avanzamento locale';

  @override
  String get settingStartPlaybackFromLocalProgressDescription =>
      'Avvia la riproduzione senza attendere l’avanzamento dal server';

  @override
  String get settingRestartListeningSessionAtMidnight => 'Riavvia sessione di ascolto a mezzanotte';

  @override
  String get settingSeekWithMediaSkipControls => 'Sposta con i controlli di salto multimediali';

  @override
  String get settingSeekWithMediaSkipControlsDescription =>
      'Usa i controlli esterni Successivo e Precedente per spostarti degli intervalli configurati';

  @override
  String get confirmSeekWithMediaSkipControlsTitle => 'Usare i controlli di salto multimediali per spostarsi?';

  @override
  String get confirmSeekWithMediaSkipControls =>
      'Questo modifica il modo in cui yaabsa gestisce i controlli multimediali esterni, come i pulsanti degli auricolari Bluetooth e le scorciatoie multimediali da tastiera. I controlli Successivo e Precedente sposteranno la riproduzione degli intervalli configurati invece di saltare capitoli o elementi in coda.\n\nI pulsanti interni di yaabsa mantengono il loro normale comportamento di salto. Questa impostazione influisce solo sui controlli multimediali esterni.';

  @override
  String get settingPreventWordClipping => 'Previeni taglio delle parole';

  @override
  String get settingPreventWordClippingDescription =>
      'Riproduci un audio silenzioso in background per mantenere attivi i dispositivi connessi';

  @override
  String get settingSkipSilence => 'Salta silenzi';

  @override
  String get settingSkipSilenceDescription => 'Salta automaticamente le pause silenziose durante la riproduzione';

  @override
  String get settingShowPlayerLoopShuffle => 'Mostra controlli ripetizione e riproduzione casuale';

  @override
  String get optionMusicOnly => 'Solo musica';

  @override
  String get optionLoopShuffleHiddenDescription => 'Non mostrare mai i controlli di ripetizione e riproduzione casuale';

  @override
  String get optionLoopShuffleMusicOnlyDescription =>
      'Mostra i controlli di ripetizione e riproduzione casuale solo per le librerie musicali';

  @override
  String get optionLoopShuffleAlwaysDescription => 'Mostra sempre i controlli di ripetizione e riproduzione casuale';

  @override
  String get settingsCategoryAutoResume => 'Ripresa automatica';

  @override
  String get settingAutoResumeOnBluetooth => 'Ripresa automatica su Bluetooth';

  @override
  String get settingAutoResumeOnBluetoothDescription =>
      'Riprendi automaticamente la riproduzione quando si connette un dispositivo audio Bluetooth';

  @override
  String get settingOnlySelectedBluetoothDevices => 'Solo dispositivi Bluetooth selezionati';

  @override
  String get settingOnlySelectedBluetoothDevicesDescription =>
      'Scegli quali dispositivi Bluetooth abbinati possono riprendere la riproduzione';

  @override
  String get fieldBluetoothAudioDevices => 'Dispositivi audio Bluetooth';

  @override
  String get statusNoBluetoothAudioDevices => 'Nessun dispositivo audio Bluetooth abbinato trovato';

  @override
  String get statusLoadingBluetoothAudioDevices => 'Caricamento dispositivi audio Bluetooth abbinati';

  @override
  String get errorBluetoothPermissionRequired =>
      'È necessaria l’autorizzazione Bluetooth per elencare i dispositivi audio';

  @override
  String get settingsCategoryPlayerAppearance => 'Aspetto player';

  @override
  String get settingFullPlayerLayout => 'Layout player completo';

  @override
  String get settingFullPlayerLayoutDescription => 'Scegli come il player completo dispone i suoi componenti';

  @override
  String get optionAdaptiveLayoutDescription => 'Adatta il preset selezionato allo spazio disponibile sullo schermo';

  @override
  String get optionCustomLayoutDescription => 'Usa la griglia dei componenti salvata';

  @override
  String get settingAdaptivePreset => 'Preset adattivo';

  @override
  String get settingAdaptivePresetDescription => 'Scegli i controlli mostrati dal player adattivo';

  @override
  String get optionAdaptivePresetFullDescription => 'Mostra le azioni configurate in una barra inferiore su telefono';

  @override
  String get optionAdaptivePresetMinimalisticDescription => 'Mostra due azioni rapide';

  @override
  String get optionCoverSizeAutomaticDescription => 'Usa la dimensione associata al preset selezionato';

  @override
  String get optionCoverSizeCompactDescription => 'Usa la dimensione copertina più piccola';

  @override
  String get optionCoverSizeLargeDescription => 'Usa la dimensione copertina più grande';

  @override
  String get settingsCategoryAudioInterruptions => 'Interruzioni audio';

  @override
  String get settingInterruptionBehavior => 'Durante le interruzioni';

  @override
  String get settingInterruptionBehaviorDescription =>
      'Scegli se mettere in pausa o abbassare il volume durante chiamate o notifiche';

  @override
  String get playbackLowerVolume => 'Abbassa volume';

  @override
  String get optionLowerPlaybackVolumeDescription => 'Abbassa il volume di riproduzione';

  @override
  String playerActionSelectionSummary(String description, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString azioni mostrate',
      one: '1 azione mostrata',
    );
    return '$description\n$_temp0';
  }

  @override
  String get hintChooseAndOrderActions => 'Scegli le azioni visibili e trascinale nell’ordine preferito';

  @override
  String get hintDragToReorder => 'Trascina per riordinare';

  @override
  String get settingMediaNotificationLayout => 'Layout notifica multimediale';

  @override
  String get playbackSpeedCycleDescription => 'Scorri tra le velocità di riproduzione disponibili';

  @override
  String get playbackStopNotificationDescription => 'Interrompi la riproduzione e chiudi la notifica';

  @override
  String get playbackNextChapterDescription => 'Passa al capitolo successivo';

  @override
  String get playbackPreviousChapterDescription => 'Torna al capitolo precedente';

  @override
  String get actionSwitchPage => 'Cambia pagina';

  @override
  String get actionSwitchPageDescription => 'Passa alla pagina successiva dei controlli di notifica';

  @override
  String notificationSelectActionForSlot(int slot) {
    final intl.NumberFormat slotNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String slotString = slotNumberFormat.format(slot);

    return 'Seleziona un’azione per lo slot $slotString';
  }

  @override
  String get statusEmptyActionSlot => 'Vuoto. Tocca per assegnare un’azione';

  @override
  String get statusNotificationLayoutMayVary =>
      'Questo layout può variare in base alla versione di Android e al dispositivo';

  @override
  String get warningSwitchPageActionRequiredTitle => 'Aggiungi un’azione Cambia pagina';

  @override
  String warningSwitchPageActionRequired(String action) {
    return 'Con più pagine, aggiungi un pulsante $action per poterle scorrere';
  }

  @override
  String get headingNotificationPages => 'Pagine notifiche';

  @override
  String get actionAddPage => 'Aggiungi pagina';

  @override
  String notificationPageNumber(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Pagina $numberString';
  }

  @override
  String notificationArrangeButtonsPage(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Disponi i pulsanti nella pagina $numberString';
  }

  @override
  String notificationSlotNumber(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Slot $numberString';
  }

  @override
  String get logLevelDebug => 'Debug';

  @override
  String get logLevelInfo => 'Info';

  @override
  String get logLevelError => 'Errore';

  @override
  String get logLevelDebugDescription => 'Log dettagliati per la risoluzione dei problemi';

  @override
  String get logLevelInfoDescription => 'Eventi informativi sulle operazioni';

  @override
  String get logLevelWarningDescription => 'Avvisi per eventi potenzialmente problematici';

  @override
  String get logLevelErrorDescription => 'Errori critici e malfunzionamenti';

  @override
  String get settingEnableEqualizer => 'Abilita equalizzatore';

  @override
  String get errorEqualizerUnavailableOnDevice => 'L’equalizzatore non è disponibile su questo dispositivo';

  @override
  String get statusEqualizerDisabled => 'L’equalizzatore è disabilitato';

  @override
  String get promptEnableEqualizerToAdjustBands =>
      'Abilita l’equalizzatore qui sopra per regolarne le bande durante la riproduzione';

  @override
  String get statusEqualizerUnavailable => 'Equalizzatore non disponibile';

  @override
  String get messageEqualizerWillRetry =>
      'Questo dispositivo non ha potuto applicare l’equalizzatore alla sessione audio attuale. La riproduzione continuerà senza e l’equalizzatore verrà riprovato in una sessione successiva.';

  @override
  String get statusNoActivePlaybackSession => 'Nessuna sessione di riproduzione attiva';

  @override
  String get promptStartPlaybackToConfigureEqualizer =>
      'Avvia la riproduzione di un elemento per configurare i guadagni delle bande dell’equalizzatore';

  @override
  String get operationLoadEqualizerParameters => 'Caricamento parametri equalizzatore';

  @override
  String get statusNoEqualizerBands => 'Nessuna banda dell’equalizzatore trovata';

  @override
  String get settingEqualizerPreset => 'Preset equalizzatore';

  @override
  String get equalizerPresetFlat => 'Piatto';

  @override
  String get equalizerPresetNarration => 'Narrazione';

  @override
  String get equalizerPresetClassical => 'Classica';

  @override
  String get equalizerPresetDance => 'Dance';

  @override
  String get equalizerPresetHeavyMetal => 'Heavy metal';

  @override
  String get equalizerPresetRock => 'Rock';

  @override
  String get headingAddSource => 'Aggiungi fonte';

  @override
  String get fieldLibrary => 'Libreria';

  @override
  String get fieldSourceType => 'Tipo di fonte';

  @override
  String get fieldDownloadTrigger => 'Scarica quando';

  @override
  String get fieldBookProgress => 'Avanzamento libro (%)';

  @override
  String get fieldMinutesListened => 'Minuti ascoltati';

  @override
  String errorWholeNumberRange(int minimum, int maximum) {
    final intl.NumberFormat minimumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minimumString = minimumNumberFormat.format(minimum);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Inserisci un numero intero da $minimumString a $maximumString';
  }

  @override
  String get smartDownloadCurrentDeviceListeningDescription => 'Conta solo la riproduzione su questo dispositivo';

  @override
  String get errorLoadSmartDownloadSources => 'Impossibile caricare tutte le fonti. Riprova';

  @override
  String get searchSources => 'Cerca fonti';

  @override
  String get errorSearchSources => 'Ricerca fonti non riuscita. Prova con un altro termine';

  @override
  String smartDownloadProgressThreshold(int percent) {
    final intl.NumberFormat percentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$percentString%';
  }

  @override
  String get headingDownloadBook => 'Scarica libro';

  @override
  String get headingDownloadSelectedBooks => 'Scarica libri selezionati';

  @override
  String get optionAudiobookAndEbook => 'Audiolibro ed e-book';

  @override
  String get optionRememberDownloadChoice => 'Ricorda la mia scelta';

  @override
  String get headingDownloadAudioFiles => 'Scarica file audio';

  @override
  String get downloadAllAudioFilesDescription => 'Scarica l’intero audiolibro';

  @override
  String get downloadCustomAudioFilesDescription => 'Scegli quanti file scaricare a partire dal file attuale';

  @override
  String get downloadFromCurrentAudioFileDescription => 'Scarica i file precedenti dopo l’ultimo file';

  @override
  String get fieldAudioFileCount => 'Numero di file';

  @override
  String get downloadAudioFileCountIncludesCurrent => 'Include il file attuale';

  @override
  String get headingTaskActivity => 'Attività processi';

  @override
  String get actionClearCompleted => 'Cancella attività completate';

  @override
  String taskRunningCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString processi in esecuzione',
      one: '1 processo in esecuzione',
      zero: 'Nessun processo attualmente in esecuzione',
    );
    return '$_temp0';
  }

  @override
  String get statusNoTasksYet => 'Nessun processo ancora';

  @override
  String get taskEmbeddingMetadata => 'Incorporamento metadati';

  @override
  String get taskEncodingM4b => 'Codifica M4B';

  @override
  String get taskScanningLibrary => 'Scansione libreria';

  @override
  String get taskMatchingLibraryItems => 'Abbinamento elementi libreria';

  @override
  String get taskScanningItem => 'Scansione elemento';

  @override
  String get taskGeneric => 'Processo';

  @override
  String taskScanAddedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Aggiunti $countString';
  }

  @override
  String taskScanUpdatedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Aggiornati $countString';
  }

  @override
  String taskScanMissingCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Mancanti $countString';
  }

  @override
  String taskScanElapsed(String duration) {
    return 'Trascorso $duration';
  }

  @override
  String downloadRemainingFileCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file rimanenti',
      one: '1 file rimanente',
    );
    return '$_temp0';
  }

  @override
  String get errorCouldNotLoadActiveDownloads => 'Impossibile caricare i download attivi';

  @override
  String get statusNoActiveDownloads => 'Nessun download attivo';

  @override
  String get headingDownloadsInProgress => 'Download in corso';

  @override
  String get actionCancelDownload => 'Annulla download';

  @override
  String statusDownloadCanceledNamed(String name) {
    return 'Annullato $name';
  }

  @override
  String errorCancelDownloadNamed(String name) {
    return 'Impossibile annullare $name';
  }

  @override
  String get errorCancelDownload => 'Impossibile annullare il download';

  @override
  String statusWithProgress(String status, String progress) {
    return '$status · $progress';
  }

  @override
  String get headingDownloadError => 'Errore di download';

  @override
  String get statusRetrying => 'Nuovo tentativo';

  @override
  String get statusPaused => 'In pausa';

  @override
  String get statusNotFound => 'Non trovato';

  @override
  String get navStats => 'Statistiche';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get navIssues => 'Problemi';

  @override
  String get headingLeaveUploadPage => 'Lasciare la pagina di caricamento?';

  @override
  String get promptLeaveUploadPageDuringUpload =>
      'Lasciando questa pagina ora verranno annullati i caricamenti attivi. Continuare?';

  @override
  String get actionStayHere => 'Resta qui';

  @override
  String get actionLeavePage => 'Lascia pagina';

  @override
  String get errorUnableToOpenMediaCenter =>
      'Impossibile aprire il centro multimediale. Prova Apri libreria auto nelle Impostazioni';

  @override
  String get settingsCategoryRegional => 'Regione';

  @override
  String get settingsCategoryScanner => 'Scansione';

  @override
  String get settingsCategorySecurity => 'Sicurezza';

  @override
  String get settingStoreCoversWithItem => 'Salva copertine con l’elemento';

  @override
  String get settingStoreCoversWithItemDescription =>
      'Salva le immagini di copertina nella cartella di ciascun elemento della libreria. Viene conservato un solo file di copertina';

  @override
  String get settingStoreMetadataWithItem => 'Salva metadati con l’elemento';

  @override
  String get settingStoreMetadataWithItemDescription =>
      'Salva i file dei metadati nella cartella di ciascun elemento della libreria';

  @override
  String get settingIgnorePrefixesWhenSorting => 'Ignora prefissi durante l’ordinamento';

  @override
  String get settingIgnorePrefixesWhenSortingDescription =>
      'Ignora i prefissi configurati, come \"il\" o \"the\", durante l’ordinamento dei titoli';

  @override
  String get fieldPrefixesToIgnore => 'Prefissi da ignorare (non distingue maiuscole/minuscole)';

  @override
  String get errorSortingPrefixRequired => 'È richiesto almeno un prefisso di ordinamento';

  @override
  String get fieldDateFormat => 'Formato data';

  @override
  String get fieldTimeFormat => 'Formato ora';

  @override
  String get optionTimeFormat12Hour => '12 ore (AM/PM)';

  @override
  String get optionTimeFormat24Hour => '24 ore';

  @override
  String serverLanguageName(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(languageCode, {
      'ar': 'Arabo',
      'be': 'Bielorusso',
      'bg': 'Bulgaro',
      'bn': 'Bengalese',
      'ca': 'Catalano',
      'cs': 'Ceco',
      'da': 'Danese',
      'de': 'Tedesco',
      'en_us': 'Inglese',
      'es': 'Spagnolo',
      'et': 'Estone',
      'fi': 'Finlandese',
      'fr': 'Francese',
      'he': 'Ebraico',
      'hr': 'Croato',
      'it': 'Italiano',
      'ja': 'Giapponese',
      'lt': 'Lituano',
      'hu': 'Ungherese',
      'ko': 'Coreano',
      'nl': 'Olandese',
      'no': 'Norvegese',
      'pl': 'Polacco',
      'pt_br': 'Portoghese (Brasile)',
      'ru': 'Russo',
      'sk': 'Slovacco',
      'sl': 'Sloveno',
      'sv': 'Svedese',
      'tr': 'Turco',
      'uk': 'Ucraino',
      'vi_vn': 'Vietnamita',
      'zh_cn': 'Cinese (semplificato)',
      'zh_tw': 'Cinese (tradizionale)',
      'other': '$languageCode',
    });
    return '$_temp0';
  }

  @override
  String get settingParseSubtitles => 'Analizza sottotitoli';

  @override
  String get settingParseSubtitlesDescription =>
      'Leggi il testo del sottotitolo dai nomi delle cartelle separati da \" - \"';

  @override
  String get settingFindCovers => 'Trova copertine';

  @override
  String get settingFindCoversDescription => 'Cerca online le copertine mancanti. Può prolungare il tempo di scansione';

  @override
  String get settingPreferMatchedMetadata => 'Preferisci metadati abbinati';

  @override
  String get settingPreferMatchedMetadataDescription =>
      'Usa i metadati abbinati per sostituire i dettagli esistenti durante l’abbinamento rapido';

  @override
  String get settingScanLibrariesAutomatically => 'Scansiona automaticamente le librerie per le modifiche';

  @override
  String get settingScanLibrariesAutomaticallyDescription =>
      'Aggiungi o aggiorna gli elementi dopo modifiche ai file. Richiede il riavvio del server';

  @override
  String get fieldAllowedCorsOrigins => 'Origini CORS consentite';

  @override
  String get errorOriginRequired => 'L’origine non può essere vuota';

  @override
  String get errorOriginSchemeAndHostRequired => 'L’origine deve includere uno schema e un host';

  @override
  String get errorOriginHttpHttpsOnly => 'Sono supportate solo origini HTTP e HTTPS';

  @override
  String get errorOriginNoPathQueryFragmentOrCredentials =>
      'L’origine non deve includere percorsi, query, frammenti o credenziali';

  @override
  String get fieldFile => 'File';

  @override
  String get fieldCreated => 'Creato';

  @override
  String get actionRestore => 'Ripristina';

  @override
  String get headingBackupConfiguration => 'Configurazione backup';

  @override
  String get messageBackupConfiguration => 'Percorso di archiviazione, pianificazione e conservazione';

  @override
  String get statusBackupLocationUnavailable => 'Posizione di backup non disponibile';

  @override
  String get statusBackupLocationEnvironmentManaged => 'La posizione di backup è gestita dall’ambiente del server';

  @override
  String get fieldBackupLocationPath => 'Percorso posizione backup';

  @override
  String get settingAutomaticBackupsEnabled => 'Abilita backup automatici';

  @override
  String get fieldCronExpression => 'Espressione cron';

  @override
  String get fieldBackupsToKeep => 'Backup da conservare';

  @override
  String fieldMaximumBackupSize(String unit) {
    return 'Dimensione massima backup ($unit)';
  }

  @override
  String get messageZeroBackupSizeUnlimited => 'Usa 0 per dimensione illimitata';

  @override
  String get errorBackupPathRequired => 'Inserisci un percorso di backup';

  @override
  String get errorCronRequired => 'Inserisci un’espressione cron quando i backup automatici sono abilitati';

  @override
  String get errorCronFieldCount => 'Inserisci un’espressione cron con cinque campi';

  @override
  String get errorBackupsToKeepRequired => 'Inserisci il numero di backup da conservare';

  @override
  String get errorMaximumBackupSizeRequired => 'Inserisci una dimensione massima per il backup';

  @override
  String errorWholeNumberMinimum(int minimum) {
    final intl.NumberFormat minimumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minimumString = minimumNumberFormat.format(minimum);

    return 'Inserisci un numero intero di almeno $minimumString';
  }

  @override
  String get errorLoadBackups => 'Impossibile caricare i backup';

  @override
  String get statusBackupLocationUpdated => 'Posizione backup aggiornata';

  @override
  String get errorUpdateBackupLocation => 'Impossibile aggiornare la posizione di backup';

  @override
  String get statusBackupSettingsUpdated => 'Impostazioni backup aggiornate';

  @override
  String get errorUpdateBackupSettings => 'Impossibile aggiornare le impostazioni di backup';

  @override
  String get statusBackupRequested => 'Backup requested';

  @override
  String get statusBackupCreated => 'Backup creato correttamente';

  @override
  String get errorCreateBackup => 'Impossibile creare il backup';

  @override
  String get actionSelectBackupArchive => 'Seleziona archivio di backup';

  @override
  String get errorBackupFileUnavailable => 'Il file di backup selezionato non è disponibile su questo dispositivo';

  @override
  String get statusBackupUploaded => 'Backup caricato correttamente';

  @override
  String get errorUploadBackup => 'Impossibile caricare il backup';

  @override
  String get errorOpenBackupDownload => 'Impossibile aprire il download del backup';

  @override
  String get errorLegacyBackupUnsupported => 'Questo backup utilizza un formato server obsoleto non supportato';

  @override
  String get headingRestoreBackup => 'Ripristinare il backup?';

  @override
  String promptRestoreBackup(String date) {
    return 'Ripristinare il backup del $date? Questo sostituisce l’attuale database del server e la cache dei metadati';
  }

  @override
  String get statusBackupRestoreRequested => 'Restore requested. The server will apply the backup on its next start.';

  @override
  String get statusBackupRestoreStarted =>
      'Ripristino backup avviato. Ricarica l’app dopo che il server ha completato l’operazione';

  @override
  String get errorRestoreBackup => 'Impossibile ripristinare il backup';

  @override
  String get headingDeleteBackup => 'Eliminare il backup?';

  @override
  String promptDeleteBackup(String date) {
    return 'Eliminare il backup del $date? Questa azione non può essere annullata';
  }

  @override
  String get statusBackupDeleted => 'Backup eliminato';

  @override
  String get errorDeleteBackup => 'Impossibile eliminare il backup';

  @override
  String get actionUploadBackup => 'Carica backup';

  @override
  String get actionCreateBackup => 'Crea backup';

  @override
  String get statusNoBackupsFound => 'Nessun backup trovato';

  @override
  String get messageBackupProtection =>
      'Crea o carica un backup per proteggere i metadati e il database di Audiobookshelf';

  @override
  String get promptSignInForAdminAccess => 'Accedi con un account amministratore per continuare';

  @override
  String get fieldOwner => 'Proprietario';

  @override
  String get fieldStatus => 'Stato';

  @override
  String get fieldExpires => 'Scadenza';

  @override
  String get statusActive => 'Attiva';

  @override
  String get statusInactive => 'Inattiva';

  @override
  String get statusExpired => 'Scaduta';

  @override
  String get statusNeverExpires => 'Senza scadenza';

  @override
  String get statusNoApiKeysFound => 'Nessuna chiave API trovata';

  @override
  String get messageApiKeyPurpose => 'Crea una chiave API per consentire integrazioni server e client di automazione';

  @override
  String get errorNameRequired => 'Inserisci un nome';

  @override
  String get errorOwnerRequired => 'Seleziona un proprietario';

  @override
  String get errorExpirationDaysRequired => 'Inserisci la scadenza in giorni o disabilita la scadenza';

  @override
  String get headingCreateApiKey => 'Crea chiave API';

  @override
  String get hintExampleApiKeyName => 'Esempio: integrazione Home Assistant';

  @override
  String get hintSelectApiKeyOwner => 'Seleziona proprietario chiave';

  @override
  String get settingApiKeyActive => 'La chiave API è attiva';

  @override
  String get settingApiKeyActiveDescription => 'Le chiavi inattive non possono autenticare le richieste API';

  @override
  String get settingApiKeyNeverExpiresDescription => 'Disattiva per impostare una scadenza in giorni';

  @override
  String get fieldExpirationDays => 'Scade tra (giorni)';

  @override
  String get hintExampleExpirationDays => 'Esempio: 30';

  @override
  String get headingEditApiKey => 'Modifica chiave API';

  @override
  String apiKeyCurrentOwner(String owner) {
    return 'Proprietario attuale: $owner';
  }

  @override
  String apiKeyExpiresAt(String date) {
    return 'Scade il: $date';
  }

  @override
  String get errorLoadApiKeys => 'Impossibile caricare le chiavi API';

  @override
  String get headingApiKeyCreated => 'Chiave API creata';

  @override
  String get messageApiKeyShownOnce =>
      'Copia subito questa chiave API. Per motivi di sicurezza, viene mostrata una sola volta';

  @override
  String get statusApiKeyCopied => 'Chiave API copiata';

  @override
  String get errorNoEligibleApiKeyOwners => 'Nessun utente idoneo disponibile come proprietario di una chiave API';

  @override
  String get statusNoServerUsers => 'Nessun utente server ancora disponibile';

  @override
  String get statusApiKeyCreated => 'Chiave API creata correttamente';

  @override
  String get errorCreateApiKey => 'Impossibile creare la chiave API';

  @override
  String get errorRootOwnedApiKeyEditRestricted =>
      'Solo gli utenti root possono modificare le chiavi API di proprietà di root';

  @override
  String get statusApiKeyUpdated => 'Chiave API aggiornata correttamente';

  @override
  String get errorUpdateApiKey => 'Impossibile aggiornare la chiave API';

  @override
  String get headingDeleteApiKey => 'Eliminare la chiave API?';

  @override
  String promptDeleteApiKey(String name) {
    return 'Eliminare la chiave API \"$name\"? Questa azione non può essere annullata';
  }

  @override
  String get errorDeleteApiKey => 'Impossibile eliminare la chiave API';

  @override
  String get headingDeleteSelectedApiKeys => 'Eliminare le chiavi API selezionate?';

  @override
  String promptDeleteSelectedApiKeys(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $countString chiavi API selezionate? Questa azione non può essere annullata',
      one: 'Eliminare 1 chiave API selezionata? Questa azione non può essere annullata',
    );
    return '$_temp0';
  }

  @override
  String statusApiKeysDeleted(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chiavi API eliminate',
      one: '1 chiave API eliminata',
    );
    return '$_temp0';
  }

  @override
  String errorDeleteApiKeysFailed(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile eliminare $countString chiavi API. Controlla i log per i dettagli',
      one: 'Impossibile eliminare 1 chiave API. Controlla i log per i dettagli',
    );
    return '$_temp0';
  }

  @override
  String get searchApiKeys => 'Cerca chiavi API';

  @override
  String get filterApiKeysByNameOrOwner => 'Filtra per nome o proprietario';

  @override
  String get filterApiKeysByNameOwnerOrStatus => 'Filtra per nome, proprietario o stato';

  @override
  String get actionAddApiKey => 'Aggiungi chiave API';

  @override
  String get headingUserPermissions => 'Autorizzazioni';

  @override
  String get permissionDownload => 'Può scaricare';

  @override
  String get permissionUpdate => 'Può aggiornare';

  @override
  String get permissionDelete => 'Può eliminare';

  @override
  String get permissionUpload => 'Può caricare';

  @override
  String get permissionCreateEreaderDevices => 'Può creare dispositivi e-reader';

  @override
  String get permissionAccessExplicitContent => 'Può accedere a contenuti espliciti';

  @override
  String get fieldType => 'Tipo';

  @override
  String get fieldEmail => 'E-mail';

  @override
  String get fieldLastSeen => 'Ultimo accesso';

  @override
  String userRoleName(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'admin': 'Amministratore',
      'root': 'Root',
      'user': 'Utente',
      'guest': 'Ospite',
      'other': '$role',
    });
    return '$_temp0';
  }

  @override
  String get statusDisabled => 'Disabilitato';

  @override
  String get statusNoEmail => 'Nessuna e-mail';

  @override
  String adminUserCreatedDate(String date) {
    return 'Creato: $date';
  }

  @override
  String adminUserLastSeenDate(String date) {
    return 'Ultimo accesso: $date';
  }

  @override
  String get actionCreateAuthenticationCode => 'Crea codice di autenticazione';

  @override
  String get actionUnlinkOpenId => 'Scollega OpenID';

  @override
  String get actionEnableUser => 'Abilita utente';

  @override
  String get actionDisableUser => 'Disabilita utente';

  @override
  String get actionEnableOrDisableUser => 'Abilita o disabilita utente';

  @override
  String get messageLastSeenDetails =>
      'L’ultimo accesso si aggiorna quando un utente si connette tramite WebSocket. Potrebbe non includere la sincronizzazione dell’ascolto offline o client di terze parti che non usano WebSocket';

  @override
  String get statusNoUsersMatchSearch => 'Nessun utente corrisponde alla ricerca attuale';

  @override
  String get statusNoUsersFound => 'Nessun utente trovato su questo server';

  @override
  String get messageTryDifferentUserFilter => 'Prova un filtro diverso per nome utente, ruolo o e-mail';

  @override
  String get messageCreateUsersForAccess => 'Crea utenti per gestire l’accesso e le autorizzazioni';

  @override
  String get errorEmailInvalid => 'Inserisci un indirizzo e-mail valido';

  @override
  String get errorPasswordRequiredForNewUser => 'Inserisci una password quando crei un utente';

  @override
  String get errorRootAccountTypeLocked => 'Il tipo di account root non può essere modificato';

  @override
  String get fieldAccountType => 'Tipo di account';

  @override
  String userRoleReservedName(String role) {
    return '$role (riservato)';
  }

  @override
  String get settingUserActive => 'L’utente è attivo';

  @override
  String get statusRootAccountAlwaysActive => 'L’account root è sempre attivo';

  @override
  String get settingUserActiveDescription => 'Gli utenti disabilitati non possono accedere né visualizzare contenuti';

  @override
  String get fieldNewPassword => 'Nuova password';

  @override
  String get promptLeavePasswordEmptyToKeepCurrent => 'Lascia vuoto per mantenere la password attuale';

  @override
  String get headingEditUser => 'Modifica utente';

  @override
  String get headingLibraryAndTagAccess => 'Accesso a librerie e tag';

  @override
  String get permissionAccessAllLibraries => 'Può accedere a tutte le librerie';

  @override
  String get permissionAccessAllTags => 'Può accedere a tutti i tag';

  @override
  String get statusNoTagsFound => 'Nessun tag disponibile';

  @override
  String get settingInvertSelectedTags => 'Inverti tag selezionati';

  @override
  String get settingInvertSelectedTagsDescription => 'I tag selezionati sono bloccati invece che consentiti';

  @override
  String get errorUnlinkOpenId => 'Impossibile scollegare OpenID';

  @override
  String get statusOpenIdLinkRemoved => 'Collegamento OpenID rimosso';

  @override
  String get actionShare => 'Condividi';

  @override
  String get actionShareQrCode => 'Condividi codice QR';

  @override
  String get actionDeleteAuthenticationCodeKey => 'Elimina codice di autenticazione';

  @override
  String get titleCreateAuthenticationCodeKey => 'Creare la chiave per i codici di autenticazione?';

  @override
  String get messageCreateAuthenticationCodeKey =>
      'yaabsa memorizza una chiave di crittografia specifica del server nel messaggio di accesso. La chiave è nascosta nei browser, ma chiunque possa leggere il messaggio di accesso pubblico può recuperarla. I codici di autenticazione che includono dati di accesso protetti usano questa chiave in modo che nome utente e password non possano essere recuperati da un codice trapelato senza la chiave. La rotazione della chiave invalida i codici esistenti che includono dati protetti.';

  @override
  String get errorAuthenticationCodeKeyNotPreserved =>
      'Audiobookshelf non ha conservato la chiave dei codici di autenticazione. Nessun codice creato';

  @override
  String get statusAuthenticationCodeKeyCreated => 'Chiave dei codici di autenticazione creata';

  @override
  String get errorActiveAccountNoServerAddress => 'L’account attivo non ha un indirizzo server configurato';

  @override
  String get titleDeleteAuthenticationCodeKey => 'Eliminare la chiave per i codici di autenticazione?';

  @override
  String get messageDeleteAuthenticationCodeKey =>
      'I codici di autenticazione utilizzano un’unica chiave a livello di server. La sua eliminazione invalida tutti i codici di autenticazione. Gli account già connessi non vengono interessati';

  @override
  String get statusNoAuthenticationCodeKeyConfigured => 'Nessuna chiave per i codici di autenticazione configurata';

  @override
  String get statusAuthenticationCodeKeyDeleted =>
      'Chiave dei codici di autenticazione eliminata. I codici di autenticazione esistenti non sono più validi';

  @override
  String errorUnlinkOpenIdUser(String username) {
    return 'Impossibile scollegare OpenID per $username';
  }

  @override
  String get statusUserCreated => 'Utente creato correttamente';

  @override
  String get statusUserUpdated => 'Utente aggiornato correttamente';

  @override
  String get statusUserEnabled => 'Utente abilitato';

  @override
  String get statusUserDisabled => 'Utente disabilitato';

  @override
  String get errorCannotDeleteCurrentUser => 'Non puoi eliminare l’utente attualmente connesso';

  @override
  String get titleDeleteUser => 'Elimina utente';

  @override
  String promptDeleteUser(String username) {
    return 'Eliminare l’utente \"$username\"? L’operazione non può essere annullata';
  }

  @override
  String errorDeleteUserFailed(String username) {
    return 'Impossibile eliminare l’utente $username';
  }

  @override
  String get statusUserDeleted => 'Utente eliminato correttamente';

  @override
  String get labelSearchUsers => 'Cerca utenti';

  @override
  String get hintFilterUsers => 'Filtra per nome utente, ruolo o e-mail';

  @override
  String get operationLoadUsers => 'Caricamento utenti';

  @override
  String get operationCreateAuthenticationCode => 'Creazione chiave codice di autenticazione';

  @override
  String get operationDeleteAuthenticationCode => 'Eliminazione chiave codice di autenticazione';

  @override
  String get operationUnlinkOpenId => 'Scollegamento OpenID';

  @override
  String get operationCreateUser => 'Creazione utente';

  @override
  String get operationUpdateUser => 'Aggiornamento utente';

  @override
  String get operationUpdateUserStatus => 'Aggiornamento stato utente';

  @override
  String get operationDeleteUser => 'Eliminazione utente';

  @override
  String get messageShareAuthenticationCode =>
      'Crea un codice di autenticazione con i dettagli del server necessari per accedere';

  @override
  String get serverLocationExternal => 'esterno';

  @override
  String get serverLocationLocal => 'locale';

  @override
  String serverUrlLocation(String url, String location) {
    return '$url ($location)';
  }

  @override
  String get optionIncludeSetPassword => 'Includi password impostata';

  @override
  String get descriptionIncludedSetPassword =>
      'L’utente può accedere senza digitare la password e deve sceglierne subito una nuova';

  @override
  String get optionIncludeCustomHeaders => 'Includi intestazioni personalizzate';

  @override
  String messageSavedHeadersIncluded(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString intestazioni salvate verranno incluse',
      one: '1 intestazione salvata verrà inclusa',
    );
    return '$_temp0';
  }

  @override
  String get errorAcknowledgePasswordSharingRisk =>
      'Accetta il rischio di condivisione della password prima di continuare';

  @override
  String get errorAcknowledgeCustomHeadersRisk =>
      'Accetta il rischio delle intestazioni personalizzate prima di continuare';

  @override
  String get errorAuthenticationCodeKeyRequired =>
      'È necessaria una chiave del server per includere dati di accesso protetti. Chiedi prima a un amministratore di abilitarla';

  @override
  String get operationGenerateAuthenticationCode => 'Generazione codice di autenticazione';

  @override
  String get errorQrCodeSharingUnavailable => 'La condivisione del codice QR non è disponibile su questa piattaforma';

  @override
  String get shareAuthenticationCodeTitle => 'Codice di autenticazione yaabsa';

  @override
  String get statusAuthenticationCodeCopied => 'Codice di autenticazione copiato';

  @override
  String get messagePasswordSharingAcknowledgement =>
      'Comprendo che chiunque ottenga questo codice potrà usare la password temporanea finché non viene modificata o la chiave dei codici di autenticazione non viene ruotata';

  @override
  String get messageCustomHeadersAcknowledgement =>
      'Comprendo che le intestazioni personalizzate possono contenere segreti o concedere l’accesso al server';

  @override
  String get messageUseAuthenticationCode =>
      'Scansiona questo codice in yaabsa sull’altro dispositivo, oppure copia il codice di autenticazione e usa Importa codice di autenticazione nella schermata di accesso';

  @override
  String get semanticsAuthenticationCodeQrCode => 'Codice QR del codice di autenticazione yaabsa';

  @override
  String get statusGenerating => 'Generazione…';

  @override
  String get errorServerLogLevelUnavailable => 'Il server non ha restituito il livello di log attuale';

  @override
  String get operationLoadServerLogs => 'Caricamento log server';

  @override
  String get operationUpdateServerLogLevel => 'Aggiornamento livello di log server';

  @override
  String get messageServerLogStreamUnavailable => 'Live log streaming is not available on this server';

  @override
  String get fieldSearchLogs => 'Cerca nei log';

  @override
  String get fieldServerLogLevel => 'Livello di log server';

  @override
  String get settingLogAutoScroll => 'Scorrimento automatico';

  @override
  String get statusNoLogsMatchSearch => 'Nessun log corrisponde alla ricerca attuale';

  @override
  String logLevelName(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'trace': 'Traccia',
      'debug': 'Debug',
      'info': 'Informazione',
      'warn': 'Avviso',
      'error': 'Errore',
      'other': 'Sconosciuto',
    });
    return '$_temp0';
  }

  @override
  String get errorPositiveWholeNumberRequired => 'Inserisci un numero intero positivo';

  @override
  String get headingUploadMode => 'Modalità caricamento';

  @override
  String get messageUploadPermissionRequired => 'È richiesta l’autorizzazione di caricamento';

  @override
  String get messageEnableUploadActionsFirst => 'Abilita prima le azioni di caricamento';

  @override
  String get messageSelectLibraryBeforeUpload => 'Seleziona una libreria prima di aprire la modalità di caricamento';

  @override
  String get settingLiveUpdates => 'Aggiornamenti in tempo reale';

  @override
  String get settingLiveUpdatesDescription => 'Mostra l’avanzamento della riproduzione nella barra di stato di Android';

  @override
  String get fieldTargetLibraries => 'Librerie di destinazione';

  @override
  String get statusNoGenresFound => 'Nessun genere disponibile';

  @override
  String get operationLoadMetadataUtilities => 'Caricamento strumenti metadati elementi';

  @override
  String get errorDeleteCustomMetadataProviderFailed => 'Impossibile eliminare il fornitore di metadati personalizzato';

  @override
  String get headingCustomMetadataProviders => 'Fornitori di metadati personalizzati';

  @override
  String get headingAddCustomMetadataProvider => 'Aggiungi fornitore di metadati personalizzato';

  @override
  String get headingEditCustomMetadataProvider => 'Modifica fornitore di metadati personalizzato';

  @override
  String statusCustomMetadataProviderAdded(String name) {
    return 'Fornitore \"$name\" aggiunto';
  }

  @override
  String statusCustomMetadataProviderUpdated(String name) {
    return 'Fornitore \"$name\" aggiornato';
  }

  @override
  String get titleDeleteCustomMetadataProvider => 'Eliminare il fornitore?';

  @override
  String promptDeleteCustomMetadataProvider(String name) {
    return 'Eliminare il fornitore di metadati personalizzato \"$name\"?';
  }

  @override
  String statusCustomMetadataProviderDeleted(String name) {
    return 'Fornitore \"$name\" eliminato';
  }

  @override
  String get statusNoCustomMetadataProviders => 'Nessun fornitore di metadati personalizzato trovato';

  @override
  String get statusAuthHeaderConfigured => 'Intestazione di autenticazione configurata';

  @override
  String get fieldUrl => 'URL';

  @override
  String get fieldAuthHeaderValue => 'Valore intestazione di autenticazione';

  @override
  String get validationHttpUrlRequired => 'Inserisci un URL HTTP o HTTPS valido';

  @override
  String get operationCreateCustomMetadataProvider => 'Creazione fornitore di metadati personalizzato';

  @override
  String get operationUpdateCustomMetadataProvider => 'Aggiornamento fornitore di metadati personalizzato';

  @override
  String get operationDeleteCustomMetadataProvider => 'Eliminazione fornitore di metadati personalizzato';

  @override
  String metadataTermRenameTitle(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Rinomina tag',
      'genre': 'Rinomina genere',
      'other': 'Rinomina termine',
    });
    return '$_temp0';
  }

  @override
  String get errorNameMustChange => 'Inserisci un nome diverso';

  @override
  String statusMetadataItemsUpdated(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi aggiornati',
      one: '1 elemento aggiornato',
      zero: 'Nessun elemento aggiornato',
    );
    return '$_temp0';
  }

  @override
  String statusMetadataItemsMerged(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi aggiornati. I valori esistenti sono stati uniti',
      one: '1 elemento aggiornato. I valori esistenti sono stati uniti',
      zero: 'Nessun elemento aggiornato. I valori esistenti sono stati uniti',
    );
    return '$_temp0';
  }

  @override
  String metadataTermDeleteTitle(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Eliminare il tag?',
      'genre': 'Eliminare il genere?',
      'other': 'Eliminare il termine?',
    });
    return '$_temp0';
  }

  @override
  String promptRemoveMetadataTermFromItems(String term) {
    return 'Rimuovere \"$term\" da tutti gli elementi?';
  }

  @override
  String errorMetadataTermRenameFailed(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Impossibile rinominare il tag',
      'genre': 'Impossibile rinominare il genere',
      'other': 'Impossibile rinominare il termine',
    });
    return '$_temp0';
  }

  @override
  String errorMetadataTermDeleteFailed(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Impossibile eliminare il tag',
      'genre': 'Impossibile eliminare il genere',
      'other': 'Impossibile eliminare il termine',
    });
    return '$_temp0';
  }

  @override
  String metadataSplitTerms(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Separa tag',
      'genre': 'Separa generi',
      'other': 'Separa termini',
    });
    return '$_temp0';
  }

  @override
  String messageSplitMetadataTerms(String termType) {
    String _temp0 = intl.Intl.selectLogic(termType, {
      'tag': 'Separa i valori combinati dei tag usando il delimitatore seguente e aggiorna gli elementi interessati nelle librerie selezionate',
      'genre': 'Separa i valori combinati dei generi usando il delimitatore seguente e aggiorna gli elementi interessati nelle librerie selezionate',
      'other': 'Separa i valori combinati dei metadati usando il delimitatore seguente e aggiorna gli elementi interessati nelle librerie selezionate',
    });
    return '$_temp0';
  }

  @override
  String get fieldDelimiter => 'Delimitatore';

  @override
  String messageDelimiterExample(String delimiter) {
    return 'Usa $delimiter per separare valori combinati come Fantasy e Sci-Fi';
  }

  @override
  String get errorDelimiterRequired => 'Inserisci un delimitatore';

  @override
  String get operationSplitMetadataTerms => 'Separazione valori metadati';

  @override
  String statusMetadataTermsSplit(String termType, int terms, int items, int updates, int libraries) {
    final intl.NumberFormat termsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String termsString = termsNumberFormat.format(terms);
    final intl.NumberFormat itemsNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);
    final intl.NumberFormat updatesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatesString = updatesNumberFormat.format(updates);
    final intl.NumberFormat librariesNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String librariesString = librariesNumberFormat.format(libraries);

    String _temp0 = intl.Intl.selectLogic(termType, {'tag': 'tag', 'genre': 'genere', 'other': 'metadati'});
    String _temp1 = intl.Intl.selectLogic(termType, {'tag': 'tag', 'genre': 'genere', 'other': 'metadati'});
    String _temp2 = intl.Intl.selectLogic(termType, {'tag': 'tag', 'genre': 'genere', 'other': 'metadati'});
    String _temp3 = intl.Intl.pluralLogic(
      terms,
      locale: localeName,
      other: '$termsString valori compositi ($_temp0)',
      one: '1 valore composito ($_temp1)',
      zero: 'nessun valore composito ($_temp2)',
    );
    String _temp4 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$itemsString elementi',
      one: '1 elemento',
      zero: 'nessun elemento',
    );
    String _temp5 = intl.Intl.pluralLogic(
      updates,
      locale: localeName,
      other: '$updatesString aggiornamenti',
      one: '1 aggiornamento',
      zero: 'nessun aggiornamento',
    );
    String _temp6 = intl.Intl.pluralLogic(
      libraries,
      locale: localeName,
      other: '$librariesString librerie',
      one: '1 libreria',
      zero: 'nessuna libreria',
    );
    return 'Separati $_temp3, interessati $_temp4 e applicati $_temp5 in $_temp6';
  }

  @override
  String get statusNoneSelected => 'Nessuno selezionato';

  @override
  String errorDropdownConfiguration(String label) {
    return 'Le opzioni per $label non sono valide';
  }

  @override
  String errorDropdownDefaultTypeMismatch(String settingKey, String type) {
    return 'Il valore predefinito per $settingKey ha tipo $type, che non corrisponde alle opzioni disponibili';
  }

  @override
  String headingHomeNavigationPreferences(String mediaType) {
    String _temp0 = intl.Intl.selectLogic(mediaType, {
      'book': 'Schede home audiolibri',
      'podcast': 'Schede home podcast',
      'other': 'Schede home',
    });
    return '$_temp0';
  }

  @override
  String headingPersonalizedShelfPreferences(String mediaType) {
    String _temp0 = intl.Intl.selectLogic(mediaType, {
      'book': 'Sezioni home audiolibri',
      'podcast': 'Sezioni home podcast',
      'other': 'Sezioni home',
    });
    return '$_temp0';
  }

  @override
  String statusPreferencesReset(String section) {
    return '$section ripristinato ai valori predefiniti';
  }

  @override
  String get errorKeepOneHomeViewEnabled => 'Almeno una vista home deve rimanere abilitata';

  @override
  String get statusDefaultView => 'Vista predefinita';

  @override
  String get actionSetAsDefaultView => 'Imposta come vista predefinita';

  @override
  String get hintEnableViewToSetDefault => 'Abilita questa vista per impostarla come predefinita';

  @override
  String get operationSaveSettings => 'Salvataggio impostazioni';

  @override
  String themeModeName(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'light': 'Chiaro',
      'dark': 'Scuro',
      'amoled': 'AMOLED',
      'system': 'Sistema',
      'other': 'Sistema',
    });
    return '$_temp0';
  }

  @override
  String themePresetName(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'yaabsa': 'yaabsa',
      'ember': 'Ambra',
      'moss': 'Muschio',
      'cobalt': 'Cobalto',
      'rose': 'Rosa',
      'custom': 'Personalizzato',
      'other': 'Personalizzato',
    });
    return '$_temp0';
  }

  @override
  String themePresetDescription(String preset) {
    String _temp0 = intl.Intl.selectLogic(preset, {
      'yaabsa': 'Accenti verde acqua bilanciati con contrasto morbido',
      'ember': 'Tonali caldi arancioni e superfici luminose',
      'moss': 'Toni verdi naturali dall’aspetto rilassante',
      'cobalt': 'Accenti blu freddi con contrasto nitido',
      'rose': 'Tonali rosa delicati',
      'custom': 'Crea un profilo colore usando il tuo colore principale preferito',
      'other': 'Scegli un profilo colore per il tema',
    });
    return '$_temp0';
  }

  @override
  String get headingThemeMode => 'Modalità tema';

  @override
  String get headingThemePresets => 'Preset tema';

  @override
  String get headingCustomTheme => 'Tema personalizzato';

  @override
  String themeAccentColorValue(String hex) {
    return 'Accento $hex';
  }

  @override
  String themeRgbValues(int red, int green, int blue) {
    final intl.NumberFormat redNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String redString = redNumberFormat.format(red);
    final intl.NumberFormat greenNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String greenString = greenNumberFormat.format(green);
    final intl.NumberFormat blueNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String blueString = blueNumberFormat.format(blue);

    return 'R $redString, G $greenString, B $blueString';
  }

  @override
  String get colorChannelRed => 'Rosso';

  @override
  String get colorChannelGreen => 'Verde';

  @override
  String get colorChannelBlue => 'Blu';

  @override
  String get headingQuickColors => 'Colori rapidi';

  @override
  String get statusNoCustomHeadersConfigured => 'Nessuna intestazione personalizzata configurata';

  @override
  String get messageCustomHeadersSentWithRequests =>
      'Queste intestazioni vengono inviate con le richieste a questo server. I valori delle intestazioni possono contenere segreti, quindi condividili solo con persone fidate';

  @override
  String get actionAddCustomHeader => 'Aggiungi intestazione personalizzata';

  @override
  String get titleAddCustomHeader => 'Aggiungi intestazione';

  @override
  String get titleEditCustomHeader => 'Modifica intestazione';

  @override
  String get headingSmtpSettings => 'Impostazioni SMTP';

  @override
  String get messageConfigureSmtpEmailDelivery =>
      'Configura l’invio di e-mail dal server e invia un messaggio di prova per verificare la connessione';

  @override
  String get fieldHost => 'Host';

  @override
  String get fieldPort => 'Porta';

  @override
  String get fieldFromAddress => 'Indirizzo mittente';

  @override
  String get fieldTestAddress => 'Indirizzo di prova';

  @override
  String get settingSecureSmtpConnection => 'Usa connessione SMTP sicura';

  @override
  String get settingRejectUnauthorizedCertificates => 'Rifiuta certificati non autorizzati';

  @override
  String get settingRejectUnauthorizedCertificatesDescription =>
      'Disabilita solo quando il server SMTP utilizza un certificato autofirmato';

  @override
  String get actionSendTestEmail => 'Invia prova';

  @override
  String emailDeviceAvailabilityName(String availability) {
    String _temp0 = intl.Intl.selectLogic(availability, {
      'adminOrUp': 'Amministratori e superiori',
      'userOrUp': 'Utenti e superiori',
      'guestOrUp': 'Ospiti e superiori',
      'specificUsers': 'Utenti specifici',
      'other': 'Amministratori e superiori',
    });
    return '$_temp0';
  }

  @override
  String emailDeviceAccessWithUserCount(String access, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$access ($countString)';
  }

  @override
  String get fieldDeviceName => 'Nome dispositivo';

  @override
  String get exampleEreaderDeviceName => 'Kindle';

  @override
  String get fieldDeviceEmail => 'E-mail dispositivo';

  @override
  String get exampleEreaderDeviceEmail => 'kindle@kindle.com';

  @override
  String get fieldAccessibleBy => 'Accessibile da';

  @override
  String get fieldAllowedUsers => 'Utenti consentiti';

  @override
  String get statusNoUsersAvailable => 'Nessun utente disponibile';

  @override
  String get errorDeviceNameRequired => 'Inserisci un nome dispositivo';

  @override
  String get errorDeviceNameAlreadyExists => 'Esiste già un dispositivo con questo nome';

  @override
  String get errorDeviceEmailRequired => 'Inserisci un indirizzo e-mail del dispositivo';

  @override
  String get errorDeviceEmailInvalid => 'Inserisci un indirizzo e-mail del dispositivo valido';

  @override
  String get errorSelectAtLeastOneUserForSpecificAccess => 'Seleziona almeno un utente per l’accesso specifico';

  @override
  String get headingEditEreaderDevice => 'Modifica dispositivo e-reader';

  @override
  String get headingAddEreaderDevice => 'Aggiungi dispositivo e-reader';

  @override
  String get statusNoEreaderDevicesFound => 'Nessun dispositivo e-reader trovato';

  @override
  String get messageAddEreaderDeviceDestination =>
      'Aggiungi una destinazione per abilitare l’invio tramite e-mail al dispositivo';

  @override
  String get titleDeleteEreaderDevice => 'Elimina dispositivo e-reader';

  @override
  String promptDeleteEreaderDevice(String name) {
    return 'Eliminare $name? Questo rimuove la destinazione dall’invio tramite e-mail al dispositivo';
  }

  @override
  String get statusEmailSettingsSaved => 'Impostazioni e-mail salvate';

  @override
  String get statusTestEmailSent => 'E-mail di prova inviata';

  @override
  String get errorEmailTestSendFailed => 'Impossibile inviare l’e-mail di prova';

  @override
  String get statusEreaderDeviceAdded => 'Dispositivo e-reader aggiunto';

  @override
  String get statusEreaderDeviceUpdated => 'Dispositivo e-reader aggiornato';

  @override
  String get statusEreaderDeviceDeleted => 'Dispositivo e-reader eliminato';

  @override
  String get operationLoadEmailSettings => 'Caricamento impostazioni e-mail del server';

  @override
  String get operationSaveEmailSettings => 'Salvataggio impostazioni e-mail del server';

  @override
  String get operationSendTestEmail => 'Invio e-mail di prova';

  @override
  String get operationAddEreaderDevice => 'Aggiunta dispositivo e-reader';

  @override
  String get operationUpdateEreaderDevice => 'Aggiornamento dispositivo e-reader';

  @override
  String get operationDeleteEreaderDevice => 'Eliminazione dispositivo e-reader';

  @override
  String get errorEmailHostRequired => 'Inserisci un host';

  @override
  String get errorEmailPortRequired => 'Inserisci una porta';

  @override
  String get errorEmailPortMustBeNumber => 'Inserisci un numero di porta valido';

  @override
  String errorEmailPortRange(int minimum, int maximum) {
    final intl.NumberFormat minimumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minimumString = minimumNumberFormat.format(minimum);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Inserisci una porta compresa tra $minimumString e $maximumString';
  }

  @override
  String errorEmailFieldInvalid(String field) {
    return 'Inserisci un indirizzo e-mail valido per $field';
  }

  @override
  String get headingFolders => 'Cartelle';

  @override
  String get statusNoFoldersAdded => 'Nessuna cartella ancora aggiunta';

  @override
  String get statusExistingFolder => 'Cartella esistente';

  @override
  String get fieldAddFolderPath => 'Aggiungi percorso cartella';

  @override
  String get actionAddFolder => 'Aggiungi cartella';

  @override
  String get fieldSearchLibraries => 'Cerca librerie';

  @override
  String get hintSearchLibraries => 'Filtra per nome, fornitore, tipo di contenuto o percorso';

  @override
  String statusLibraryCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString librerie',
      one: '1 libreria',
      zero: 'Nessuna libreria',
    );
    return '$_temp0';
  }

  @override
  String statusLibraryFilteredCount(int filtered, int total) {
    final intl.NumberFormat filteredNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String filteredString = filteredNumberFormat.format(filtered);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(total, locale: localeName, other: '$totalString librerie', one: '1 libreria');
    return '$filteredString di $_temp0';
  }

  @override
  String get statusSavingLibraryOrder => 'Salvataggio ordine…';

  @override
  String get statusLibraryCreated => 'Libreria creata correttamente';

  @override
  String get statusLibraryUpdated => 'Libreria aggiornata correttamente';

  @override
  String get statusLibraryDeleted => 'Libreria eliminata';

  @override
  String get statusLibraryOrderUpdated => 'Ordine librerie aggiornato';

  @override
  String get statusLibraryScanStarted => 'Scansione libreria avviata';

  @override
  String get statusLibraryForceRescanStarted => 'Nuova scansione forzata avviata';

  @override
  String get statusMatchAllMetadataStarted => 'Avviato processo di abbinamento metadati per tutti gli elementi';

  @override
  String get errorLoadLibrariesFailed => 'Impossibile caricare le librerie';

  @override
  String get errorCreateLibraryFailed => 'Impossibile creare la libreria';

  @override
  String get errorUpdateLibraryFailed => 'Impossibile aggiornare la libreria';

  @override
  String get errorDeleteLibraryFailed => 'Impossibile eliminare la libreria';

  @override
  String get errorStartLibraryScanFailed => 'Impossibile avviare la scansione della libreria';

  @override
  String get errorSaveLibraryOrderFailed => 'Impossibile salvare l’ordine delle librerie';

  @override
  String get errorStartMatchAllMetadataFailed => 'Impossibile avviare il processo di abbinamento metadati';

  @override
  String get headingDeleteLibrary => 'Eliminare la libreria?';

  @override
  String promptDeleteLibrary(String name) {
    return 'Eliminare \"$name\"? Questa azione non può essere annullata';
  }

  @override
  String get actionScan => 'Scansiona';

  @override
  String get actionForceRescan => 'Forza nuova scansione';

  @override
  String get actionMatchAllBooks => 'Abbina tutti i libri';

  @override
  String get headingLibraryActions => 'Azioni libreria';

  @override
  String get statusNoLibrariesAvailable => 'Nessuna libreria disponibile su questo server';

  @override
  String get statusNoLibrariesMatchSearch => 'Nessuna libreria corrisponde alla ricerca';

  @override
  String get messageCreateLibraryToAddContent => 'Crea una libreria per aggiungere libri o podcast';

  @override
  String get hintAdjustSearchQuery => 'Prova a modificare i termini di ricerca';

  @override
  String errorLoadAdminUserData(String error) {
    return 'Impossibile caricare i dati utente: $error';
  }

  @override
  String get countryUnitedStates => 'Stati Uniti';

  @override
  String get countryUnitedKingdom => 'Regno Unito';

  @override
  String get countryGermany => 'Germania';

  @override
  String get countryFrance => 'Francia';

  @override
  String get countrySpain => 'Spagna';

  @override
  String get countryItaly => 'Italia';

  @override
  String get countryJapan => 'Giappone';

  @override
  String get countryAustralia => 'Australia';

  @override
  String get countryCanada => 'Canada';

  @override
  String get metadataSourceFolderStructure => 'Struttura cartelle';

  @override
  String get metadataSourceAudioAndEbookMetadata => 'Metadati audio ed e-book';

  @override
  String get metadataSourceNfoFile => 'File NFO';

  @override
  String get metadataSourceDescriptionFiles => 'desc.txt e reader.txt';

  @override
  String get metadataSourceOpfFile => 'File OPF';

  @override
  String get metadataSourceAudiobookshelfFile => 'File metadati Audiobookshelf';

  @override
  String get errorLibraryFolderPathAlreadyExists => 'Questo percorso cartella è già stato aggiunto';

  @override
  String get errorNestedFolderPathsNotAllowed => 'I percorsi di cartelle nidificate non sono consentiti';

  @override
  String get errorLibraryNameRequired => 'Inserisci un nome per la libreria';

  @override
  String get errorAddAtLeastOneFolderPath => 'Aggiungi almeno un percorso cartella';

  @override
  String get errorFolderPathsCannotBeEmpty => 'I percorsi delle cartelle non possono essere vuoti';

  @override
  String get errorDuplicateFolderPathsNotAllowed => 'I percorsi di cartelle duplicati non sono consentiti';

  @override
  String get errorCronRequiredWhenLibrarySchedulingEnabled =>
      'Inserisci un’espressione cron quando le scansioni pianificate sono abilitate';

  @override
  String errorPercentBetweenZeroAndHundred(int minimum, int maximum) {
    final intl.NumberFormat minimumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minimumString = minimumNumberFormat.format(minimum);
    final intl.NumberFormat maximumNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maximumString = maximumNumberFormat.format(maximum);

    return 'Inserisci un valore compreso tra $minimumString e $maximumString';
  }

  @override
  String get titleSelectLibraryFolder => 'Seleziona cartella libreria';

  @override
  String statusNoLibraryMetadataFilesFound(String extension) {
    return 'Nessun file metadati .$extension trovato';
  }

  @override
  String statusNoLibraryMetadataFilesRemoved(String extension) {
    return 'Nessun file metadati .$extension rimosso';
  }

  @override
  String statusLibraryMetadataFilesRemoved(int count, String extension) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file metadati .$extension',
      one: '1 file metadati .$extension',
    );
    return 'Rimossi $_temp0';
  }

  @override
  String errorRemoveLibraryMetadataFilesFailed(String extension, String error) {
    return 'Impossibile rimuovere i file metadati .$extension: $error';
  }

  @override
  String errorMatchAllMetadataFailed(String error) {
    return 'Impossibile avviare il processo di abbinamento metadati: $error';
  }

  @override
  String get hintSelectMetadataProvider => 'Seleziona un fornitore di metadati';

  @override
  String get fieldMediaType => 'Tipo di contenuto';

  @override
  String get hintMediaTypeCannotBeChanged =>
      'Il tipo di contenuto non può essere modificato dopo la creazione della libreria';

  @override
  String get hintLibraryNameExample => 'I miei audiolibri';

  @override
  String get fieldLibraryIcon => 'Icona libreria';

  @override
  String get hintSelectLibraryIcon => 'Seleziona un’icona per la libreria';

  @override
  String get headingLibraryBehavior => 'Comportamento libreria';

  @override
  String get settingUseSquareBookCovers => 'Usa copertine quadrate';

  @override
  String get settingAudiobooksOnly => 'Solo audiolibri';

  @override
  String get settingHideSingleBookSeries => 'Nascondi serie con un solo libro';

  @override
  String get settingOnlyShowLaterBooksInContinueSeries => 'Mostra solo i libri successivi in Continua la serie';

  @override
  String get settingAllowScriptedEbookContent => 'Consenti contenuti e-book con script';

  @override
  String get headingMarkAsFinishedThreshold => 'Soglia per segnare come terminato';

  @override
  String get optionTimeRemainingSeconds => 'Tempo rimanente in secondi';

  @override
  String get optionPercentComplete => 'Percentuale completata';

  @override
  String get fieldMode => 'Modalità';

  @override
  String get fieldPercent => 'Percentuale';

  @override
  String get fieldPodcastSearchRegion => 'Regione ricerca podcast';

  @override
  String get messageScannerSettingsBookLibrariesOnly =>
      'Le impostazioni dello scanner sono disponibili per le librerie di audiolibri';

  @override
  String get settingEnableFolderWatcher => 'Abilita monitoraggio cartelle';

  @override
  String get settingEnableFolderWatcherDescription =>
      'Disattiva questa opzione se il server non riesce a rilevare in modo affidabile le modifiche ai file';

  @override
  String get settingSkipMatchingBooksWithAsin => 'Salta abbinamento libri con ASIN';

  @override
  String get settingSkipMatchingBooksWithIsbn => 'Salta abbinamento libri con ISBN';

  @override
  String get settingEnableScheduledScans => 'Abilita scansioni pianificate';

  @override
  String settingScheduledScansDescription(String example) {
    return 'Usa la sintassi cron. Esempio: $example viene eseguito ogni settimana il lunedì alle 00:00';
  }

  @override
  String get hintDisableSchedulingToClearCron => 'Disattiva la pianificazione per cancellare l’espressione cron';

  @override
  String get messageCreateLibraryBeforeUsingTools => 'Crea prima la libreria per accedere ai suoi strumenti';

  @override
  String get headingLibraryMetadataFileCleanup => 'Pulizia file metadati';

  @override
  String get messageRemoveGeneratedLibraryMetadataFiles =>
      'Rimuovi i file metadati generati dalle cartelle della libreria';

  @override
  String actionRemoveMetadataFile(String fileName) {
    return 'Rimuovi $fileName';
  }

  @override
  String get messageRunMatchAllMetadataForLibrary =>
      'Esegui il processo di abbinamento completo del server per questa libreria';

  @override
  String get actionStartMatchAll => 'Avvia abbinamento completo';

  @override
  String get settingsCategorySchedule => 'Pianificazione';

  @override
  String get statusOnlyActiveMetadataSource => 'Unica fonte attiva';

  @override
  String get statusHighestMetadataPriority => 'Priorità più alta';

  @override
  String get statusLowestMetadataPriority => 'Priorità più bassa';

  @override
  String statusMetadataPriority(int position, int count) {
    final intl.NumberFormat positionNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Priorità $positionString di $countString';
  }

  @override
  String get headingMetadataPrecedence => 'Precedenza metadati';

  @override
  String get statusNoMetadataSourcesAvailable => 'Nessuna fonte metadati disponibile';

  @override
  String get entityItem => 'Elemento';

  @override
  String get fieldRssFeed => 'Feed';

  @override
  String get fieldEntity => 'Entità';

  @override
  String get fieldSearchRssFeeds => 'Cerca feed RSS';

  @override
  String get hintSearchRssFeeds => 'Filtra per titolo, URL, autore o entità';

  @override
  String statusRssFeedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString feed',
      one: '1 feed',
      zero: 'Nessun feed',
    );
    return '$_temp0';
  }

  @override
  String statusRssFeedFilteredCount(int filtered, int total) {
    final intl.NumberFormat filteredNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String filteredString = filteredNumberFormat.format(filtered);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(total, locale: localeName, other: '$totalString feed', one: '1 feed');
    return '$filteredString di $_temp0';
  }

  @override
  String statusRssFeedEntitySummary(String entity, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString episodi',
      one: '1 episodio',
      zero: 'Nessun episodio',
    );
    return '$entity • $_temp0';
  }

  @override
  String get headingCloseRssFeed => 'Chiudere il feed RSS?';

  @override
  String promptCloseRssFeed(String name) {
    return 'Chiudere \"$name\"?';
  }

  @override
  String get actionCloseRssFeed => 'Chiudi feed';

  @override
  String get statusRssFeedClosed => 'Feed RSS chiuso';

  @override
  String get errorCloseRssFeedFailed => 'Impossibile chiudere il feed RSS';

  @override
  String get errorLoadRssFeedsFailed => 'Impossibile caricare i feed RSS';

  @override
  String get statusNoRssFeedsFound => 'Nessun feed RSS trovato';

  @override
  String get statusNoRssFeedsMatchSearch => 'Nessun feed RSS corrisponde alla ricerca';

  @override
  String get messageRssFeedsAppearHere => 'I feed appariranno qui';

  @override
  String get hintAdjustRssFeedSearch => 'Prova un titolo, URL, autore o entità diversi';

  @override
  String get headingRssFeedDetails => 'Dettagli feed RSS';

  @override
  String get fieldOwnerName => 'Nome proprietario';

  @override
  String get fieldOwnerEmail => 'E-mail proprietario';

  @override
  String get statusRssFeedUrlCopied => 'URL feed copiato';

  @override
  String get actionCopyFeedUrl => 'Copia URL feed';

  @override
  String get messageRssFeedPreventIndexing => 'Questo feed è contrassegnato per impedire l’indicizzazione';

  @override
  String labelEpisodeSeasonAndNumber(String season, String episode) {
    return 'Stagione $season, episodio $episode';
  }

  @override
  String labelEpisodeNumber(String episode) {
    return 'Episodio $episode';
  }

  @override
  String get statusNoEpisodesInRssFeed => 'Nessun episodio in questo feed';

  @override
  String get messageRssEpisodesAppearHere => 'Gli episodi appariranno qui quando disponibili';

  @override
  String get headingLanguages => 'Lingue';

  @override
  String get headingMissingMetadata => 'Metadati mancanti';

  @override
  String get headingSpecialFilters => 'Speciali';

  @override
  String get filterOpenFeeds => 'Feed aperti';

  @override
  String get statusNotStarted => 'Non iniziato';

  @override
  String get statusNotFinished => 'Non terminato';

  @override
  String get filterSingleTrack => 'Traccia singola';

  @override
  String get filterMultipleTracks => 'Tracce multiple';

  @override
  String get statusNoSeriesFilterOption => 'Nessuna serie';

  @override
  String get statusNoFilterOptionsAvailable => 'Nessuna opzione di filtro disponibile';

  @override
  String get messageNoLibraryFilterValues => 'Questa libreria non ha ancora valori di filtro';

  @override
  String statusSelectedFilterOption(String option) {
    return 'Selezionato: $option';
  }

  @override
  String statusFilterOptionCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString opzioni', one: '1 opzione');
    return '$_temp0';
  }

  @override
  String get fieldSearchOptions => 'Cerca opzioni';

  @override
  String get hintSearchWithinOptions => 'Cerca in questa sezione';

  @override
  String get statusNoMatchingOptions => 'Nessuna opzione corrispondente';

  @override
  String get actionSort => 'Ordina';

  @override
  String get sortAscending => 'Crescente';

  @override
  String get sortDescending => 'Decrescente';

  @override
  String errorDownloadFileFailed(String error) {
    return 'Impossibile scaricare il file: $error';
  }

  @override
  String promptDeleteDownloadedFile(String name) {
    return 'Rimuovere $name dall’archivio offline?';
  }

  @override
  String get errorDeleteDownloadedFileFailed => 'Impossibile eliminare questo file';

  @override
  String errorDeleteDownloadedFileDetails(String error) {
    return 'Impossibile eliminare il file: $error';
  }

  @override
  String errorCancelDownloadDetails(String error) {
    return 'Impossibile annullare il download: $error';
  }

  @override
  String get errorLoadDownloadFilesFailed => 'Impossibile caricare questo download';

  @override
  String get statusDownloadNoLongerAvailable => 'Questo download è stato rimosso';

  @override
  String downloadedFileCountSummary(int downloaded, int total) {
    final intl.NumberFormat downloadedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String downloadedString = downloadedNumberFormat.format(downloaded);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString file offline',
      one: '1 file offline',
    );
    return '$downloadedString di $_temp0';
  }

  @override
  String get actionDownloadMissingFiles => 'Scarica file mancanti';

  @override
  String get actionRetryLoadingFiles => 'Riprova caricamento file';

  @override
  String get statusNotDownloaded => 'Non scaricato';

  @override
  String get statusAvailableOffline => 'Disponibile offline';

  @override
  String get statusOffline => 'Offline';

  @override
  String downloadOfflineFileCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file offline',
      one: '1 file offline',
    );
    return '$_temp0';
  }

  @override
  String downloadedFilesPartialTooltip(int downloaded, int total) {
    final intl.NumberFormat downloadedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String downloadedString = downloadedNumberFormat.format(downloaded);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(total, locale: localeName, other: '$totalString file', one: '1 file');
    return '$downloadedString di $_temp0 offline. Gestisci file';
  }

  @override
  String get headingDownloadActions => 'Azioni download';

  @override
  String get statusSmartDownload => 'Download intelligente';

  @override
  String get errorLoadOptionsFailed => 'Impossibile caricare le opzioni';

  @override
  String get statusCollectionsUpdated => 'Raccolte aggiornate';

  @override
  String get statusPlaylistsUpdated => 'Playlist aggiornate';

  @override
  String get errorFullListUnavailable => 'L’elenco completo non è disponibile';

  @override
  String get errorOnlyOwnPlaylistsCanBeEdited => 'È possibile modificare solo le proprie playlist';

  @override
  String get headingDeleteEmptyPlaylists => 'Eliminare le playlist vuote?';

  @override
  String promptRemovingBookMayDeleteEmptyPlaylists(String names) {
    return 'La rimozione di questo libro lascerà vuote queste playlist. Audiobookshelf le eliminerà:\n\n$names';
  }

  @override
  String errorLoadNamedListFailed(String lists) {
    return 'Impossibile caricare $lists';
  }

  @override
  String statusNoNamedListsFound(String lists) {
    return 'Nessun elemento ($lists) trovato in questa libreria';
  }

  @override
  String headingManageNamedLists(String lists) {
    return 'Gestisci $lists';
  }

  @override
  String get statusNamedListChangedReviewUpdates =>
      'Questo elenco è cambiato. Rivedi gli aggiornamenti prima di salvare';

  @override
  String get errorEditingListNotAllowed => 'La modifica non è consentita';

  @override
  String get actionReviewUpdates => 'Rivedi aggiornamenti';

  @override
  String get actionRetryUnavailableLists => 'Riprova elenchi non disponibili';

  @override
  String get errorOnlyAudiobooksCanBeDeletedHere => 'Da questa azione è possibile eliminare solo audiolibri';

  @override
  String statusAudiobookDeletedFromServerAndFileSystem(String title) {
    return 'Eliminato \"$title\" da Audiobookshelf e dal file system';
  }

  @override
  String statusAudiobookDeletedFromServer(String title) {
    return 'Eliminato \"$title\" da Audiobookshelf';
  }

  @override
  String get errorDeleteAudiobookFailed => 'Impossibile eliminare l’audiolibro';

  @override
  String get errorNoSelectedAudiobooksCanBeDeleted =>
      'Nessun audiolibro selezionato può essere eliminato. Seleziona degli audiolibri e riprova';

  @override
  String statusSelectedAudiobooksDeletedFromServerAndFileSystem(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString audiolibri',
      one: '1 audiolibro',
    );
    return 'Eliminati $_temp0 da Audiobookshelf e dal file system';
  }

  @override
  String statusSelectedAudiobooksDeletedFromServer(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString audiolibri',
      one: '1 audiolibro',
    );
    return 'Eliminati $_temp0 da Audiobookshelf';
  }

  @override
  String get errorDeleteSelectedAudiobooksFailed => 'Impossibile eliminare gli audiolibri selezionati';

  @override
  String get errorProgressUpdatesAudiobooksOnly =>
      'Gli aggiornamenti dell’avanzamento sono attualmente disponibili solo per gli audiolibri';

  @override
  String get errorProgressUpdatesPodcastEpisodesOnly =>
      'Gli aggiornamenti dell’avanzamento sono attualmente disponibili solo per gli episodi dei podcast';

  @override
  String statusNamedProgressMarkedFinished(String name) {
    return 'Segnato \"$name\" come terminato';
  }

  @override
  String statusNamedProgressCleared(String name) {
    return 'Avanzamento azzerato per \"$name\"';
  }

  @override
  String errorMarkNamedProgressFinishedFailed(String name) {
    return 'Impossibile segnare \"$name\" come terminato';
  }

  @override
  String errorClearNamedProgressFailed(String name) {
    return 'Impossibile azzerare l’avanzamento per \"$name\"';
  }

  @override
  String statusNamedProgressUpdated(String name) {
    return 'Avanzamento aggiornato per \"$name\"';
  }

  @override
  String get errorUpdateProgressFailed => 'Impossibile aggiornare l’avanzamento';

  @override
  String statusSelectedItemsMarkedFinished(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi selezionati',
      one: '1 elemento selezionato',
    );
    return 'Segnati $_temp0 come terminati';
  }

  @override
  String statusSelectedItemsMarkedUnfinished(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi selezionati',
      one: '1 elemento selezionato',
    );
    return 'Segnati $_temp0 come non terminati';
  }

  @override
  String get errorMarkSelectedItemsFinishedFailed => 'Impossibile segnare gli elementi selezionati come terminati';

  @override
  String get errorMarkSelectedItemsUnfinishedFailed =>
      'Impossibile segnare gli elementi selezionati come non terminati';

  @override
  String errorUpdatePinnedShelfFailed(String error) {
    return 'Impossibile aggiornare Fissati: $error';
  }

  @override
  String get errorLoadSeriesDetailsFailed => 'Impossibile caricare i dettagli della serie';

  @override
  String get actionSelectLibrary => 'Seleziona libreria';

  @override
  String get statusNoLibrarySelected => 'Nessuna libreria';

  @override
  String get headingBookInformation => 'Informazioni libro';

  @override
  String get statusLessThanOneMinuteLeft => 'Meno di 1 minuto rimanente';

  @override
  String labelListeningProgress(String progress) {
    return 'Avanzamento ascolto $progress';
  }

  @override
  String get headingBookStats => 'Statistiche libro';

  @override
  String get statsBookLoadError => 'Impossibile caricare le statistiche del libro';

  @override
  String get fieldTimesStarted => 'Volte iniziato';

  @override
  String get fieldFirstStarted => 'Primo avvio';

  @override
  String get fieldLastStarted => 'Ultimo avvio';

  @override
  String get headingFinishHistory => 'Cronologia completamenti';

  @override
  String get statusNotAvailable => 'Non disponibile';

  @override
  String statusCurrentProgress(String progress) {
    return 'Avanzamento attuale: $progress';
  }

  @override
  String get fieldFilePath => 'Percorso';

  @override
  String get fieldFormat => 'Formato';

  @override
  String get fieldTimeBase => 'Base temporale';

  @override
  String get fieldEmbeddedCover => 'Copertina incorporata';

  @override
  String get headingMetadataTags => 'Tag metadati';

  @override
  String get headingFfprobeData => 'Dati FFprobe';

  @override
  String get actionLoadFfprobeData => 'Carica dati FFprobe';

  @override
  String get actionCopyFfprobeData => 'Copia dati FFprobe';

  @override
  String get errorLoadFfprobeDataFailed => 'Impossibile caricare i dati FFprobe';

  @override
  String get titleSaveFile => 'Salva file';

  @override
  String get errorDownloadOrSaveFileFailed => 'Impossibile scaricare o salvare il file';

  @override
  String get headingDownloadFile => 'Scarica file';

  @override
  String get statusSavingFile => 'Salvataggio file…';

  @override
  String get hintChooseFileSaveLocation => 'Scegli dove salvare il file';

  @override
  String statusDownloadedBytes(String received, String total) {
    return '$received di $total';
  }

  @override
  String get headingDeleteFile => 'Eliminare il file?';

  @override
  String promptDeleteServerFilePermanently(String filename) {
    return 'Eliminare definitivamente \"$filename\" dal server? L’operazione non può essere annullata';
  }

  @override
  String get statusFileSaved => 'File salvato';

  @override
  String get statusFileDeleted => 'File eliminato';

  @override
  String get errorDeleteServerFileFailed => 'Impossibile eliminare il file dal server';

  @override
  String errorCompleteFileActionFailed(String error) {
    return 'Impossibile completare l’azione sul file: $error';
  }

  @override
  String get headingFileActions => 'Azioni file';

  @override
  String get actionMoreInfo => 'Altre informazioni';

  @override
  String get actionAddFiles => 'Aggiungi file';

  @override
  String get fieldMetadataProviders => 'Fornitori metadati';

  @override
  String get hintSearchTitle => 'Cerca titolo';

  @override
  String get errorLoadMetadataProvidersFailed => 'Impossibile caricare i fornitori di metadati';

  @override
  String get statusNoMetadataProvidersAvailable => 'Nessun fornitore di metadati disponibile';

  @override
  String get headingMatchCandidates => 'Risultati abbinamento';

  @override
  String get statusNoMatchResultsYet => 'Ancora nessun risultato';

  @override
  String matchResultCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String get hintRunMetadataMatchSearch => 'Avvia una ricerca per caricare i risultati di abbinamento metadati';

  @override
  String get actionSelectProviders => 'Seleziona fornitori';

  @override
  String get headingSearchFiltersCollapsed => 'Filtri di ricerca compressi';

  @override
  String get hintTapToEditSearchFilters => 'Tocca per modificare i filtri di ricerca';

  @override
  String metadataProviderCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fornitori',
      one: '1 fornitore',
    );
    return '$_temp0';
  }

  @override
  String matchSearchFieldSummary(String field, String value) {
    return '$field: $value';
  }

  @override
  String get headingQuickMatchBook => 'Abbinamento rapido libro';

  @override
  String get actionRunQuickMatch => 'Esegui abbinamento rapido';

  @override
  String errorQuickMatchFailed(String error) {
    return 'Impossibile eseguire l’abbinamento rapido: $error';
  }

  @override
  String get statusQuickMatchUpdated => 'Abbinamento rapido completato, elemento aggiornato';

  @override
  String get statusQuickMatchNoChanges => 'Abbinamento rapido completato senza modifiche ai metadati';

  @override
  String get errorManualMatchTitleRequired => 'Inserisci un titolo prima di cercare';

  @override
  String get errorManualMatchProviderRequired => 'Seleziona almeno un fornitore';

  @override
  String get errorManualMatchResultsNotFound => 'Nessun risultato di abbinamento trovato';

  @override
  String get errorManualMatchFieldRequired => 'Seleziona almeno un campo da applicare';

  @override
  String get errorManualMatchNoWritableFields => 'Nessun valore scrivibile selezionato da questo risultato';

  @override
  String errorManualMatchSaveFailed(String error) {
    return 'Impossibile salvare l’abbinamento manuale: $error';
  }

  @override
  String get statusManualMatchUpdated => 'Metadati elemento aggiornati dall’abbinamento manuale';

  @override
  String get headingManualMatchSelection => 'Selezione';

  @override
  String get hintSelectManualMatchResult =>
      'Seleziona un risultato di abbinamento per scegliere quali campi metadati applicare';

  @override
  String get headingApplyMatchedFields => 'Applica campi';

  @override
  String get hintAddValue => 'Aggiungi valore';

  @override
  String get optionYes => 'Sì';

  @override
  String get optionNo => 'No';

  @override
  String get fieldCoverImage => 'Immagine di copertina';

  @override
  String get optionOverwrite => 'Sovrascrivi';

  @override
  String get optionAddToCurrent => 'Aggiungi agli attuali';

  @override
  String get statusNotSet => 'Non impostato';

  @override
  String get statusUntitled => 'Senza titolo';

  @override
  String matchCurrentValueSummary(String value) {
    return 'Attuale: $value';
  }

  @override
  String get fieldCurrentCover => 'Copertina attuale';

  @override
  String get fieldSelectedCover => 'Copertina selezionata';

  @override
  String get headingQuickMatchSelectedBooks => 'Abbinamento rapido libri selezionati';

  @override
  String get actionPreview => 'Anteprima';

  @override
  String get actionStart => 'Avvia';

  @override
  String get statusLoadingMetadataProviders => 'Caricamento fornitori di metadati…';

  @override
  String get statusNoProvidersForMediaType => 'Nessun fornitore di metadati disponibile per questo tipo di contenuto';

  @override
  String get settingOverwriteCurrentMetadata => 'Sovrascrivi metadati attuali';

  @override
  String get settingOverwriteCurrentMetadataDescription =>
      'Sostituisci titolo, autore, descrizione e campi correlati esistenti';

  @override
  String get settingOverwriteCoverImage => 'Sovrascrivi immagine di copertina';

  @override
  String get settingOverwriteCoverImageDescription =>
      'Sostituisci la copertina attuale quando un abbinamento ne fornisce una';

  @override
  String get hintQuickMatchSingleProviderOnly =>
      'L’abbinamento rapido supporta un solo fornitore. Usa Anteprima per eseguire più fornitori';

  @override
  String get headingPreviewChanges => 'Anteprima modifiche';

  @override
  String quickMatchChangeSummary(int changed, int total) {
    final intl.NumberFormat changedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String changedString = changedNumberFormat.format(changed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$changedString di $totalString campi modificati';
  }

  @override
  String actionApplyQuickMatchChanges(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Applica $countString';
  }

  @override
  String get statusSearchingMatches => 'Ricerca abbinamenti…';

  @override
  String statusSearchingMatchesProgress(int completed, int total) {
    final intl.NumberFormat completedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Ricerca abbinamenti… ($completedString di $totalString completati)';
  }

  @override
  String errorQuickMatchPreviewLoadFailed(String error) {
    return 'Impossibile caricare l’anteprima: $error';
  }

  @override
  String get statusNoMatch => 'Nessun abbinamento';

  @override
  String get statusNoMatchResultForItem =>
      'Nessun risultato metadati restituito per questo elemento con il fornitore selezionato';

  @override
  String errorMetadataSearchFailed(String error) {
    return 'Ricerca metadati non riuscita: $error';
  }

  @override
  String get statusNoMetadataFieldChanges => 'Nessuna modifica rilevata nei campi metadati per questo elemento';

  @override
  String get headingBeforeValue => 'Prima';

  @override
  String get headingAfterValue => 'Dopo';

  @override
  String get errorSelectQuickMatchItems => 'Seleziona almeno un elemento abbinato con modifiche da applicare';

  @override
  String statusQuickMatchItemsUpdated(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi aggiornati',
      one: '1 elemento aggiornato',
    );
    return '$_temp0';
  }

  @override
  String statusQuickMatchItemsUnchanged(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi senza modifiche',
      one: '1 elemento senza modifiche',
    );
    return '$_temp0';
  }

  @override
  String statusQuickMatchItemsFailed(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi non riusciti',
      one: '1 elemento non riuscito',
    );
    return '$_temp0';
  }

  @override
  String get errorLoadCurrentItemMetadataFailed => 'Impossibile caricare i metadati dell’elemento attuale';

  @override
  String get errorItemTitleUnavailableForSearch => 'Nessun titolo disponibile per la ricerca';

  @override
  String get statusNoMetadataMatchesFromProviders => 'Nessun risultato trovato con alcun fornitore';

  @override
  String statusQuickMatchBatchStarted(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Richiesta modifica metadati inviata per $countString libri',
      one: 'Richiesta modifica metadati inviata per 1 libro',
    );
    return '$_temp0';
  }

  @override
  String get errorStartQuickMatchBatchFailed => 'Impossibile avviare la richiesta di modifica metadati';

  @override
  String errorQuickMatchBatchFailed(String error) {
    return 'Impossibile eseguire l’abbinamento rapido dei libri selezionati: $error';
  }

  @override
  String get actionRemoveAuthorsWithoutBooks => 'Rimuovi autori senza libri';

  @override
  String get statusCheckingAuthors => 'Verifica autori…';

  @override
  String get statusScanningAuthors => 'Scansione autori';

  @override
  String get statusPreparingToLoadAuthors => 'Preparazione caricamento autori…';

  @override
  String get statusDeletingAuthors => 'Eliminazione autori';

  @override
  String statusDeletingAuthorProgress(String name, int completed, int total) {
    final intl.NumberFormat completedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Eliminazione di $name ($completedString di $totalString)';
  }

  @override
  String statusLoadingAuthorsPage(int page, int pageSize) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat pageSizeNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String pageSizeString = pageSizeNumberFormat.format(pageSize);

    return 'Caricamento pagina $pageString con $pageSizeString autori per pagina…';
  }

  @override
  String statusScannedAuthorsAndFoundEmptyAuthors(int scanned, int empty) {
    final intl.NumberFormat scannedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String scannedString = scannedNumberFormat.format(scanned);
    final intl.NumberFormat emptyNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String emptyString = emptyNumberFormat.format(empty);

    String _temp0 = intl.Intl.pluralLogic(
      scanned,
      locale: localeName,
      other: 'Scansionati $scannedString autori',
      one: 'Scansionato 1 autore',
    );
    String _temp1 = intl.Intl.pluralLogic(
      empty,
      locale: localeName,
      other: 'trovati $emptyString autori senza libri',
      one: 'trovato 1 autore senza libri',
      zero: 'nessun autore senza libri trovato',
    );
    return '$_temp0 e $_temp1';
  }

  @override
  String get headingNoAuthorsToRemove => 'Nessun autore da rimuovere';

  @override
  String get statusNoAuthorsWithoutBooks => 'Nessun autore senza libri trovato';

  @override
  String headingDeleteAuthorsWithoutBooks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString autori', one: '1 autore');
    return 'Eliminare $_temp0?';
  }

  @override
  String get confirmDeleteAuthorsWithoutBooks => 'Questi autori non hanno libri e verranno rimossi definitivamente';

  @override
  String actionDeleteAuthorsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Elimina $countString';
  }

  @override
  String statusDeletedAuthorsWithoutBooks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString autori', one: '1 autore');
    return 'Eliminati $_temp0 senza libri';
  }

  @override
  String errorDeleteAuthorsWithoutBooksFailed(int count, String names) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString autori', one: '1 autore');
    return 'Impossibile eliminare $_temp0: $names';
  }

  @override
  String authorNamesWithMoreCount(String names, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$names e altri $countString';
  }

  @override
  String errorRemoveAuthorsWithoutBooksFailed(String error) {
    return 'Impossibile rimuovere gli autori senza libri: $error';
  }

  @override
  String progressPosition(int completed, int total) {
    final intl.NumberFormat completedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$completedString di $totalString';
  }

  @override
  String get actionUndo => 'Annulla';

  @override
  String get fieldElapsedTime => 'Tempo trascorso';

  @override
  String hintBookLength(String duration) {
    return 'Durata libro $duration';
  }

  @override
  String get validationEnterTimeFormat => 'Inserisci il tempo nel formato ore:minuti:secondi';

  @override
  String validationTimeExceedsDuration(String duration) {
    return 'Il tempo non può superare $duration';
  }

  @override
  String get validationPercentageRequired => 'Inserisci una percentuale';

  @override
  String get validationPercentageExceedsMaximum => 'La percentuale non può superare 100';

  @override
  String labelStartedDate(String date) {
    return 'Iniziato il $date';
  }

  @override
  String labelFinishedDate(String date) {
    return 'Terminato il $date';
  }

  @override
  String get actionSetFinished => 'Segna terminato';

  @override
  String get statusPinnedShelfAdded => 'Aggiunto allo scaffale fissato';

  @override
  String get statusPinnedShelfRemoved => 'Rimosso dallo scaffale fissato';

  @override
  String errorUndoPinnedShelfChangeFailed(String error) {
    return 'Impossibile annullare la modifica allo scaffale fissato: $error';
  }

  @override
  String get actionDownloadSelectedItems => 'Scarica elementi selezionati';

  @override
  String get actionDeleteSelectedAudiobooks => 'Elimina audiolibri selezionati';

  @override
  String get statusNoSelectedAudiobooksCanBeDeleted => 'Nessun audiolibro selezionato può essere eliminato';

  @override
  String statusQuickMatchBatchCompleted(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString libri aggiornati',
      one: '1 libro aggiornato',
    );
    return 'Richiesta modifica metadati completata con $_temp0';
  }

  @override
  String get statusQuickMatchBatchCompletedWithoutUpdates =>
      'Richiesta modifica metadati completata senza aggiornamenti';

  @override
  String get headingAddEpisodesToPlaylist => 'Aggiungi episodi alla playlist';

  @override
  String statusItemsAddedToPlaylist(int count, String target) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString elementi selezionati',
      one: '1 elemento selezionato',
    );
    return 'Aggiunti $_temp0 a \"$target\"';
  }

  @override
  String statusEpisodesAddedToPlaylist(int count, String target) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString episodi', one: '1 episodio');
    return 'Aggiunti $_temp0 a \"$target\"';
  }

  @override
  String get errorAddItemsToPlaylistFailed => 'Impossibile aggiungere gli elementi selezionati alla playlist';

  @override
  String get errorAddBooksToPlaylistFailed => 'Impossibile aggiungere i libri alla playlist';

  @override
  String get errorAddEpisodesToPlaylistFailed => 'Impossibile aggiungere gli episodi alla playlist';

  @override
  String get errorAddBooksToCollectionFailed => 'Impossibile aggiungere i libri alla raccolta';

  @override
  String get statusNoEditablePlaylistsFound => 'Nessuna playlist modificabile trovata';

  @override
  String get errorLoadPlaylistsFailed => 'Impossibile caricare le playlist';

  @override
  String get statusNoCollectionsFound => 'Nessuna raccolta trovata';

  @override
  String get errorLoadCollectionsFailed => 'Impossibile caricare le raccolte';

  @override
  String statusActiveFilter(String group, String value) {
    return '$group · $value';
  }

  @override
  String statusSpecialFilter(String value) {
    return 'Speciale · $value';
  }

  @override
  String get headingStorage => 'Archiviazione';

  @override
  String get fieldRssFeedUrl => 'URL feed RSS';

  @override
  String fieldRequired(String label) {
    return '$label *';
  }

  @override
  String get hintAddGenre => 'Aggiungi genere';

  @override
  String get settingPodcastExplicitContent => 'Contenuto esplicito';

  @override
  String get settingPodcastAutoDownloadEpisodes => 'Scarica automaticamente i nuovi episodi';

  @override
  String get actionCreatePodcast => 'Crea podcast';

  @override
  String get validationLibraryFolderRequired => 'Scegli una cartella libreria di destinazione';

  @override
  String get validationTitleRequired => 'Il titolo è obbligatorio';

  @override
  String get validationRssFeedUrlRequired => 'L’URL del feed RSS è obbligatorio';

  @override
  String get statusUntitledPodcast => 'Podcast senza titolo';

  @override
  String get hintPodcastTitleAndMetadata => 'Titolo e metadati del podcast';

  @override
  String get statusMissingRssFeedUrl => 'URL feed RSS mancante';

  @override
  String get actionAddPodcast => 'Aggiungi podcast';

  @override
  String get statusAlreadyInLibrary => 'Già nella libreria';

  @override
  String get statusNoPodcastSearchResultsYet => 'Ancora nessun risultato di ricerca podcast';

  @override
  String get hintSearchOrPasteRssFeed => 'Cerca per titolo o autore, oppure incolla un URL feed RSS per iniziare';

  @override
  String get actionClearSearch => 'Cancella ricerca';

  @override
  String get actionDecreaseVolume => 'Abbassa volume';

  @override
  String get actionIncreaseVolume => 'Alza volume';

  @override
  String get playbackSettings => 'Impostazioni riproduzione';

  @override
  String get fieldServer => 'Server';

  @override
  String get statusServerAddressUnavailable => 'Indirizzo server non disponibile';

  @override
  String get statusServerAvailable => 'Server disponibile';

  @override
  String get statusServerUnavailable => 'Server non disponibile';

  @override
  String accountRoleLabel(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'admin': 'Amministratore',
      'guest': 'Ospite',
      'listener': 'Ascoltatore',
      'other': 'Ascoltatore',
    });
    return '$_temp0';
  }

  @override
  String get headingCustomLoginMessage => 'Messaggio di accesso personalizzato';

  @override
  String get fieldLoginMessage => 'Messaggio di accesso';

  @override
  String get settingShowCustomLoginMessage => 'Mostra messaggio di accesso personalizzato';

  @override
  String get settingEnableLocalAuthentication => 'Abilita autenticazione locale';

  @override
  String get settingEnableOpenIdAuthentication => 'Abilita autenticazione OpenID';

  @override
  String get fieldIssuerUrl => 'URL emittente (Issuer)';

  @override
  String get fieldAuthorizationUrl => 'URL autorizzazione';

  @override
  String get fieldTokenUrl => 'URL token';

  @override
  String get fieldUserInfoUrl => 'URL informazioni utente';

  @override
  String get fieldJwksUrl => 'URL JWKS';

  @override
  String get fieldLogoutUrl => 'URL disconnessione';

  @override
  String get fieldClientId => 'Client ID';

  @override
  String get fieldClientSecret => 'Client secret';

  @override
  String get actionShowSecret => 'Mostra segreto';

  @override
  String get actionHideSecret => 'Nascondi segreto';

  @override
  String get fieldSigningAlgorithm => 'Algoritmo di firma';

  @override
  String get fieldMobileRedirectUris => 'URI di reindirizzamento mobile';

  @override
  String get hintMobileRedirectUris => 'Aggiungi un URI per voce. Usa * solo come voce singola';

  @override
  String get fieldWebRedirectSubfolder => 'Sottocartella reindirizzamento web';

  @override
  String get fieldWebCallbackUrl => 'URL callback web';

  @override
  String get fieldMobileCallbackUrl => 'URL callback mobile';

  @override
  String get fieldOpenIdButtonText => 'Testo pulsante OpenID';

  @override
  String get fieldExistingUserMatchMethod => 'Abbina utenti esistenti per';

  @override
  String get optionDoNotMatchExistingUsers => 'Non abbinare';

  @override
  String get optionMatchExistingUsersByEmail => 'Abbina per e-mail';

  @override
  String get optionMatchExistingUsersByUsername => 'Abbina per nome utente';

  @override
  String get settingAutoLaunchOpenIdLogin => 'Avvia automaticamente accesso OpenID';

  @override
  String get settingAutoLaunchOpenIdLoginDescription =>
      'Reindirizza automaticamente gli utenti all’accesso OpenID nella pagina di login';

  @override
  String get settingAutoRegisterOpenIdUsers => 'Registra automaticamente utenti OpenID';

  @override
  String get settingAutoRegisterOpenIdUsersDescription =>
      'Crea automaticamente utenti locali quando gli utenti OpenID accedono per la prima volta';

  @override
  String get fieldGroupClaim => 'Claim gruppo';

  @override
  String get fieldAdvancedPermissionClaim => 'Claim autorizzazioni avanzate';

  @override
  String get actionAutoPopulateOpenIdConfiguration => 'Compila automaticamente';

  @override
  String get errorAuthenticationMethodsRequired => 'Deve essere abilitato almeno un metodo di autenticazione';

  @override
  String validationFieldRequired(String field) {
    return '$field è obbligatorio';
  }

  @override
  String validationFieldInvalid(String field) {
    return '$field non è valido';
  }

  @override
  String get validationWildcardMustBeOnlyRedirectUri =>
      'L’asterisco (*) deve essere l’unico URI di reindirizzamento quando utilizzato';

  @override
  String validationMobileRedirectUriInvalid(String uri) {
    return 'L’URI di reindirizzamento mobile $uri non è valido';
  }

  @override
  String get validationSubfolderMustStartWithSlash => 'La sottocartella deve iniziare con /';

  @override
  String get validationSubfolderCannotBeOnlySlash => 'La sottocartella non può essere solo /';

  @override
  String get validationSubfolderMustNotEndWithSlash => 'La sottocartella non deve terminare con /';

  @override
  String get validationSubfolderCannotContainSpaces => 'La sottocartella non può contenere spazi';

  @override
  String get headingDisableLocalAuthentication => 'Disabilitare l’autenticazione locale?';

  @override
  String get confirmDisableLocalAuthentication =>
      'Se l’autenticazione locale è disabilitata e OpenID non è configurato correttamente o non funziona, l’accesso può essere ripristinato solo modificando manualmente il database. Si consiglia vivamente di mantenere un account amministratore di backup e l’autenticazione locale abilitata.';

  @override
  String get actionDisableLocalAuthentication => 'Disabilita autenticazione locale';

  @override
  String get headingRotateAuthenticationCodeKey => 'Ruotare la chiave per i codici di autenticazione?';

  @override
  String get confirmRotateAuthenticationCodeKey =>
      'I codici di autenticazione creati con la chiave precedente smetteranno di funzionare. Gli account già connessi non vengono interessati';

  @override
  String get actionRotateAuthenticationCodeKey => 'Ruota chiave codici di autenticazione';

  @override
  String get errorLoadAuthenticationSettingsFailed => 'Impossibile caricare le impostazioni di autenticazione';

  @override
  String get errorRotateAuthenticationCodeKeyFailed => 'Impossibile ruotare la chiave per i codici di autenticazione';

  @override
  String get errorAuthenticationCodeKeyUnavailable =>
      'La chiave per i codici di autenticazione non è più disponibile. Aggiorna le impostazioni e riprova';

  @override
  String get errorAuthenticationCodeKeyRotationNotPreserved =>
      'Il server non ha conservato la nuova chiave per i codici di autenticazione';

  @override
  String get statusAuthenticationCodeKeyRotated =>
      'Chiave per i codici di autenticazione ruotata. I codici creati con la chiave precedente non sono più validi';

  @override
  String get statusAuthenticationSettingsSaved => 'Impostazioni di autenticazione salvate';

  @override
  String get statusOpenIdFieldsPopulated => 'Campi OpenID compilati dalla configurazione dell’emittente';

  @override
  String get errorSaveAuthenticationSettingsFailed => 'Impossibile salvare le impostazioni di autenticazione';

  @override
  String get errorAutoPopulateOpenIdConfigurationFailed =>
      'Impossibile compilare automaticamente la configurazione OpenID';

  @override
  String get errorConfigureOpenIdBeforeDisablingLocalAuthentication =>
      'Configura OpenID prima di disabilitare l’autenticazione locale';

  @override
  String get statusNoActiveUserForAuthenticationSettings =>
      'Nessun utente attivo. Accedi per gestire le impostazioni di autenticazione';

  @override
  String get statusAdminRequiredForAuthenticationSettings => 'Questa pagina richiede un account amministratore';

  @override
  String get actionSaveAuthenticationSettings => 'Salva impostazioni di autenticazione';

  @override
  String get hintOpenIdChangesMayRequireRestart =>
      'Le modifiche OpenID potrebbero richiedere il riavvio del server per essere applicate completamente';

  @override
  String statusCopiedValue(String label) {
    return 'Copiato: $label';
  }

  @override
  String errorLoadUserAuthenticationSettingsFailed(String error) {
    return 'Impossibile caricare le impostazioni utente ($error)';
  }

  @override
  String statusEpisodeDownloadsQueued(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString download episodi aggiunti alla coda',
      one: 'Download episodio aggiunto alla coda',
      zero: 'Nessun download episodio aggiunto alla coda',
    );
    return '$_temp0';
  }

  @override
  String get actionDeleteListenedDownloads => 'Elimina ora gli elementi ascoltati';

  @override
  String get statusNoListenedDownloadsToDelete => 'Nessun download intelligente ascoltato pronto per l’eliminazione';

  @override
  String statusDeletedListenedDownloads(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString download intelligenti ascoltati',
      one: '1 download intelligente ascoltato',
    );
    return 'Eliminati $_temp0';
  }

  @override
  String errorDeleteListenedDownloadsFailed(String error) {
    return 'Impossibile eliminare i download intelligenti ascoltati ($error)';
  }

  @override
  String seriesBookCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString libri nella serie',
      one: '1 libro nella serie',
    );
    return '$_temp0';
  }

  @override
  String numberValue(int value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String selectionPosition(int selected, int total) {
    final intl.NumberFormat selectedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String selectedString = selectedNumberFormat.format(selected);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$selectedString/$totalString';
  }

  @override
  String progressPercent(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPercentPattern(
      locale: localeName,
      decimalDigits: 1,
    );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String statusLoadingAction(String action) {
    return 'Caricamento $action';
  }

  @override
  String get statusLoadingPdf => 'Caricamento PDF…';

  @override
  String statusLoadingPdfProgress(String progress) {
    return 'Caricamento PDF… $progress';
  }

  @override
  String equalizerFrequencyHertz(int value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString Hz';
  }

  @override
  String equalizerFrequencyKilohertz(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString kHz';
  }

  @override
  String equalizerGain(String sign, double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.decimalPatternDigits(
      locale: localeName,
      decimalDigits: 1,
    );
    final String valueString = valueNumberFormat.format(value);

    return '$sign$valueString dB';
  }

  @override
  String get uploadIgnoredNonBookSidecarFiles =>
      'I file accessori non appartenenti al libro sono stati ignorati durante il raggruppamento di questo caricamento';

  @override
  String statusBooksAddedToTarget(int count, String target) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString libri', one: '1 libro');
    return 'Aggiunti $_temp0 a \"$target\"';
  }

  @override
  String get accountLabel => 'Account';

  @override
  String get statusNoChangesWereNecessary => 'Nessun aggiornamento necessario';

  @override
  String get optionPausePlayback => 'Metti in pausa la riproduzione';

  @override
  String get optionBoth => 'Entrambi';

  @override
  String get settingsScopeApp => 'App';

  @override
  String get settingsScopeAccount => 'Account';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String settingsAccountScopedHeading(String username) {
    return 'Account ($username)';
  }

  @override
  String settingsServerScopedHeading(String server) {
    return 'Server ($server)';
  }

  @override
  String get settingsSectionPlaybackAndReader => 'Riproduzione e lettore';

  @override
  String get settingsSectionAppAndSystem => 'App e sistema';

  @override
  String get settingsServerActions => 'Azioni server';

  @override
  String get settingsServerActionsDescription => 'Mostra o nascondi i controlli delle azioni server per questo account';

  @override
  String get settingsServerConnectionDescription =>
      'Indirizzi server, connessione locale e intestazioni personalizzate';

  @override
  String get settingsToolsDescription => 'Azioni in blocco sugli elementi e strumenti sperimentali del server';

  @override
  String settingsAdminServerDescription(String server) {
    return 'Amministrazione globale del server per $server';
  }

  @override
  String get settingsUpdatesTitle => 'Aggiornamenti';

  @override
  String get settingsUpdatesDescription => 'Controllo automatico degli aggiornamenti per yaabsa e il tuo server';

  @override
  String get settingsStartupAndBackgroundTitle => 'Avvio, buffer e background';

  @override
  String get settingsStartupAndBackgroundDescription =>
      'Buffer audio, blocco spegnimento schermo, riproduzione all’avvio e sincronizzazione in background';

  @override
  String get settingsMediaNotificationsDescription =>
      'Stile avanzamento notifica, comportamento blocco e controlli Android';

  @override
  String get settingsCompatibilityDescription =>
      'Soluzioni specifiche per piattaforma per decodifica audio e spostamento';

  @override
  String get settingsCachingDescription => 'Cache delle risposte offline e regole di memorizzazione delle route';

  @override
  String get settingsLogsDescription => 'Livello di dettaglio dei log e visualizzatore log diagnostici locali';

  @override
  String get settingsLibrarySettingsDescription =>
      'Ordine librerie, schede di navigazione, sezioni scaffale e visualizzazione griglia';

  @override
  String get settingsLibraryOrderDescription => 'Riordina le librerie e contrassegna le librerie musicali';

  @override
  String get settingsDownloadsDescription => 'Posizione download, regole Wi-Fi e download intelligenti';

  @override
  String get settingsReaderDescription =>
      'Tipografia, layout pagina, lettura ad alta voce e registrazione sessioni di lettura';

  @override
  String get settingsAppearanceDescription => 'Modalità tema, tavolozza predefinita, colore principale e lingua';

  @override
  String settingsNumberRangeError(int min, int max) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String minString = minNumberFormat.format(min);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String maxString = maxNumberFormat.format(max);

    return 'Inserisci un numero intero compreso tra $minString e $maxString';
  }

  @override
  String get actionDecrease => 'Riduci';

  @override
  String get actionIncrease => 'Aumenta';

  @override
  String get hintEmptyLibrarySelectionIncludesAll => 'Lascia non selezionato per includere tutte le librerie';

  @override
  String get settingRenameSeries => 'Rinomina serie';

  @override
  String get settingRenameSeriesDescription => 'Aggiungi un’opzione per rinominare una serie in tutti i suoi libri';

  @override
  String get actionRenameSeries => 'Rinomina serie';

  @override
  String get fieldNewSeriesName => 'Nuovo nome serie';

  @override
  String get errorEnterSeriesName => 'Inserisci un nome per la serie';

  @override
  String statusSeriesRenamed(int updated) {
    final intl.NumberFormat updatedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    String _temp0 = intl.Intl.pluralLogic(updated, locale: localeName, other: '$updatedString libri', one: '1 libro');
    return 'Serie rinominata in $_temp0';
  }

  @override
  String get statusSeriesRenameNoMatches => 'Nessun libro corrisponde a questa serie';

  @override
  String get settingDeleteLongListeningSessions => 'Elimina sessioni di ascolto lunghe';

  @override
  String get settingDeleteLongListeningSessionsDescription =>
      'Aggiungi uno strumento nelle statistiche per trovare ed eliminare sessioni di ascolto eccessivamente lunghe';

  @override
  String get actionFindLongSessions => 'Trova sessioni lunghe';

  @override
  String get headingLongListeningSessions => 'Sessioni di ascolto lunghe';

  @override
  String get fieldThresholdHours => 'Soglia (ore)';

  @override
  String get errorEnterValidThresholdHours => 'Inserisci una soglia di 0 o più ore';

  @override
  String get optionAllUsers => 'Includi tutti gli utenti';

  @override
  String get optionAllUsersDescription => 'Scansiona le sessioni per ogni utente su questo server';

  @override
  String get actionScanSessions => 'Scansiona sessioni';

  @override
  String get statusScanningSessions => 'Scansione sessioni di ascolto…';

  @override
  String statusNoLongSessionsFound(String hours) {
    return 'Nessuna sessione di ascolto supera $hours ore';
  }

  @override
  String statusLongSessionsFoundSummary(int count, String hours, int users) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat usersNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String usersString = usersNumberFormat.format(users);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString sessioni', one: '1 sessione');
    String _temp1 = intl.Intl.pluralLogic(users, locale: localeName, other: '$usersString utenti', one: '1 utente');
    return 'Trovate $_temp0 per un totale di $hours ore tra $_temp1';
  }

  @override
  String actionDeleteAllMatching(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Elimina tutto ($countString)';
  }

  @override
  String get confirmDeleteLongSessionsTitle => 'Eliminare le sessioni di ascolto?';

  @override
  String confirmDeleteLongSessionsMessage(int count, String hours) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sessioni di ascolto',
      one: '1 sessione di ascolto',
    );
    return 'Eliminare $_temp0 per un totale di $hours ore? L’operazione non può essere annullata';
  }

  @override
  String statusLongSessionsDeletedSummary(int deleted, String hours) {
    final intl.NumberFormat deletedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String deletedString = deletedNumberFormat.format(deleted);

    String _temp0 = intl.Intl.pluralLogic(
      deleted,
      locale: localeName,
      other: '$deletedString sessioni',
      one: '1 sessione',
    );
    return 'Eliminate $_temp0 ($hours ore)';
  }

  @override
  String statusLongSessionsDeletePartial(int deleted, int failed, String hours) {
    final intl.NumberFormat deletedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String deletedString = deletedNumberFormat.format(deleted);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    return 'Eliminate $deletedString sessioni, $failedString non riuscite ($hours ore rimosse)';
  }

  @override
  String get statusNoMetadataRefreshUpdates => 'Nessun elemento necessitava di aggiornamento dei metadati';

  @override
  String get descriptionPathTagGenreUpdate =>
      'Scansiona la libreria selezionata e verifica ogni percorso rispetto alle tue regole. Quando un percorso corrisponde a un’espressione regolare, aggiunge il valore della regola al campo tag o genere selezionato mantenendo i valori esistenti. Ad esempio, .*Fiction.*:Fiction aggiunge Fiction al campo selezionato quando il percorso contiene Fiction. Usa Esecuzione di prova per visualizzare un’anteprima delle corrispondenze senza modificare gli elementi.';

  @override
  String get headingPathRules => 'Regole';

  @override
  String get hintPathRuleFormat => 'Formato: <regex>:<valore> (ad esempio, .*Fiction.*:Fiction)';

  @override
  String get fieldPathRule => 'Regola';

  @override
  String get actionAddRule => 'Aggiungi regola';

  @override
  String get errorInvalidPathRule => 'Inserisci una regola nel formato <regex>:<valore> con un pattern valido';

  @override
  String get errorAddAtLeastOneRule => 'Aggiungi almeno una regola';

  @override
  String get optionDryRun => 'Esecuzione di prova';

  @override
  String get optionDryRunDescription => 'Anteprima degli elementi corrispondenti senza applicare modifiche';

  @override
  String statusPathTagGenreDryRunSummary(int scanned, int matched) {
    final intl.NumberFormat scannedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String scannedString = scannedNumberFormat.format(scanned);
    final intl.NumberFormat matchedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String matchedString = matchedNumberFormat.format(matched);

    String _temp0 = intl.Intl.pluralLogic(
      scanned,
      locale: localeName,
      other: '$scannedString elementi',
      one: '1 elemento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      matched,
      locale: localeName,
      other: '$matchedString corrispondenze',
      one: '1 corrispondenza',
    );
    return 'L’esecuzione di prova ha scansionato $_temp0 e trovato $_temp1';
  }

  @override
  String statusPathTagGenreAppliedSummary(int scanned, int matched, int updated) {
    final intl.NumberFormat scannedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String scannedString = scannedNumberFormat.format(scanned);
    final intl.NumberFormat matchedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String matchedString = matchedNumberFormat.format(matched);
    final intl.NumberFormat updatedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);

    String _temp0 = intl.Intl.pluralLogic(
      scanned,
      locale: localeName,
      other: '$scannedString elementi',
      one: '1 elemento',
    );
    return 'Scansionati $_temp0, trovate $matchedString corrispondenze e aggiornati $updatedString';
  }

  @override
  String statusPathTagGenreNoMatches(int scanned) {
    final intl.NumberFormat scannedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String scannedString = scannedNumberFormat.format(scanned);

    String _temp0 = intl.Intl.pluralLogic(
      scanned,
      locale: localeName,
      other: '$scannedString elementi',
      one: '1 elemento',
    );
    return 'Scansionati $_temp0 senza nuove corrispondenze';
  }

  @override
  String get headingMatchAudiobookChapters => 'Abbina capitoli audiolibro';

  @override
  String get actionQuickMatchChapters => 'Abbinamento rapido capitoli';

  @override
  String get fieldChapterThreshold => 'Soglia capitoli';

  @override
  String get descriptionChapterThreshold =>
      'Aggiorna i capitoli quando mancano o quando il numero di capitoli differisce di più di questo valore';

  @override
  String get errorInvalidChapterThreshold => 'Inserisci un numero intero di 0 o più';

  @override
  String get optionSearchForAsin => 'Cerca ASIN';

  @override
  String get optionSearchForAsinDescription => 'Cerca un ASIN mancante usando il fornitore di metadati selezionato';

  @override
  String get optionUseTracksAsChapters => 'Usa tracce come capitoli';

  @override
  String get optionUseTracksAsChaptersDescription =>
      'Ripiega sui nomi dei file delle tracce audio quando non è disponibile alcun ASIN';

  @override
  String get optionDisableRateProtection => 'Disabilita protezione frequenza';

  @override
  String get optionDisableRateProtectionDescription => 'Salta il ritardo di 2 secondi tra i libri';

  @override
  String statusMatchingChaptersProgress(int processed, int total) {
    final intl.NumberFormat processedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String processedString = processedNumberFormat.format(processed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Elaborati $processedString di $totalString libri';
  }

  @override
  String get actionStopMatching => 'Interrompi';

  @override
  String get statusStoppingMatching => 'Interruzione…';

  @override
  String statusMatchChaptersSummary(int updated, int skipped, int failed, int total) {
    final intl.NumberFormat updatedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);
    final intl.NumberFormat skippedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String skippedString = skippedNumberFormat.format(skipped);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(total, locale: localeName, other: '$totalString libri', one: '1 libro');
    return 'Aggiornati $updatedString, saltati $skippedString e non riusciti $failedString su $_temp0';
  }

  @override
  String statusMatchChaptersCancelled(int processed, int updated, int skipped, int failed) {
    final intl.NumberFormat processedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String processedString = processedNumberFormat.format(processed);
    final intl.NumberFormat updatedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String updatedString = updatedNumberFormat.format(updated);
    final intl.NumberFormat skippedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String skippedString = skippedNumberFormat.format(skipped);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    return 'Interrotto dopo aver elaborato $processedString libri. Aggiornati $updatedString, saltati $skippedString, non riusciti $failedString';
  }

  @override
  String statusSingleBookChaptersUpdated(String title) {
    return 'Capitoli aggiornati per \"$title\"';
  }

  @override
  String statusSingleBookChaptersUnchanged(String title) {
    return 'I capitoli per \"$title\" sono già aggiornati';
  }

  @override
  String errorSingleBookChaptersFailed(String reason) {
    return 'Impossibile abbinare i capitoli: $reason';
  }

  @override
  String get headingExternalPlayback => 'Avviare la riproduzione?';

  @override
  String confirmExternalPlayback(String title) {
    return 'Un collegamento esterno vuole riprodurre \"$title\". Questo potrebbe sostituire la riproduzione attuale.';
  }

  @override
  String get errorAppLinkUnavailable =>
      'Impossibile aprire questo collegamento per l’account attuale. Controlla la connessione e l’accesso al contenuto.';

  @override
  String get headingLibraryShortcuts => 'Scorciatoie app';

  @override
  String get descriptionLibraryShortcuts => 'Scegli fino a tre librerie per il menu dell’icona dell’app';

  @override
  String get actionAddLibraryShortcut => 'Aggiungi scorciatoia app';

  @override
  String get actionRemoveLibraryShortcut => 'Rimuovi scorciatoia app';

  @override
  String get statusLibraryShortcutLimit => 'Tre scorciatoie selezionate';

  @override
  String get authReauthenticationPreservedMessage => 'Accedi di nuovo';

  @override
  String get actionViewDownloadsOffline => 'Visualizza download offline';

  @override
  String get actionRecoverDownloads => 'Recupera download';

  @override
  String get settingRecoverDownloadsDescription => 'Trova e ripristina i download locali non mostrati nella libreria';

  @override
  String get downloadRecoveryTitle => 'Recupera download';

  @override
  String get downloadRecoveryScanAgain => 'Scansiona di nuovo';

  @override
  String get downloadRecoveryFilterIgnored => 'Ignorati';

  @override
  String get downloadRecoveryStatusRecoverable => 'Pronto per il ripristino';

  @override
  String get downloadRecoveryStatusReauthRequired => 'Accedi di nuovo per ripristinare i metadati';

  @override
  String get downloadRecoveryStatusMissingAccount => 'Account o server non più esistente';

  @override
  String get downloadRecoveryStatusUnverified => 'File non verificati senza metadati';

  @override
  String get downloadRecoveryActionIgnore => 'Ignora';

  @override
  String get downloadRecoveryActionUnignore => 'Non ignorare più';

  @override
  String get downloadRecoveryEmptyTitle => 'Nessun download non indicizzato trovato';

  @override
  String get downloadRecoveryEmptySubtitle =>
      'Tutte le cartelle di download scansionate corrispondono alla libreria attuale';

  @override
  String downloadRecoveryInaccessibleRoots(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile accedere a $countString cartelle',
      one: 'Impossibile accedere a 1 cartella',
    );
    return '$_temp0';
  }

  @override
  String get downloadRecoveryDeleteConfirmTitle => 'Eliminare i file locali?';

  @override
  String downloadRecoveryDeleteConfirmBody(int count, String size) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString file locali',
      one: '1 file locale',
    );
    return 'Questa azione elimina definitivamente $_temp0 ($size) da questo dispositivo.';
  }

  @override
  String downloadRecoveryRestoredSnackbar(String title) {
    return 'Ripristinato \"$title\"';
  }

  @override
  String downloadRecoveryRestoreFailedSnackbar(String title) {
    return 'Impossibile ripristinare \"$title\". Controlla la connessione o accedi di nuovo.';
  }

  @override
  String downloadRecoveryDeletedSnackbar(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countString file', one: '1 file');
    return 'Eliminati $_temp0';
  }

  @override
  String downloadRecoveryDeleteFailedSnackbar(int deleted, int failed) {
    final intl.NumberFormat deletedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String deletedString = deletedNumberFormat.format(deleted);
    final intl.NumberFormat failedNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String failedString = failedNumberFormat.format(failed);

    return 'Eliminati $deletedString, impossibile rimuovere $failedString file';
  }

  @override
  String get downloadRecoveryWebUnsupported => 'Il recupero dei download è disponibile solo su piattaforme native';

  @override
  String get downloadRecoveryOfflineBanner =>
      'Stai sfogliando i download offline. Accedi di nuovo per ripristinare la sincronizzazione completa.';

  @override
  String get downloadRecoveryActionScanServer => 'Scansiona server';

  @override
  String get downloadRecoveryScanServerMatchedSnackbar => 'Trovato elemento corrispondente sul server';

  @override
  String get downloadRecoveryScanServerNotFoundSnackbar => 'Nessun elemento o file corrispondente trovato sul server';

  @override
  String get descriptionEditorVisual => 'Visivo';

  @override
  String get descriptionEditorHtml => 'HTML';

  @override
  String get settingPlayerShowRemainingTime => 'Mostra tempo rimanente';

  @override
  String get settingPlayerShowRemainingTimeDescription => 'Mostra il tempo rimanente nel capitolo o nel libro';

  @override
  String get settingPlayerScaleRemainingTime => 'Adatta tempo rimanente alla velocità di riproduzione';

  @override
  String get settingPlayerScaleRemainingTimeDescription =>
      'Calcola il tempo di ascolto rimanente usando la velocità di riproduzione attuale';

  @override
  String get settingPlayerScaleElapsedTime => 'Adatta tempo trascorso alla velocità di riproduzione';

  @override
  String get settingPlayerScaleElapsedTimeDescription =>
      'Calcola il tempo di ascolto trascorso usando la velocità di riproduzione attuale';

  @override
  String get settingPlayerChapterTimelineAtBottom => 'Barra temporale capitoli in basso';

  @override
  String get settingPlayerChapterTimelineAtBottomDescription =>
      'Posiziona la barra temporale dei capitoli sotto la barra temporale del libro';

  @override
  String get settingPlayerDragOnlySeeking => 'Richiedi trascinamento per spostarti';

  @override
  String get settingPlayerDragOnlySeekingDescription =>
      'Trascina la barra temporale per modificare la posizione di riproduzione';

  @override
  String get workCompanionTitle => 'Companion';

  @override
  String get workCompanionCharactersTab => 'Characters';

  @override
  String get workCompanionRecapsTab => 'Recaps';

  @override
  String get workCompanionEditionsTab => 'Other editions';

  @override
  String get workCompanionHideSpoilers => 'Hide spoilers';

  @override
  String get workCompanionShowSpoilers => 'Show spoilers';

  @override
  String workCompanionRevealChapter(int chapter) {
    return 'Introduced in chapter $chapter';
  }

  @override
  String workCompanionThroughChapter(int chapter) {
    return 'Through chapter $chapter';
  }

  @override
  String get workCompanionInShort => 'In short';

  @override
  String get workCompanionEnding => 'Ending';

  @override
  String get workCompanionRevealEnding => 'Reveal ending spoiler';

  @override
  String get workCompanionPreviousBooks => 'Previous in series';

  @override
  String get workCompanionCommunityDescription => 'Community summary';

  @override
  String get workCompanionNoCharacters => 'No character details available';

  @override
  String get workCompanionNoRecaps => 'No recaps available';

  @override
  String get itemRatingTitle => 'Your rating';

  @override
  String get itemRatingNoteLabel => 'Review note';

  @override
  String get itemRatingClear => 'Clear rating';

  @override
  String get itemRatingSaved => 'Rating saved';

  @override
  String get itemRatingCleared => 'Rating cleared';

  @override
  String get itemFavouriteAdd => 'Add to favourites';

  @override
  String get itemFavouriteRemove => 'Remove from favourites';

  @override
  String get shelfFavourites => 'Favourites';

  @override
  String get playQueueTitle => 'Up next';

  @override
  String get playQueueEmpty => 'Your up next queue is empty';

  @override
  String get playQueueAdd => 'Add to up next';

  @override
  String get playQueueRemove => 'Remove from up next';

  @override
  String get playQueueAdded => 'Added to up next';

  @override
  String get nextItemHeading => 'Up next';

  @override
  String get nextItemInSeries => 'Next in series';

  @override
  String get nextItemInFolder => 'Next in folder';

  @override
  String get nextItemOpen => 'Open next';

  @override
  String get statsListeningGoalTitle => 'Yearly goal';

  @override
  String statsListeningGoalProgress(int finished, int target, String year) {
    return '$finished of $target books in $year';
  }

  @override
  String get statsListeningGoalSet => 'Set yearly goal';

  @override
  String get statsListeningGoalEdit => 'Edit goal';

  @override
  String get statsListeningGoalClear => 'Clear goal';

  @override
  String get statsListeningGoalFieldLabel => 'Books per year';

  @override
  String statsListeningGoalEmpty(String year) {
    return 'Set a book goal for $year';
  }

  @override
  String get upcomingReleasesTitle => 'Upcoming releases';

  @override
  String get upcomingCalendarFeedTitle => 'Calendar feed';

  @override
  String get upcomingCalendarFeedEnable => 'Create calendar link';

  @override
  String get upcomingCalendarFeedRevoke => 'Disable calendar link';

  @override
  String get upcomingCalendarFeedCopied => 'Calendar link copied';

  @override
  String get upcomingCalendarFeedActive => 'Calendar link active';

  @override
  String get upcomingReleaseDateUnknown => 'Release date TBA';

  @override
  String get settingsConnectedDevices => 'Connected devices';

  @override
  String get connectedDeviceCurrent => 'This device';

  @override
  String get connectedDeviceRevoke => 'Sign out device';

  @override
  String connectedDeviceRevokeConfirm(String deviceName) {
    return 'Sign out $deviceName?';
  }

  @override
  String get connectedDeviceRevokeAlsoMembers => 'Also sign out household members on this device';

  @override
  String get connectedDevicesEmpty => 'No connected devices';

  @override
  String get settingsAccountTokens => 'Access tokens and recovery';

  @override
  String get personalApiTokensTitle => 'Personal API keys';

  @override
  String get personalApiTokenLabelField => 'Key label';

  @override
  String get personalApiTokenRevoke => 'Revoke key';

  @override
  String get personalApiTokenCreatedNotice => 'Copy this key now. It will not be shown again.';

  @override
  String get readerSyncTokensTitle => 'E-reader sync tokens';

  @override
  String get readerSyncTokenCreate => 'Create e-reader token';

  @override
  String get readerSyncTokenRevoke => 'Revoke token';

  @override
  String get readerSyncKosyncUrl => 'KOReader sync URL';

  @override
  String get readerSyncOpdsUrl => 'OPDS catalog URL';

  @override
  String get recoveryCodeTitle => 'Recovery code';

  @override
  String get recoveryCodeGenerate => 'Generate recovery code';

  @override
  String get recoveryCodeClear => 'Remove recovery code';

  @override
  String get recoveryCodeCreatedNotice => 'Save this recovery code in a safe place. It will not be shown again.';

  @override
  String get tokenCopied => 'Copied to clipboard';

  @override
  String get settingsHousehold => 'Household';

  @override
  String get householdShareListeningTitle => 'Share what I am listening to';

  @override
  String get householdShareListeningDesc => 'Other household members who opt in can see your current book';

  @override
  String get householdListeningNowTitle => 'Listening in your household';

  @override
  String get householdListeningEmpty => 'No recent household listening activity';

  @override
  String get householdMembersTitle => 'Household members';

  @override
  String get householdMemberAdd => 'Add member';

  @override
  String get householdMemberKindKid => 'Kid';

  @override
  String get householdMemberKindAdult => 'Adult';

  @override
  String get householdMemberAccessAll => 'All libraries';

  @override
  String get householdMemberAccessCollections => 'Shared collections only';

  @override
  String get householdMemberPairDevice => 'Pair device';

  @override
  String householdMemberDeleteConfirm(String name) {
    return 'Remove $name from household?';
  }

  @override
  String get bookmarkLabelNone => 'No label';

  @override
  String get workCommunityContentLicense => 'Community content license';

  @override
  String get workDescriptionLicense => 'Description license';

  @override
  String get workMetadataRepository => 'Metadata repository';

  @override
  String get workExternalLinkTitle => 'Open external link?';

  @override
  String workExternalLinkWarning(String host) {
    return 'This link opens $host. yaabsa does not control the content on that site.';
  }

  @override
  String get workExternalLinkFailed => 'Could not open the link';

  @override
  String get workCompanionWholeBookSummary => 'Whole-book summary';

  @override
  String itemRatingValue(int rating) {
    return '$rating out of 5';
  }

  @override
  String get actionSend => 'Send';

  @override
  String get actionAlignReadAloud => 'Align read-aloud';

  @override
  String get actionSendToEreader => 'Send to e-reader';

  @override
  String get ereaderEmailOptionalLabel => 'E-reader email (optional)';

  @override
  String get ereaderEmailOptionalHint => 'Leave empty to use server default';

  @override
  String ereaderSendSuccess(int count) {
    return 'Sent $count ebook(s) to e-reader';
  }

  @override
  String get serverBackupsTitle => 'Server backups';

  @override
  String get serverBackupsEmpty => 'No backups found';

  @override
  String get serverBackupsCreate => 'Create backup';

  @override
  String get serverBackupsRestore => 'Restore backup';

  @override
  String get serverBackupsDelete => 'Delete backup';

  @override
  String serverBackupsRestored(String name) {
    return 'Restored backup $name';
  }

  @override
  String get readAloudAlignmentStarted => 'Read-aloud alignment started';

  @override
  String readAloudAlignmentFailed(String error) {
    return 'Alignment failed: $error';
  }

  @override
  String get dynamicShelvesTitle => 'Custom dynamic shelves';

  @override
  String get dynamicShelvesEmpty => 'No custom shelves found';

  @override
  String get dynamicShelvesCreate => 'Create shelf';

  @override
  String get dynamicShelvesEdit => 'Edit shelf';

  @override
  String get dynamicShelvesNameLabel => 'Shelf name';

  @override
  String get dynamicShelvesDescriptionLabel => 'Description (optional)';

  @override
  String get facetTranslators => 'Translators';

  @override
  String get facetYears => 'Publication years';

  @override
  String get facetRatings => 'My ratings';

  @override
  String get facetFormats => 'Formats';

  @override
  String get facetIdentifiers => 'Identifier types';

  @override
  String get facetGrades => 'Alignment grades';

  @override
  String get facetMissing => 'No value';

  @override
  String get facetShelves => 'My shelves';

  @override
  String get facetSave => 'Save as shelf';

  @override
  String get facetFailure => 'Couldn’t load filters';

  @override
  String get facetSaveFailure => 'Couldn’t save shelf';

  @override
  String get facetEbook => 'Ebook';

  @override
  String get facetAudio => 'Audiobook';

  @override
  String get facetSynced => 'Readaloud';

  @override
  String get facetOnlyEbook => 'Ebook only';

  @override
  String get facetOnlyAudio => 'Audiobook only';

  @override
  String get facetOnlySynced => 'Readaloud only';

  @override
  String get facetNoSynced => 'Missing readaloud';

  @override
  String get facetMissingFiles => 'Missing files';

  @override
  String get facetNoMedia => 'No media';

  @override
  String get bookUploadInvalid => 'Use unique file names, supported audio files and at most one EPUB';

  @override
  String get toolsAdvanced => 'Advanced rules';

  @override
  String get toolsCondition => 'Condition';

  @override
  String get toolsGroup => 'Group';

  @override
  String get toolsAll => 'Match all';

  @override
  String get toolsAny => 'Match any';

  @override
  String get toolsNot => 'Exclude';

  @override
  String get toolsPreview => 'Preview';

  @override
  String get toolsMatches => 'Matches';

  @override
  String get toolsLimit => 'Book limit';

  @override
  String get toolsDescending => 'Descending';

  @override
  String get toolsField => 'Field';

  @override
  String get toolsComparison => 'Comparison';

  @override
  String get toolsValue => 'Value';

  @override
  String get toolsUpper => 'Upper bound';

  @override
  String get toolsInvalid => 'Check the values and try again';

  @override
  String get toolsUnsupported => 'This shelf uses rules that cannot be edited here';

  @override
  String get toolsAllAssets => 'All formats';

  @override
  String get toolsIcon => 'Icon name';

  @override
  String get toolsColor => 'Color (hex)';

  @override
  String get toolsOverall => 'Overall rating';

  @override
  String get toolsAxes => 'Rating dimensions';

  @override
  String get toolsAverage => 'Average';

  @override
  String get toolsAxis => 'Dimension';

  @override
  String get toolsOff => 'Unrated';

  @override
  String get toolsSelect => 'Select values';

  @override
  String get toolsLines => 'One value per line';

  @override
  String get toolsDate => 'Date (YYYY-MM-DD)';

  @override
  String get toolsFailed => 'Operation failed';

  @override
  String get toolsReport => 'Alignment report';

  @override
  String get toolsNoReport => 'No alignment report available';

  @override
  String get toolsPrevious => 'Previous report';

  @override
  String get toolsUnmatched => 'Unmatched sentences';

  @override
  String get toolsMissingTracks => 'Unaligned tracks';

  @override
  String get toolsScore => 'Score';

  @override
  String get toolsMetadata => 'Edit book metadata';

  @override
  String get toolsServer => 'Server operations';

  @override
  String get toolsImports => 'Import from server';

  @override
  String get toolsPaths => 'Absolute file paths, one per line';

  @override
  String get toolsMode => 'Import mode';

  @override
  String get toolsReference => 'Reference in place';

  @override
  String get toolsCopy => 'Copy into library';

  @override
  String get toolsMove => 'Move into library';

  @override
  String get toolsHardlink => 'Create hard links';

  @override
  String get toolsWatch => 'Watch folder';

  @override
  String get toolsIgnore => 'Ignore folder';

  @override
  String get toolsRules => 'Automatic import rules';

  @override
  String get toolsPath => 'Server folder';

  @override
  String get toolsConfirm => 'Confirm changes';

  @override
  String get toolsMoveWarning =>
      'Moving files removes them from their original location. Other applications may lose access.';

  @override
  String get toolsEpub => 'EPUB 2 conversion';

  @override
  String get toolsReplace => 'Replace original file';

  @override
  String get toolsSkip => 'Skip conversion';

  @override
  String get toolsBackup => 'Back up and convert';

  @override
  String get toolsAlongside => 'Convert alongside original';

  @override
  String get toolsJobs => 'Processing jobs';

  @override
  String get toolsPause => 'Pause';

  @override
  String get toolsEmpty => 'Is empty';

  @override
  String get toolsUploaded => 'Book imported';

  @override
  String get toolsVerifying => 'Verifying files…';

  @override
  String get toolsReorder => 'Move up';

  @override
  String get toolsApplyHelp => 'Changes apply to matching books when the shelf is opened.';

  @override
  String get toolsTitle => 'Title';

  @override
  String get toolsSubtitle => 'Subtitle';

  @override
  String get toolsDescription => 'Description';

  @override
  String get toolsLanguage => 'Language';

  @override
  String get toolsReview => 'Review';

  @override
  String get toolsPageCount => 'Pages';

  @override
  String get toolsDuration => 'Duration (seconds)';

  @override
  String get toolsPublicationDate => 'Publication date';

  @override
  String get toolsReleaseDate => 'Release date';

  @override
  String get toolsAdded => 'Date added';

  @override
  String get toolsModified => 'Last modified';

  @override
  String get toolsFileSize => 'Size (bytes)';

  @override
  String get toolsFormat => 'Format';

  @override
  String get toolsTags => 'Tags';

  @override
  String get toolsCollections => 'Collections';

  @override
  String get toolsSeries => 'Series';

  @override
  String get toolsSeriesPosition => 'Series position';

  @override
  String get toolsAuthor => 'Author';

  @override
  String get toolsNarrator => 'Narrator';

  @override
  String get toolsTranslator => 'Translator';

  @override
  String get toolsIdentifiers => 'Identifier';

  @override
  String get toolsStatus => 'Status';

  @override
  String get toolsRating => 'Rating';

  @override
  String get toolsProgress => 'Progress (0–1)';

  @override
  String get toolsLastRead => 'Last read';

  @override
  String get toolsAlignmentGrade => 'Alignment grade';

  @override
  String get toolsConfidence => 'Confidence (%)';

  @override
  String get toolsSentenceCoverage => 'Sentence coverage (%)';

  @override
  String get toolsAudioCoverage => 'Audio coverage (%)';

  @override
  String get toolsAlignedAt => 'Alignment date';

  @override
  String get toolsEquals => 'Is';

  @override
  String get toolsDiffers => 'Is not';

  @override
  String get toolsContains => 'Contains';

  @override
  String get toolsExcludesText => 'Does not contain';

  @override
  String get toolsStartsWith => 'Starts with';

  @override
  String get toolsEndsWith => 'Ends with';

  @override
  String get toolsGreater => 'Greater than';

  @override
  String get toolsAtLeast => 'At least';

  @override
  String get toolsLess => 'Less than';

  @override
  String get toolsAtMost => 'At most';

  @override
  String get toolsBetween => 'Between';

  @override
  String get toolsBefore => 'Before';

  @override
  String get toolsAfter => 'After';

  @override
  String get toolsIncludes => 'Includes any';

  @override
  String get toolsIncludesAll => 'Includes all';

  @override
  String get toolsExcludes => 'Excludes';

  @override
  String get toolsPresent => 'Has a value';

  @override
  String get toolsAnyOf => 'Is any of';

  @override
  String get toolsNoneOf => 'Is none of';

  @override
  String get toolsScan => 'Scan library';

  @override
  String get toolsStopScan => 'Cancel library scan';

  @override
  String get toolsLogs => 'Server log level';

  @override
  String get toolsNoEntries => 'No entries';

  @override
  String get toolsQueued => 'Queued';

  @override
  String get toolsRunning => 'Running';

  @override
  String get toolsDone => 'Completed';

  @override
  String get toolsPaused => 'Paused';

  @override
  String get toolsError => 'Failed';

  @override
  String get toolsCanceled => 'Canceled';

  @override
  String get toolsManual => 'Manually added books';

  @override
  String get toolsConfirmRule => 'This rule can affect all files in this folder and its subfolders.';

  @override
  String get toolsClearRules => 'Remove filter rules';

  @override
  String get toolsKeep => 'Keep server default';

  @override
  String get fieldReadingStatus => 'Reading status';

  @override
  String get fieldNewReadingStatus => 'New status name';

  @override
  String get actionCreateReadingStatus => 'Create status';

  @override
  String get statusNoStatusesAvailable => 'No reading statuses available';

  @override
  String get operationLoadReadingStatuses => 'Loading reading statuses';

  @override
  String get operationUpdateReadingStatus => 'Updating reading status';

  @override
  String get operationCreateReadingStatus => 'Creating reading status';

  @override
  String get statsInProgress => 'In progress';

  @override
  String get statsFinishedThisYear => 'Finished this year';

  @override
  String get statusNoStatsAvailable => 'No statistics available';

  @override
  String get operationLoadLibraryStats => 'Loading library statistics';

  @override
  String get serverInvitesTitle => 'Invites';

  @override
  String get serverStorageImageCache => 'Image cache';

  @override
  String get serverStorageStaleUploads => 'Stale uploads';

  @override
  String get serverPathAnchor => 'Anchor path';

  @override
  String get serverPathDataDir => 'Current data directory';

  @override
  String get serverPathRewriteFrom => 'From path';

  @override
  String get serverPathRewriteTo => 'To path';

  @override
  String get accountRatingsEmpty => 'No ratings yet';

  @override
  String get actionMergeItems => 'Merge items';

  @override
  String headingMergeItems(int count) {
    return 'Merge $count items';
  }

  @override
  String get statusItemsMerged => 'Items merged';

  @override
  String get toolsBatchTranscode => 'Transcode all books';

  @override
  String toolsBatchTranscodeResult(int enqueued, int skipped) {
    return 'Enqueued: $enqueued · Skipped: $skipped';
  }

  @override
  String get bookAlignment => 'Read-aloud alignment';

  @override
  String get alignmentDecisions => 'Review alignment decisions';

  @override
  String get copyBookInternal => 'Copy to internal storage';

  @override
  String get upgradeBookEpub => 'Upgrade to EPUB 3';

  @override
  String get bookTranscoded => 'Transcoded audio';

  @override
  String get bookFileMissing => 'File unavailable';

  @override
  String get cancelBookAlignment => 'Cancel alignment';

  @override
  String get layoutServerHome => 'Server home and navigation';

  @override
  String get layoutStart => 'Getting started';

  @override
  String get layoutHero => 'Featured books';

  @override
  String get layoutStats => 'Reading statistics';

  @override
  String get layoutReading => 'Currently reading';

  @override
  String get layoutAdd => 'Add section button';

  @override
  String get settingMobileNavigationDrawer => 'Side menu navigation on mobile';

  @override
  String get settingMobileNavigationDrawerDescription =>
      'Use a side menu with custom shelves instead of the bottom navigation bar';

  @override
  String get actionMoveUp => 'Move up';

  @override
  String get actionMoveDown => 'Move down';

  @override
  String get settingExternalCompanionMode => 'Companion metadata (AudioSilo Meta)';

  @override
  String get settingExternalCompanionModeOff => 'Off';

  @override
  String get settingExternalCompanionModeOnDetailOpen => 'Load on detail open';

  @override
  String get settingExternalCompanionModeOnExpand => 'Load when expanded';

  @override
  String get settingExternalCompanionBaseUrl => 'Companion metadata server URL';

  @override
  String get settingExternalCompanionBaseUrlDescription => 'Use a custom audiosilo-meta mirror URL';

  @override
  String get externalCompanionInvalidUrl => 'Enter a valid http or https URL';

  @override
  String get workCompanionSearchTitle => 'Match companion metadata';

  @override
  String get workCompanionChangeMatch => 'Change companion match';

  @override
  String get workCompanionNotThisBook => 'Not this book';

  @override
  String get workCompanionDismissedMessage => 'Companion match dismissed for this book';

  @override
  String get workCompanionNoMatchFound => 'No companion metadata found for this book';

  @override
  String get workCompanionSearchManually => 'Search manually';

  @override
  String get workCompanionSearchNoResults => 'No matching works found';

  @override
  String get workCompanionSearchError => 'Could not search companion metadata';

  @override
  String get settingExternalCompanionPrivacyTitle => 'Enable companion metadata?';

  @override
  String settingExternalCompanionPrivacyMessage(String host) {
    return 'When enabled, yaabsa sends book titles and identifiers to $host. The provider of $host could track your activity and see which books you have depending on when and what books you open.';
  }
}
