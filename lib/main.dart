import 'package:flutter/material.dart';

import 'game.dart';
import 'win95.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final gioco = Gioco();
  await gioco.carica();
  runApp(TabbozApp(gioco: gioco));
}

class TabbozApp extends StatelessWidget {
  final Gioco gioco;
  const TabbozApp({super.key, required this.gioco});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tabboz Simulator 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: W95.desktop,
        fontFamily: 'Tahoma',
        textTheme: const TextTheme().apply(bodyColor: W95.nero),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: W95.nero,
          selectionColor: W95.navy,
        ),
      ),
      home: ListenableBuilder(
        listenable: gioco,
        builder: (context, _) => gioco.nome.isEmpty
            ? SchermataNome(gioco: gioco)
            : SchermataGioco(gioco: gioco),
      ),
    );
  }
}


class SchermataNome extends StatefulWidget {
  final Gioco gioco;
  const SchermataNome({super.key, required this.gioco});

  @override
  State<SchermataNome> createState() => _SchermataNomeState();
}

class _SchermataNomeState extends State<SchermataNome> {
  final _nome = TextEditingController();
  bool _femmina = false;

  @override
  void dispose() {
    _nome.dispose();
    super.dispose();
  }

  Widget _scelta(String testo, bool valore) {
    final selezionato = _femmina == valore;
    return Expanded(
      child: Bottone95(
        onPressed: () => setState(() => _femmina = valore),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selezionato
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(testo),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Finestra95(
                titolo: 'Installazione guidata - Tabboz Simulator 2026',
                icona: Icons.install_desktop,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'TABBOZ SIMULATOR 2026',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: W95.navy,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Nel 1997 servivano lo Zip, le Timberland e la Smemoranda.\n'
                      'Nel 2026 servono aura, follower, un monopattino e un iPhone arancione.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 14),
                    const Text('Come ti chiami?'),
                    const SizedBox(height: 4),
                    Bevel(
                      incassato: true,
                      colore: W95.bianco,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 4),
                      child: TextField(
                        controller: _nome,
                        decoration: const InputDecoration.collapsed(
                            hintText: 'Kevin, Chanel, Gabriel...'),
                        style: const TextStyle(fontSize: 14),
                        onSubmitted: (_) => _inizia(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _scelta('Tabbozzo', false),
                        const SizedBox(width: 8),
                        _scelta('Tabbozza', true),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Bottone95(
                      onPressed: _inizia,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: const Text(
                        'Inizia (primo giorno di scuola)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Omaggio non ufficiale al Tabboz Simulator originale di Andrea Bonomi (1997).',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: W95.ombra),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _inizia() => widget.gioco.nuovaPartita(_nome.text, _femmina);
}


class SchermataGioco extends StatelessWidget {
  final Gioco gioco;
  const SchermataGioco({super.key, required this.gioco});

  Future<void> _apriMenu(BuildContext context, String titolo, IconData icona,
      List<Azione> Function() azioni) async {
    final scelta = await dialogo95<Azione>(
      context,
      titolo: titolo,
      icona: icona,
      contenuto: (ctx) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final a in azioni())
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Bottone95(
                  allinea: Alignment.centerLeft,
                  onPressed: () => Navigator.of(ctx).pop(a),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.etichetta,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(a.dettaglio,
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF303030))),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (scelta == null || !context.mounted) return;
    final e = gioco.esegui(scelta);
    await messaggio95(context, titolo: e.titolo, testo: e.testo, brutto: e.brutto);
  }

  Future<void> _dormi(BuildContext context) async {
    final e = gioco.dormi();
    await messaggio95(context, titolo: e.titolo, testo: e.testo, brutto: e.brutto);
  }

  Future<void> _start(BuildContext context) async {
    final scelta = await dialogo95<String>(
      context,
      titolo: 'Start',
      icona: Icons.window,
      larghezza: 320,
      contenuto: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final v in const [
            ['nuova', 'Nuova partita'],
            ['info', 'Informazioni su Tabboz 2026'],
            ['aiuto', 'Come si gioca'],
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Bottone95(
                allinea: Alignment.centerLeft,
                onPressed: () => Navigator.of(ctx).pop(v[0]),
                child: Text(v[1]),
              ),
            ),
        ],
      ),
    );
    if (!context.mounted || scelta == null) return;
    switch (scelta) {
      case 'nuova':
        final ok = await dialogo95<bool>(
          context,
          titolo: 'Conferma',
          icona: Icons.help_outline,
          larghezza: 360,
          contenuto: (ctx) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                  'Ricominciare da capo? Aura, follower e situationship andranno persi. Come le lacrime nella pioggia.'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Bottone95(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      child: const Text('Sì'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Bottone95(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text('No'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
        if (ok == true) gioco.reset();
        break;
      case 'info':
        await messaggio95(
          context,
          titolo: 'Informazioni',
          testo: 'Tabboz Simulator 2026\nVersione 1.0\n\n'
              'Omaggio non ufficiale al Tabboz Simulator di Andrea Bonomi (1997), '
              'il gioco che simulava la vita del tabbozzo milanese anni \'90.\n\n'
              'Versione 2026 di Eddie Paul Naples (EPN).\n'
              'Tutti i marchi citati sono dei rispettivi proprietari e qui vengono solo presi in giro.',
        );
        break;
      case 'aiuto':
        await messaggio95(
          context,
          titolo: 'Come si gioca',
          testo:
              'Ogni giorno scegli cosa fare: scuola, social, compagnia, lavoretti, shopping. '
              'Ogni cosa costa energia, soldi o batteria.\n\n'
              'Quando sei cott$_o premi "Vai a dormire". Nei giorni di scuola, se non ci vai (o non fai filone) '
              'ti becchi l\'assenza. La domenica arriva la paghetta, tagliata se hai preso note.\n\n'
              'Obiettivo: arrivare a giugno 2027 senza essere bocciat$_o, con più aura e follower possibili. '
              'Se il profitto scolastico arriva a zero è game over.',
        );
        break;
    }
  }

  String get _o => gioco.o;

  Widget _stat(String nome, int valore, Color colore, {String? suffisso}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(width: 74, child: Text(nome, style: const TextStyle(fontSize: 12))),
          Expanded(child: Barra95(valore: valore / 100, colore: colore)),
          SizedBox(
            width: 44,
            child: Text(
              suffisso ?? '$valore%',
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _riga(String etichetta, String valore) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Text.rich(
        TextSpan(children: [
          TextSpan(
              text: '$etichetta: ',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          TextSpan(text: valore),
        ]),
        style: const TextStyle(fontSize: 12.5),
      ),
    );
  }

  Widget _bottone(BuildContext context, String testo, IconData icona,
      VoidCallback onPressed) {
    return Bottone95(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icona, size: 18, color: W95.navy),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              testo,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final g = gioco;
    final largo = MediaQuery.of(context).size.width >= 480;
    final equip = g.equip;

    final pulsanti = <Widget>[
      _bottone(context, 'Scuola', Icons.school,
          () => _apriMenu(context, 'Scuola', Icons.school, g.azioniScuola)),
      _bottone(context, 'Telefono', Icons.smartphone,
          () => _apriMenu(context, 'Telefono', Icons.smartphone, g.azioniTelefono)),
      _bottone(context, 'Compagnia', Icons.groups,
          () => _apriMenu(context, 'Compagnia', Icons.groups, g.azioniCompagnia)),
      _bottone(context, 'Situationship', Icons.favorite,
          () => _apriMenu(context, 'Situationship', Icons.favorite, g.azioniSitu)),
      _bottone(context, 'Lavoretti', Icons.delivery_dining,
          () => _apriMenu(context, 'Lavoretti', Icons.delivery_dining, g.azioniLavoro)),
      _bottone(context, 'Famiglia', Icons.home,
          () => _apriMenu(context, 'Famiglia', Icons.home, g.azioniFamiglia)),
      _bottone(context, 'Negozi', Icons.shopping_bag,
          () => _apriMenu(context, 'Negozi e Vinted', Icons.shopping_bag, g.azioniNegozi)),
      _bottone(context, 'Monopattino', Icons.electric_scooter,
          () => _apriMenu(context, 'Monopattino', Icons.electric_scooter, g.azioniMonopattino)),
      _bottone(context, r'$SKIBIDI', Icons.currency_bitcoin,
          () => _apriMenu(context, 'Crypto', Icons.currency_bitcoin, g.azioniCrypto)),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 580),
                    child: Finestra95(
                      titolo: 'Tabboz Simulator 2026 - ${g.nome}',
                      icona: Icons.whatshot,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  g.dataEstesa,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  g.rango,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                      color: W95.navy,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Bevel(
                            incassato: true,
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _stat('Aura', g.aura, const Color(0xFF800080)),
                                _stat('Profitto', g.voti, W95.navy),
                                _stat('Energia', g.energia, const Color(0xFF008000)),
                                _stat('Batteria', g.batteria,
                                    g.batteria < 20 ? const Color(0xFFC00000) : const Color(0xFF008000)),
                                _stat('Brainrot', g.brainrot, const Color(0xFFC06000)),
                                const SizedBox(height: 6),
                                _riga('Soldi', '${g.soldi} €'),
                                _riga('Follower', '${g.follower}'),
                                _riga('Cuore', g.statoSitu),
                                _riga('Note sul registro', '${g.note}'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Bevel(
                            incassato: true,
                            colore: W95.bianco,
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _riga('Telefono', oggetto(equip['telefono'] ?? '').nome),
                                _riga('Scarpe', oggetto(equip['scarpe'] ?? '').nome),
                                _riga('Giacca', oggetto(equip['giacca'] ?? '').nome),
                                _riga('Accessorio', oggetto(equip['accessorio'] ?? '').nome),
                                _riga('Mezzo', g.statoMonopattino),
                                _riga('Svapo', g.haSvapo ? 'Blue Razz Ice, nascosto nello zaino' : 'No'),
                                if (g.coin > 0)
                                  _riga(r'$SKIBIDI', '${g.valoreCoin} € (prezzo ${g.prezzoCoin.toStringAsPrecision(3)})'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          GridView.count(
                            crossAxisCount: largo ? 3 : 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 6,
                            crossAxisSpacing: 6,
                            childAspectRatio: largo ? 3.4 : 3.0,
                            children: pulsanti,
                          ),
                          const SizedBox(height: 8),
                          Bottone95(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            onPressed: () => _dormi(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(g.finito ? Icons.flag : Icons.bedtime,
                                    color: W95.navy),
                                const SizedBox(width: 8),
                                Text(
                                  g.finito ? 'Partita finita' : 'Vai a dormire',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text('Diario',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Bevel(
                            incassato: true,
                            colore: W95.bianco,
                            padding: const EdgeInsets.all(6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (g.diario.isEmpty)
                                  const Text('Ancora niente. Fai qualcosa!',
                                      style: TextStyle(fontSize: 12)),
                                for (final riga in g.diario.take(8))
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Text(
                                      riga,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _BarraApplicazioni(
              giorno: g.giorno + 1,
              onStart: () => _start(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarraApplicazioni extends StatelessWidget {
  final int giorno;
  final VoidCallback onStart;
  const _BarraApplicazioni({required this.giorno, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: W95.face,
        border: Border(top: BorderSide(color: W95.bianco, width: 2)),
      ),
      padding: const EdgeInsets.all(3),
      child: Row(
        children: [
          Bottone95(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            onPressed: onStart,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.window, size: 16, color: W95.navy),
                SizedBox(width: 4),
                Text('Start', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Spacer(),
          Bevel(
            incassato: true,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Text('Giorno $giorno', style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
