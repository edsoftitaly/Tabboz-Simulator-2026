import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Esito {
  final String titolo;
  final String testo;
  final bool brutto;
  const Esito(this.titolo, this.testo, {this.brutto = false});
}

class Azione {
  final String etichetta;
  final String dettaglio;
  final Esito Function() esegui;
  const Azione(this.etichetta, this.dettaglio, this.esegui);
}

class Oggetto {
  final String id;
  final String categoria;
  final String nome;
  final int prezzo;
  final int aura;
  final String battuta;
  const Oggetto(this.id, this.categoria, this.nome, this.prezzo, this.aura,
      this.battuta);
}

const List<Oggetto> catalogo = [

  Oggetto('iphone11', 'telefono', 'iPhone 11 con lo schermo crepato', 0, 0, ''),
  Oggetto('iphone13r', 'telefono', 'iPhone 13 ricondizionato "come nuovo"',
      380, 4, 'Come nuovo. Tranne la batteria all\'81%.'),
  Oggetto('iphone17', 'telefono', 'iPhone 17 Pro Max arancione', 1489, 20,
      'Lo tieni senza cover, così si vede che è arancione. Al primo graffio piangi.'),
  Oggetto('pieghevole', 'telefono', 'Samsung pieghevole', 1900, 8,
      'Lo apri e lo chiudi in classe tipo Motorola del 2004. Nessuno capisce, però fa scena.'),

  Oggetto('mamma', 'scarpe', 'Scarpe scelte da tua madre al Decathlon', 0, -3,
      ''),
  Oggetto('crocs', 'scarpe', 'Crocs con 14 Jibbitz', 55, 2,
      'Modalità sport attivata. Il Jibbitz di Shrek è il pezzo forte.'),
  Oggetto('af1', 'scarpe', 'Air Force 1 bianche immacolate', 120, 7,
      'Se qualcuno te le pesta è guerra.'),
  Oggetto('nb9060', 'scarpe', 'New Balance 9060', 160, 9,
      'Sembrano ortopediche ma costano 160 euro, quindi sono di moda.'),
  Oggetto('tn', 'scarpe', 'Nike TN', 190, 13,
      'Ora le mamme in fila alla posta ti guardano con sospetto. Missione compiuta.'),

  Oggetto('giubbotto', 'giacca', 'Giubbotto scelto da tua madre', 0, -3, ''),
  Oggetto('decathlon', 'giacca', 'Piumino Decathlon da 39 euro', 39, 0,
      'Caldissimo. L\'aura invece è rimasta al freddo.'),
  Oggetto('essentials', 'giacca', 'Felpa Essentials beige', 110, 7,
      'Beige. Come tutti. Ma tu la porti meglio (no).'),
  Oggetto('nuptse', 'giacca', 'The North Face Nuptse nero', 330, 14,
      'Ora a scuola non ti distinguono dagli altri 40 col piumino uguale.'),
  Oggetto('moncler', 'giacca', 'Moncler (forse vero)', 1250, 24,
      'Il logo è un po\' storto, ma nessuno guarda così da vicino.'),

  Oggetto('nulla', 'accessorio', 'Nessuno', 0, 0, ''),
  Oggetto('labubu', 'accessorio', 'Labubu appeso allo zaino', 45, 6,
      'Ce l\'ha anche tua cugina di 9 anni, ma fa niente.'),
  Oggetto('borsello', 'accessorio', 'Borsello Gucci preso su Vinted', 90, 5,
      'Il venditore aveva 4 recensioni. Tutte scritte da lui.'),
  Oggetto('catena', 'accessorio', 'Catena argentata stile trapper', 70, 7,
      'Lascia il segno verde sul collo, ma è street.'),
  Oggetto('airpods', 'accessorio', 'AirPods Pro, uno sempre nell\'orecchio',
      279, 9, 'Ora puoi ignorare i prof in alta fedeltà.'),
];

Oggetto oggetto(String id) =>
    catalogo.firstWhere((o) => o.id == id, orElse: () => catalogo.first);

class Gioco extends ChangeNotifier {
  final Random _rng = Random();
  static final DateTime inizio = DateTime(2026, 9, 14);
  static final DateTime fineScuola = DateTime(2027, 6, 9);
  static const _chiave = 'tabboz2026_salvataggio';

  static const List<String> _nomiPartner = [
    'Giulia', 'Sofia', 'Aurora', 'Ginevra', 'Chanel', 'Asia', 'Nicole',
    'Leonardo', 'Mattia', 'Kevin', 'Diego', 'Gabriel', 'Thomas', 'Alessia',
  ];
  static const _giorni = [
    'Lunedì', 'Martedì', 'Mercoledì', 'Giovedì', 'Venerdì', 'Sabato',
    'Domenica'
  ];
  static const _mesi = [
    'Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno', 'Luglio',
    'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre'
  ];

  String nome = '';
  bool femmina = false;
  int giorno = 0;
  int soldi = 0;
  int auraBase = 0;
  int follower = 0;
  int voti = 0;
  int energia = 0;
  int batteria = 0;
  int brainrot = 0;
  int note = 0;
  int notePaghetta = 0;
  String? partner;
  int situ = 0;
  bool fidanzati = false;
  bool haSvapo = false;
  bool haMonopattino = false;
  int caricaMonopattino = 0;
  bool casco = false;
  bool targa = false;
  bool scuolaFatta = false;
  double coin = 0;
  double prezzoCoin = 0.0042;
  Map<String, String> equip = {};
  List<String> diario = [];
  bool finito = false;
  String finale = '';

  Gioco() {
    _predefiniti();
  }

  void _predefiniti() {
    nome = '';
    femmina = false;
    giorno = 0;
    soldi = 50;
    auraBase = 12;
    follower = 37;
    voti = 60;
    energia = 100;
    batteria = 80;
    brainrot = 25;
    note = 0;
    notePaghetta = 0;
    partner = null;
    situ = 0;
    fidanzati = false;
    haSvapo = false;
    haMonopattino = false;
    caricaMonopattino = 0;
    casco = false;
    targa = false;
    scuolaFatta = false;
    coin = 0;
    prezzoCoin = 0.0042;
    equip = {
      'telefono': 'iphone11',
      'scarpe': 'mamma',
      'giacca': 'giubbotto',
      'accessorio': 'nulla',
    };
    diario = [];
    finito = false;
    finale = '';
  }


