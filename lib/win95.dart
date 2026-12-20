import 'package:flutter/material.dart';

class W95 {
  static const desktop = Color(0xFF008080);
  static const face = Color(0xFFC0C0C0);
  static const facciaChiara = Color(0xFFDFDFDF);
  static const bianco = Color(0xFFFFFFFF);
  static const ombra = Color(0xFF808080);
  static const nero = Color(0xFF000000);
  static const navy = Color(0xFF000080);
  static const blu = Color(0xFF1084D0);
}

class Bevel extends StatelessWidget {
  final Widget child;
  final bool incassato;
  final Color colore;
  final EdgeInsetsGeometry padding;
  final AlignmentGeometry? allinea;

  const Bevel({
    super.key,
    required this.child,
    this.incassato = false,
    this.colore = W95.face,
    this.padding = const EdgeInsets.all(4),
    this.allinea,
  });

  @override
  Widget build(BuildContext context) {
    final esternoAlto = incassato ? W95.ombra : W95.bianco;
    final esternoBasso = incassato ? W95.bianco : W95.nero;
    final internoAlto = incassato ? W95.nero : W95.facciaChiara;
    final internoBasso = incassato ? W95.facciaChiara : W95.ombra;
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: esternoAlto),
          left: BorderSide(color: esternoAlto),
          right: BorderSide(color: esternoBasso),
          bottom: BorderSide(color: esternoBasso),
        ),
      ),
      child: Container(
        alignment: allinea,
        padding: padding,
        decoration: BoxDecoration(
          color: colore,
          border: Border(
            top: BorderSide(color: internoAlto),
            left: BorderSide(color: internoAlto),
            right: BorderSide(color: internoBasso),
            bottom: BorderSide(color: internoBasso),
          ),
        ),
        child: child,
      ),
    );
  }
}

class Bottone95 extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry padding;
  final AlignmentGeometry allinea;

  const Bottone95({
    super.key,
    required this.child,
    this.onPressed,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    this.allinea = Alignment.center,
  });

  @override
  State<Bottone95> createState() => _Bottone95State();
}

class _Bottone95State extends State<Bottone95> {
  bool _giu = false;

  @override
  Widget build(BuildContext context) {
    final attivo = widget.onPressed != null;
    return MouseRegion(
      cursor: attivo ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: attivo ? (_) => setState(() => _giu = true) : null,
        onTapCancel: attivo ? () => setState(() => _giu = false) : null,
        onTapUp: attivo
            ? (_) {
                setState(() => _giu = false);
                widget.onPressed!();
              }
            : null,
        child: Bevel(
          incassato: _giu,
          padding: widget.padding,
          allinea: widget.allinea,
          child: Transform.translate(
            offset: _giu ? const Offset(1, 1) : Offset.zero,
            child: DefaultTextStyle.merge(
              style: TextStyle(
                color: attivo ? W95.nero : W95.ombra,
                fontSize: 13,
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class Finestra95 extends StatelessWidget {
  final String titolo;
  final Widget child;
  final VoidCallback? onClose;
  final IconData icona;
  final bool flessibile;

  const Finestra95({
    super.key,
    required this.titolo,
    required this.child,
    this.onClose,
    this.icona = Icons.computer,
    this.flessibile = false,
  });

  @override
  Widget build(BuildContext context) {
    final contenuto = Padding(
      padding: const EdgeInsets.all(6),
      child: child,
    );
    return Bevel(
      padding: const EdgeInsets.all(3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 26,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [W95.navy, W95.blu]),
            ),
            child: Row(
              children: [
                Icon(icona, size: 16, color: W95.bianco),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    titolo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: W95.bianco,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                if (onClose != null)
                  SizedBox(
                    width: 22,
                    height: 20,
                    child: Bottone95(
                      padding: EdgeInsets.zero,
                      onPressed: onClose,
                      child: const Icon(Icons.close, size: 14, color: W95.nero),
                    ),
                  ),
              ],
            ),
          ),
          if (flessibile) Flexible(child: contenuto) else contenuto,
        ],
      ),
    );
  }
}

class Barra95 extends StatelessWidget {
  final double valore;
  final Color colore;

  const Barra95({super.key, required this.valore, this.colore = W95.navy});

  @override
  Widget build(BuildContext context) {
    return Bevel(
      incassato: true,
      colore: W95.bianco,
      padding: const EdgeInsets.all(2),
      child: SizedBox(
        height: 12,
        width: double.infinity,
        child: CustomPaint(
          painter: _BlocchiPainter(valore.clamp(0.0, 1.0).toDouble(), colore),
        ),
      ),
    );
  }
}

class _BlocchiPainter extends CustomPainter {
  final double valore;
  final Color colore;
  _BlocchiPainter(this.valore, this.colore);

  @override
  void paint(Canvas canvas, Size size) {
    const larghezza = 7.0;
    const spazio = 2.0;
    final totali = (size.width / (larghezza + spazio)).floor();
    final pieni = (totali * valore).round();
    final p = Paint()..color = colore;
    for (var i = 0; i < pieni; i++) {
      canvas.drawRect(
        Rect.fromLTWH(i * (larghezza + spazio), 0, larghezza, size.height),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_BlocchiPainter old) =>
      old.valore != valore || old.colore != colore;
}

Future<T?> dialogo95<T>(
  BuildContext context, {
  required String titolo,
  required Widget Function(BuildContext ctx) contenuto,
  IconData icona = Icons.computer,
  double larghezza = 440,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: const Color(0x55000000),
    builder: (ctx) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      shape: const RoundedRectangleBorder(),
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: larghezza),
        child: Finestra95(
          titolo: titolo,
          icona: icona,
          flessibile: true,
          onClose: () => Navigator.of(ctx).pop(),
          child: contenuto(ctx),
        ),
      ),
    ),
  );
}

Future<void> messaggio95(
  BuildContext context, {
  required String titolo,
  required String testo,
  bool brutto = false,
}) {
  return dialogo95<void>(
    context,
    titolo: titolo,
    icona: brutto ? Icons.warning_amber : Icons.info_outline,
    contenuto: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: SingleChildScrollView(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  brutto ? Icons.warning_amber : Icons.info,
                  size: 36,
                  color: brutto ? const Color(0xFFB8860B) : W95.navy,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(testo,
                      style: const TextStyle(fontSize: 14, height: 1.35)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: SizedBox(
            width: 96,
            child: Bottone95(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('OK'),
            ),
          ),
        ),
      ],
    ),
  );
}
