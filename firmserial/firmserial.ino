#include <strings.h>

char paramSeparator=' ';
char commandSeparator='\n';

// typedefs
struct command_str {
  String cmd;
  int argc;
  uint8_t values[10];
};
typedef void (*callback_func)(command_str*);
struct callback_elem{
  String name;
  callback_func function;
};
struct alert {
  int pin;
  uint8_t prevValue;
  boolean digital;
  uint8_t margin;
};
struct alert* alertList[100];


struct callback_elem callbackList[]={
  {"pinMode", _pinMode},
  {"digitalWrite", _digitalWrite},
  {"digitalRead", _digitalRead},
  {"analogWrite", _analogWrite},
  {"analogRead", _analogRead},
  {"digitalAlertSet", _digitalAlertSet},
  {"digitalAlertRemove", _digitalAlertRemove},
  {"digitalAlertRemoveAll", _digitalAlertRemoveAll},
  {"analogAlertSet", _analogAlertSet},
  {"analogAlertRemove", _analogAlertRemove},
  {"analogAlertRemoveAll", _analogAlertRemoveAll},
  {"alertRemoveAll", _alertRemoveAll}
};
void _pinMode(struct command_str* comando) {if (comando->argc==2) pinMode(comando->values[0],comando->values[1]);}  // 1=input 0=output
void _digitalWrite(struct command_str* comando) {if (comando->argc==2) digitalWrite(comando->values[0],comando->values[1]);}
void _digitalRead(struct command_str* comando) {
  if (comando->argc==1) {
    Serial.print("d ");
    Serial.print(comando->values[0]);
    Serial.print(paramSeparator);
    Serial.print(digitalRead(comando->values[0]));
    Serial.print(commandSeparator);
  }
}
void _analogWrite(struct command_str* comando) {if (comando->argc==2) analogWrite(comando->values[0], comando->values[1]);}
void _analogRead(struct command_str* comando) {
  if (comando->argc==1) {
    Serial.print("a ");
    Serial.print(comando->values[0]);
    Serial.print(paramSeparator);
    Serial.print(analogRead(comando->values[0]));
    Serial.print(commandSeparator);
  }
}
void _digitalAlertSet(struct command_str* comando){
  if (comando->argc==1) {
      int freepos=-1;
      int elems=sizeof(alertList)/sizeof(struct alert *);
      for (int i=0;i<elems;i++) {
        struct alert* elem=alertList[i];
        if (elem==NULL) {
          if (freepos==-1) freepos=i;
          break;
         }
        if (elem->digital && elem->pin==comando->values[0]) {freepos=-1;break;}
      }
      if (freepos>-1) {
        struct alert *elem=new (struct alert);
        elem->pin=comando->values[0];
        elem->prevValue=digitalRead(comando->values[0]);
        elem->digital=true;
        alertList[freepos]=elem;
        //Serial.println("alert set");
      } //else Serial.println("alert already set");
  }
} 
void _digitalAlertRemove(struct command_str* comando) {
  if (comando->argc==1) {
      int elems=sizeof(alertList)/sizeof(struct alert *);
      for (int i=0;i<elems;i++) {
        struct alert* elem=alertList[i];
        if (elem!=NULL) {
          if (elem->digital && elem->pin==comando->values[0]) {
            delete elem;
            elem=NULL;
            alertList[i]=NULL;
            //Serial.println("alert removed");
            return;
          }
        }
      }
      //Serial.println("alert was not set");
  }
}
void _digitalAlertRemoveAll(struct command_str* comando) {
  int elems=sizeof(alertList)/sizeof(struct alert *);
  for (int i=0;i<elems;i++) {
    struct alert* elem=alertList[i];
    if (elem!=NULL && elem->digital) {
        delete elem;
        elem=NULL;
        alertList[i]=NULL;
      }
    }
}
void _analogAlertSet(struct command_str* comando){
  if (comando->argc==2) {
      int freepos=-1;
      int elems=sizeof(alertList)/sizeof(struct alert *);
      for (int i=0;i<elems;i++) {
        struct alert* elem=alertList[i];
        if (elem==NULL) {
          if (freepos==-1) freepos=i;
          break;
         }
        if ((!elem->digital) && elem->pin==comando->values[0]) {freepos=-1;break;}
      }
      if (freepos>-1) {
        struct alert *elem=new (struct alert);
        elem->pin=comando->values[0];
        elem->prevValue=analogRead(comando->values[0]);
        //Serial.println(elem->preValue);
        elem->margin=comando->values[1];
        //Serial.println(elem->margin);
        elem->digital=false;
        alertList[freepos]=elem;
        //Serial.println("alert set");
      } //else Serial.println("alert already set");
  }
} 
void _analogAlertRemove(struct command_str* comando) {
  if (comando->argc==1) {
      int elems=sizeof(alertList)/sizeof(struct alert *);
      for (int i=0;i<elems;i++) {
        struct alert* elem=alertList[i];
        if (elem!=NULL) {
          if ((!elem->digital) && elem->pin==comando->values[0]) {
            delete elem;
            elem=NULL;
            alertList[i]=NULL;
            //Serial.println("alert removed");
            return;
          }
        }
      }
      //Serial.println("alert was not set");
  }
}
void _analogAlertRemoveAll(struct command_str* comando) {
  int elems=sizeof(alertList)/sizeof(struct alert *);
  for (int i=0;i<elems;i++) {
    struct alert* elem=alertList[i];
    if (elem!=NULL && (!elem->digital)) {
        delete elem;
        elem=NULL;
        alertList[i]=NULL;
      }
    }
}
void _alertRemoveAll(struct command_str* comando) {
  int elems=sizeof(alertList)/sizeof(struct alert *);
  for (int i=0;i<elems;i++) {
    struct alert* elem=alertList[i];
    if (elem!=NULL) {
        delete elem;
        elem=NULL;
        alertList[i]=NULL;
      }
    }
}



