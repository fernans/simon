package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	
	public class Simulador extends MovieClip {
		
		private const OFF:Number=1;
		private const ON:Number=2;
		
		public function Simulador() {
			// constructor code
			b0.gotoAndStop(OFF);
			b1.gotoAndStop(OFF);
			b2.gotoAndStop(OFF);
			b3.gotoAndStop(OFF);
			b4.gotoAndStop(OFF);
			b5.gotoAndStop(OFF);
			b6.gotoAndStop(OFF);
			b7.gotoAndStop(OFF);
			b8.gotoAndStop(OFF);
			
			b0.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b1.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b2.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b3.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b4.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b5.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b6.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b7.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b8.addEventListener(MouseEvent.MOUSE_DOWN, mouse_down);
			b0.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b1.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b2.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b3.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b4.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b5.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b6.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b7.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			b8.addEventListener(MouseEvent.MOUSE_UP, mouse_up);
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla_down);
			stage.addEventListener(KeyboardEvent.KEY_UP, tecla_up);
		}
		
		public function mouse_down(e:Event=null) {
			var t:MovieClip=(e.target as MovieClip);
			if (t!=null) {
				//t.gotoAndStop(ON);
				tecla(Number(t.name.substr(1)),true);
			}
		}
		public function mouse_up(e:Event=null) {
			var t:MovieClip=(e.target as MovieClip);
			if (t!=null) {
				//t.gotoAndStop(OFF);
				tecla(Number(t.name.substr(1)),false);
			}
		}
		
		
		var keys:Object = {};
		public function tecla_down(e:KeyboardEvent=null) {
			if(!Boolean(e.keyCode in keys)) {
				keys[e.keyCode] = true;
				tecla(e.keyCode, true); // encender
			}
		}
		public function tecla_up(e:KeyboardEvent=null) {
			delete keys[e.keyCode];
			tecla(e.keyCode, false); // apagar
		}
		
		public function tecla(keyCode:uint,modeOn:Boolean=true) {
			switch(keyCode) {
				case 0:
				case Keyboard.NUMBER_7:
				case Keyboard.NUMPAD_7:
				case Keyboard.Q:
					this.enviarComando(0,modeOn);
				break;
				case 1:
				case Keyboard.NUMBER_8:
				case Keyboard.NUMPAD_8:
				case Keyboard.W:
					this.enviarComando(1,modeOn);
				break;
				case 2:
				case Keyboard.NUMBER_9:
				case Keyboard.NUMPAD_9:
				case Keyboard.E:
					this.enviarComando(2,modeOn);
				break;
				// -----------------------------------------
				case 3:
				case Keyboard.NUMBER_4:
				case Keyboard.NUMPAD_4:
				case Keyboard.A:
					this.enviarComando(3,modeOn);
				break;
				case 4:
				case Keyboard.NUMBER_5:
				case Keyboard.NUMPAD_5:
				case Keyboard.S:
					this.enviarComando(4,modeOn);
				break;
				case 5:
				case Keyboard.NUMBER_6:
				case Keyboard.NUMPAD_6:
				case Keyboard.D:
					this.enviarComando(5,modeOn);
				break;
				// -----------------------------------------
				case 6:
				case Keyboard.NUMBER_1:
				case Keyboard.NUMPAD_1:
				case Keyboard.Z:
					this.enviarComando(6,modeOn);
				break;
				case 7:
				case Keyboard.NUMBER_2:
				case Keyboard.NUMPAD_2:
				case Keyboard.X:
					this.enviarComando(7,modeOn);
				break;
				case 8:
				case Keyboard.NUMBER_3:
				case Keyboard.NUMPAD_3:
				case Keyboard.C:
					this.enviarComando(8,modeOn);
				break;
				// -----------------------------------------
				case 0:
				case Keyboard.NUMBER_0:
				case Keyboard.NUMPAD_0:
				case Keyboard.SPACE:
					if (modeOn) this.visible=!this.visible;
				break;
				// -----------------------------------------
				default:
				break;
			}
		}
		
		public function enviarComando(n:Number=1, modeOn:Boolean=true) {
			var m:Simon=(this.parent as Simon);
			if (m!=null) m.arduinoPulsado(n,modeOn);
		}
		
		// -----------------------------------------------------------------
		
		
		public function on(n:Number=1, modeOn:Boolean=true) {
			var t:MovieClip=null;
			switch(n) {
				case 0: t=b0; break;
				case 1: t=b1; break;
				case 2: t=b2; break;
				case 3: t=b3; break;
				case 4: t=b4; break;
				case 5: t=b5; break;
				case 6: t=b6; break;
				case 7: t=b7; break;
				case 8: t=b8; break;
				default: break;
			}
			if (t!=null) t.gotoAndStop((modeOn)?ON:OFF);
		}
		
		public function off(n:Number=1) {
			this.on(n,false); // apagar
		}
		
	}
	
}
