import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(CalculadoraApp());

class CalculadoraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(
        fontFamily: 'Montserrat',
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Color(0xFF0F2027),
          secondary: Color(0xFF2C5364),
        ),
      ),
      home: CalculadoraHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraHome extends StatefulWidget {
  @override
  _CalculadoraHomeState createState() => _CalculadoraHomeState();
}

class _CalculadoraHomeState extends State<CalculadoraHome> {
  String _display = '0';
  String _operador = '';
  double? _primerNumero;
  bool _nuevoNumero = true;

  void _onPressed(String value) {
    setState(() {
      if ('0123456789.'.contains(value)) {
        if (_nuevoNumero) {
          _display = value == '.' ? '0.' : value;
          _nuevoNumero = false;
        } else if (value == '.' && _display.contains('.')) {
          // No permitir dos puntos decimales
        } else {
          _display += value;
        }
      } else if ('+-×÷'.contains(value)) {
        _primerNumero = double.tryParse(_display);
        _operador = value;
        _nuevoNumero = true;
      } else if (value == '=') {
        double? segundoNumero = double.tryParse(_display);
        if (_primerNumero != null && segundoNumero != null) {
          switch (_operador) {
            case '+':
              _display = (_primerNumero! + segundoNumero).toString();
              break;
            case '-':
              _display = (_primerNumero! - segundoNumero).toString();
              break;
            case '×':
              _display = (_primerNumero! * segundoNumero).toString();
              break;
            case '÷':
              _display = segundoNumero == 0
                  ? 'Error'
                  : (_primerNumero! / segundoNumero).toString();
              break;
          }
          _primerNumero = null;
          _operador = '';
          _nuevoNumero = true;
        }
      } else if (value == 'C') {
        _display = '0';
        _primerNumero = null;
        _operador = '';
        _nuevoNumero = true;
      }
    });
  }

  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTapDown: (_) => setState(() {}),
          onTapUp: (_) => setState(() {}),
          child: AnimatedContainer(
            duration: Duration(milliseconds: 120),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: color != null
                    ? [color.withOpacity(0.9), color]
                    : [Color(0xFF43CEA2), Color(0xFF185A9D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: color?.withOpacity(0.3) ?? Colors.black26,
                  blurRadius: 10,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                customBorder: CircleBorder(),
                splashColor: Colors.white24,
                onTap: () => _onPressed(text),
                child: Container(
                  height: 68,
                  width: 68,
                  alignment: Alignment.center,
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 28,
                      color: textColor ?? Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      shadows: [
                        Shadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(1, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final operatorColor = Color(0xFFFFA726);
    final clearColor = Color(0xFFE57373);
    final equalColor = Color(0xFF43A047);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 38),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 24,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      alignment: Alignment.bottomRight,
                      child: Text(
                        _display,
                        style: TextStyle(
                          fontSize: 54,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 2,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          _buildButton('7'),
                          _buildButton('8'),
                          _buildButton('9'),
                          _buildButton('÷', color: operatorColor, textColor: Colors.white),
                        ],
                      ),
                      Row(
                        children: [
                          _buildButton('4'),
                          _buildButton('5'),
                          _buildButton('6'),
                          _buildButton('×', color: operatorColor, textColor: Colors.white),
                        ],
                      ),
                      Row(
                        children: [
                          _buildButton('1'),
                          _buildButton('2'),
                          _buildButton('3'),
                          _buildButton('-', color: operatorColor, textColor: Colors.white),
                        ],
                      ),
                      Row(
                        children: [
                          _buildButton('0'),
                          _buildButton('.'),
                          _buildButton('C', color: clearColor, textColor: Colors.white),
                          _buildButton('+', color: operatorColor, textColor: Colors.white),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 120),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [equalColor.withOpacity(0.9), equalColor],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: equalColor.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: Offset(2, 4),
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    customBorder: CircleBorder(),
                                    splashColor: Colors.white24,
                                    onTap: () => _onPressed('='),
                                    child: Container(
                                      height: 68,
                                      width: 68,
                                      alignment: Alignment.center,
                                      child: Text(
                                        '=',
                                        style: TextStyle(
                                          fontSize: 28,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.2,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black12,
                                              blurRadius: 4,
                                              offset: Offset(1, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}