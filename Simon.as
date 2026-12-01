package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.desktop.NativeApplication;
	import flash.desktop.SystemIdleMode;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	import flash.utils.ByteArray;
	import com.greensock.TweenLite;
	import com.cubensisproject.ANE.arduinoConnector.ArduinoConnector;
	import flash.media.Sound;
	import flash.net.NetStream;
	import flash.net.NetConnection;
	import flash.events.NetStatusEvent;
	import flash.events.AsyncErrorEvent;
	import flash.media.Video;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.display.LoaderInfo;
	import flash.display.DisplayObject;
	import flash.ui.Mouse;
	import flash.system.Capabilities;
	
	public class Simon extends MovieClip {
		
		public const E_INIT:Number=1;
		public const E_ESPERA:Number=2;
		public const E_INICIO:Number=3;
		public const E_MOSTRAR:Number=4;
		public const E_JUGAR:Number=5;
		public const E_GANAR:Number=6;
		public const E_PERDER:Number=7;
		public const E_FIN:Number=8;
		
		public var ESTADO:Number=1;
		
		public const MAX_VIDAS:Number=3;
		private var vidas=-1;
		private var nivel=1;
		private var baldosaAnterior:Number=NaN;
		
		public var sonidos:Array;
		
		private var arduino:ArduinoConnector=null;
		private var ba:ByteArray=new ByteArray();
		
		public function Simon() {
			// constructor code
			stop();
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event=null) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			//stage.scaleMode=StageScaleMode.SHOW_ALL;
			stage.scaleMode=StageScaleMode.NO_BORDER;
			stage.align=""; // center vertical & horizontal
			stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			
			/*
			if (!Capabilities.isDebugger) {
				Mouse.hide();
				simulador.visible=false;
			}
			//*/
			
			NativeApplication.nativeApplication.addEventListener(Event.EXITING, fin);
			NativeApplication.nativeApplication.systemIdleMode = SystemIdleMode.KEEP_AWAKE;
			//NativeApplication.nativeApplication.addEventListener(Event.ACTIVATE, onNativeAppActivated);
			//NativeApplication.nativeApplication.addEventListener(Event.DEACTIVATE, onNativeAppDeactiated);
			
			// preparar array de sonidos
			sonidos=new Array();
			sonidos.push(new sonido01());
			sonidos.push(new sonido02());
			sonidos.push(new sonido03());
			sonidos.push(new sonido04());
			sonidos.push(new sonido05());
			sonidos.push(new sonido06());
			sonidos.push(new sonido07());
			sonidos.push(new sonido08());
			sonidos.push(new sonido09());
			
			// girar fondo
			addEventListener(Event.ENTER_FRAME, fondoGiraEdificios);
			
			//arduinoInit();
			cambiarEstado(this.E_ESPERA);
			
			//TweenLite.delayedCall(4,cambiarEstado,[this.E_ESPERA]);
		}
		var ns:NetStream=null;
		public function initFin(e:Event=null) {
			/*
			// poner en marcha video de fondo FLV
			var nc:NetConnection=new NetConnection();
			nc.connect(null); // local
			ns=new NetStream(nc);
			ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
			ns.addEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
			ns.client=this;
			
			video.attachNetStream(ns);
			//ns.play("vid2Minutos.flv");
			ns.play("FONDOS10fer.flv");
			//ns.play("videoFondo.flv");
			ns.bufferTime=70;
			ns.backBufferTime=70;
			//*/
			/*
			// iniciar video de fondo SWF
			var videofondo:Loader=new Loader();
			videofondo.contentLoaderInfo.addEventListener(Event.COMPLETE, videoFondoLoaded);
			//videofondo.load(new URLRequest("videoFondo.swf")); // con FLV embebido
			//videofondo.load(new URLRequest("videoFondoJpg.swf")); // con JPGs embebidos
			this.addChild(videofondo);
			this.setChildIndex(videofondo,1); // abajo del todo-1 (dejando el fondo fijo
			//*/
			// sonido de "fin de inicializando"
			(new sonidoTurno()).play();
		}
		public function fondoGiraEdificios(e:Event=null) {
			// 360=1 vuelta
			// cada 1 minuto = 60 segs * 25 = 1500 frames
			// gira 360/1500 = 0.24 grados, cada frame
			fondoGira.edificios.rotation+=0.24;
		}
		public function videoFondoLoaded(e:Event=null) {
			var li:LoaderInfo=(e.target as LoaderInfo);
			if (li!=null) {
				li.removeEventListener(Event.COMPLETE, videoFondoLoaded);
				var c:DisplayObject=li.content;
				if (c!=null) {
					c.x=0;
					c.y=0;
					c.scaleX=(stage.width/c.width);
					c.scaleY=c.scaleX;
				}
			}
		}
		
		// --------------- VIDEO LOOP ---
		public function onXMPData(infoObject:Object):void {}
		function asyncErrorHandler(Event:AsyncErrorEvent):void {}  
		public function onMetaData(newMeta:Object):void {
			var videoDuration = newMeta.duration;
			ns.bufferTime=videoDuration;
			
		} 
		public function onPlayStatus(status:Object):void {}
		function netStatus(event:NetStatusEvent):void  {
			switch(event.info.code)  //  switch statement to handle the various events with the NetConnection  
			{
				case "NetStream.Play.Stop":  // when you reach the end of the video  
					var ns:NetStream=(event.target as NetStream);
					if (ns!=null) {ns.pause();ns.seek(0);ns.resume();}
				default:
				break;
			}
		}
		// --------------- video loop ---
		
		
		public function fin(e:Event=null) {
			trace("(FIN)");
			arduinoApagarTodos();
			arduinoDisconnect();
		}
				
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		
		public function cambiarEstado(nuevo:Number=NaN) {
			if (isNaN(nuevo)) nuevo=ESTADO+1;
			salirEstado();
			//this.flash.alpha=1;
			//this.flash.visible=true;
			ESTADO=nuevo;
			gotoAndStop(ESTADO);
			entrarEstado();
			//TweenLite.to(this.flash,0.5,{alpha:0, onComplete:flashEnd});
		}
		//public function flashEnd() {
		//	this.flash.visible=false;
		//}
		
		// ---------------------------------------------------------------------------
		
		public function entrarEstado() {
			switch(ESTADO) {
				case this.E_ESPERA:
					trace(":::::::::::::: ESPERA");
					esperaInit();
				break;
				case this.E_INICIO:
					trace(":::::::::::::: INICIO");
					inicioInit();
				break;
				case this.E_MOSTRAR:
					trace(":::::::::::::: MOSTRAR");
					mostrarInit();
				break;
				case this.E_JUGAR:
					trace(":::::::::::::: JUGAR");
					jugarInit();
				break;
				case this.E_GANAR:
					trace(":::::::::::::: GANAR");
					ganarInit();
				break;
				case this.E_PERDER:
					trace(":::::::::::::: PERDER");
					perderInit();
				break;
				case this.E_FIN:
					trace(":::::::::::::: FIN");
					finInit();
				break;
				default: break;
			}
		}
		
		// ---------------------------------------------------------------------------
		
		public function salirEstado() {
			switch(ESTADO) {
				case this.E_INIT:
					initFin();
				break;
				case this.E_ESPERA:
					esperaFin();
				break;
				case this.E_INICIO:
					inicioFin();
				break;
				case this.E_MOSTRAR:
					mostrarFin();
				break;
				case this.E_JUGAR:
					jugarFin();
				break;
				case this.E_GANAR:
					ganarFin();
				break;
				case this.E_PERDER:
					perderFin();
				break;
				case this.E_FIN:
					finFin();
				break;
				default: break;
			}
		}
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		
		public var arduinoPin:Array=[34,36,38,40,42,44,46,48,52]; // [2,3,4,5,6,7,8,9,10];
		public var arduinoInputs:Array=[31,33,35,37,39,41,43,45,47]; // [32,33,34,35,36,37,38,39,40];
		public var arduinoValue:Array=new Array();
		public var arduinoPulsados:Array=[false,false,false,false,false,false,false,false,false];
		
		public var arduinoInitTries:Number=3;
		public function arduinoInit() {
			//*
			// conectar con Arduino
			if (arduino==null) arduino = new ArduinoConnector();
			if (!arduino.isSupported()) {
				trace("ArduinoConnector Not Supported");
				arduinoDisconnect();
			} else {
				trace("Arduino Connector Supported... trying to connect");
				if (arduino.connect(4,115200)) { //115200 //9600
					trace("Arduino Encontrado... (Esperando permisos)");
				}
			}
			//*/
			TweenLite.delayedCall(10,arduinoIniciarPins);
		}
		
		public function arduinoDisconnect() {
			if (arduino!=null) {
				if (arduino.isConnected()) {
					 if (arduino.bytesAvailable()>0) { // clear input buffer
						 arduino.reset();
						 //arduino.read(arduino.bytesAvailable());
					 }
					 arduino.disconnect();
				}
				arduino.dispose();
				arduino=null;
			}
		}
		
		public function arduinoIniciarPins() {
			trace("arduinoIniciarPins");
			if (arduino!=null && arduino.isConnected()) {
				trace("ArduinoConnector CONNECTED!");
				//arduino.setBaudrate(115200);
				
				var t:Timer=new Timer(50);
				t.addEventListener(TimerEvent.TIMER,arduinoLeer);
				t.start();
				
				trace("Iniciando PINs");
				for (var i:int=0;i<54;i++) arduinoValue[i]=-1;
				for (var j:int=0;j<arduinoInputs.length;j++) arduinoValue[arduinoInputs[j]]=j;
				ba.clear();

				trace("escribir pre-basura para limpiar buffer");
				ba.writeUTFBytes("a\nab\nabc\n"); // pre flush buffer de comandos...
				arduino.write(ba); ba.clear();
				//for (var repeat:int=0;repeat<2;repeat++) {  // repetir la inicializacion 2 veces (para asegurarse del PinMode de todos)
					trace("-- inicializacion de pines");
					
					// preparar salidas (pinMode ON=OUTPUT bajaImpedancia->AltaCorriente)
					for (i=0;i<arduinoPin.length;i++) {
						ba.writeUTFBytes("pinMode "+arduinoPin[i]+" 1\n");
					}
					//trace("...enviando...\n"+ba.toString());
					arduino.write(ba);ba.clear(); // enviar bloques pequeños
					
					// preparar entradas (pinMode OFF=INPUT altaImpedancia(R)->No.Corriente)
					for (i=0;i<arduinoInputs.length;i++) {
						ba.writeUTFBytes("pinMode "+arduinoInputs[i]+" 0\n");
						ba.writeUTFBytes("digitalAlertSet "+arduinoInputs[i]+"\n");
					}
					//trace("...enviando...\n"+ba.toString());
					arduino.write(ba);ba.clear(); // enviar bloques pequeños

					// leer estado de entradas
					trace("...enviando...");
					for (i=0;i<arduinoInputs.length;i++) {
						ba.writeUTFBytes("digitalRead "+arduinoInputs[i]+"\n");
						//trace(ba.toString());
						arduino.write(ba);ba.clear();
					}

					trace("encender todos");
					arduinoEncenderTodos();
					trace("apagar todos");
					arduinoApagarTodos();
				//}
				// permitir inicio de la app
				trace("::: esperar 5seg. e iniciar app");
				TweenLite.delayedCall(5,cambiarEstado,[this.E_ESPERA]);
			} else {
				arduinoInitTries--;
				// no se ha podido conectar con arduino... volver a intentar/esperar
				if (arduinoInitTries>0) {
					trace("Intentando reconectar... ("+arduinoInitTries+")");
					arduinoInit();
				} else {
					// no mas intentos... seguir sin el   ?????
					trace("Imposible conectar con Arduino... seguir sin el");
					TweenLite.delayedCall(5,cambiarEstado,[this.E_ESPERA]);
				}
			}
		}
		public function arduinoFinPins() {
			arduinoApagarTodos();
			ba.clear();
			ba.writeUTFBytes("digitalAlertRemoveAll\n");
			if (arduino!=null) arduino.write(ba);
		}
		
		public function arduinoApagarTodos() {
			//if (arduino!=null) {
				// apagar TODAS las salidas
				for (var i:int=0;i<arduinoPin.length;i++) arduinoEncender(i,false,false);
				arduinoFlush();
			//}
		}
		public function arduinoEncenderTodos() {
			//if (arduino!=null) {
				// apagar TODAS las salidas
				for (var i:int=0;i<arduinoPin.length;i++) arduinoEncender(i,true,false);
				arduinoFlush();
			//}
		}
		
		public function arduinoEncender(i:Number,encender:Boolean=true, flush:Boolean=true) {
			//ba.writeUTFBytes("pinMode "+arduinoPin[i]+" 1\n"); // forzar pinMode a cada escritura
			ba.writeUTFBytes("digitalWrite "+arduinoPin[i]+" "+(encender?"1":"0")+"\n");
			//trace(">>> "+ba.toString());
			//if (arduino!=null) arduino.write(ba);
			if (flush) arduinoFlush();
			simulador.on(i,encender);
		}
		public function arduinoFlush() {
			// writes "trash data" to full-fill intermediate buffer
			// trying to force-write to arduino inmediately.
			if (arduino!=null) {
				//ba.writeUTFBytes("\n123456789012345678901234567890\n"); // pre flush buffer de comandos...
				ba.position=0;
				arduino.write(ba);
			}
			ba.clear();
		}
		
		var comando:ByteArray=new ByteArray();
		public function arduinoLeer(e:TimerEvent=null) {
			if (arduino!=null && arduino.isConnected() && arduino.bytesAvailable()>0) {
				// check input (serial commands)
				var ret:int;
				while (arduino.bytesAvailable()) {
					ret = arduino.read(1).readByte();
					if (ret==10) {      
					  	comando.position=0;
					  	var cmd:String=comando.readUTFBytes(comando.bytesAvailable);
					  	// Analizar comando
					  	var values:Array=cmd.split(" ");
					  	if (values[0]=="d") {
							  arduinoPulsado(arduinoValue[Number(values[1])],Boolean(Number(values[2])));
					  	}
					  	// esperar nuevo comando
					  	comando.clear();
					} else {
						comando.writeByte(ret);
					}
				}
			}
		}
		
		public var arduinoEventOn:Function=null;
		public var arduinoEventOff:Function=null;
		public function arduinoPulsado(i:Number, pulsado:Boolean=true) {
			if (pulsado) {
				trace("PULSADO "+i);
				arduinoPulsados[i]=true;
				if (arduinoEventOn!=null) arduinoEventOn.call(this,i);
			} else {
				trace("SOLTADO "+i);
				arduinoPulsados[i]=false;
				if (arduinoEventOff!=null) arduinoEventOff.call(this,i);
			}
		}
		

		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     ESPERA
		// ---------------------------------------------------------------------------		
		public var esperaTimer:Timer=null;
		public var esperaSec:Array=new Array(0,1,2,5,4,3,6,7,8,5,4,3);
		public var esperaSecIndex:Number=0;
		public function esperaInit() {
			if (esperaTimer!=null) esperaFin();
			esperaSecIndex=-1;
			esperaTimer=new Timer(500);
			esperaTimer.addEventListener(TimerEvent.TIMER,esperaTimerStep);
			arduinoEventOn=esperaClick; // add Event
			esperaTimer.start();
		}
		public function esperaFin() {
			esperaTimer.stop();
			esperaTimer.removeEventListener(TimerEvent.TIMER,esperaTimerStep);
			esperaTimer=null;
			arduinoEventOn=null; // remove Event
			arduinoEncender(esperaSec[esperaSecIndex],false); // apagar ultimo
		}
		public function esperaTimerStep(e:Event) {
			if (esperaSecIndex>=0) arduinoEncender(esperaSec[esperaSecIndex],false);
			esperaSecIndex++;
			if (esperaSecIndex>=esperaSec.length) esperaSecIndex=0;
			arduinoEncender(esperaSec[esperaSecIndex],true);
		}
		public function esperaClick(i:Number) {
			trace("ESPERA PULSADO: "+i);
			(sonidos[i] as Sound).play();
			this.cambiarEstado();
		}
		
		public var secuencia:Array;
		public const seqLen:Number=3; // tamaño secuencia inicial
		public const seqDelta:Number=1; // incremento en nuevas secuencias
		public var seqIndex:Number=0;
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     INICIO
		// ---------------------------------------------------------------------------
		public var inicioComprobando:Timer=new Timer(2000,1);
		public function inicioInit() {
			this.arduinoEncenderTodos();
			arduinoEventOff=inicioClick;
			inicioComprobando.addEventListener(TimerEvent.TIMER, inicioPostCheck);
			inicioClick();
		}
		public function inicioFin() {
			inicioComprobando.removeEventListener(TimerEvent.TIMER, inicioPostCheck);
			inicioComprobando.stop();
			arduinoEventOff=null;
			this.arduinoApagarTodos();
			vidas=MAX_VIDAS;
			nivel=1; // reset current nivel
			resetSecuencia();
			generarSecuencia(seqLen);
		}
		public function inicioClick(i:Number=0) {
				// iniciar tiempo de espera
				// si ya estaba iniciado...
				//    cancelar e iniciar de nuevo
				inicioComprobando.stop();
				inicioComprobando.reset();
				inicioComprobando.start(); 
		}
		public function inicioPostCheck(e:TimerEvent=null) {
			if (inicioComprobando.running) {
				// comprobar si todos estan vacios
				var alguno:Boolean=false;
				for (var j:int=0;j<this.arduinoPulsados.length;j++) {
					alguno=alguno || (this.arduinoPulsados[j]);
				}
				if (!alguno) {
					// todos libres... continuar
					this.cambiarEstado();
				} else inicioClick(); // postCheck fallido, volver a esperar
			}
		}
		
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     MOSTRAR
		// ---------------------------------------------------------------------------
		public function mostrarInit() {
			trace("MOSTRAR");
			(new sonidoTurno()).play();
			this.arduinoApagarTodos(); // por si acaso
			seqIndex=0;
			TweenLite.delayedCall(2,mostrarMostrar);
		}
		public function mostrarFin() {
			// nada que hacer
			this.arduinoApagarTodos(); // por si acaso
			seqIndex=0;
		}
		public function mostrarMostrar(show:Boolean=true) {
			// apagar anterior
			if (seqIndex>0) arduinoEncender(secuencia[seqIndex-1],false);
			if (seqIndex<secuencia.length) { // mostrando
				arduinoEncender(secuencia[seqIndex],show);
				// sonido
				//if (show) 
				(sonidos[secuencia[seqIndex]] as Sound).play();
				seqIndex++; // avanzar index de secuencia
				//if (!show) seqIndex++; // al apagar, avanzar index de secuencia
				// esperar medio segundo
				TweenLite.delayedCall(1,mostrarMostrar);
				//TweenLite.delayedCall(1,mostrarMostrar,[!show]);
			} else {
				// fin de mostrar
				this.cambiarEstado();
			}
		}
		
		public function resetSecuencia() {
			secuencia=new Array();
		}
		public function generarSecuencia(lon:Number=4) {
				// crear nueva secuencia
				if (secuencia==null) resetSecuencia();
				//// sin repetir baldosas
				//var baldosas:Array=new Array(0,1,2,3,4,5,6,7,8,9);
				//if (seqLen>baldosas.length) seqLen=baldosas.length; // si no se pueden repeteri, maximo tantas como baldosas
				// de la longitud actual
				var bal:Number;
				for (var i:int=0;i<lon;i++) {
					//var bal:Number=(baldosas.splice(Math.random()*baldosas.length,1)[0] as Number);
					do {
						bal=Math.floor(Math.random()*9);
					} while (secuencia.length>0 && bal==secuencia[secuencia.length-1]);
					secuencia.push(bal);
				}
			trace(secuencia);
		}
		
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     JUGAR
		// ---------------------------------------------------------------------------		
		public var coolDown:Boolean=true;
		public var coolDownTimer:Timer=null;
		public var jugarAnterior:Number=-1;			// ultima pulsacion, para apagar rapido
		public var jugarDelayedCall:TweenLite=null; // delayed call, para no apagar anterior delayed
		public var jugarNoActionTimer:Timer=null;
		public function jugarInit() {
			trace("JUGAR");
			this.arduinoApagarTodos();
			(new sonidoTurno()).play();
			jugarAnterior=-1;
			jugarNoActionTimer=new Timer(30*1000,1); // no-action-timer 10 sec.
			jugarNoActionTimer.addEventListener(TimerEvent.TIMER, jugarNoActionTimerComplete);
			jugarNoActionTimer.start();
			coolDownTimer=new Timer(250,1); // medio segundo (1 sola vez)
			coolDownTimer.addEventListener(TimerEvent.TIMER, jugarCoolDownComplete);
			coolDown=true;
			baldosaAnterior=NaN;
			this.arduinoEventOn=jugarPulso;
		}
		public function jugarNoActionTimerComplete(e:Event) {
			// ha pasado mucho tiempo sin pulsar
			// directamente:
			//  -  perder (quedan vidas)
			//  -  game over (sale pantalla de fin)
			//  -  espera (sin decir fin de partida ni nada)
			this.cambiarEstado(this.E_FIN); // game-over
		}
		public function jugarFin() {
			arduinoEventOn=null; // quitar event listener
			if (jugarNoActionTimer!=null) {
				jugarNoActionTimer.stop();
				jugarNoActionTimer.removeEventListener(TimerEvent.TIMER, jugarNoActionTimerComplete);
				jugarNoActionTimer=null;
			}
			if (coolDownTimer!=null) {
				coolDownTimer.stop();
				coolDownTimer.removeEventListener(TimerEvent.TIMER, jugarCoolDownComplete);
				coolDownTimer=null;
			}
		}
		public function jugarPulso(i:Number) {
			if (this.coolDown && i!=baldosaAnterior) { // no recibir pulsos muy seguidos. (no responden hasta coolDown=true) ni repetir baldosa (se pulsa al soltarla)
				jugarNoActionTimer.reset();jugarNoActionTimer.start();
				baldosaAnterior=i; // almacenar anterior (para evitar pulsos dobles al soltarla)
				var correcto:Number=(secuencia[seqIndex] as Number);
				trace("pulsado: "+i+"     correcto("+seqIndex+")="+correcto);
				// apagar anterior
				if (jugarAnterior!=-1) {
					this.arduinoEncender(jugarAnterior,false); // apagar anterior
					// quitar DelayerCall
					//if (jugarDelayedCall!=null) {
					//	jugarDelayedCall.kill();
					//	jugarDelayedCall=null;
					//}
				}
				if (i==correcto) {
					// CORRECTO
					this.arduinoEncender(i,true);
					(sonidos[i] as Sound).play();
					jugarAnterior=i;
					//jugarDelayedCall=TweenLite.delayedCall(1,arduinoEncender,[i,false]);
					seqIndex++;
					if (seqIndex==secuencia.length) {
						// saltar a pantalla de GANAR
						this.cambiarEstado(this.E_GANAR);
					} else {
						// activar cooldown
						this.coolDown=false;
						coolDownTimer.reset(); coolDownTimer.start();
					}
				} else {
					// INCORRECTO
					this.arduinoEncenderTodos();   // encender todos
					this.arduinoEncender(i,false); // excepto el pulsado
					// saltar a pantalla de VIDAS
					this.cambiarEstado(this.E_PERDER);
				}
			}
		}
		public function jugarCoolDownComplete(e:Event) {
			coolDownTimer.stop();
			coolDown=true;
		}
		
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     GANAR
		// ---------------------------------------------------------------------------		
		public function ganarInit() {
			trace("GANAR");
			txtNivel.text=nivel.toString();
			this.nivel++;
			TweenLite.delayedCall(1,ganarSonido);
		}
		public function ganarSonido() {
			(new sonidoBien()).play();
			TweenLite.delayedCall(4,this.cambiarEstado,[this.E_MOSTRAR]);
		}
		public function ganarFin() {
			this.generarSecuencia(seqDelta); // ampliar secuencia
		}
		
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     PERDER
		// ---------------------------------------------------------------------------		
		import flash.media.SoundMixer;
		public function perderInit() {
			trace("PERDER");
			SoundMixer.stopAll(); // silencio todo
			(new sonidoMal()).play();
			this.vidas--;
			txtVidas.text=vidas.toString();
			if (vidas>0) {
				// continuar con misma secuencia
				TweenLite.delayedCall(5,cambiarEstado,[E_MOSTRAR]);
			} else {
				// game over
				TweenLite.delayedCall(5,cambiarEstado,[E_FIN]);
			}
		}
		public function perderFin() {
		}
		
		
		// ---------------------------------------------------------------------------
		// ---------------------------------------------------------------------------
		//                                     FIN
		// ---------------------------------------------------------------------------		
		public function finInit() {
			trace("FIN");
			(new sonidoFin()).play();
			this.arduinoApagarTodos();
			resetSecuencia();
			TweenLite.delayedCall(10,this.cambiarEstado,[this.E_ESPERA]);
		}
		public function finFin() {
			this.arduinoApagarTodos(); // por si acaso
		}
		
		
	}
	
}