  String get o => femmina ? 'a' : 'o';
  String get oo => femmina ? 'A' : 'O';

  DateTime get oggi =>
      DateTime(inizio.year, inizio.month, inizio.day + giorno);

  bool get weekend => oggi.weekday >= DateTime.saturday;

  bool get vacanze =>
      (oggi.month == 12 && oggi.day >= 23) ||
      (oggi.month == 1 && oggi.day <= 6);

  bool get scuolaChiusa => weekend || vacanze;

  String get nomeGiorno => _giorni[oggi.weekday - 1];

  String get dataEstesa =>
      '$nomeGiorno ${oggi.day} ${_mesi[oggi.month - 1]} ${oggi.year}';

  int get auraOggetti =>
      equip.values.fold<int>(0, (s, id) => s + oggetto(id).aura);

  int get aura => _c(auraBase +
      auraOggetti +
      (haSvapo ? 3 : 0) +
      (haMonopattino ? 3 : 0) +
      (fidanzati ? 6 : 0));

  int get valoreCoin => (coin * prezzoCoin).round();

  String get rango {
    final p = aura + (log(follower + 1) / ln10 * 8).round();
    if (p < 15) return 'Sfigat$o cosmic$o';
    if (p < 30) return 'NPC';
    if (p < 45) return 'Normie';
    if (p < 60) return 'Maranza in prova';
    if (p < 75) return 'Tabbozz$o certificat$o';
    if (p < 90) return 'Main character';
    if (p < 110) return 'Influencer di quartiere';
    return 'Sigma assolut$o';
  }

  String get statoSitu {
    if (partner == null) return 'Single (by choice, dice)';
    if (fidanzati) return 'Ufficiale con $partner ($situ%)';
    return 'Situationship con $partner ($situ%)';
  }

  String get statoMonopattino {
    if (!haMonopattino) return 'A piedi, come un boomer';
    final extra = [if (!casco) 'senza casco', if (!targa) 'senza targhino'];
    return 'Elettrico, carica $caricaMonopattino%'
        '${extra.isEmpty ? '' : ' (${extra.join(', ')})'}';
  }

  int _c(int v) => v.clamp(0, 100).toInt();
  T _pick<T>(List<T> l) => l[_rng.nextInt(l.length)];
  bool _p(double prob) => _rng.nextDouble() < prob;
  int _r(int min, int max) => min + _rng.nextInt(max - min + 1);

  Esito? _blocco(int energiaServe,
      {bool scuola = false, int soldiServono = 0, int batteriaServe = 0}) {
    if (finito) {
      return const Esito('Game over',
          'La partita è finita. Dal menu Start puoi iniziarne una nuova.',
          brutto: true);
    }
    if (scuola && scuolaChiusa) {
      return Esito('Scuola chiusa',
          'È $nomeGiorno${vacanze ? ' e sei in vacanza' : ''}. La scuola è chiusa. Il registro elettronico invece no, quello non dorme mai.');
    }
    if (scuola && scuolaFatta) {
      return const Esito('Basta scuola',
          'Per oggi hai già dato. Non esageriamo con la cultura.');
    }
    if (energia < energiaServe) {
      return const Esito('Sei cotto',
          'Social battery scarica. Vai a dormire, domani è un altro giorno (e un altro drop).',
          brutto: true);
    }
    if (soldi < soldiServono) {
      return Esito('Sei al verde',
          'Ti servono $soldiServono €, ne hai $soldi. Chiedi a mamma o vai a fare il rider.',
          brutto: true);
    }
    if (batteria < batteriaServe) {
      return const Esito('Telefono al 2%',
          'Batteria quasi morta. Senza telefono non esisti: mettilo in carica.',
          brutto: true);
    }
    return null;
  }

  void _scrivi(String s) {
    diario.insert(0, '${oggi.day}/${oggi.month}: $s');
    if (diario.length > 40) diario.removeRange(40, diario.length);
  }

  void _nota() {
    note++;
    notePaghetta++;
  }


  Esito esegui(Azione a) {
    final e = a.esegui();
    _scrivi('${e.titolo}. ${e.testo}');
    final fine = _controllaFine();
    notifyListeners();
    salva();
    if (fine) {
      return Esito('Fine', '${e.testo}\n\n$finale', brutto: true);
    }
    return e;
  }

  bool _controllaFine() {
    if (finito) return false;
    if (voti <= 0) {
      finito = true;
      finale =
          'BOCCIAT$oo. Il consiglio di classe ha deciso all\'unanimità, pure il prof di religione. '
          'Rango finale: $rango, $follower follower, aura $aura.';
      return true;
    }
    if (!oggi.isBefore(fineScuola)) {
      finito = true;
      if (voti >= 55) {
        finale =
            'Fine dell\'anno scolastico: PROMOSS$oo con un profitto del $voti%. '
            'Estate a Gallipoli con la compa, storie ogni 4 minuti. '
            'Rango finale: $rango, $follower follower, aura $aura.';
      } else {
        finale =
            'Fine dell\'anno: debito formativo in tre materie. Estate sui libri mentre gli altri postano dalla spiaggia. '
            'Rango finale: $rango, $follower follower, aura $aura.';
      }
      return true;
    }
    return false;
  }

  void nuovaPartita(String n, bool f) {
    _predefiniti();
    final pulito = n.trim();
    nome = pulito.isEmpty
        ? (f ? 'Chanel' : 'Kevin')
        : (pulito.length > 20 ? pulito.substring(0, 20) : pulito);
    femmina = f;
    _scrivi('Benvenut$o, $nome. Primo giorno di scuola. Hai 50 €, un iPhone crepato e tanta voglia di aura.');
    notifyListeners();
    salva();
  }

  void reset() {
    _predefiniti();
    notifyListeners();
    salva();
  }


