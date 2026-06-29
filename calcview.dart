import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calcprovider.dart';

class CalcView extends StatefulWidget {
  const CalcView({super.key});
  @override State<CalcView> createState() => _CalcViewState();
}
class _CalcViewState extends State<CalcView> {
  bool _deg = true;

  static const _kBg=Color(0xFF120600);static const _kSci=Color(0xFF7F3B00);static const _kSciTx=Color(0xFFFFD740);
  static const _kNum=Color(0xFF1A0A00);static const _kOp=Color(0xFFDD2C00);static const _kOpTx=Color(0xFFFFD740);
  static const _kFn=Color(0xFF1A0A00);static const _kEq=Color(0xFFFF3D00);static const _kAc=Color(0xFFB71C1C);
  Widget _key(String lbl, VoidCallback fn, {Color bg=_kNum,Color fg=Colors.white,int flex=1,double fs=15.0}) {
    return Expanded(flex:flex,child:Padding(padding:const EdgeInsets.all(1.6),child:Material(color:bg,borderRadius:BorderRadius.circular(4),child:InkWell(borderRadius:BorderRadius.circular(4),splashColor:Colors.white12,onTap:fn,child:Container(alignment:Alignment.center,child:Text(lbl,style:TextStyle(color:fg,fontSize:fs,fontWeight:FontWeight.w500,letterSpacing:-0.2)))))));
  }
  Widget _row(List<Widget> k)=>Expanded(child:Row(crossAxisAlignment:CrossAxisAlignment.stretch,children:k));
  Widget _chip(String t)=>Container(padding:const EdgeInsets.symmetric(horizontal:5,vertical:1),decoration:BoxDecoration(color:const Color(0xFF6A8C45).withValues(alpha:0.35),borderRadius:BorderRadius.circular(3)),child:Text(t,style:const TextStyle(color:Color(0xFF4A6228),fontSize:10,fontWeight:FontWeight.bold)));
  Widget _scaffold(String d,String e,bool deg,VoidCallback tg){
    return Scaffold(backgroundColor:_kBg,body:SafeArea(child:Column(children:[
      Container(width:double.infinity,color:const Color(0xFFCDD8A8),padding:const EdgeInsets.fromLTRB(14,10,14,12),child:Column(crossAxisAlignment:CrossAxisAlignment.end,children:[
        Row(children:[_chip(deg?'DEG':'RAD'),const Spacer(),GestureDetector(onTap:tg,child:Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:3),decoration:BoxDecoration(color:const Color(0xFF8CA870),borderRadius:BorderRadius.circular(4)),child:Text(deg?'→ RAD':'→ DEG',style:const TextStyle(color:Colors.white,fontSize:11,fontWeight:FontWeight.bold))))]),
        const SizedBox(height:6),
        Text(e.isEmpty?' ':e,style:const TextStyle(color:Color(0xFF4A6228),fontSize:13),textAlign:TextAlign.right,maxLines:1,overflow:TextOverflow.ellipsis),
        const SizedBox(height:2),
        Text(d,style:TextStyle(color:const Color(0xFF1A2A08),fontSize:43.0,fontWeight:FontWeight.w200,letterSpacing:-1.5),textAlign:TextAlign.right,maxLines:1,overflow:TextOverflow.ellipsis),
      ])),
      Expanded(child:Padding(padding:const EdgeInsets.all(3),child:Column(children:[
        _row([_key('sin', () => context.read<CalcProvider>().sci('sin'), bg:_kSci, fg:_kSciTx), _key('cos', () => context.read<CalcProvider>().sci('cos'), bg:_kSci, fg:_kSciTx), _key('tan', () => context.read<CalcProvider>().sci('tan'), bg:_kSci, fg:_kSciTx), _key('log', () => context.read<CalcProvider>().sci('log'), bg:_kSci, fg:_kSciTx), _key('ln', () => context.read<CalcProvider>().sci('ln'), bg:_kSci, fg:_kSciTx)]),
        _row([_key('asin', () => context.read<CalcProvider>().sci('asin'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('acos', () => context.read<CalcProvider>().sci('acos'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('atan', () => context.read<CalcProvider>().sci('atan'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('√x', () => context.read<CalcProvider>().sci('sqrt'), bg:_kSci, fg:_kSciTx), _key('x²', () => context.read<CalcProvider>().sci('x²'), bg:_kSci, fg:_kSciTx)]),
        _row([_key('sinh', () => context.read<CalcProvider>().sci('sinh'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('cosh', () => context.read<CalcProvider>().sci('cosh'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('tanh', () => context.read<CalcProvider>().sci('tanh'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('x³', () => context.read<CalcProvider>().sci('x³'), bg:_kSci, fg:_kSciTx), _key('1/x', () => context.read<CalcProvider>().sci('1/x'), bg:_kSci, fg:_kSciTx)]),
        _row([_key('n!', () => context.read<CalcProvider>().sci('n!'), bg:_kSci, fg:_kSciTx), _key('nPr', () => context.read<CalcProvider>().combo('nPr'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('nCr', () => context.read<CalcProvider>().combo('nCr'), bg:_kSci, fg:_kSciTx, fs:13.0), _key('π', () => context.read<CalcProvider>().sci('π'), bg:_kSci, fg:const Color(0xFFFFD54F)), _key('e', () => context.read<CalcProvider>().sci('e'), bg:_kSci, fg:const Color(0xFFFFD54F))]),
        _row([_key('AC',() => context.read<CalcProvider>().clear(),bg:_kAc,fg:Colors.white),_key('⌫',() => context.read<CalcProvider>().back(),bg:const Color(0xFF3A1818),fg:const Color(0xFFFF8A80)),_key('%',() => context.read<CalcProvider>().pct(),bg:_kFn,fg:Colors.white70),_key('|x|',() => context.read<CalcProvider>().sci('|x|'),bg:_kFn,fg:Colors.white60),_key('+/−',() => context.read<CalcProvider>().sign(),bg:_kFn,fg:Colors.white70)]),
        _row([_key('7',() => context.read<CalcProvider>().digit('7'),fs:20),_key('8',() => context.read<CalcProvider>().digit('8'),fs:20),_key('9',() => context.read<CalcProvider>().digit('9'),fs:20),_key('÷',() => context.read<CalcProvider>().oper('÷'),bg:_kOp,fg:_kOpTx,fs:18),_key('×',() => context.read<CalcProvider>().oper('×'),bg:_kOp,fg:_kOpTx,fs:18)]),
        _row([_key('4',() => context.read<CalcProvider>().digit('4'),fs:20),_key('5',() => context.read<CalcProvider>().digit('5'),fs:20),_key('6',() => context.read<CalcProvider>().digit('6'),fs:20),_key('−',() => context.read<CalcProvider>().oper('−'),bg:_kOp,fg:_kOpTx,fs:18),_key('(',(){}  ,bg:_kFn,fg:Colors.white54)]),
        _row([_key('1',() => context.read<CalcProvider>().digit('1'),fs:20),_key('2',() => context.read<CalcProvider>().digit('2'),fs:20),_key('3',() => context.read<CalcProvider>().digit('3'),fs:20),_key('+',() => context.read<CalcProvider>().oper('+'),bg:_kOp,fg:_kOpTx,fs:18),_key(')',(){}  ,bg:_kFn,fg:Colors.white54)]),
        _row([_key('0',() => context.read<CalcProvider>().digit('0'),flex:2,fs:20),_key('.',() => context.read<CalcProvider>().dot(),fs:20),_key('EXP',(){}  ,bg:_kFn,fg:Colors.white54,fs:12),_key('=',() => context.read<CalcProvider>().equals(),bg:_kEq,fg:Colors.white,fs:22)]),
      ]))),
    ])));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CalcProvider>();
    return _scaffold(c.display, c.expression, _deg, () => setState(() => _deg = !_deg));
  }
}
