package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import com.cubensisproject.ANE.arduinoConnector.ArduinoConnector;
	import flash.utils.ByteArray;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	
	public class Test extends MovieClip {
		
		public var arduino:ArduinoConnector=null;
		
		public function Test() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE,init);
		}
		
		public function init(e:Event) {
			removeEventListener(Event.ADDED_TO_STAGE,init);
			
			stage.scaleMode=StageScaleMode.NO_BORDER;
			stage.align=""; // center vertical & horizontal
			stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			
			bNew.addEventListener(MouseEvent.CLICK, bNewClick);
			bIsSupported.addEventListener(MouseEvent.CLICK, bIsSupportedClick);
			bConnect.addEventListener(MouseEvent.CLICK, bConnectClick);
			bIsConnected.addEventListener(MouseEvent.CLICK, bIsConnectedClick);
			bDisconnect.addEventListener(MouseEvent.CLICK, bDisconnectClick);
			
			bReset.addEventListener(MouseEvent.CLICK, bResetClick);
			bBytesAvailable.addEventListener(MouseEvent.CLICK, bBytesAvailableClick);
			bOn13.addEventListener(MouseEvent.CLICK, bOn13Click);
			bOff13.addEventListener(MouseEvent.CLICK, bOff13Click);
			bPinMode.addEventListener(MouseEvent.CLICK, bPinModeClick);
			bRead13.addEventListener(MouseEvent.CLICK, bRead13Click);
			bReadAll.addEventListener(MouseEvent.CLICK, bReadAllClick);
			
			bReadWrite.addEventListener(MouseEvent.CLICK, bReadWriteClick);
			bWriteOnRead.addEventListener(MouseEvent.CLICK, bWriteOnReadClick);
			
			bDispose.addEventListener(MouseEvent.CLICK, bDisposeClick);
			bNull.addEventListener(MouseEvent.CLICK, bNullClick);
		}
		
		public function bNewClick(e:Event) {
			arduino=new ArduinoConnector();
		}
		public function bIsSupportedClick(e:Event) {
			tIsSupported.text=arduino.isSupported().toString();
		}
		public function bConnectClick(e:Event) {
			arduino.connect();
			//arduino.setBaudrate();
		}
		public function bIsConnectedClick(e:Event) {
			tIsConnected.text=arduino.isConnected().toString();
		}
		public function bDisconnectClick(e:Event) {
			arduino.disconnect();
		}
		
		public function bResetClick(e:Event) {
			arduino.reset();
		}
		public function bBytesAvailableClick(e:Event) {
			tBytesAvailable.text=arduino.bytesAvailable().toString();
		}
		public function bOn13Click(e:Event) {
			var b:ByteArray=new ByteArray();
			b.writeUTFBytes("digitalWrite 13 1\n");
			arduino.write(b);
		}
		public function bOff13Click(e:Event) {
			var b:ByteArray=new ByteArray();
			b.writeUTFBytes("digitalWrite 13 0\n");
			arduino.write(b);
		}
		
		public function bPinModeClick(e:Event) {
			var b:ByteArray=new ByteArray();
			b.writeUTFBytes("pinMode 13 1\n");
			arduino.write(b);
		}
		public function bRead13Click(e:Event) {
			var b:ByteArray=new ByteArray();
			b.writeUTFBytes("digitalRead 13\n");
			arduino.write(b);
		}
		public function bReadAllClick(e:Event) {
			var c:int;
			tRead.text="";
			while (arduino.bytesAvailable()) {
				c=arduino.read(1).readByte();
				tRead.text+=String.fromCharCode(c);
			}
		}
		
		public function bReadWriteClick(e:Event) {
			var c:int;
			tRead.text="";
			var pares:Boolean=false;
			var envia:ByteArray=new ByteArray();
			envia.writeUTFBytes("digitalRead 13\n");
			envia.position=0;
			trace("enviando: "+envia.bytesAvailable);
			arduino.write(envia);
			envia.clear();
			trace("recibiendo: "+arduino.bytesAvailable());
			while (arduino.bytesAvailable()) {
				c=arduino.read(1).readByte();
				trace(String.fromCharCode(c));
				tRead.text+=String.fromCharCode(c);
				pares=!pares;
			}
		}
		/*
			trace("---");
			envia.writeUTFBytes("digitalRead 13\n");
			trace(arduino.isConnected());
			arduino.write(envia);
			envia.clear();
			trace(arduino.isConnected());
		}
		//*/
		public function bWriteOnReadClick(e:Event) {
			var c:int;
			tRead.text="";
			while (arduino.bytesAvailable()) {
				c=arduino.read(1).readByte();
				trace(arduino.isConnected());
				tRead.text+=String.fromCharCode(c);
			}
			var envia:ByteArray=new ByteArray();
			envia.writeUTFBytes("digitalRead 13\n");
			arduino.write(envia);
			envia.clear();
		}
		/*
			var c:int;
			tRead.text="";
			var done:Boolean=false;
			var received:Number=3;
			var envia:ByteArray=new ByteArray();
			envia.writeUTFBytes("digitalRead 13\n");
			arduino.write(envia);
			envia.clear();
			while (arduino.bytesAvailable()) {
				c=arduino.read(1).readByte();
				tRead.text+=String.fromCharCode(c);
				if (!done && received==0) {
					done=true;
					envia.writeUTFBytes("digitalRead 13\n");
					arduino.write(envia);
					envia.clear();
				}
				received--;
			}
		}
		//*/
		
		public function bDisposeClick(e:Event) {
			arduino.dispose();
		}
		public function bNullClick(e:Event) {
			arduino=null;
		}
		
	} // end-class
}