  List<Azione> azioniScuola() => [
        Azione('Segui la lezione', 'Voti su, aura giù. Energia -20', () {
          final b = _blocco(20, scuola: true);
          if (b != null) return b;
          energia -= 20;
          scuolaFatta = true;
          voti = _c(voti + (brainrot > 60 ? 2 : 5));
          auraBase = _c(auraBase - 1);
          return Esito(
              'Lezione',
              _pick([
                    'Hai seguito tutta l\'ora di storia. Hai scoperto che la Prima Guerra Mondiale non l\'ha iniziata uno streamer.',
                    'Il prof di matematica ti ha chiamat$o alla lavagna. Hai risposto giusto e la classe ti guarda come un traditore.',
                    'Hai preso appunti. A mano. Su carta. Ti hanno fatto una foto per la storia "specie rara".',
                    'Lezione di educazione civica sui social. Il prof ha 0 follower e tantissime opinioni.',
                  ]) +
                  (brainrot > 60
                      ? '\n\nCol brainrot che ti ritrovi però ti sei ricordat$o solo metà roba.'
                      : ''));
        }),
        Azione('Compito con ChatGPT', 'Voti su, se non ti beccano. Energia -10',
            () {
          final b = _blocco(10, scuola: true);
          if (b != null) return b;
          energia -= 10;
          scuolaFatta = true;
          if (_p(0.3)) {
            voti = _c(voti - 7);
            _nota();
            return Esito(
                'Beccat$o!',
                'Hai consegnato il tema con scritto "Certo! Ecco un tema dettagliato:" in cima. '
                    'Nota disciplinare e voto da dimenticare.',
                brutto: true);
          }
          voti = _c(voti + 6);
          brainrot = _c(brainrot + 3);
          return Esito('Compito',
              'ChatGPT ti ha scritto un tema perfetto. Il prof ha detto "si vede che ti sei impegnat$o". Non ti sei impegnat$o.');
        }),
        Azione('TikTok in classe',
            'Follower su, rischio nota. Energia -10, batteria -10', () {
          final b = _blocco(10, scuola: true, batteriaServe: 10);
          if (b != null) return b;
          energia -= 10;
          batteria -= 10;
          scuolaFatta = true;
          final f = _r(20, 80) + aura * 3;
          follower += f;
          auraBase = _c(auraBase + 2);
          if (_p(0.4)) {
            _nota();
            voti = _c(voti - 3);
            return Esito(
                'Nota!',
                'Hai ballato il trend del momento sul banco. +$f follower, ma la prof di italiano '
                    'ti ha sequestrato il telefono fino alla campanella e ti ha messo una nota.',
                brutto: true);
          }
          return Esito('Contenuto',
              'Trend ballato in fondo all\'aula mentre la prof spiegava Leopardi. +$f follower. Leopardi avrebbe capito.');
        }),
        Azione('Fai filone', 'Niente scuola oggi. Aura su, voti giù', () {
          final b = _blocco(0, scuola: true);
          if (b != null) return b;
          scuolaFatta = true;
          voti = _c(voti - 5);
          auraBase = _c(auraBase + 3);
          if (_p(0.35)) {
            _nota();
            return const Esito(
                'Registro elettronico',
                'Hai fatto filone al parco. La notifica dell\'assenza è arrivata a tua madre prima che tu arrivassi al parco.',
                brutto: true);
          }
          return const Esito('Filone',
              'Mattinata al parco con la compa a giudicare le scarpe dei passanti. Giustificazione firmata da "tua madre" (tu).');
        }),
        if (oggi.weekday == DateTime.friday && !scuolaChiusa)
          Azione('Sciopero del venerdì', 'Corteo, cori e storie IG', () {
            final b = _blocco(20, scuola: true);
            if (b != null) return b;
            energia -= 20;
            scuolaFatta = true;
            voti = _c(voti - 2);
            auraBase = _c(auraBase + 2);
            final f = _r(10, 60);
            follower += f;
            return Esito('Corteo',
                'Sei andat$o al corteo. Non hai capito benissimo per cosa, ma le storie sono venute benissimo. +$f follower.');
          }),
      ];