struct command_str* analizarComando(String comando) {
  struct command_str* cmd=new (struct command_str)();
  int fin=0;
  int argc=-1;
  String arg;
  while (comando.length()>0) {
    fin=comando.indexOf(paramSeparator);
    if (fin<0) fin=comando.length(); // capture to the end
    if (fin>-1) {
      arg=comando.substring(0,fin);
      if (argc==-1) {
        cmd->cmd=arg; // first is command
      } else {  // next are params
        cmd->values[argc]=arg.toInt();
      }
      argc++;
      comando=comando.substring(fin+1,comando.length()); // continue on string left
    }
  }  
  cmd->argc=argc;
  if (fin>0) return cmd; else return NULL; // no commands
}


void ejecutarComando(struct command_str* cmd) {
  int elems=sizeof(callbackList)/sizeof(callback_elem);
  for (int i=0;i<elems;i++) {
    callback_elem elem=callbackList[i];
    if (elem.name.equals(cmd->cmd)) {
      // ejecutar comando
      elem.function(cmd);
    }
  }
}


void setup() {
  Serial.begin(115200); // 115200  // 9600
  //pinMode(ledPin,OUTPUT);
  //digitalWrite(ledPin,LOW);
  //pinMode(resetPin,INPUT);
  //digitalWrite(resetPin,HIGH); // pull-up
}

String comando="";
void loop() {
  // check input (serial commands)
  while (Serial.available()) {
    char inChar = (char)Serial.read(); 
    if (inChar==commandSeparator) {      // Analizar comando
      struct command_str* cmd=analizarComando(comando);
      if (cmd!=NULL) {
        ejecutarComando(cmd);         // buscar callback 
        delete cmd;
        cmd=NULL;     
      } // else Ignorar comando
      comando=""; // reset comando
    } else {
      comando+=inChar;
    }
  } 
  // check for alerts
  struct command_str localCommand;
  int elems=sizeof(alertList)/sizeof(struct alert *);
  for (int i=0;i<elems;i++) {
    struct alert* elem=alertList[i];
    if (elem!=NULL) {
      uint8_t current;
      if (elem->digital) current=digitalRead(elem->pin); else current=analogRead(elem->pin);
      boolean shoot=false;
      if (elem->digital && elem->prevValue!=current) shoot=true;
      if (!elem->digital && abs(elem->prevValue-current)>elem->margin) shoot=true;
      if (shoot) {
        localCommand.argc=1;
        localCommand.values[0]=elem->pin;
        if (elem->digital) _digitalRead(&localCommand);
        else _analogRead(&localCommand);
        elem->prevValue=current; // update prevValue
      }
    }
  }
}



