/* MATRIX browser sandbox. All activity and timestamps are simulated.
 * Data never leave this document. The tour and sandbox share the renderer. */
'use strict';
(() => {
 const $ = id => document.getElementById(id);
 const sim=$('sim'), side=$('side'), chat=$('chat'), terminal=sim.querySelector('.term');
 const t=JSON.parse($('strings').textContent);
 const motion=matchMedia('(prefers-reduced-motion: reduce)');
 const mobile=matchMedia('(max-width:760px)');
 const themes={Classic:'#55eda1',Neon:'#c0fe39',Ice:'#66dafa',Amber:'#ffc268',Pink:'#ff8bc6',Violet:'#ba9bff',White:'#fafafa',Dark:'#83b5fa',Minimal:'#a2acb0'};
 const colours=Object.values(themes);
 const members=['mxl','alice','tom','leah','bob','nova','sami','luna','iris','jack','dan','eve','akira','nico','tobi','zoe','kasia','emma','paolo'];
 const topics=['Welcome to #irssi · terminal life, scripts and tips','#linux · from kernel to prompt','#cafe · coffee and conversation','#matrix · experiments in colour','#help · ask away'];
 const modes={i:'Invite only',m:'Moderated',n:'No external',p:'Private',s:'Secret',t:'Topic lock'};
 const eventNames=['JOIN','PART','QUIT','Netsplit'];
 const starts=[0,10,20,30,40,50,65,80,95,110,125];
 const intro=[
   ['alice','Morning! Anyone here using Irssi in Screen?'],
   ['bob','Every day. I keep two networks side by side.'],
   ['leah','Same here. I just opened #linux.'],
   ['tom','Did you try the new sidebar?'],
   ['mxl','Yes! I can finally tell the two #help channels apart.'],
   ['JOIN','nova'],['nova','Hi everyone!'],['iris','Hey nova. How was the trip?'],
   ['nova','Sunny. And I got the new setup working.'],
   ['alice','mxl, is the meetup still on for tonight?'],
   ['mxl','Yes, 19:00. I’ll send the details.'],
   ['tom','Perfect. I’ll bring the coffee.'],
   ['PART','leah'],['eve','I have a demo of the new themes.'],
   ['alice','Ice or Violet?'],['mxl','Let’s try both.'],['QUIT','tom'],
   ['bob','Check your inbox, mxl.'],['nova','I added a note for the meetup.'],
   ['alice','See you there!']
 ];
 const esc=x=>String(x).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
 const time=x=>Math.floor(x/60)+':'+String(x%60).padStart(2,'0');
 const localDate=ms=>{const d=new Date(ms);return new Date(+d-d.getTimezoneOffset()*60000).toISOString().slice(0,16);};
 const human=ms=>new Date(ms).toLocaleString('en-GB',{dateStyle:'short',timeStyle:'short'});
 const btn=(key,label,cls='',disabled=false)=>'<button type="button" class="'+cls+'" data-act="'+esc(key)+'"'+(disabled?' disabled':'')+'>'+label+'</button>';
 const row=(key,label,v='›',cls='',disabled=false)=>btn(key,'<span>'+esc(label)+'</span><span>'+esc(v)+'</span>','row '+cls,disabled);
 const info=x=>'<div class="info">'+esc(x)+'</div>';
 const section=x=>'<div class="section">'+esc(x)+'</div>';
 const acts=(...a)=>'<div class="actions">'+a.join('')+'</div>';
 const on=v=>v?'On':'Off';
 const sw=(key,label,v)=>row(key,label,on(v),v?'active':'');
 const paths=['matrixirc.org','docs.matrixirc.org','github.matrixirc.org','download.matrixirc.org','roadmap.matrixirc.org','issues.matrixirc.org'];
 let state, view='', trail=[], tour=true, running=!motion.matches, position=0, scene=-1, step=0;
 let nick='alice', draft={}, choice=-1, field='', colourKey='', access='', pending=new Set(), masked=false;
 let lastInput=Date.now(), timer=0,auto=0;
 const active=()=>state.rooms[state.id];
 const noteDue=()=>state.notes.filter(n=>n.due && !n.done && n.due<=Date.now());
 function room(name,i,network=0) {
   const messages=i===0?intro.slice(0,14):i===1?[['sami','Any tips for keeping a session open?'],['eve','Try GNU Screen.'],['sami','mxl, is your session still up?']]:i===5?[['alice','Can you share the address?'],['mxl','Room 4, by the library.'],['alice','Thanks! See you at seven.']]:[['JOIN','alice'],['bob','Hello '+name+'!'],['iris',topics[i]||'Hello there!'],['mxl','Good evening.']];
   return {name,network,pm:!name.startsWith('#'),topic:topics[i]||'Private conversation',messages,unread:i===1||i===5?1:0,
     flags:'nt',Hide:false,Park:false,Mute:false,key:'',limit:'',vis:{},lists:{b:['*!*@noise.example'],e:[],I:[]},draft:''};
 }
 function initial(){
   const rooms=['#irssi','#linux','#cafe','#matrix','#help','alice'].map((name,i)=>room(name,i,i===3||i===4?1:0));
   return {rooms,id:0,fold:[false,false],theme:'Classic',arrow:0,host:{},colour:3,fx:'Off',vis:{},
      notes:[{text:'Meet the team at 19:00',due:Date.now()+3600000,done:false},{text:'Check the channel topic'}]};
 }
 const fx=document.createElement('canvas');
 fx.id='fx';fx.ariaHidden='true';terminal.prepend(fx);
 const priv=$('masked').querySelector('canvas');
 // Sparse fixed-size trails, drawn only for visible canvases.
 function rain(canvas,ms,ink,stars=false) {
   const w=canvas.clientWidth,h=canvas.clientHeight;
   if(!w||!h||canvas.getBoundingClientRect().bottom<0||canvas.getBoundingClientRect().top>innerHeight)return;
   if(canvas.width!==w||canvas.height!==h){canvas.width=w;canvas.height=h;}
   const c=canvas.getContext('2d'); c.clearRect(0,0,w,h); c.font='13px DM,monospace';
   for(let x=0;x<w;x+=18){
     const y=(ms*(.023+x%17*.0015)+x*x*1.95)%(h+300);
     for(let j=0;j<(stars?1:19);j++){
       const py=y-j*16;
       if(py<0||py>h+16)continue;
       c.fillStyle=j===0?'#ccffdf':ink;
       c.globalAlpha=(1-j/19)*(canvas===$('rain')?.33:canvas===fx?.24:.74);
       c.fillText(stars?'✦':'アネカキツイワホク01シルテモサ7'[Math.floor(x+j*7+ms/720)%17],x,py);
     }
   }
 }
 function paint(){
   if(document.hidden)return;
   const now=motion.matches?0:performance.now();
   rain($('rain'),now,'#3feb8b');
   if(masked)rain(priv,now,themes[state.theme]);
   else if(!fx.hidden)rain(fx,now,themes[state.theme],state.fx==='Stars');
 }
 for(const [name,colour] of Object.entries(themes)) {
   const b=document.createElement('button');b.title=name;b.ariaLabel=name;b.dataset.act='theme:'+name;
   b.style.background=colour;$('swatches').append(b);
 }
 function applyTheme() {
   const key=state.theme;
   sim.style.setProperty('--accent',themes[key]);
   sim.style.setProperty('--shade',key==='Amber'?'#ffdab2':key==='Pink'?'#fabce3':key==='Violet'?'#d3baff':'#9ddbd8');
   sim.style.setProperty('--term',key==='Dark'?'#0c101c':'#050806');
   sim.style.setProperty('--panel',key==='Dark'?'#101829':'#090f0c');
   for(const b of $('swatches').querySelectorAll('button'))b.setAttribute('aria-pressed',String(b.title===key));
   fx.hidden=state.fx==='Off'||key==='Minimal';
 }
 function renderChat(){
   const r=active(),label=r.Hide?'-- hide --':r.name;
   const bottom=chat.scrollHeight-chat.scrollTop-chat.clientHeight<10||chat.dataset.room!==String(state.id);
   $('topic').innerHTML=btn('drawer','☰').replace('type=', 'id="drawer" aria-label="Networks" type=')+(mobile.matches?btn('menu','Menu','em')+' '+(r.pm?'':btn('channel','[i]','em')):'')+' <b>'+esc(label)+'</b>'+esc(r.Hide?'':r.topic);
   chat.dataset.room=String(state.id);
   chat.innerHTML=r.messages.map(([who,msg],i)=>{
     const stamp='<time>[18:'+String(10+Math.floor(i/6)%50).padStart(2,'0')+':'+String((i*13)%60).padStart(2,'0')+']</time>';
     if(who==='*')return '<div class="em">'+stamp+esc(msg)+'</div>';
     if(eventNames.includes(who)){
       if((r.vis[who]??state.vis[who])===false)return '';
       const colour=colours[state.host[who]??state.host.all]||'inherit';
       return '<div class="note">'+stamp+(who==='JOIN'?'››› ':'‹‹‹ ')+esc(msg)+' [<span style="color:'+colour+'">'+esc(msg)+'@irc.example</span>] '+(who==='JOIN'?'has joined '+esc(label):who==='PART'?'has left '+esc(label):'has quit')+'</div>';
     }
     const idx=members.indexOf(who),colour=who==='mxl'?'var(--accent)':colours[(idx+1)%7];
     return '<div class="msg">'+stamp+btn('user:'+who,'<i>&lt;</i><span style="color:'+colour+'">'+esc(who)+'</span><i>&gt;</i>')+'<span class="'+(msg.includes('mxl')?'notice':'')+'">'+esc(msg)+'</span></div>';
   }).join('');
   if(bottom||tour)chat.scrollTop=chat.scrollHeight;
   $('nicks').innerHTML=section(r.pm?'PM':'Users · '+members.length)+(r.pm?[r.name,'mxl']:members).map((m,i)=>row('user:'+m,r.pm?'·':i<2?'@':i<5?'+':'·',m,'em')).join('');
   const alerts=state.rooms.reduce((n,x)=>n+(x.Mute?0:x.unread),0);
   $('status').textContent=['IRCnet','Libera'][r.network]+' / '+label+(r.pm?'':'  +'+r.flags)+'  │  '+(alerts?'Inbox '+alerts:'mxl')+(r.Mute?'  [M]':'')+(r.Park?'  [P]':'');
   $('entry').value=r.draft;
 }
 function networks(){
   let s='';
   for (let net=0;net<2;net++){
     const group=state.rooms.map((r,i)=>({...r,i})).filter(r=>r.network===net);
     const alerts=group.reduce((n,r)=>n+(r.Mute?0:r.unread),0);
     s+=row('fold:'+net,'[ '+['IRCnet','Libera'][net]+' ]',(alerts?'('+alerts+')  ':'')+(state.fold[net]?'[+]':'[−]'),'net');
     if(state.fold[net])continue;
     s+=info('Status   [mxl(+i)]');
     for(const pm of [false,true]){
       const rs=group.filter(r=>r.pm===pm).sort((a,b)=>Number(b.Park)-Number(a.Park));
       if(pm&&rs.length)s+=section('PM');
       for(const r of rs){
         const sel=r.i===state.id;
         const marker=sel?'<b style="color:'+colours[state.arrow]+'">└›</b> ':'<b class="muted">│ </b>';
         s+=btn('room:'+r.i,'<span>'+marker+(r.i+2)+'/'+esc(r.Hide?'-- hide --':r.name)+'</span><span>'+(r.Park?'[P]':'')+(r.Mute?'[M]':'')+(r.unread&&!r.Mute?'<b class="notice">('+r.unread+') · now</b>':sel&&!pm?'+'+r.flags:'')+'</span>','row'+(sel?' sel':''));
       }
     }
   }
   return s;
 }
 function flags(){
   const r=active(),selected=new Set(r.flags);
   for(const m of pending)selected.has(m)?selected.delete(m):selected.add(m);
   return [...selected].sort().join('');
 }
 function change(m){
   const f=new Set(flags());
   if(f.has(m))f.delete(m);
   else{f.add(m);if(m==='p')f.delete('s');if(m==='s')f.delete('p');}
   return new Set(Object.keys(modes).filter(k=>f.has(k)!==active().flags.includes(k)));
 }
 function visibility(global){
   const v=global?state.vis:active().vis;
   return section('Event Visibility')+eventNames.map(e=>sw('vis:'+e,'Show '+e,v[e]??state.vis[e]??true)).join('')+row('showall',global?'Reset to global':'Show all events');
 }
 function channel(){
   const r=active();
   return info((r.network?'Libera':'IRCnet')+' / '+(r.Hide?'-- hide --':r.name)+'  @mxl')+section('Matrix controls')+
   ['Hide','Park','Mute'].map(k=>sw('toggle:'+k,k+' channel',r[k])).join('')+
   section('Channel modes')+info('Current   +'+r.flags+'     '+pending.size+'/3')+
   Object.entries(modes).map(([m,title])=>row('mode:'+m,'+'+m+' '+title,on(flags().includes(m)),pending.has(m)?'sel':'',change(m).size>3)).join('')+
   info('Pending   '+([...pending].map(m=>(r.flags.includes(m)?'-':'+')+m).join(' ')||'–'))+
   acts(btn('confirm','[ Confirm ]','',!pending.size),btn('reset','[ Reset ]','',!pending.size))+
   section('Channel settings')+row('edit:topic','Edit topic')+row('edit:key','Channel key',on(!!r.key))+row('edit:limit','User limit',r.limit||'Off')+
   section('Access lists')+row('access:b','Bans +b')+row('access:e','Exceptions +e')+row('access:I','Invites +I')+
   section('Channel overview')+row('information','Information')+row('people','People')+row('statistics','Statistics')+visibility(false);
 }
 function notes(){
   let s=section('Notes ('+state.notes.length+')')+acts(btn('add','[ + Add note ]'))+info('Click a note to edit or delete');
   state.notes.forEach((n,i)=>{
     s+=row('pick:'+i,(choice===i?'▼ ':'› ')+n.text,'',choice===i?'sel':'');
     if(n.due)s+=info((n.done?'Done · ':'Due ')+human(n.due));
     if(choice===i)s+=acts(btn('editnote','[ Edit ]'),btn('remove','[ Delete ]'));
   });
   return s+section('Settings')+info('Zone · '+Intl.DateTimeFormat().resolvedOptions().timeZone)+row('colour:alert','Alert colour')+row('test','Preview a reminder');
 }
 function editor(){
   return section(choice<0?'New note':'Edit note')+
    '<form id="noteedit"><label>Note &gt;<textarea required maxlength="510" rows="3" placeholder="Meeting at 19:00">'+esc(draft.text||'')+'</textarea></label>'+
    sw('due','Reminder',!!draft.due)+(draft.due?'<label>Local date &amp; time<input required type="datetime-local" value="'+localDate(draft.due)+'"></label>':'')+
    acts('<button>[ Save note ]</button>',btn('back','[ Cancel ]'))+'</form>';
 }
 function popup(){
   const list=noteDue(),due=list[0];
   if(!due)return info('No reminders due.');
   return section('Reminder 1/'+list.length)+info(human(due.due))+'<p class="row">'+esc(due.text)+'</p>'+acts(btn('ack','[ OK ]'),btn('removeDue','[ Delete ]'));
 }
 function panel(){
   const r=active();
   switch(view){
    case '':return networks();
    case 'menu':return section('Personalisation')+row('styles','Appearance')+row('colours','Colour settings')+row('effects','Effects')+section('Messages')+row('inbox','Inbox')+row('notes','Notes')+row('global','Event Visibility')+section('Automation')+row('automation','Privacy')+section('System')+row('help','Help');
    case 'channel':return channel();
    case 'global':return visibility(true);
    case 'clear':return info('Clear all local choices for every channel?')+acts(btn('clearvis','[ Confirm ]'),btn('back','[ Cancel ]'));
    case 'edit':return section({key:'Channel key',topic:'Edit topic',limit:'User limit',mask:'Mask +'+access}[field])+
     '<form id="edit"><input class="field" aria-label="Demo value" maxlength="80" '+(field==='limit'?'type="number" min="1" max="9999"':field==='mask'?'required':'')+' value="'+esc(r[field]||'')+'">'+acts('<button>[ Review ]</button>',btn('back','[ Cancel ]'))+'</form>';
    case 'review':return info(field+' · '+(draft.value||'Off'))+acts(btn('apply','[ Confirm ]'),btn('back','[ Cancel ]'));
    case 'access':return section('Access list +'+access)+(r.lists[access].length?r.lists[access].map((x,i)=>row('drop:'+i,x,'Remove')).join(''):info('Empty list'))+row('edit:mask','+ Add');
    case 'drop':return info('Remove '+r.lists[access][choice]+'?')+acts(btn('dropok','[ Remove ]'),btn('back','[ Cancel ]'));
    case 'information':return section('Information')+info(r.Hide?'-- hide --':r.topic)+info('Users · 19')+info('Channel operators · 2')+info('Voices · 3')+info('IRC Operators · 1')+row('people','People');
    case 'people':return section('IRC Operators')+row('user:mxl','IRC@ mxl')+section('Channel operators')+members.map((m,i)=>(i===2?section('Voice'):i===5?section('Users'):'')+row('user:'+m,(i<2?'@':i<5?'+':'')+m)).join('');
    case 'statistics':return section('Statistics')+info('Messages · '+r.messages.filter(([a])=>!eventNames.includes(a)&&a!=='*').length)+eventNames.map(k=>info(k+' · '+r.messages.filter(([a])=>k===a).length)).join('');
    case 'user':return section(nick)+row('pm','Private message')+row('whois','WHOIS');
    case 'whois':return section(nick)+info(nick+'@irc.example')+info('Idle · 32 seconds')+info(nick==='mxl'?'IRC Operator':'Connected')+row('pm','Private message');
    case 'inbox':return section('Unread')+(state.rooms.map((x,i)=>x.unread&&!x.Mute?row('room:'+i,x.Hide?'-- hide --':x.name+' · '+x.messages.at(-1)[1],String(x.unread)):'').join('')||info('No unread messages'))+section('Queries')+state.rooms.map((x,i)=>x.pm?row('room:'+i,x.name):'').join('');
    case 'styles':return section('Style')+Object.keys(themes).map(k=>row('theme:'+k,k,k===state.theme?'✓':'',k===state.theme?'sel':'')).join('')+row('colours','Colour settings');
    case 'colours':return section('Theme')+row('styles','Style',state.theme)+section('Chat')+row('events','Events')+section('Sidebar')+row('colour:arrow','Active arrow');
    case 'events':return section('Event details')+['all','JOIN','PART','QUIT'].map(k=>row('colour:'+k,(k==='all'?'':k+' ')+'Ident@Host',state.host[k]===undefined?'Default':Object.keys(themes)[state.host[k]])).join('');
    case 'colour':return section(({arrow:'Active arrow',alert:'Alert colour',all:'Ident@Host'})[colourKey]||colourKey+' Ident@Host')+
     (['arrow','alert'].includes(colourKey)?'':row('paint:default','Default'))+
     colours.map((c,i)=>btn('paint:'+i,'<span style="color:'+c+'">■ '+Object.keys(themes)[i]+'</span>','row')).join('');
    case 'effects':return section('Channel FX')+['Off','Rain','Stars'].map(k=>row('fx:'+k,k,k===state.fx?'✓':'')).join('');
    case 'notes':return notes();
    case 'editor':return editor();
    case 'alert':return popup();
    case 'remove':return info('Delete this note?')+info(state.notes[choice]?.text||'')+acts(btn('delete','[ Delete note ]'),btn('back','[ Cancel ]'));
    case 'automation':return section('Privacy Timer')+[0,5,10,15,30,60].map(n=>row('timer:'+n,n?n+' min':'Off',(timer&&n===state.delay||!timer&&!n)?'✓':'')).join('')+section('Auto Privacy')+[0,5,10,15,30,60].map(n=>row('auto:'+n,n?n+' min':'Off',n===auto?'✓':'')).join('');
    case 'help':return paths.map(s=>'<a class="row" target="_blank" rel="noopener noreferrer" href="https://'+s+'">https://'+s+'</a>').join('');
   }
   return '';
 }
 function footer(){
   const size=noteDue().length;
   const box=side.querySelector('.foot');
   if(box)box.innerHTML=(size?btn('alert','<span class="pulse" style="color:'+colours[state.colour]+'">[REMINDER ('+size+')]</span>'):'')+btn('privacy','[ Privacy OFF ]');
 }
 function render(force=false){
   const scroll=side.querySelector('.scroll')?.scrollTop||0;
   applyTheme();renderChat();
   const title=({menu:'Menu',channel:'Channel',styles:'Appearance',automation:'Privacy',global:'Messages',events:'Chat events',colours:'Colour settings'})[view]||view.slice(0,1).toUpperCase()+view.slice(1);
   const head=view?btn('back','‹ '+esc(title))+btn('close','[ x ]'):(active().pm?'<span></span>':btn('channel','[i]'))+btn('menu','[ Menu ]')+(mobile.matches?btn('close','[ x ]'):'');
   side.innerHTML='<div class="sidehead">'+head+'</div><div class="scroll">'+panel()+'</div><div class="foot"></div>';
   const body=side.querySelector('.scroll');
   body.scrollTop=force?0:scroll;
   footer();
   $('masked').hidden=!masked;
   for(const el of [side, $('nicks'), sim.querySelector('.middle')])el.inert=masked;
   paint();
 }
 function open(name,remember=true){
   if(view!==name&&remember)trail.push(view);
   view=name;
   side.classList.add('opened');
   render(true);
 }
 function back(){
   const dest=trail.pop()||'';
   open(dest,false);
 }
 function close(){
   view='';trail=[];side.classList.remove('opened');pending.clear();render(true);
 }
 function mask(onOff){
   masked=onOff;timer=0;lastInput=Date.now();
   if(masked){document.activeElement?.blur();render();if(!tour)$('unlock').focus({preventScroll:true});}
   else render();
 }
 function switchTo(i){
   state.id=i;active().unread=0;state.fold[active().network]=false;
   close();
 }
 function pm(){
   const network=active().network;
   let id=state.rooms.findIndex(r=>r.network===network&&r.name===nick);
   if(id===-1){
     const x=room(nick,10,network);x.messages=[['*','Private conversation with '+nick]];
     id=state.rooms.push(x)-1;
   }
   switchTo(id);
 }
 function addNote(n){
   choice=n;
   draft=n>=0?{...state.notes[n]}:{text:'',due:0};
   if(draft.done)draft.due=0;
   open('editor');
   if(!tour)$('noteedit').querySelector('textarea').focus({preventScroll:true});
 }
 function takeControl(){
   lastInput=Date.now();
   if(!tour)return;
   tour=false;running=false;controls();
 }
 function message(who,msg){
   active().messages.push([who,msg]);renderChat();chat.scrollTop=chat.scrollHeight;
 }
 function dispatch(key){
   const [action,value]=key.split(':'),r=active(),n=Number(value);
   if(masked&&action!=='privacy')return;
   switch(action){
    case 'drawer':open('',false);break;
    case 'room':switchTo(n);break;
    case 'fold':state.fold[n]=!state.fold[n];render();break;
    case 'channel':if(!r.pm){pending.clear();open(action);}break;
    case 'user':nick=value;open('user');break;
    case 'pm':pm();break;
    case 'toggle':r[value]=!r[value];render();break;
    case 'mode':{const test=change(value);if(test.size<=3)pending=test;render();break;}
    case 'confirm':r.flags=flags();r.messages.push(['*','mxl sets mode +'+r.flags]);pending.clear();render();break;
    case 'reset':pending.clear();render();break;
    case 'edit':field=value;open('edit');break;
    case 'apply':
     if(field==='mask')r.lists[access].push(draft.value);else r[field]=draft.value;
     trail.pop();back();break;
    case 'drop':choice=n;open('drop');break;
    case 'dropok':r.lists[access].splice(choice,1);back();break;
    case 'vis':
     if(view==='global'){
       state.vis[value]=!(state.vis[value]??true);
       state.rooms.forEach(x=>delete x.vis[value]);
     }else r.vis[value]=!(r.vis[value]??state.vis[value]??true);
     render();break;
    case 'showall':if(view==='global')open('clear');else{eventNames.forEach(k=>r.vis[k]=true);render();}break;
    case 'clearvis':state.rooms.forEach(x=>x.vis={});back();break;
    case 'access':access=value;open(action);break;
    case 'theme':state.theme=value;state.arrow=Object.keys(themes).indexOf(value);state.host={};render();break;
    case 'fx':state.fx=value;render();break;
    case 'colour':colourKey=value;open(action);break;
    case 'paint':
     if(colourKey==='arrow')state.arrow=n;else if(colourKey==='alert')state.colour=n;
     else if(value==='default')delete state.host[colourKey];else state.host[colourKey]=n;
     back();break;
    case 'notes':choice=-1;open('notes');break;
    case 'pick':choice=n===choice?-1:n;render();break;
    case 'add':addNote(-1);break;
    case 'editnote':addNote(choice);break;
    case 'due':draft.due=draft.due?0:Date.now()+60000;render();break;
    case 'test':if(!noteDue().length)state.notes.unshift({text:'Meet the team · preview',due:Date.now()-1});choice=-1;render();break;
    case 'ack':if(noteDue()[0])noteDue()[0].done=true;if(!noteDue().length)back();else render();break;
    case 'removeDue':choice=state.notes.indexOf(noteDue()[0]);open('remove');break;
    case 'delete':state.notes.splice(choice,1);choice=-1;if(trail.at(-1)==='alert'&&!noteDue().length)trail.pop();back();break;
    case 'privacy':mask(!masked);break;
    case 'timer':state.delay=n;timer=n?Date.now()+n*60000:0;render();break;
    case 'auto':auto=n;render();break;
    case 'back':back();break;
    case 'close':close();break;
    default:open(action);
   }
 }
 side.addEventListener('input',e=>{
   if(view!=='editor')return;
   e.target.setCustomValidity('');
   if(e.target.matches('textarea'))draft.text=e.target.value;
   if(e.target.type==='datetime-local')draft.due=new Date(e.target.value).getTime();
 });
 side.addEventListener('submit',e=>{
   e.preventDefault();
   takeControl();
   if(e.target.id==='noteedit'){
     const input=e.target.querySelector('textarea');
     const when=e.target.querySelector('input');
     if(!draft.text.trim()||/[\u0000-\u001f\u007f-\u009f\u2028\u2029]/.test(draft.text)||new TextEncoder().encode(draft.text).length>510){
       input.setCustomValidity('Enter one line, up to 510 UTF-8 bytes.');input.reportValidity();return;
     }
     if(when&&(!Number.isFinite(draft.due)||draft.due<=Date.now())){when.setCustomValidity('Choose a future time.');when.reportValidity();return;}
     const item={text:draft.text.trim(),due:draft.due,done:draft.done&&draft.due===state.notes[choice]?.due};
     if(choice<0){state.notes.unshift(item);choice=0;}else state.notes[choice]=item;
     back();
   }else if(e.target.id==='edit'){
     draft.value=e.target.querySelector('input').value.trim();
     if(field==='mask'&&!draft.value)return;
     open('review');
   }
 });
 document.addEventListener('click',e=>{
   const a=e.target.closest('[data-act]');
   if(a){
     takeControl();
     if(a.dataset.act==='user:'+nick&&view==='user'&&e.detail===2)pm();
     else dispatch(a.dataset.act);
   }
 });
 $('unlock').onclick=()=>{takeControl();mask(false);};
 $('entry').onfocus=takeControl;
 $('entry').oninput=e=>active().draft=e.target.value;
 $('say').onsubmit=e=>{
   e.preventDefault();
   if(masked)return;
   takeControl();
   const value=$('entry').value.trim();
   if(!value)return;
   active().draft='';$('entry').value='';
   if(value[0]==='/'){
     const cmd=value.toLowerCase();
     if(cmd==='/inbox')open('inbox');
     else if(['/matrixhelp','/matrix help'].includes(cmd))open('help');
     else if(cmd==='/matrix menu')open('menu');
     else if(cmd==='/matrix menu off')close();
     else if(cmd==='/matrix next')switchTo(Math.max(0,state.rooms.findIndex(r=>r.unread&&!r.Mute)));
     else if(/^\/join #[a-z0-9_-]{1,20}$/.test(cmd)){
       const name=cmd.slice(6),net=active().network;
       let id=state.rooms.findIndex(x=>x.network===net&&x.name===name);
       if(id===-1){
         const x=room(name,12,net);x.topic='Welcome to '+name;x.messages=[['JOIN','mxl']];
         id=state.rooms.push(x)-1;
       }
       switchTo(id);
     }else message('*',t.unsupported);
   }else message('mxl',value);
 };
 ['keydown','pointerdown','pointermove'].forEach(evt=>sim.addEventListener(evt,()=>lastInput=Date.now(),{passive:true}));
 terminal.addEventListener('focusin',e=>{if(e.target.closest('.scroll'))takeControl();});
 const play='<svg class="icon" viewBox="0 0 24 24" fill="currentColor"><path d="M7 4v16l13-8Z"/></svg>';
 const pause=$('pause').innerHTML;
 function controls(){
   sim.classList.toggle('free',!tour);
   $('tour').setAttribute('aria-pressed',String(tour));
   $('free').setAttribute('aria-pressed',String(!tour));
   $('pause').title=$('pause').ariaLabel=running?t.pause:t.play;
   $('pause').innerHTML=running?pause:play;
   $('pos').value=position;
   $('scene').value=Math.max(scene,0);
   $('elapsed').textContent=time(position)+' / 2:20';
 }
 function show(sec){
   tour=true;position=(sec+140)%140;
   scene=starts.findLastIndex(a=>a<=position);step=position-starts[scene];
   state=initial();masked=false;trail=[];view='';pending.clear();choice=-1;auto=timer=0;
   let panelName='',offset=0;
   const rooms=state.rooms;
   if(scene===0){
     rooms[0].messages=[['*','MATRIX 5.5.0 FINAL · Irssi'],...intro.slice(0,11+Math.floor(step/2))];
   }else if(scene===1){
     rooms[1].messages=[['JOIN','mxl'],...rooms[1].messages,...intro.slice(5,5+step)];
     state.id=step>=5?3:1;
     state.fold[step>=5?0:1]=true;
   }else if(scene===2){
     rooms[0].messages=intro.slice(0,12+step);
     nick='alice';panelName=step<4?'':step<7?'user':'whois';
   }else if(scene===3){
     panelName=step<4?'inbox':'';
     if(step>=4){state.id=5;rooms[5].unread=0;}
     if(step>=7)rooms[5].messages.push(['mxl','I’ll bring the projector.']);
   }else if(scene===4){
     state.id=[3,1,2,0][Math.min(3,Math.floor(step/3))];
     rooms[state.id].unread=0;
   }else if(scene===5){
     panelName='channel';rooms[0].Park=step>=2;
     if(step>=4&&step<11)pending.add('i');
     if(step>=7&&step<11)pending.add('m');
     if(step>=11){rooms[0].flags='imnt';rooms[0].messages.push(['*','mxl sets mode +im']);}
     if(step>=4)offset=165;
   }else if(scene===6){
     panelName=step<4?'information':step<11?'people':'statistics';if(step>=8&&step<11)offset=130;
   }else if(scene===7){
     state.theme=step<3?'Classic':step<6?'Ice':step<9?'Violet':'Amber';
     state.arrow=Object.keys(themes).indexOf(state.theme);
     panelName=step<10?'styles':'events';state.host={JOIN:2,PART:4,QUIT:5};
     rooms[0].messages=intro.slice();
   }else if(scene===8){
     state.notes[0].due=Date.now()+(step<6?60000:-1000);
     choice=step<6?0:-1;
     panelName=step<6?'notes':step<9?'':step<13?'alert':'notes';
     state.notes[0].done=step>=13;
   }else if(scene===9){
     masked=step>=3;state.fx='Rain';
   }else if(scene===10){
     rooms[0].messages=intro.slice(0,15+Math.floor(step/2));
     rooms.forEach(x=>x.unread=0);
   }
   view=panelName;
   side.classList.toggle('opened',!!view||scene===4&&step<6);
   render(true);side.querySelector('.scroll').scrollTop=offset;controls();
 }
 function sandbox(panelName){
   if(tour){
     state=initial();masked=false;timer=auto=0;takeControl();close();
   }
   if(panelName){
     if(masked)mask(false);
     if(panelName==='channel'&&active().pm)switchTo(0);
     close();
     if(panelName==='net')open('',false);else dispatch(panelName);
   }
 }
 $('tour').onclick=()=>{running=true;show(0);};
 $('free').onclick=()=>sandbox();
 $('pause').onclick=()=>{running=!running;controls();};
 $('prev').onclick=()=>show(starts[(scene+starts.length-1)%starts.length]);
 $('next').onclick=()=>show(starts[(scene+1)%starts.length]);
 $('pos').oninput=e=>show(Number(e.target.value));
 $('scene').onchange=e=>show(starts[Number(e.target.value)]);
 $('reset').onclick=()=>{
   if(tour)show(0);
   else{state=initial();timer=auto=0;masked=false;close();}
 };
 $('try').onclick=()=>sandbox();
 document.querySelectorAll('.feat').forEach(el=>el.onclick=()=>{
   sandbox(el.dataset.show);sim.scrollIntoView({block:'center'});
 });
 $('full').onclick=async()=>{
   if(document.fullscreenElement){await document.exitFullscreen();return;}
   if(sim.classList.contains('max')){sim.classList.remove('max');return;}
   try{await sim.requestFullscreen();}catch{sim.classList.add('max');}
 };
 document.addEventListener('keydown',e=>{
   if(e.key==='Escape'){
     if(sim.classList.contains('max'))sim.classList.remove('max');
     else if(!tour&&!masked)close();
   }
 });
 addEventListener('resize',()=>{if(!tour&&view==='')render();paint();});
 mobile.addEventListener('change',()=>{if(view!=='editor'&&view!=='edit')render();});
 let lastSize=0;
 setInterval(()=>{
   if(tour){
     if(!document.hidden&&running)show(position+1);
     return;
   }
   if(!masked&&((timer&&Date.now()>=timer)||(auto&&Date.now()-lastInput>=auto*60000)))mask(true);
   const count=noteDue().length;
   if(count!==lastSize){footer();lastSize=count;}
 },1000);
 setInterval(()=>{if(!motion.matches)paint();},90);
 show(0);
 document.fonts.ready.then(()=>{chat.scrollTop=chat.scrollHeight;paint();});
 function direct(){if(location.hash==="#interactive"){sandbox();sim.scrollIntoView({block:'start',behavior:'instant'});}}
 addEventListener('hashchange',direct);direct();
})();