  List<Azione> azioniTelefono() => [
        Azione('Posta un TikTok', 'Batteria -15, energia -10', () {
          final b = _blocco(10, batteriaServe: 15);
          if (b != null) return b;
          batteria -= 15;
          energia -= 10;
          if (_p(0.08)) {
            final persi = (follower * 0.1).round();
            follower = max(0, follower - persi);
            return Esito(
                'Shadowban',
                'L\'algoritmo ha deciso che il tuo video era "contenuto di basso valore". -$persi follower. Ha ragione, ma fa male lo stesso.',
                brutto: true);
          }
          var f = _r(5, 40) + aura * 2 + follower ~/ 50;
          if (_p(0.07)) {
            f *= 25;
            follower += f;
            auraBase = _c(auraBase + 5);
            return Esito('VIRALE!',
                'Il tuo video è esploso: +$f follower. Tua zia l\'ha condiviso su Facebook con scritto "che bravo il nipote". È finita.');
          }
          follower += f;
          return Esito(
              'TikTok',
              '${_pick([
                    'POV: tu che entri in classe dopo il weekend.',
                    'Lip sync su un audio trap con la faccia seria.',
                    'Get ready with me per andare a scuola (in tuta).',
                    'Storytime: la volta che il prof mi ha beccato. Durata 4 minuti, parte interessante 3 secondi.',
                  ])} +$f follower.');
        }),
        Azione('Live chiedendo regali', 'Soldi forse, dignità no. Batteria -25',
            () {
          final b = _blocco(15, batteriaServe: 25);
          if (b != null) return b;
          batteria -= 25;
          energia -= 15;
          final s = _r(0, 18);
          soldi += s;
          auraBase = _c(auraBase - 3);
          follower += _r(0, 30);
          return Esito(
              'Live',
              s == 0
                  ? 'Due ore di live a dire "grazie per la rosa". Le rose erano finte. 0 €.'
                  : 'Due ore di live a dire "grazie per il leone". Incasso: $s €. Il cringe invece è gratis.');
        }),
        Azione('Storia IG con canzone trap', 'Batteria -5, energia -5', () {
          final b = _blocco(5, batteriaServe: 5);
          if (b != null) return b;
          batteria -= 5;
          energia -= 5;
          auraBase = _c(auraBase + 1);
          final f = _r(2, 15);
          follower += f;
          return Esito('Storia',
              'Foto delle scarpe in ascensore con 15 secondi di trap. Visualizzata da 43 persone, tra cui tua madre. +$f follower.');
        }),
        Azione('Doomscrolling di 3 ore', 'Rilassante. Brainrot +12', () {
          final b = _blocco(5, batteriaServe: 30);
          if (b != null) return b;
          batteria -= 30;
          energia -= 5;
          brainrot = _c(brainrot + 12);
          voti = _c(voti - 1);
          return Esito(
              'Brainrot',
              'Tre ore di video di 8 secondi. Sai tutto su un tizio che apre scatole, '
                  'non ricordi cosa c\'era per compito. Brainrot al $brainrot%.');
        }),
        Azione('Ricarica il telefono', 'Batteria al 100%', () {
          if (finito) return _blocco(0)!;
          batteria = 100;
          return const Esito(
              'Ricarica', 'Telefono al 100%. Durerà circa quaranta minuti.');
        }),
      ];


  List<Azione> azioniCompagnia() => [
        Azione('Bubble tea in centro', '6 €, energia -10', () {
          final b = _blocco(10, soldiServono: 6);
          if (b != null) return b;
          soldi -= 6;
          energia -= 10;
          auraBase = _c(auraBase + 2);
          return const Esito('Bubble tea',
              'Bubble tea al mango con le palline che scoppiano. Foto, storia, e poi l\'hai lasciato a metà.');
        }),
        Azione('Sushi all you can eat', '25 €, energia -15', () {
          final b = _blocco(15, soldiServono: 25);
          if (b != null) return b;
          soldi -= 25;
          energia -= 15;
          auraBase = _c(auraBase + 2);
          return const Esito('Sushi',
              'Hai ordinato 14 uramaki fritti, 3 piatti di edamame e un gelato mochi. Ti senti male, ma è un male di gruppo.');
        }),
        Azione('Padel con gli amici', '15 € il campo, energia -25', () {
          final b = _blocco(25, soldiServono: 15);
          if (b != null) return b;
          soldi -= 15;
          energia -= 25;
          auraBase = _c(auraBase + 3);
          return const Esito('Padel',
              'Non sai bene le regole, ma hai la racchetta da 200 euro di tuo padre e il completino giusto. Basta quello.');
        }),
        Azione('Concerto trap al palazzetto', '55 €, energia -40', () {
          final b = _blocco(40, soldiServono: 55);
          if (b != null) return b;
          soldi -= 55;
          energia -= 40;
          auraBase = _c(auraBase + 7);
          final f = _r(30, 120);
          follower += f;
          return Esito('Concerto',
              'Hai visto tutto il concerto dallo schermo del telefono. Il trapper ha cantato 20 minuti, il resto era basi. +$f follower per le storie.');
        }),
        Azione('Serata in disco', '30 € con la lista, energia -35', () {
          final b = _blocco(35, soldiServono: 30);
          if (b != null) return b;
          soldi -= 30;
          energia -= 35;
          auraBase = _c(auraBase + 5);
          var testo =
              'Sei entrat$o grazie alla lista di un PR che ti scrive ogni venerdì alle 16. Reggaeton, braccialetto, foto col flash.';
          if (partner == null && _p(0.25 + aura / 300)) {
            partner = _pick(_nomiPartner);
            situ = 35;
            testo +=
                '\n\nHai conosciuto $partner. Vi siete seguiti su IG. È l\'inizio di una situationship.';
          } else if (partner != null) {
            situ = _c(situ + 5);
          }
          return Esito('Disco', testo);
        }),
      ];


  List<Azione> azioniMonopattino() => [
        if (!haMonopattino)
          Azione('Compra monopattino elettrico', '349 €', () {
            final b = _blocco(0, soldiServono: 349);
            if (b != null) return b;
            soldi -= 349;
            haMonopattino = true;
            caricaMonopattino = 100;
            return const Esito('Monopattino',
                'Monopattino elettrico nuovo. Ora puoi sfrecciare sul marciapiede tra le vecchiette come un cavaliere moderno.');
          }),
        if (haMonopattino)
          Azione('Giro in piazza', 'Carica -25, energia -10. Occhio ai vigili',
              () {
            final b = _blocco(10);
            if (b != null) return b;
            if (caricaMonopattino < 25) {
              return const Esito('Scarico',
                  'Il monopattino è scarico. Hai fatto 200 metri a spinta. Zero aura.',
                  brutto: true);
            }
            caricaMonopattino -= 25;
            energia -= 10;
            if ((!casco || !targa) && _p(0.35)) {
              final multa = (!targa ? 100 : 0) + (!casco ? 50 : 0);
              soldi -= multa;
              return Esito(
                  'Vigili!',
                  'Ti hanno fermat$o i vigili: ${!casco ? 'niente casco' : ''}${!casco && !targa ? ' e ' : ''}${!targa ? 'niente targhino' : ''}. '
                      'Multa da $multa €. Il vigile ti ha chiamat$o "giovanotto" con tono di disprezzo.',
                  brutto: true);
            }
            auraBase = _c(auraBase + 4);
            final f = _r(5, 25);
            follower += f;
            return Esito('Giro',
                'Tre giri della piazza a 25 all\'ora con le AirPods a palla. Leggenda di quartiere. +$f follower.');
          }),
        if (haMonopattino)
          Azione('Ricarica monopattino', 'In camera, gratis (paga papà)', () {
            if (finito) return _blocco(0)!;
            caricaMonopattino = 100;
            return const Esito('Ricarica',
                'Monopattino al 100%. Tuo padre ha visto la bolletta e ha chiesto chi ha attaccato "il frigorifero in camera".');
          }),
        if (!casco)
          Azione('Compra il casco', '35 € (obbligatorio, purtroppo)', () {
            final b = _blocco(0, soldiServono: 35);
            if (b != null) return b;
            soldi -= 35;
            casco = true;
            auraBase = _c(auraBase - 2);
            return const Esito('Casco',
                'Ora sei in regola. Peccato per la piega: sembra che tu abbia dormito su un lato.');
          }),
        if (!targa)
          Azione('Compra il targhino', '12 €', () {
            final b = _blocco(0, soldiServono: 12);
            if (b != null) return b;
            soldi -= 12;
            targa = true;
            return const Esito('Targhino',
                'Il tuo monopattino ha la targa. Burocrazia vibes. Ti senti un po\' più adulto e un po\' più triste.');
          }),
      ];


  List<Azione> azioniSitu() {
    if (partner == null) {
      return [
        Azione('Rispondi alle storie con le fiammelle', 'Energia -5', () {
          final b = _blocco(5);
          if (b != null) return b;
          energia -= 5;
          if (_p(0.15 + aura / 200)) {
            partner = _pick(_nomiPartner);
            situ = 30;
            return Esito('Ha risposto!',
                '$partner ti ha risposto "ahah". È l\'inizio di qualcosa. O di niente. Benvenut$o nella situationship.');
          }
          return const Esito(
              'Visualizzato', 'Visualizzato alle 16:02. Nessuna risposta. Classic.',
              brutto: true);
        }),
        Azione('Scrivi "wyd" alle 23:47', 'Energia -5', () {
          final b = _blocco(5);
          if (b != null) return b;
          energia -= 5;
          if (_p(0.2 + aura / 250)) {
            partner = _pick(_nomiPartner);
            situ = 25;
            return Esito('wyd',
                '$partner ha risposto "niente tu?". Avete parlato fino alle 3 di cose a caso. Domani a scuola sarai uno zombie, ma ne è valsa la pena.');
          }
          return const Esito('wyd',
              'Ti ha risposto "dormivo". Erano le 23:48.',
              brutto: true);
        }),
        Azione('Chiedi a ChatGPT come rimorchiare', 'Brainrot +5', () {
          if (finito) return _blocco(0)!;
          brainrot = _c(brainrot + 5);
          return const Esito('Consiglio',
              'Ti ha consigliato di "essere te stesso e comunicare apertamente". Grazie, molto utile, ciao.');
        }),
      ];
    }
    final n = partner!;
    return [
      Azione('Manda un vocale di 4 minuti', 'Energia -5', () {
        final b = _blocco(5);
        if (b != null) return b;
        energia -= 5;
        if (_p(0.6)) {
          situ = _c(situ + 8);
          return Esito('Vocale',
              '$n l\'ha ascoltato a velocità 2x e ti ha risposto con un altro vocale. È amore (o almeno è audio).');
        }
        situ = _c(situ - 5);
        return Esito('Vocale',
            '$n ha risposto "non posso ascoltare ora". Non lo ascolterà mai.',
            brutto: true);
      }),
      Azione('Brunch con foto al cibo', '22 €, energia -15', () {
        final b = _blocco(15, soldiServono: 22);
        if (b != null) return b;
        soldi -= 22;
        energia -= 15;
        situ = _c(situ + 12);
        return Esito('Brunch',
            'Pancake, avocado toast e cappuccino d\'avena. Il cibo era freddo dopo 15 minuti di foto. $n era content${_pick(['o', 'a'])} lo stesso.');
      }),
      Azione('Lascia il visualizzato', 'Per sembrare misterios$o', () {
        if (finito) return _blocco(0)!;
        situ = _c(situ - 10);
        auraBase = _c(auraBase + 2);
        if (situ <= 0) {
          partner = null;
          fidanzati = false;
          return Esito('Fine',
              'Visualizzato di troppo. $n ti ha smesso di seguire. Strategia geniale.',
              brutto: true);
        }
        return Esito('Mistero',
            'Hai lasciato $n sul visualizzato 6 ore. Ti senti un villain di serie Netflix.');
      }),
      if (!fidanzati)
        Azione('Chiedi "ma noi cosa siamo?"', 'Il momento della verità', () {
          if (finito) return _blocco(0)!;
          if (situ >= 70) {
            fidanzati = true;
            final f = _r(40, 150);
            follower += f;
            return Esito('Ufficiale!',
                'Ufficiali! Foto di coppia in story con il cuoricino e la canzone di Lazza. +$f follower e un\'aura da coppia.');
          }
          if (_p(0.5)) {
            partner = null;
            situ = 0;
            return Esito(
                'Ghostat$o',
                '$n ha risposto "non sto cercando niente di serio ora" ed è sparit$o. Domanda troppo presto.',
                brutto: true);
          }
          situ = _c(situ - 10);
          return Esito('Boh',
              '$n ha risposto "vediamo dai". Il "vediamo dai" non ha mai portato a niente nella storia dell\'umanità.',
              brutto: true);
        }),
      if (fidanzati)
        Azione('Post di coppia su IG', 'Batteria -10', () {
          final b = _blocco(0, batteriaServe: 10);
          if (b != null) return b;
          batteria -= 10;
          situ = _c(situ + 6);
          final f = _r(10, 50);
          follower += f;
          return Esito('Coppia goals',
              'Carosello di 9 foto con didascalia "tu" e una lunetta. +$f follower. Tre amici hanno commentato "ma chi siete".');
        }),
      Azione('Ghosta $n', 'Sparisci senza spiegazioni', () {
        if (finito) return _blocco(0)!;
        partner = null;
        situ = 0;
        fidanzati = false;
        auraBase = _c(auraBase - 2);
        return Esito('Ghosting',
            'Hai ghostato $n. Red flag certificata. Il gruppo delle sue amiche ora ti odia in modo coordinato.');
      }),
    ];
  }


  List<Azione> azioniLavoro() => [
        Azione('Rider col monopattino', '+28 €, energia -35, carica -30', () {
          final b = _blocco(35);
          if (b != null) return b;
          if (!haMonopattino) {
            return const Esito('Niente mezzo',
                'Senza monopattino il rider lo fai a piedi. Il cliente ha avuto la pizza fredda e ti ha dato una stella.',
                brutto: true);
          }
          if (caricaMonopattino < 30) {
            return const Esito('Scarico', 'Il monopattino è scarico. Ricaricalo prima.',
                brutto: true);
          }
          energia -= 35;
          caricaMonopattino -= 30;
          soldi += 28;
          return const Esito('Consegne',
              'Sei consegne in tre ore sotto la pioggia. Mancia totale: 50 centesimi e un "grazie capo". +28 €.');
        }),
        Azione('Volantinaggio', '+15 €, energia -25', () {
          final b = _blocco(25);
          if (b != null) return b;
          energia -= 25;
          soldi += 15;
          auraBase = _c(auraBase - 1);
          return const Esito('Volantini',
              'Hai distribuito 400 volantini di una pizzeria. 300 li hai messi in un cestino, ma non dirlo a nessuno. +15 €.');
        }),
        Azione('Coaching di Fortnite a un dodicenne', '+20 €, energia -15', () {
          final b = _blocco(15);
          if (b != null) return b;
          energia -= 15;
          soldi += 20;
          return const Esito('Coaching',
              'Il tuo allievo ti ha battuto tre volte. Ti ha pagato lo stesso, con la carta di sua madre. +20 €.');
        }),
        Azione('Vendi vestiti su Vinted', '+? €, energia -10', () {
          final b = _blocco(10);
          if (b != null) return b;
          energia -= 10;
          final s = _r(5, 35);
          soldi += s;
          return Esito('Vinted',
              'Hai venduto una felpa che non mettevi dal 2024. Uno ha provato a pagarti 2 euro "perché è usata". Alla fine +$s €.');
        }),
        Azione('Stage gratis "per fare esperienza"', '0 €, energia -40', () {
          final b = _blocco(40);
          if (b != null) return b;
          energia -= 40;
          auraBase = _c(auraBase - 2);
          voti = _c(voti + 2);
          return const Esito('Stage',
              'Otto ore di fotocopie. Compenso: un badge su LinkedIn e un "ci aggiorniamo". Però conta come PCTO.');
        }),
      ];


  List<Azione> azioniFamiglia() => [
        Azione('Chiedi soldi a mamma', 'Dipende dalle note sul registro', () {
          final b = _blocco(5);
          if (b != null) return b;
          energia -= 5;
          final prob = 0.6 - notePaghetta * 0.15 + (voti - 60) / 200;
          if (_p(prob)) {
            final s = _r(10, 30);
            soldi += s;
            return Esito('Mamma',
                'Ti ha dato $s € dicendo "non spenderli in schifezze". Li spenderai in schifezze.');
          }
          return Esito(
              'Predica',
              _pick([
                '"Quando avevo la tua età io lavoravo già." No soldi, ma un racconto di 20 minuti sulla fabbrica del nonno.',
                '"Ho visto le note sul registro." Fine della conversazione.',
                '"I soldi non crescono sugli alberi." Hai provato a spiegare le crypto. Errore.',
              ]),
              brutto: true);
        }),
        Azione('Chiedi a papà l\'iPhone nuovo', 'Probabilità: bassa. Molto.', () {
          final b = _blocco(5);
          if (b != null) return b;
          energia -= 5;
          if (equip['telefono'] == 'iphone17') {
            return const Esito(
                'Papà', '"Ma ce l\'hai già!" Effettivamente sì.');
          }
          if (_p(0.04)) {
            equip['telefono'] = 'iphone17';
            return const Esito('MIRACOLO',
                'Ha detto sì. Ha detto davvero sì. iPhone 17 Pro Max arancione. Controlla di non stare sognando.');
          }
          return Esito(
              'Papà',
              _pick([
                '"Quando avevo la tua età avevo un Nokia 3310 e stavo benissimo."',
                '"Quello che hai funziona ancora." Lo schermo è crepato in 11 punti.',
                '"Ne parliamo a Natale." Lo dice da tre Natali.',
              ]),
              brutto: true);
        }),
        Azione('Spiega WhatsApp ai nonni', '+10 €, energia -15', () {
          final b = _blocco(15);
          if (b != null) return b;
          energia -= 15;
          soldi += 10;
          return const Esito('Nonni',
              'Hai spiegato per la quarta volta come si manda una foto. La nonna ti ha dato 10 € e due chili di polpette. Hai fatto bene.');
        }),
        Azione('Svuota la lavastoviglie', '+5 €, aura -1', () {
          final b = _blocco(10);
          if (b != null) return b;
          energia -= 10;
          soldi += 5;
          auraBase = _c(auraBase - 1);
          return const Esito('Lavori di casa',
              'Hai svuotato la lavastoviglie. Tua madre ha fatto una storia per celebrare l\'evento.');
        }),
      ];


  List<Azione> azioniNegozi() {
    final lista = <Azione>[];
    for (final ogg in catalogo.where((x) => x.prezzo > 0)) {
      final ceLhai = equip[ogg.categoria] == ogg.id;
      lista.add(Azione(
          ogg.nome,
          '${ogg.prezzo} € | aura ${ogg.aura >= 0 ? '+' : ''}${ogg.aura}${ceLhai ? ' | CE L\'HAI' : ''}',
          () {
        if (equip[ogg.categoria] == ogg.id) {
          return const Esito('Ce l\'hai già', 'Ce l\'hai già. Comprarne due è da collezionisti, e tu non lo sei.');
        }
        final b = _blocco(0, soldiServono: ogg.prezzo);
        if (b != null) return b;
        if (ogg.id == 'labubu' && _p(0.4)) {
          return const Esito('Sold out',
              'Sold out in 4 secondi. Riprova al prossimo drop alle 3 di notte.',
              brutto: true);
        }
        soldi -= ogg.prezzo;
        equip[ogg.categoria] = ogg.id;
        return Esito('Acquisto', '${ogg.nome}. ${ogg.battuta}');
      }));
    }
    if (!haSvapo) {
      lista.add(Azione('Svapo usa e getta gusto Blue Razz Ice', '12 € | aura +3',
          () {
        final b = _blocco(0, soldiServono: 12);
        if (b != null) return b;
        soldi -= 12;
        haSvapo = true;
        return const Esito('Svapo',
            'Ora fai le nuvolette blu al gusto puffo. Nascondilo bene: tua madre ha un radar.');
      }));
    }
    return lista;
  }


  List<Azione> azioniCrypto() => [
        Azione('Compra 50 € di \$SKIBIDI', 'Memecoin. Cosa potrebbe andare storto?',
            () {
          final b = _blocco(0, soldiServono: 50);
          if (b != null) return b;
          soldi -= 50;
          coin += 50 / prezzoCoin;
          return const Esito('To the moon',
              'Hai comprato \$SKIBIDI. Il fondatore è un tizio con l\'avatar di una scimmia che risponde solo con le emoji del razzo. Garanzia di serietà.');
        }),
        if (coin > 0)
          Azione('Vendi tutto', 'Valore attuale: $valoreCoin €', () {
            if (finito) return _blocco(0)!;
            final v = valoreCoin;
            soldi += v;
            coin = 0;
            return Esito(
                'Venduto',
                v >= 50
                    ? 'Hai incassato $v €. Ora spieghi a tutti a cena cos\'è la blockchain. Nessuno te l\'ha chiesto.'
                    : 'Hai incassato $v €. "Era un investimento a lungo termine", dici. Era tre giorni fa.',
                brutto: v < 50);
          }),
      ];


  Esito dormi() {
    if (finito) return Esito('Game over', finale, brutto: true);
    final r = <String>[];
    var brutto = false;
    if (!scuolaChiusa && !scuolaFatta) {
      voti = _c(voti - 4);
      r.add('Oggi non sei andat$o a scuola e neanche hai fatto filone con stile: assenza sul registro elettronico.');
      if (_p(0.3)) {
        _nota();
        r.add('Ti è arrivata pure una nota. Tua madre ha già letto la notifica.');
      }
      brutto = true;
    }

    giorno++;
    scuolaFatta = false;
    energia = 100;
    batteria = _c(batteria - 10);
    brainrot = _c(brainrot - 2);
    if (haMonopattino) caricaMonopattino = _c(caricaMonopattino - 5);

    // $SKIBIDI
    prezzoCoin *= 0.6 + _rng.nextDouble() * 0.85;
    if (_p(0.03)) {
      if (coin > 0) {
        r.add('Il fondatore di \$SKIBIDI è sparito con la cassa. Rugpull: le tue monete valgono zero. Domani esce \$SKIBIDI 2.');
        brutto = true;
      }
      coin = 0;
      prezzoCoin = 0.0042;
    } else if (_p(0.04)) {
      prezzoCoin *= 6;
      if (coin > 0) r.add('\$SKIBIDI è andata to the moon! Ora vale $valoreCoin €. Vendi o tieni?');
    }
    if (prezzoCoin < 0.0000001) prezzoCoin = 0.0000001;

    // Situationship
    if (partner != null) {
      situ -= fidanzati ? 2 : 4;
      if (situ <= 0) {
        r.add('$partner ti ha ghostat$o. Ultimo accesso: ieri sera. Da allora, il silenzio.');
        partner = null;
        fidanzati = false;
        situ = 0;
        brutto = true;
      }
    }

    // Paghetta della domenica
    if (oggi.weekday == DateTime.sunday) {
      final pag = max(0, 30 - notePaghetta * 10);
      soldi += pag;
      r.add(pag > 0
          ? 'È domenica: paghetta di $pag €${notePaghetta > 0 ? ' (tagliata per le note sul registro)' : ''}.'
          : 'Niente paghetta questa settimana: troppe note. Discorso sui soldi che non crescono sugli alberi incluso.');
      notePaghetta = 0;
    }

    // Feste
    if (oggi.month == 12 && oggi.day == 25) {
      soldi += 80;
      r.add('È Natale! I parenti ti hanno regalato 80 € e un maglione con le renne. Lo metterai solo per la foto.');
    }

    // Evento casuale
    if (_p(0.45)) {
      final ev = _eventoCasuale();
      r.add(ev.testo);
      if (ev.brutto) brutto = true;
    }

    final fine = _controllaFine();
    final testo = [
      'Ti svegli: $dataEstesa.',
      ...r,
      if (fine) finale,
    ].join('\n\n');
    _scrivi(r.isEmpty ? 'Nuovo giorno.' : r.join(' '));
    notifyListeners();
    salva();
    return Esito(fine ? 'Fine' : 'Nuovo giorno', testo, brutto: brutto || fine);
  }

  Esito _eventoCasuale() {
    final eventi = <Esito Function()>[
      () {
        voti = _c(voti - 4);
        return const Esito('', 'Interrogazione a sorpresa di storia. Hai risposto "raga, ci sta". Il prof non era d\'accordo.',
            brutto: true);
      },
      () {
        auraBase = _c(auraBase - 6);
        return const Esito('', 'È riemerso un tuo video del 2023 in cui ballavi con la canzone di Shrek. Cringe di livello nazionale.',
            brutto: true);
      },
      () {
        final f = _r(200, 900);
        follower += f;
        auraBase = _c(auraBase + 3);
        return Esito('', 'Sei finit$o per sbaglio nel video di un creator famoso mentre passavi in monopattino. +$f follower.');
      },
      () {
        batteria = _c(batteria - 30);
        return const Esito('', 'Aggiornamento iOS nella notte. Novità: la batteria dura la metà e l\'icona della fotocamera ha cambiato colore.',
            brutto: true);
      },
      () {
        if (haSvapo) {
          haSvapo = false;
          return const Esito('', 'Tua madre ha trovato lo svapo nello zaino. Sequestrato, più un sermone di 40 minuti sui polmoni dello zio Franco.',
              brutto: true);
        }
        soldi += 50;
        return const Esito('', 'La nonna ti ha infilato 50 € in tasca "per i tuoi studi". Shh, non dirlo a mamma.');
      },
      () {
        final persi = (follower * 0.1).round();
        follower = max(0, follower - persi);
        return Esito('', 'Shadowban improvviso: -$persi follower. Hai scritto "unfollow chi non mette like" in una storia. Hanno eseguito.',
            brutto: true);
      },
      () {
        if (soldi < 15) {
          return const Esito('', 'Il barbiere ti ha detto che il mullet costa 15 €. Non li hai. Resti col taglio di tua madre.',
              brutto: true);
        }
        soldi -= 15;
        auraBase = _c(auraBase + 5);
        return Esito('', 'Sfumatura alta e mullet dal barbiere sotto casa. -15 €, ma sei pront$o per la guerra.');
      },
      () {
        energia = _c(energia - 15);
        return const Esito('', 'Il gruppo WhatsApp della classe ha 847 messaggi non letti. Sono tutti sticker e un vocale di 7 minuti.',
            brutto: true);
      },
      () {
        if (haMonopattino) {
          haMonopattino = false;
          caricaMonopattino = 0;
          return const Esito('', 'Ti hanno rubato il monopattino davanti a scuola. C\'era il lucchetto. Hanno rubato anche il lucchetto.',
              brutto: true);
        }
        soldi += 5;
        return const Esito('', 'Hai trovato 5 € per terra. Giornata svoltata.');
      },
      () {
        if (partner != null) {
          situ = _c(situ + 10);
          return Esito('', '$partner ha messo like a una tua storia di tre settimane fa. Sta stalkerando. Ottimo segno.');
        }
        auraBase = _c(auraBase + 2);
        return const Esito('', 'Il tuo crush ha messo like a una tua storia di tre settimane fa. Probabilmente per sbaglio, ma conta.');
      },
      () {
        if (soldi < 25) {
          return const Esito('', 'Black Friday: tutto scontato, tu al verde. Hai riempito il carrello e chiuso l\'app.',
              brutto: true);
        }
        soldi -= 25;
        auraBase = _c(auraBase + 2);
        return const Esito('', 'Black Friday: hai comprato una striscia LED che cambia colore. La tua camera ora è una discoteca di Ibiza. -25 €.');
      },
      () {
        final f = _r(150, 400);
        follower += f;
        auraBase = _c(auraBase - 2);
        return Esito('', 'Polemica online per un tuo commento. Hai fatto il video di scuse con la felpa grigia e la luce triste. +$f follower.');
      },
      () {
        brainrot = _c(brainrot - 12);
        voti = _c(voti + 3);
        return const Esito('', 'Il Wi-Fi di casa è saltato tutto il giorno. Hai letto un libro. Per sbaglio. Brainrot in calo.');
      },
      () {
        auraBase = _c(auraBase - 1);
        return const Esito('', 'Tuo padre a cena ha detto "skibidi" e "sei proprio sigma". Due parole ufficialmente morte.');
      },
      () {
        final f = _r(20, 80);
        follower += f;
        return Esito('', 'Un compagno ti ha taggato in un meme. Non ti fa onore, però +$f follower.');
      },
      () {
        energia = _c(energia + 10);
        return const Esito('', 'Sciopero dei treni: mezza classe assente, la prof ha fatto "ripasso". Cioè niente.');
      },
      () {
        auraBase = _c(auraBase - 1);
        return const Esito('', 'Drop delle TN in edizione limitata alle 3 di notte. Ti sei svegliat* alle 3:04. Sold out.',
            brutto: true);
      },
    ];
    final e = _pick(eventi)();
    return Esito(e.titolo, e.testo.replaceAll('*', o), brutto: e.brutto);
  }


  Map<String, dynamic> toJson() => {
        'v': 1,
        'nome': nome,
        'femmina': femmina,
        'giorno': giorno,
        'soldi': soldi,
        'auraBase': auraBase,
        'follower': follower,
        'voti': voti,
        'energia': energia,
        'batteria': batteria,
        'brainrot': brainrot,
        'note': note,
        'notePaghetta': notePaghetta,
        'partner': partner,
        'situ': situ,
        'fidanzati': fidanzati,
        'haSvapo': haSvapo,
        'haMonopattino': haMonopattino,
        'caricaMonopattino': caricaMonopattino,
        'casco': casco,
        'targa': targa,
        'scuolaFatta': scuolaFatta,
        'coin': coin,
        'prezzoCoin': prezzoCoin,
        'equip': equip,
        'diario': diario,
        'finito': finito,
        'finale': finale,
      };

  int _i(dynamic v, int d) => v is num ? v.toInt() : d;
  double _d(dynamic v, double d) => v is num ? v.toDouble() : d;
  bool _b(dynamic v) => v == true;

  void _daJson(Map<String, dynamic> j) {
    _predefiniti();
    nome = (j['nome'] as String?) ?? '';
    femmina = _b(j['femmina']);
    giorno = _i(j['giorno'], 0);
    soldi = _i(j['soldi'], 50);
    auraBase = _i(j['auraBase'], 12);
    follower = _i(j['follower'], 37);
    voti = _i(j['voti'], 60);
    energia = _i(j['energia'], 100);
    batteria = _i(j['batteria'], 80);
    brainrot = _i(j['brainrot'], 25);
    note = _i(j['note'], 0);
    notePaghetta = _i(j['notePaghetta'], 0);
    partner = j['partner'] as String?;
    situ = _i(j['situ'], 0);
    fidanzati = _b(j['fidanzati']);
    haSvapo = _b(j['haSvapo']);
    haMonopattino = _b(j['haMonopattino']);
    caricaMonopattino = _i(j['caricaMonopattino'], 0);
    casco = _b(j['casco']);
    targa = _b(j['targa']);
    scuolaFatta = _b(j['scuolaFatta']);
    coin = _d(j['coin'], 0);
    prezzoCoin = _d(j['prezzoCoin'], 0.0042);
    final e = j['equip'];
    if (e is Map) {
      e.forEach((k, v) {
        if (k is String && v is String) equip[k] = v;
      });
    }
    final d = j['diario'];
    if (d is List) diario = d.whereType<String>().toList();
    finito = _b(j['finito']);
    finale = (j['finale'] as String?) ?? '';
  }

  Future<void> carica() async {
    try {
      final p = await SharedPreferences.getInstance();
      final s = p.getString(_chiave);
      if (s != null) {
        final j = jsonDecode(s);
        if (j is Map<String, dynamic>) _daJson(j);
      }
    } catch (e) {
      debugPrint('Caricamento fallito: $e');
    }
  }

  Future<void> salva() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_chiave, jsonEncode(toJson()));
    } catch (e) {
      debugPrint('Salvataggio fallito: $e');
    }
  }
}
