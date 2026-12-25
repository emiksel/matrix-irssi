/*
 * MATRIX 5.3.0 browser demo. All traffic stays in this tab.
 * No IRC client, sockets, analytics or persistent storage.
 * Menu paths, palettes, timings, rank controls, PM grouping and masking
 * are modelled on the embedded 5.3.0 Perl source shipped with the site.
 */
(() => {
'use strict';
const host = document.getElementById('matrix-demo'), custom = document.getElementById('matrix-custom');
if (!host) return;
const $ = q => host.querySelector(q);
const esc = s => String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const cap = s => String(s).charAt(0).toUpperCase()+String(s).slice(1);
const dim = s => '<span class="mt-dim">'+s+'</span>', tint = s=>'<span class="mt-tint">'+s+'</span>';
const btn = (act,html,cls='',attrs='') => '<button type="button" class="'+cls+'" data-mt="'+esc(act)+'" '+attrs+'>'+html+'</button>';
const a11y = name => 'aria-label="'+esc(name)+'" title="'+esc(name)+'"';
const reduce = matchMedia('(prefers-reduced-motion: reduce)');
let paused = reduce.matches, visible = false, previewVisible = false;
let s, rooms, active, stack, folded, nick, nickOffset, page, last, timer, tick, pendingClose, privateSince, savedDraft;
const defaults = {
  style:'classic',colours:'auto',clock:'on',cursor:'underscore',controls:'off',accents:'on',blink:'on',confirm:'on',
  nickcolours:'mixed',align:'right',whois:'active',list:'follow',sort:'rank',width:'16',list_auto:'off',maximum:'24',
  op:'red',halfop:'yellow',voice:'green',normal:'grey',motion:'on',effect:'rain',privacy:'rain',
  switch:'window',duration:'360',typing:'on',flash:'35',rain_colour:'style',rain_speed:'normal',rain_density:'normal',
  stars_colour:'style',stars_speed:'normal',stars_density:'normal',brightness:'normal',frequency:'normal',
  nicks:'screen',screen:'on',keys:'on',guard:'on',ctcp:'strict',overrides:{},ignored:{},counts:[0,0],locked:false
};
const palette = {
  classic:['#008700','#00d700','#afffaf','#64fa8c'],neon:['#00af00','#00ff00','#d7ffd7','#00ff00'],
  ice:['#005faf','#5fd7ff','#d7ffff','#70e7ff'],amber:['#af5f00','#ffaf00','#ffffaf','#ffcc59'],
  minimal:['#6c6c6c','#bcbcbc','#eee','#f7f7f7'],pink:['#af0087','#ff5faf','#ffafd7','#ff73be'],
  violet:['#5f5faf','#af87ff','#d7afff','#c6a9ff'],white:['#808080','#c6c6c6','#eee','#fff']
};
palette.dark=['#4e4e4e','#8a8a8a','#bcbcbc','#989fa4'];
palette.white=['#949494','#e4e4e4','#fff','#fff'];
palette.green=palette.classic;
const extra={red:'#ff5f5f',orange:'#ff8700',gold:'#ffd700',lime:'#afff00',blue:'#5fafff',cyan:'#00ffff',purple:'#af5fff',rose:'#ff8787',silver:'#bcbcbc'};
const levels=['00','5f','87','af','d7','ff'];
const indexed=Array.from({length:256},(_,i)=>{
 const j=i-16;
 const rgb=i<16?'000000 800000 008000 808000 000080 800080 008080 c0c0c0 808080 ff0000 00ff00 ffff00 0000ff ff00ff 00ffff ffffff'.split(' ')[i]:i<232?levels[Math.floor(j/36)]+levels[Math.floor(j/6)%6]+levels[j%6]:(8+(i-232)*10).toString(16).padStart(2,'0').repeat(3);
 extra['#'+i]='#'+rgb;
 return '#'+i;
});
for(const [v,c] of Object.entries(extra))palette[v]=[c+'66',c,c,c];
const nickTones={
  mixed:[81,215,147,220,83,205,117,208,156,111,204,159,179,141,48,210,75,229,169,121,69,223,213,44,191,177,87,203,153,118,218,39,186,171,114,231],
  classic:[40,83,119,157,48,121,191,86],neon:[46,201,51,226,129,213,118,45],
  ice:[75,87,111,153,122,117,195,159],amber:[208,221,215,229,173,214,223,180],minimal:[248,252,255]
};
const tones = {green:'#5fff5f',pink:'#ff5faf',cyan:'#5fffff',gold:'#ffd700',violet:'#af87ff',red:'#ff5f5f',blue:'#5fafff',white:'#ffffff',yellow:'#ffd85a',grey:'#b8c2bf',dim:'#87958f'};
function colour(n,method=s.nickcolours){
  if(method==='off') return n==='mxl'?'#f7fafa':'#b8c2bf';
  const override=s.overrides[active.net+'/'+n];
  if(override)return paint(override);
  if(method!=='mixed')return paint(method);
  const list=nickTones.mixed, i=Math.max(0,active.members.indexOf(n));
  if(s.colours==='16')return Object.values(tones)[i%10];
  const k=list[i%list.length], p=k-16, cube=[0,95,135,175,215,255];
  return k>=232?'hsl(0 0% '+(Math.round((8+(k-232)*10)/2.55))+'%)':'rgb('+[cube[Math.floor(p/36)],cube[Math.floor(p/6)%6],cube[p%6]].join(',')+')';
}
const net = ['IRCnet','IRCnet2'], servers = ['sasl.irc.atw.hu','cord.atw.hu'];
const members='mxl orbit skynet zero NeoByte nova Mina byte Echo Kiro clover delta nora hal Flint teo ember kelvin luca juniper Luna mist kai medusa neptune north pulse quartz rune scott sol pixel Taro Vera willow xeno yuki zenith ziggy'.split(' ');
const cache = {
 '#atw':['ATW • Network operations and support',`orbit Is the Budapest link back yet?
nova Yep, from here at least.
zero Looking at the graph now.
skynet Down for about a minute.
mxl Thanks for checking.
orbit The route from Vienna is back to normal.
nova Shall we move the test to tomorrow?
skynet Works for me.
zero Same time?
orbit Make it 18:00 UTC.
Mina mxl, can you join us for that one?`],
 '#ircnet':['IRCnet • Community, clients and SASL  |  https://sasl.ircnet.com',`orbit Morning, everyone.
nova How was the train ride home?
mxl Three hours. Plenty of time to work on Irssi.
zero Did you finally fix that mouse thing?
mxl Try a right-click on my nick :)
orbit Oh, WHOIS right here in the channel.
+ NeoByte
NeoByte Hey, is anyone using SASL on IRCnet?
skynet Yep. Set it up on my shell last week.
NeoByte Where did you register?
orbit https://sasl.ircnet.com
zero I was about to ask the same thing.
NeoByte Found it, thanks!
Kiro Is mxl around?
mxl Right here. What's up?
Kiro Can I send you a PM?`],
 '#linux':['Linux • Kernels, desktops and small machines',`Flint My little server is silent at last.
byte New fans?
Flint No fans. Moved it to the cupboard.
Mina Solid engineering.
mxl What are you running on it?
Flint Debian, a few containers and a DNS cache.
teo And an IRC session, I hope.
Flint Three of those :)`],
 '#debian':['Debian • Packaging and upgrades',`kelvin I finally upgraded the laptop.
nova How did the new kernel behave?
kelvin Wi-Fi was fine, suspend needed some help.
orbit Firmware?
kelvin A BIOS update fixed it in the end.
+ north
north Anyone tried the new installer in a VM?
Mina Yesterday. It even picked up the serial console.`],
 '#coffee':['Coffee • Beans, grinders and long nights',`Mina What are we drinking today?
Echo A very optimistic double espresso.
luca Filter. Had to put the grinder in the hall.
Mina That loud?
luca Loud enough for my cat to move out.
zero Mine comes running. Thinks it means breakfast.
* orbit puts the kettle on`],
 '#shell':['Shell • Make yourself at home',`rune I just found an old .bashrc on a backup drive.
zero How old?
rune There's an alias in here to mount a floppy.
Kiro Keep it. For historical reasons.
mxl Put a copy in git first :)
rune Already done.
+ willow
willow Has anyone got a tidy two-line prompt?`],
 '#python':['Python • Code reviews and side projects',`byte Got the tests down to four seconds.
Mina From what?
byte About a minute. We were starting a database for each test.
teo Ouch.
nova How are you resetting the data now?
byte Transactions. Roll back after each one.
nova Nice. I'll try that on my branch.`],
 '#hardware':['Hardware • Components, cooling and builds',`orbit Anyone running a 32-inch OLED?
Kiro One on the desk, one still in the box.
orbit Why two?
Kiro The second one is for my partner.
zero That's what I told myself too.
mxl Curious how the text looks at 4K.
Kiro Sharp enough that I'm typing this at 100%.`],
 '#servers':['Servers • Home labs and hosting',`kai Finally labelled every cable in the rack.
Flint Both ends?
kai ...back in five.
* Luna passes kai a label printer
orbit What are you using for backups?
Flint Separate box at my brother's place.
kai mxl, did your restore test finish?`],
 '#unix':['Unix • Tools that last',`Echo I found a copy of my first shell script.
neo Does it still work?
Echo It does, but I have no idea why.
mxl The best kind of archaeology.
nova Check the comments!
Echo Both of them?`]
};
const script = [
 ['#ircnet','mxl Sure, send it over.'],['#linux','nova Anyone here using a Pi as a serial console?'],
 ['#ircnet','+ Vera'],['Kiro','Kiro Do you have a minute to look at my setup?'],
 ['#ircnet','Vera Just got here. Did I miss the SASL link?'],['#shell','rune I can paste mine after lunch.'],
 ['#ircnet','orbit https://sasl.ircnet.com — it’s in the topic too.'],['#ircnet','Vera Perfect, cheers.'],
 ['#coffee','Echo Time for a refill already.'],['#ircnet','NeoByte Does Irssi handle SASL itself?'],
 ['#ircnet','skynet Yes, look at /help network.'],['#ircnet','orbit Use SSO on the portal. Your IRC client needs separate SASL credentials.'],['#atw','orbit I’ve put the maintenance window in the calendar.'],
 ['#ircnet','mxl I can check the registration once you’ve sent it.'],['#hardware','orbit How deep is the desk?'],
 ['#ircnet','NeoByte Sent. I’ll drop you a line.'],['NeoByte','NeoByte Thanks for the help earlier!'],
 ['#ircnet','* zero bookmarks the link'],['#python','Mina We could use that for CI as well.'],
 ['#ircnet','Mina Are you all staying up for the meteor shower?'],['#ircnet','orbit Depends. Can I watch it from the sofa?'],
 ['#linux','Flint I’ve got a USB adapter and an old Pi 3.'],['#ircnet','Vera Depends where you put your sofa.'],
 ['#ircnet','nova It’s completely overcast here.'],['#unix','Echo Turns out the old box still boots, too.'],
 ['#ircnet','skynet Clear skies up north for once.'],['#ircnet','Mina Lucky you. I’m taking the camera out anyway.'],
 ['#servers','Flint Just found the rest of the patch leads.'],['#ircnet','Kiro What lens are you taking?'],
 ['#ircnet','Mina The widest one I can find.'],['#debian','north Trying it on the spare laptop tonight.'],
 ['#ircnet','orbit Post a picture tomorrow?'],['#ircnet','Mina Deal. Even if it’s just clouds :)']
];
const timestamp = (time=Date.now(),seconds=true) => new Date(time).toTimeString().slice(0,seconds?8:5);
const age = (room) => {const mins=Math.floor((Date.now()-room.time)/60000);return mins<1?'now':mins<60?mins+(room.pm?'min':'m'):Math.floor(mins/60)+'h'};
const roomLabel = room=>room.hidden?'-- hide --':room.name;
const key = (network,name)=>network+':'+name;
const at = (network,name)=>rooms.find(r=>r.id===key(network,name));
function makeRoom(network,name,n,history='',pm=false,unread=0,mentions=0){
  const lines=history?history.split('\n'):[];
  let people=members.slice();
  if(name==='#unix')people.push('neo');
  let room={id:key(network,name),net:network,name,n,pm,unread,mentions,hidden:false,pin:false,mute:false,
    members:people,ops:['mxl','orbit','skynet'],voices:['Kiro','zero','NeoByte','nova'],
    topic:cache[name]?.[0]||'',flags:'nt',access:{b:['*!*@relay.example','guest!*@test.example'],e:['*!*@staff.example'],I:['visitor!*@*.example']},
    time:Date.now()-8000,log:[],status:name==='Status'};
  lines.forEach((v,i)=>{if(i===lines.length-1&&mentions)room.log.push(['~',Date.now()-8100]);room.log.push([v,room.time-(lines.length-1-i)*6300])});
  rooms.push(room);return room;
}
function reset(){
  s=JSON.parse(JSON.stringify(defaults));
  targetRoom=null;pending=null;profiles.clear();profileName='default';
  rooms=[];stack=[];undo=null;reading=false;folded=[false,false];page='chat';nickOffset=0;last=['#ircnet','#shell'];tick=0;pendingClose=null;nick=null;savedDraft='';
  net.forEach((network,i)=>makeRoom(i,'Status',1,`! Irssi: Connecting to ${servers[i]}
! Irssi: Connection to ${servers[i]} established
! Welcome to the Internet Relay Network mxl!mxl@127.0.0.1
! Your host is ${servers[i]}
! - ${servers[i]} Message of the Day -
! - Welcome to ${network}
! - Local demonstration | Simulated IRC traffic
! End of MOTD command.
! Mode change [+io] for user mxl`));
  Object.entries(cache).forEach(([name,data],i)=>makeRoom(i<5?0:1,name,i+2,data[1],false,
    ({'#atw':2,'#linux':4,'#python':6,'#servers':1})[name]||0,['#atw','#servers'].includes(name)?1:0));
  makeRoom(0,'NeoByte',12,'NeoByte Hi mxl! I’ve just registered.\nNeoByte Did my request come through?',true,2);
  makeRoom(0,'orbit',13,'orbit You still around?\nmxl Just finishing a few things.',true);
  makeRoom(1,'Vera',14,'Vera Got the script running under Screen :)',true,1);
  active=at(0,'#ircnet'); $('.mt-scroll').scrollTop=0; input.value=''; $('.mt-notice').hidden=true;
  render();schedule();
}
const modes=['rain','stars','off'],styles=['classic','neon','ice','amber','pink','violet','white','dark','minimal'];
const colours=['style',...styles,...Object.keys(extra).filter(v=>!v.startsWith('#'))];
const sizes=['light','normal','heavy'],speeds=['slow','normal','fast'];
const on=['on','off'],ranks=['red','green','yellow','cyan','blue','pink','white','grey','dim'];
const groups={
 home:['MATRIX MENU','#PERSONALISATION','appearance','colset','sidebar','nicknames','listOptions','effects','#MESSAGES','inbox','closeRead','closeAll','guardOptions','#AUTOMATION','away','cycle','#SYSTEM','logs','screenOptions','help','#PROFILES','save','saveAs','load','autoSave','profiles'],
 profiles:['Manage profiles','delete','factory'],
 appearance:['Appearance','style','colours','#CLOCK','clock','clockTone','#INFO BAR','infoTone','#CURSOR','cursor'],
 sidebar:['Sidebar','sideHues','controls','accents','blink','rightclick','confirm'],
 nicknames:['Nicknames','nickcolours','align','whois'],
 listOptions:['Nicklist','list','ranks','sort','limit','timeout','#WIDTH','list_auto','width','maximum'],
 ranks:['Rank colours','op','halfop','voice','normal'],
 effects:['Effects','#ANIMATION','motion','channel','privacy','#WINDOWS','switch','duration','windows_colour','#KEYBOARD','typing','flash','typing_colour'],
 channel:['Channel FX','effect','rain','stars'],
 rain:['Rain','rain_colour','rain_speed','rain_density'],
 stars:['Stars','stars_colour','brightness','frequency','stars_speed','stars_density'],
 screenOptions:['GNU Screen','nicks','screen','keys'],
 away:['Away','#AUTOMATIC','autoaway','idle','reason','#NOTIFICATIONS','notice','reply','text','include','#REPORT','unread','message'],
 cycle:['Auto cycle','kickRejoin','alone','delay'],
 guardOptions:['Msg Guard','#ALL NETWORKS','guard','ctcp','statusGuard','#ACTIONS','unlock','purge'],
 logs:['Logs','logging','details'],
 colset:['Colour settings','#THEME','style','colours','#CHAT','messages','events','nickcolours','clockTone','#PANELS','sideHues','listHues','barHues','cursorHues','#EFFECTS','rain_colour','stars_colour','windows_colour','typing_colour'],
 messages:['Chat messages','bodyTone','selfTone','mentionTone','actionTone'],
 events:['Chat events','joinTone','partTone','nickTone','topicTone','modeTone','kickTone','newTone'],
 sideHues:['Sidebar','networkTone','statusTone','alertTone','controlTone','railTone'],
 listHues:['Nicklist','list','ranks','activeTone'],
 barHues:['Info bar','infoTone'],
 cursorHues:['Cursor & Input','cursorTone','inputTone']
};
const options={
  style:['Style',styles],colours:['Colour mode',['auto','16','256']],clock:['Format',on],cursor:['Shape',['block','underscore']],
  controls:['Controls',['full','off']],accents:['Accents',on],blink:['Blink numbers',on],rightclick:['Right click',['close','manage']],confirm:['Confirm close',on],
  nickcolours:['Nick colours',['mixed',...colours.filter(x=>x!=='minimal'),'off']],align:['Nick align',['left','right']],whois:['WHOIS',['status','active']],
  list:['Colours',['follow','default','mixed','ranks',...colours]],sort:['Nick order',['rank','activity']],limit:['Activity limit',['5','10','15','20']],timeout:['Active for',['5','10','15','30','60']],list_auto:['Auto width',on],
  width:['Fixed width','8 10 11 12 14 16 18 20 24 28 32'.split(' ')],maximum:['Maximum','11 14 16 18 20 24 28 32 40 48 64 80'.split(' ')],
  op:['@ Operator',ranks],halfop:['Halfop',ranks],voice:['+ Voice',ranks],normal:['Normal',ranks],
  motion:['Motion',on],privacy:['Privacy FX',modes],effect:['Mode',modes],switch:['Transitions',['window','join','off']],
  duration:['Duration','180 250 360 500 700 900'.split(' ')],typing:['Typing FX',on],flash:['Flash time','20 35 50 80 100 120'.split(' ')],
  rain_colour:['Colour',colours],rain_speed:['Speed',speeds],rain_density:['Density',sizes],stars_colour:['Colour',colours],
  brightness:['Brightness',['normal','soft','bright']],frequency:['Frequency',['normal','rare','often']],stars_speed:['Twinkle speed',['normal','slow','fast']],stars_density:['Star density',['normal','light','heavy']],
  nicks:['Nicklist',['screen','off']],screen:['Transitions',on],keys:['Typing FX',on],
  autoaway:['Auto Away',on,'off'],idle:['Idle time','5 10 15 30 60 120 240 480'.split(' '),'60'],reason:['Away reason'],notice:['Auto NOTICE',on,'on'],reply:['Reply to PM',on,'off'],text:['NOTICE text'],include:['Include reason',on,'off'],unread:['Unread PMs',on,'on'],message:['Message text',on,'on'],
  kickRejoin:['Rejoin on kick',on,'off'],alone:['Alone, no op',on,'off'],delay:['Delay','2 3 5 10 15 30 60'.split(' '),'5'],
  inbox:['Inbox'],closeRead:['Close read PMs'],closeAll:['Close all PMs'],guard:['Protection',on],ctcp:['CTCP mode',['off','limit','strict','block']],statusGuard:['Status'],unlock:['Unlock'],purge:['Purge PMs'],
  logging:['Logging'],details:['Log details'],doctor:['Diagnostics'],help:['Help'],autoSave:['Auto Save',on,'off'],save:['Save Matrix'],saveAs:['Save As'],load:['Load Matrix'],delete:['Delete profile'],factory:['Factory reset']
};
const toneTitles={clockTone:'Clock',infoTone:'Colour',bodyTone:'Messages',selfTone:'My messages',mentionTone:'Mentions',actionTone:'Actions',joinTone:'Join',partTone:'Part / Quit',nickTone:'Nick changes',topicTone:'Topic',modeTone:'Modes',kickTone:'Kick / Ban',newTone:'New messages',networkTone:'Network',statusTone:'Status',alertTone:'Alerts',controlTone:'Controls',railTone:'Dividers',cursorTone:'Cursor',inputTone:'Input',activeTone:'Activity',windows_colour:'Windows',typing_colour:'Typing FX',rain_colour:'Rain',stars_colour:'Stars'};
const manual=new Set([...Object.keys(toneTitles),'list','nickcolours','op','halfop','normal','voice']);
for(const [key,title] of Object.entries(toneTitles)){
 const initial=key==='infoTone'?'clock':key.endsWith('_colour')||['cursorTone','clockTone'].includes(key)?'style':'default';
 defaults[key]=initial;
 options[key]=[title,initial==='style'?colours:[initial,...colours]];
}
for(const k of ['op','halfop','normal','voice'])options[k][1]=Array.from(new Set([...ranks,...colours]));
Object.assign(defaults,{limit:'5',timeout:'15',rightclick:'close',autoSave:'off'});
const profiles=new Map();
let profileName='default';
const info={
  reason:'Use /autoaway reason TEXT in Irssi. This preview does not set a network away state.',
  text:'Use /autoaway notice TEXT in Irssi to set the reply text.',
  doctor:'Run /matrix doctor in Irssi to check your terminal, mouse and Screen setup.',
  help:'Try /matrix style ice, /matrix effect stars, /inbox or /whois mxl here. In Irssi, use /matrixhelp for shortcuts.',
  logging:'Logging is off. No messages are written to disk by this demo.',
  details:'In Irssi, MATRIX can store text logs under the matrix/logs directory. The browser does not create any.',
  unlock:'No simulated PM or CTCP locks are active.',
  delete:'The default profile is protected. Named profiles are available in Irssi.',
  statusGuard:'New senders   4/1s\nPer sender    8/3s\nMass block     60s\nMax PMs         40\nFlood cleanup   On\n\nCTCP\nSenders       4/1s\nPer sender   3/10s'
};

function label(k,v,selected=false){
  if(v==null)return '';
  if(k==='timeout')return v+' min';
  if(k==='clock')return v==='on'?'HH:MM:SS':'HH:MM';
  if(k==='list'&&v==='ranks')return 'By rank';
  if(k==='list'&&v==='follow'&&selected)return 'Follow chat';
  if(k==='whois'&&v==='active'&&selected)return 'Active window';
  if(['flash','duration'].includes(k))return v+' ms';
  return cap(v)+({idle:' min',delay:' s'}[k]||'');
}
const top=()=>stack[stack.length-1];
function menuRow(k){
  if(k.startsWith('#'))return '<div class="mt-h">'+k.slice(1)+'</div>';
  const text=k==='colours'&&top()==='appearance'?'Colours':k==='width'&&s.list_auto==='on'?'Minimum':(groups[k]||options[k])[0];
  const value=({save:profileName,channel:s.effect,effects:(allowsMotion()?'':'paused'),guardOptions:s.guard,away:s.autoaway,cycle:s.kickRejoin==='on'||s.alone==='on'?'on':'off',logs:'off',logging:'off',reason:'default',text:'default'})[k]??s[k]??options[k]?.[2];
  return btn('open:'+k,'<span>'+text+'</span><span>'+label(k,value)+'  &gt;</span>','mt-split');
}
const header=(text,close=false)=>btn('back','<span>'+(close?'':'&lt; ')+text+'</span><span>'+(close?'[x]':'Back')+'</span>','mt-split mt-head');
// The preview keeps a separate channel state on each room.
const modesByLetter={i:'Invite only',m:'Moderated',n:'No external',p:'Private',s:'Secret',t:'Topic lock'};
const lists={b:'Ban list',e:'Exceptions',I:'Invite exceptions'};
const tabs={root:'Channel',info:'Information',edit:'Edit topic',modes:'Modes',ops:'Operators',stats:'Statistics',review:'Review',...lists};
let targetRoom,staged,editTopic,pending;
const canManage=()=>!s.locked&&!active.pm&&!active.status&&active===targetRoom&&active.ops.includes('mxl');
const diffModes=()=>[...'+-'].map(sign=>{
  const bits=Object.keys(modesByLetter).filter(c=>staged.includes(c)!==active.flags.includes(c)&&staged.includes(c)===(sign==='+')).join('');
  return bits?sign+bits:'';
}).join('');
function openChannel(r=active){
  if(!r||r.pm||r.status||s.locked)return;
  if(r!==active)focusRoom(r,false);
  targetRoom=active;pending=null;page='side';stack=['cm-root'];render(true,true);
}
function channelPanel(id){
  const ru=active;
  if(ru!==targetRoom)return header('Channel')+'Choose a channel again.';
  const txt=t=>'<div class="mt-info">'+esc(t)+'</div>', h=t=>'<div class="mt-h">'+t+'</div>';
  const item=(act,name,val='')=>btn('cm:'+act,'<span>'+esc(name)+'</span><span>'+esc(val)+' &gt;</span>','mt-split');
  let o=header(tabs[id])+txt(net[ru.net]+' / '+roomLabel(ru)+'  @mxl');
  if(id==='root')return o+h('CHANNEL')+item('info','Information')+item('modes','Modes','+'+ru.flags)+item('edit','Edit topic')+
    h('ACCESS')+Object.keys(lists).map(k=>item(k,lists[k],'+'+k)).join('')+h('PEOPLE')+item('ops','Operators',ru.ops.length)+item('stats','Statistics');
  if(id==='info')return o+h('TOPIC')+txt(ru.topic||'No topic')+h('MODES')+txt('+'+ru.flags)+h('USERS')+txt(ru.members.length+' users, '+ru.ops.length+' operators');
  if(id==='stats')return o+h('PEOPLE')+txt(ru.members.length+' members')+txt(ru.ops.length+' operators')+txt(ru.voices.length+' voiced')+h('RECENT ACTIVITY')+txt(recentUsers(ru).length+' speakers in '+s.timeout+' min')+txt(ru.log.filter(([v])=>ru.members.includes(v.split(' ')[0])).length+' messages in view');
  if(id==='ops')return o+h('OPERATORS')+ru.ops.map(n=>btn('nick:'+n,'@'+esc(n),'mt-in mt-tint')).join('');
  if(id==='edit')return o+h('TYPE HERE')+'<textarea id="mt-edit" aria-label="Channel topic" maxlength="200" rows="4" spellcheck="false">'+esc(editTopic)+'</textarea>'+item('previewTopic','[ Review ]')+item('clear','[ Clear ]')+btn('back','[ Cancel ]','mt-in mt-dim');
  if(id==='modes')return o+h('CHANNEL MODES')+Object.entries(modesByLetter).map(([m,title])=>item('flip:'+m,'+'+m+' '+title,(staged.includes(m)?'On':'Off')+(staged.includes(m)!==ru.flags.includes(m)?'*':''))).join('')+h('PENDING')+txt(diffModes()||'No changes')+(diffModes()?item('previewMode','[ Review ]')+item('reset','[ Reset ]'):'');
  if(lists[id])return o+h('MASKS +'+id)+(ru.access[id].map((mask,i)=>txt(mask)+item('remove:'+id+':'+i,'Remove '+(id==='b'?'ban':'exception'))).join('')||txt('List is empty'));
  if(id==='review'&&pending)return o+h('CURRENT')+txt(pending.old||'Empty')+h('CHANGE')+txt(pending.summary)+btn('back','[ Cancel ]','mt-in')+btn('cm:apply','[ Confirm ]','mt-in mt-tint');
  return o;
}
function channelAction(key,k,index){
  if(active!==targetRoom||!top()?.startsWith('cm-'))return;
  const r=active;
  if(key==='flip'){
    staged=staged.includes(k)?staged.replace(k,''):staged+k;
    if(staged.includes(k)&&'ps'.includes(k))staged=staged.replace(k==='p'?'s':'p','');
    staged=[...staged].sort().join('');
  }else if(key==='reset')staged=r.flags;
  else if(key==='clear')editTopic='';
  else if(key==='apply'){
    if(top()!=='cm-review'||!pending||!canManage())return;
    const c=pending;
    if(c.type==='topic'&&r.topic===c.old){r.topic=c.value;add(r,'! topic on '+r.name+' set by mxl: '+(r.topic||'(cleared)'))}
    else if(c.type==='mode'&&'+'+r.flags===c.old){r.flags=c.value;add(r,'! mode/'+r.name+' ['+c.summary+'] by mxl')}
    else if(c.type==='remove'&&r.access[c.k][c.i]===c.old){r.access[c.k].splice(c.i,1);add(r,'! mode/'+r.name+' ['+c.summary+'] by mxl')}
    else return openChannel();
    pending=null;stack=['cm-root'];render(false,true);notice('Change applied in the simulation.');return;
  }else if(key==='previewTopic'||key==='previewMode'||key==='remove'){
    if(!canManage())return notice('Channel operator privileges required.');
    if(key==='previewTopic'){
      const value=editTopic.replace(/[\u0000-\u001f]/g,' ').trim();
      if(value===r.topic)return notice('Edit the topic first.');
      pending={type:'topic',old:r.topic,value,summary:'TOPIC '+(value||'(clear topic)')};
    }else if(key==='previewMode'){
      if(!diffModes())return;
      pending={type:'mode',old:'+'+r.flags,value:staged,summary:diffModes()};
    }else{
      const mask=r.access[k][index];if(!mask)return;
      pending={type:'remove',k,i:index,old:mask,summary:'-'+k+' '+mask};
    }
    stack.push('cm-review');
  }else if(Object.hasOwn(tabs,key)){
    if(key==='edit')editTopic=r.topic;
    if(key==='modes')staged=r.flags;
    stack.push('cm-'+key);
  }
  renderNav(true);
  if(['edit','clear'].includes(key))$('#mt-edit')?.focus({preventScroll:true});
}
host.addEventListener('input',e=>{if(e.target.id==='mt-edit')editTopic=e.target.value});
host.addEventListener('keydown',e=>{if(e.target.id==='mt-edit'&&e.key==='Enter'){e.preventDefault();channelAction('previewTopic')}});
const recentUsers=r=>Array.from(new Set(r.log.slice().reverse().filter(([,t])=>Date.now()-t<+s.timeout*60000).map(([v])=>v.split(' ')[0]).filter(n=>r.members.includes(n))));
const paint=(v='style',fallback='var(--mt-mid)')=>v==='default'?fallback:palette[v==='style'?s.style:v]?.[3]||tones[v]||fallback;
function shadePanel(k){
  const [,setting,offset]=k.split('/');
  const start=+offset;
  if(offset===undefined)return header('256 colours')+Array.from({length:16},(_,i)=>btn('open:shade/'+setting+'/'+i*16,'<span>'+i*16+'–'+(i*16+15)+'</span><span>'+Array.from({length:8},(_,j)=>'<i style="background:'+paint('#'+(i*16+2*j+1))+'"></i>').join('')+' &gt;</span>','mt-split mt-shades')).join('');
  return header('256 colours')+Array.from({length:16},(_,i)=>{
    const value='#'+(i+start),checked=s[setting]===value;
    return btn('set:'+setting+':'+value,(checked?'[x] ':'[ ] ')+value+' <i style="background:'+paint(value)+'"></i>','mt-in mt-shades','aria-pressed="'+checked+'"');
  }).join('');
}

function panel(k){
  if(k.startsWith('cm-'))return channelPanel(k.slice(3));
  if(k.startsWith('shade/'))return shadePanel(k);
  if(k==='saveAs')return header('Save As')+'<div class="mt-info">Profile in this tab</div><input id="mt-name" aria-label="Profile name" maxlength="16" autocomplete="off" placeholder="night">'+btn('named:save','[ Save ]','mt-in mt-tint');
  if(['load','delete'].includes(k)){
    const names=[...profiles.keys()].filter(x=>k==='load'||x!=='default');
    return header(options[k][0])+(names.map(n=>btn('named:'+k+':'+n,esc(n),'mt-in mt-tint')).join('')||'<div class="mt-info">No saved profiles available.</div>');
  }
  if(k==='user'||k?.startsWith('user-'))return userPanel(k);
  if(k==='inbox'||k==='all'){
    const alerts=rooms.filter(r=>r.unread&&(r.pm||r.mentions||k==='all')).sort((a,b)=>b.time-a.time);
    return header((k==='all'?'UNREAD':'INBOX')+' ('+alerts.length+')',true)+(alerts.map(r=>{
      const text=r.log.at(-1)?.[0].split(' ').slice(1).join(' ')||'...';
      return btn('focus:'+r.id,'<span class="mt-in mt-tint">'+timestamp(r.time,false)+' '+net[r.net]+' '+(r.pm?'PM':r.mentions?'Mention':'Channel')+' ('+r.unread+')</span><span class="mt-in mt-white">'+r.n+'/'+roomLabel(r)+'</span><span class="mt-in">'+esc(r.hidden?'-- hide --':text)+'</span>','mt-inbox');
    }).join('')||'<div class="mt-in">All caught up</div>');
  }
  if(groups[k])return header(groups[k][0],k==='home')+groups[k].slice(1).map(menuRow).join('');
  let out=header(options[k][0]);
  if(k==='closeRead'||k==='closeAll'||k==='purge')return out+'<div class="mt-in">ALL NETWORKS</div><div class="mt-in mt-white">'+(k==='closeRead'?'Keep unread PMs':'Includes unread')+'</div>'+btn('back','Cancel','mt-in mt-tint')+btn('purge:'+k,options[k][0],'mt-in '+(k==='closeRead'?'mt-white':'mt-warn'));
  if(k==='factory')return out+'<div class="mt-info">This tab only</div>'+btn('profile:'+k,k==='factory'?'Reset default':cap(k)+' default','mt-in mt-tint');
  if(info[k])return out+'<div class="mt-info" style="white-space:pre-wrap">'+esc(info[k])+'</div>';
  return out+options[k][1].map(v=>{
    const checked=v===(s[k]??options[k][2]);
    const swatch=(manual.has(k)||k==='style')&&palette[v==='style'?s.style:v]?'<span class="mt-chip" style="background:'+paint(v)+'"></span>':'';
    return btn('set:'+k+':'+v,(checked?'[x] ':'[ ] ')+swatch+label(k,v,true),'mt-in '+(checked?'mt-tint':'mt-white'),'aria-pressed="'+checked+'"');
  }).join('')+(manual.has(k)?btn('open:shade/'+k,'256 colours  &gt;','mt-in mt-tint'):'');
}
const filters=['Private messages','Channel text','Notices','CTCP','Actions (/me)'];
function userPanel(k){
  const head=header(nick,true), link=(op,text,cls='mt-white')=>btn('user:'+op,text,'mt-in '+cls);
  const permissions=nick!=='mxl'&&active.ops.includes('mxl');
  if(k==='user-colour')return head+['auto','green','pink','cyan','gold','violet','red','blue','white'].map(t=>btn('user:colour:'+t,((s.overrides[active.net+'/'+nick]||'auto')===t?'[x] ':'[ ] ')+cap(t),'mt-in','style="color:'+(tones[t]||'var(--mt-hi)')+'"')).join('')+btn('back','&lt; Back','mt-in');
  if(k==='user-ignore'){
    const ig=s.ignored[active.net+'/'+nick]||[];
    return head+btn('back','&lt; Back','mt-in mt-tint')+'<div class="mt-in">On '+net[active.net]+'</div>'+filters.map((name,i)=>link('ignore:'+i,(ig.includes(i)?'[x] ':'[ ] ')+name)).join('')+link('ignore:all','Ignore all...','mt-warn')+(ig.length?link('ignore:clear','Clear filters...','mt-tint'):'');
  }
  if(k.startsWith('user-confirm-')){
    const op=k.slice(13), ig=s.ignored[active.net+'/'+nick]||[];
    const title=op.startsWith('ignore:')?(op==='ignore:clear'||ig.includes(+op.split(':')[1])?'removal':'ignore'):cap(op);
    return head+btn('back','&lt; Back','mt-in mt-tint')+'<div class="mt-in">On '+(op.startsWith('ignore:')?net[active.net]:roomLabel(active))+'</div>'+link('commit:'+op,'Confirm '+title,'mt-warn');
  }
  return head+link('query','Query')+link('whois','WHOIS')+link('ping','Ping')+link('ver','Version')+link('colour','Nick colour &gt;')+link('copy','Copy nick')+link('ignore','Ignore &gt;')+
    (permissions?link('kick','Kick...','mt-warn')+(active.ops.includes(nick)?link('deop','Deop...'):link('op','Op...'))+(active.voices.includes(nick)?link('devoice','Devoice...'):link('voice','Voice...')):'')+link('close','Close');
}
// The title bar, screen-reader controls and compact mobile tabs belong to
// this website. The three terminal panes reproduce the Irssi layout.
host.innerHTML=`<div class="mt-sim" role="group" aria-label="Interactive MATRIX simulation">
 <div class="mt-tabs" aria-label="Demo navigation">
 ${btn('tab:side','Channels')}${btn('tab:chat','Chat')}${btn('tab:nick','Nicks')}${btn('menu','Menu')}${btn('lock','Privacy')}
 </div>
 <div class="mt-panes">
  <div class="mt-side" role="group" aria-label="Networks and menu">
   <div class="mt-tools">${btn('manage',dim('[')+tint('i')+dim(']'),'mt-manage',a11y('Channel Management'))}${btn('menu',dim('[ ')+tint('Menu')+dim(' ]'),'mt-launch',a11y('Menu'))}</div>
   <div class="mt-scroll mt-nav"></div>
   ${btn('lock','','mt-lock')}
  </div>
  <div class="mt-chat">
   <div class="mt-topic"></div>
   <div class="mt-log mt-scroll" tabindex="0" role="log" aria-live="off" aria-label="Simulated conversation">
    <canvas class="mt-fx" aria-hidden="true"></canvas>
    <div class="mt-lines"></div>
    <div class="mt-private" hidden></div>
   </div>
   <div class="mt-bottom"></div><div class="mt-clock"></div>
   <div class="mt-editor"><span>~$</span><div class="mt-input"><input placeholder=" " aria-label="Local demo message or command" maxlength="400" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false" enterkeyhint="send"></div></div>
  </div>
  <div class="mt-list" role="group" aria-label="Nicklist"></div>
 </div>
 <div class="mt-notice" hidden role="status"></div>
</div>`;
const sim=$('.mt-sim'), input=$('.mt-editor input'), nav=$('.mt-nav'), log=$('.mt-log'), lines=$('.mt-lines'), list=$('.mt-list');
const small=()=>host.clientWidth<=730;
const sum=(list,prop='unread')=>list.reduce((v,r)=>v+r[prop],0);
const allowsMotion=()=>s.motion==='on'&&s.style!=='minimal';
const rail=(distance,arrow=true)=>'<span class="mt-rail" style="opacity:'+(s.accents==='on'?Math.max(.35,1-distance*.2):1)+'">'+(distance<0?' ':distance===0?'└':'│')+'</span>'+(distance===0&&arrow?tint('&gt; '):'  ');
function sidebar(){
  if(s.locked)return '<div class="mt-h" style="text-align:center">Notifications</div>'+net.map((name,i)=>'<div class="mt-split" style="margin-top:1.46em"><span>'+name+'</span><span>PM '+s.counts[i]+'</span></div>').join('');
  if(top())return panel(top());
  return net.map((name,i)=>{
    const rows=rooms.filter(r=>r.net===i),pms=rows.filter(r=>r.pm).sort((a,b)=>Number(!!b.unread)-Number(!!a.unread)||b.time-a.time);
    const channels=rows.filter(r=>!r.pm&&!r.status).sort((a,b)=>Number(b.pin)-Number(a.pin)||a.n-b.n);
    const here=active.net===i, a=channels.indexOf(active), p=pms.indexOf(active), status=here&&active.status;
    const alert=rows.some(r=>r.mentions||r.pm&&r.unread), count=sum(rows), fold=folded[i];
    const bracket=here&&s.accents==='on'?tint:dim;
    const header='<div class="mt-net">'+btn('net:'+i,bracket('[')+name+bracket(']'),' ',a11y('Switch to '+name))+btn('fold:'+i,dim('[')+'<span class="'+(fold&&alert?'mt-alert':'mt-tint')+'">'+(fold?'+':'-')+'</span>'+dim(']')+(fold&&count?' '+count:''),'',a11y((fold?'Expand ':'Collapse ')+name))+'</div>';
    if(fold)return header;
    return header+'<div class="mt-block">'+rail(status?1:-1)+'</div>'+btn('focus:'+i+':Status',rail(status?0:-1)+'Status   '+(status?'[mxl(+io)]':dim('[mxl(+io)]')),'mt-row',a11y(name+' status'))+
    '<div class="mt-block">'+rail(a>=0?a+1:-1)+'</div>'+channels.map((r,j)=>{
      const selected=r===active, cls=r.mute?'mt-dim':selected?'mt-white':!r.unread?'mt-dim':'';
      const text=rail(a-j)+'<span class="'+(r.mentions?'mt-alert':'')+'">'+(' '+r.n).slice(-2)+'</span>'+dim('/')+roomLabel(r)+(r.unread?' ('+r.unread+')':'')+(r.mentions?dim(' · '+age(r)):'')+(selected&&!r.hidden?dim('(')+'+'+r.flags+dim(')'):'');
      const controls=s.controls==='full'?['pin','mute','hidden'].map((k,l)=>btn('control:'+k+':'+r.id,'PMH'[l],'mt-pin '+(r[k]?'mt-tint':'mt-dim'),a11y((r[k]?'Un':'')+['pin','mute','hide'][l]+' '+roomLabel(r))+' aria-pressed="'+r[k]+'"')).join(''):'';
      return '<div class="mt-chan">'+btn('focus:'+r.id,text,'mt-row '+cls,a11y(roomLabel(r))+' draggable="true" aria-pressed="'+selected+'"')+controls+'</div>';
    }).join('')+(pms.length?'<div class="mt-block"> </div><div class="mt-block mt-dim">'+rail(p>=0?p+1:-1)+'PM</div>'+pms.map((r,j)=>btn('focus:'+r.id,rail(p-j)+'<span class="'+(r.unread?'mt-alert':'')+'">'+r.n+'</span>/'+r.name+(r.unread?dim(' ('+r.unread+') · '+age(r)):''),'mt-row '+(r.unread?'mt-white':'mt-dim'),a11y('PM with '+r.name)+' aria-pressed="'+(r===active)+'"')).join(''):'');
  }).join('<div class="mt-block"> </div>');
}
function stamp(time){
  const t=timestamp(time,s.clock==='on');
  return dim('[')+'<span class="mt-ts">'+t.slice(0,5)+'<span class="mt-seconds">'+t.slice(5)+'</span></span>'+dim(']');
}
function rankOf(r,n){return r.ops.includes(n)?'op':r.voices.includes(n)?'voice':'normal'}
const prefix=rank=>({op:'@',voice:'+',normal:' '})[rank];
const nickButton=(n,html,style,cls)=>btn('nick:'+n,html,cls,'style="color:'+style+'" '+a11y(n+' · Double-click for PM, right-click for actions'));
function format([value,t]){
  const i=value.indexOf(' '), author=i<0?value:value.slice(0,i), text=esc(value.slice(i+1));
  let html=stamp(t);
  if(author==='~')html='<span class="mt-notify">── First unread mention ──</span>';
  else if(author==='!'){
    const key=/kicked|[+-]b[ \]]/i.test(text)?'kick':/^topic/i.test(text)?'topic':/^mode/i.test(text)?'mode':/is now known/i.test(text)?'nick':/has left|quit/i.test(text)?'part':'';
    html+=dim('-!- ')+(key?'<span style="color:'+paint(s[key+'Tone'],key==='part'?'var(--mt-green)':'var(--mt-mid)')+'">'+text+'</span>':text);
  }
  else if(author==='+')html+=dim('-!- ')+'<span style="color:'+paint(s.joinTone,'var(--mt-green)')+'">&gt;&gt;&gt; </span>'+'<span class="mt-white">'+text+'</span> '+dim('[')+text.toLowerCase()+'@shell.example'+dim(']')+' has joined '+roomLabel(active);
  else if(author==='*')html+=' '+'<span style="color:'+paint(s.actionTone,'var(--mt-green)')+'">* '+text+'</span>';
  else {
    const mention=/\bmxl\b/i.test(text), me=author==='mxl';
    const name=nickButton(author,esc(author),mention?paint(s.mentionTone,'#f095fa'):me&&s.nickcolours==='mixed'?'var(--mt-hi)':colour(author),'mt-author'+(s.align==='right'?' mt-right':''));
    html+=dim('&lt;')+(active.pm?'':dim(prefix(rankOf(active,author))))+name+dim('&gt; ')+
      '<span style="color:'+paint(mention?s.mentionTone:me?s.selfTone:s.bodyTone,mention?'#eb97fe':me?'var(--mt-hi)':'var(--mt-mid)')+'">'+text.replace(/https:\/\/sasl\.ircnet\.com/g,tint('https://sasl.ircnet.com'))+'</span>';
  }
  return '<div class="mt-msg"><span>'+html+'</span></div>';
}
let reading=false;
function status(){
  const m=rooms.filter(r=>r.mentions).sort((a,b)=>b.time-a.time),p=sum(rooms.filter(r=>r.pm)),n=sum(m,'mentions');
  let parts=['<span>'+net[active.net]+' / '+roomLabel(active)+'</span>'];
  if(p)parts.push(btn('open:inbox','PM: '+p));
  if(n)parts.push(btn('open:inbox','Mentions: '+n));
  if(reading)parts.push(btn('live','History · ↓ Live'));
  if(m.length&&!reading){
    const r=m[0],entry=r.log.findLast(([v])=>/\bmxl\b/i.test(v));
    const detail='Last: '+timestamp(r.time,false)+' '+(r.hidden?'-- hide --':(entry?entry[0].split(' ')[0]:'')+' @ '+net[r.net]+'/'+r.name);
    if($('.mt-bottom').clientWidth>(detail.length+46)*simFont*.61)parts.push('<span>'+detail+'</span>');
  }
  $('.mt-bottom').innerHTML=s.locked?'':parts.join('<span aria-hidden="true">|</span>');
}
function renderNav(reset=false){
  const old=nav.scrollTop, focus=nav.contains(document.activeElement)?document.activeElement?.dataset.mt:null;
  $('.mt-tools').hidden=!!top()||s.locked;
  $('.mt-manage').hidden=active.status||active.pm;
  $('.mt-lock').innerHTML=dim('[ ')+(s.locked?tint('Privacy ON '):dim('Privacy OFF'))+dim(' ]');
  $('.mt-lock').setAttribute('aria-label',s.locked?'Privacy ON':'Privacy OFF');
  nav.innerHTML=sidebar();
  nav.scrollTop=reset?0:old;
  if(focus)nav.querySelector('button[data-mt="'+CSS.escape(focus)+'"]')?.focus({preventScroll:true});
}
function renderList(){
  const enabled=s.nicks==='screen'&&!s.locked&&!active.pm&&!active.status;
  list.hidden=!enabled;
  if(!enabled){list.innerHTML='';return}
  const rx=['op','voice','normal'];
  const people=active.members.slice().sort((x,y)=>rx.indexOf(rankOf(active,x))-rx.indexOf(rankOf(active,y))||x.localeCompare(y,'en',{sensitivity:'base'}));
  const recent=s.sort==='activity'?recentUsers(active).slice(0,+s.limit):[];
  list.dataset.recent=recentUsers(active).join(',');
  if(recent.length)people.unshift(...recent,'');
  const css=getComputedStyle(list),h=parseFloat(css.lineHeight);
  const rows=Math.max(3,Math.floor((list.clientHeight-parseFloat(css.paddingTop)-parseFloat(css.paddingBottom))/(small()?Math.max(34,h):h)));
  const paged=people.length>rows, per=paged?rows-2:rows;
  nickOffset=Math.max(0,Math.min(nickOffset,people.length-per));
  const end=Math.min(nickOffset+per,people.length);
  const arrow=(down,step)=>paged?btn('step:'+step,(down?'▼ +10':'▲ -10')+dim(down?end:nickOffset+1),'mt-nudge',(down?end===people.length:!nickOffset)?'disabled':''):'';
  const w=s.list_auto==='on'?Math.min(+s.maximum,Math.max(+s.width,...people.map(n=>n.length+3))):+s.width;
  sim.style.setProperty('--mt-nicks',w+'ch');
  list.innerHTML=arrow(false,-10)+people.slice(nickOffset,end).map((n,j)=>{
    if(!n)return '<div class="mt-gap" aria-hidden="true">&nbsp;</div>';
    const rank=rankOf(active,n);
    let tone=s.list==='ranks'?paint(s[rank]):s.list==='default'?(rank==='op'?'var(--mt-hi)':rank==='voice'?'var(--mt-mid)':'var(--mt-dim)'):colour(n,s.list==='follow'?s.nickcolours:s.list);
    if(nickOffset+j<recent.length)tone=paint(s.activeTone,tone);
    const pre=prefix(rank),marker=s.list==='ranks'?pre:rank==='op'?'<span class="mt-white">@</span>':dim(pre);
    return nickButton(n,marker+n,tone,'mt-people');
  }).join('')+arrow(true,10);
}
const digits={
  '0':'111101101101111','1':'010110010010111','2':'111001111100111','3':'111001111001111',
  '4':'101101111001001','5':'111100111001111','6':'111100111101111','7':'111001010010010',
  '8':'111101111101111','9':'111101111001111',':':'01010'
};
function face(short=false){
  const today=new Date(), text=timestamp(+today,s.clock==='on'),date=[String(today.getDate()).padStart(2,'0'),String(today.getMonth()+1).padStart(2,'0'),today.getFullYear()].join('.');
  const d=text.length===8?27:17;
  const bits=Array.from({length:5},(_,i)=>[...text].map(c=>{const width=c===':'?1:3;return digits[c].slice(i*width,(i+1)*width)}).join('0')).join('');
  const shape=[...bits].map((v,i)=>v==='1'?'M'+(i%d)+' '+Math.floor(i/d)+'h1v1h-1z':'').join('');
  return (short?tint(text):'<svg role="img" aria-label="'+text+'" class="mt-digit" viewBox="0 0 '+d+' 5" shape-rendering="crispEdges"><path fill="currentColor" d="'+shape+'"/></svg>')+'<span class="mt-date">'+date+'</span>';
}
function clock(){
  if(s.locked){$('.mt-private').innerHTML=face(log.clientWidth<simFont*34||log.clientHeight<simFont*12);$('.mt-clock').textContent=''}
  else $('.mt-clock').innerHTML=stamp(Date.now());
  const mini=custom?.querySelector('.mt-mini-clock');
  if(mini&&(previewVisible||!mini.firstChild))mini.innerHTML=face();
}
function renderView(){
  sim.classList.toggle('mt-expanded',page==='side');
  sim.classList.toggle('mt-nickpane',page==='nick');
  sim.classList.toggle('mt-locked',s.locked);
  sim.classList.toggle('mt-blink',s.blink==='on'&&!paused&&allowsMotion());
  $('.mt-side').classList.toggle('mt-full',s.controls==='full');
  $('.mt-input').classList.toggle('mt-blockcursor',s.cursor==='block');
  $('.mt-topic').textContent=s.locked?'':active.pm?active.name+'!'+active.name.toLowerCase()+'@shell.example':active.status?'':active.hidden?'-- hide --':active.topic;
  $('.mt-private').hidden=!s.locked;
  $('.mt-tabs [data-mt="tab:nick"]').disabled=s.nicks!=='screen'||active.pm||active.status||s.locked;
  $('.mt-tabs [data-mt="menu"]').disabled=s.locked;
  $('.mt-tabs [data-mt="lock"]').textContent=s.locked?'Unlock':'Privacy';
  const tab=page==='side'&&top()?'menu':'tab:'+page;
  for(const node of host.querySelectorAll('.mt-tabs button'))node.setAttribute('aria-pressed',String(node.dataset.mt===tab));
  const accent=palette[s.style][3];
  for(const [key,base] of Object.entries({clock:accent,info:paint(s.clockTone),network:'var(--mt-hi)',status:'var(--mt-hi)',alert:accent,control:accent,rail:accent,cursor:accent,input:'var(--mt-hi)',typing:accent,new:'#eb97fe'})){
    const val=s[key+'Tone']||s[key+'_colour'];
    host.style.setProperty('--tone-'+key,val==='clock'?paint(s.clockTone):paint(val,base));
  }
  host.style.setProperty('--mt-green',accent);
  custom?.style.setProperty('--mt-green',accent);
  if(s.locked)$('.mt-notice').hidden=true;
}
function render(keepScroll=false,navTop=false){
  const prior=document.activeElement?.dataset.mt, old=log.scrollTop;
  if(!keepScroll)fx.until=0;
  renderView();renderNav(navTop);renderList();
  lines.innerHTML=s.locked?'':active.log.map(format).join('');
  log.scrollTop=keepScroll&&reading?old:log.scrollHeight;
  status();settings();clock();measure();resume();
  if(prior)host.querySelector('button[data-mt="'+CSS.escape(prior)+'"]:not(:disabled)')?.focus({preventScroll:true});
}
function focusRoom(r,animate=true){
  if(!r||s.locked)return;
  const jump=!!r.mentions, transition=animate&&s.switch==='window'&&s.screen==='on'&&r!==active&&!r.pm&&!r.status&&!jump;
  active=r;last[r.net]=r.name;stack=[];page='chat';r.unread=r.mentions=0;folded[r.net]=false;nickOffset=0;reading=false;
  render(false,true);
  const node=nav.querySelector('[aria-pressed="true"].mt-row');
  if(node&&node.offsetTop+node.offsetHeight>nav.clientHeight)nav.scrollTop=Math.max(0,node.offsetTop-nav.clientHeight*.65);
  if(jump){const mark=lines.querySelector('.mt-notify')?.closest('.mt-msg');if(mark)log.scrollTop=mark.offsetTop}
  if(transition&&allowsMotion()&&!paused){fx.transition();resume()}
}
function newPm(n,network=active.net){
  return at(network,n)||makeRoom(network,n,Math.max(...rooms.map(r=>r.n))+1,'',true);
}
function remove(predicate){
  rooms=rooms.filter(r=>!predicate(r));stack=[];
  focusRoom(rooms.includes(active)?active:at(active.net,'Status'),false);
}
function notice(text){
  if(s.locked)return;
  const n=$('.mt-notice');n.textContent=text;n.hidden=false;
  clearTimeout(timer);timer=setTimeout(()=>{n.hidden=true},3500);
}
function configure(k,v){
  if(!Object.hasOwn(options,k)||(!options[k][1]?.includes(v)&&!(manual.has(k)&&indexed.includes(v))))return false;
  if(k==='style'){
    for(const id of manual)s[id]=defaults[id];
    s.nickcolours='style';s.list='follow';s.overrides={};
  }
  if(k==='nickcolours')s.overrides={};
  if(['limit','timeout','sort'].includes(k))nickOffset=0;
  s[k]=v;
  if(['op','halfop','voice','normal'].includes(k))s.list='ranks';
  if(k==='width'&&+v>+s.maximum)s.maximum=v;
  if(k==='maximum'&&+v<+s.width)s.width=v;
  if(k==='nicks'&&v==='off'&&page==='nick')page='chat';
  if(s.autoSave==='on')profiles.set(profileName,saveProfile());
  if(!Object.hasOwn(defaults,k))notice('Preview setting only. No IRC connection or disk access.');
  return true;
}
function saveProfile(){
  const {counts,locked,...data}=s;
  return JSON.parse(JSON.stringify(data));
}
function privacy(value){
  if(value===s.locked)return;
  if(value){privateSince=Date.now();savedDraft=input.value;input.value=''}
  else {input.value=savedDraft;savedDraft='';active.unread=active.mentions=0}
  s.locked=value;s.counts=[0,0];stack=[];page='chat';render(false,true);
}
function add(r,value,incoming=false){
  if(!r)return;
  const author=value.split(' ')[0], ignored=s.ignored[r.net+'/'+author]||[];
  if(incoming&&(ignored.includes(r.pm?0:1)||(!r.pm&&!['!','+','*'].includes(author)&&!r.members.includes(author))))return;
  const mention=/\bmxl\b/i.test(value)&&!r.pm&&!r.status;
  if(incoming&&author!=='mxl'&&(!r.mute)&&(r!==active||s.locked||reading)){
    if(r.pm&&s.locked)s.counts[r.net]++;
    if(!['!','+'].includes(author))r.unread++;
    if(mention&&!r.mentions++)r.log.push(['~',Date.now()]);
  }
  r.log.push([value,Date.now()]);if(r.log.length>120)r.log.shift();
  r.time=Date.now();
  return true;
}
function whois(n){
  const network=active.net;
  const dest=s.whois==='active'?active:at(network,'Status');
  const admin=n==='mxl';
  const mask=admin?'mxl@127.0.0.1':n.toLowerCase()+'@shell.example';
  add(dest,'! '+n+' ['+mask+']');
  add(dest,'!  ircname  : '+n);
  add(dest,'!  channels : '+rooms.filter(r=>r.net===network&&!r.status&&!r.pm&&r.members.includes(n)).map(r=>prefix(rankOf(r,n)).trim()+roomLabel(r)).join(' '));
  add(dest,'!  server   : '+servers[network]+' ['+net[network]+']');
  if(admin)add(dest,'!  '+n+' is an IRC Operator');
  add(dest,'! End of WHOIS');
  if(dest!==active)notice('WHOIS output is in '+net[network]+' / Status.');
  stack=[];page='chat';reading=false;render();
}
function userAction(op,arg,value){
  if(op==='query')return focusRoom(newPm(nick));
  if(op==='whois')return whois(nick);
  if(op==='copy'){copy(nick).then(ok=>notice(ok?'Copied '+nick:'Select the nickname to copy manually.'))}
  if(op==='ping')add(active,'! CTCP PING reply from '+nick+': 0.024 seconds');
  if(op==='ver')add(active,'! CTCP VERSION reply from '+nick+': Irssi 1.4.5');
  if(op==='ignore'&&arg||['kick','op','deop','voice','devoice'].includes(op)){
    stack.push('user-confirm-'+op+(arg?':'+arg:''));renderNav(true);return;
  }
  if(op==='commit'){
    if(arg==='ignore'){
      const id=active.net+'/'+nick,set=new Set(s.ignored[id]);
      if(value==='all')filters.forEach((v,i)=>set.add(i));
      else if(value==='clear')set.clear();
      else if(set.has(+value))set.delete(+value);else set.add(+value);
      s.ignored[id]=[...set];stack.pop();renderNav();return;
    }
    if(arg==='kick'){
      active.members=active.members.filter(n=>n!==nick);active.ops=active.ops.filter(n=>n!==nick);active.voices=active.voices.filter(n=>n!==nick);add(active,'! <<< '+nick+' was kicked from '+roomLabel(active)+' by mxl');
    }else{
      const k=arg.endsWith('op')?'ops':'voices', addMode=!arg.startsWith('de');
      active[k]=active[k].filter(n=>n!==nick);if(addMode)active[k].push(nick);
      add(active,'! mode/'+roomLabel(active)+' ['+(addMode?'+':'-')+(k==='ops'?'o':'v')+' '+nick+'] by mxl');
    }
  }
  if(['colour','ignore'].includes(op)&&!arg){stack.push('user-'+op);renderNav(true);return}
  if(op==='colour')s.overrides[active.net+'/'+nick]=arg==='auto'?null:arg;
  stack=[];page='chat';render();
}
function openNick(n){
  if(s.locked||active.pm||active.status||!active.members.includes(n))return;
  nick=n;stack=['user'];page='side';render(true,true);
}
function back(){
  stack.pop();
  if(!stack.length)page='chat';
  render(true,true);
}
function control(r,k){
  if(!r||r.pm||r.status)return;
  r[k]=!r[k];
  if(r.mute)r.unread=r.mentions=0;
  render(true);
}
function findRoom(q){
  return rooms.find(r=>(r.name.toLowerCase()===q||String(r.n)===q)&&(!r.status||r.net===active.net));
}
let undo=null, dragging=null, tap=null;
function action(a,e){
  const [kind,p,q,v]=a.split(':');
  if(kind!=='nick'){clearTimeout(tap?.timer);tap=null}
  if(kind==='lock'){
    if(s.locked&&Date.now()-privateSince<400)return;
    return privacy(!s.locked);
  }
  if(kind==='tab'){
    page=p;stack=[];render(true,true);return;
  }
  if(s.locked)return;
  switch(kind){
    case 'manage':return openChannel();
    case 'cm':return channelAction(p,q,v);
    case 'named':{
      if(p==='save'){
        let name=$('#mt-name').value.trim().toLowerCase();
        if(!/^[a-z0-9][a-z0-9_-]{0,15}$/.test(name))return notice('Start with a letter or digit. Use up to 16 letters, numbers, - or _.');
        if(name==='default'||profiles.has(name))return notice('Name already used. Select another name.');
        profileName=name;profiles.set(name,saveProfile());
      }else if(p==='delete'){profiles.delete(q);if(profileName===q)profileName='default'}
      else if(profiles.has(q)){profileName=q;Object.assign(s,JSON.parse(JSON.stringify(profiles.get(q))))}
      stack.pop();render(true,true);notice('Profiles are local to this tab. Active profile: '+profileName);return;
    }
    case 'menu':stack=['home'];page='side';render(true,true);break;
    case 'back':back();break;
    case 'open':
      if(p==='save'){profiles.set(profileName,saveProfile());notice('Saved '+profileName+' in this tab.');return}
      if(p==='events'&&!active.pm&&!active.status&&!active.examples){
        active.examples=true;['+ Lumen','! <<< Lumen has left '+active.name,'! orbit is now known as orbit_','! orbit_ is now known as orbit','! topic on '+active.name+' set by mxl: '+active.topic,'! mode/'+active.name+' [+t] by mxl','! <<< Sol was kicked by orbit [Test room]'].forEach(v=>add(active,v));
        reading=false;
      }
      if(['all','inbox'].includes(p))stack=[];
      stack.push(p);page='side';render(true,true);break;
    case 'set':{
      if(!configure(p,q))break;
      if(manual.has(p)||p==='style')render(true);
      else{stack.pop();render(true,true)}
      break;
    }
    case 'profile':
      if(p==='factory'){profiles.clear();profileName='default';s=JSON.parse(JSON.stringify(defaults));stack=[];page='chat';render(false,true);notice('Profiles reset in this tab.')}
      break;
    case 'purge':remove(r=>r.pm&&(p!=='closeRead'||!r.unread));break;
    case 'fold':folded[p]=!folded[p];renderNav();break;
    case 'net':
      folded[p]=false;
      return focusRoom(at(+p,last[p])||at(+p,'Status'));
    case 'focus':return focusRoom(at(+p,q));
    case 'control':return control(at(+q,v),p);
    case 'step':nickOffset+=Number(p);renderList();break;
    case 'nick':
      if(active.pm||active.status)break;
      if(e.detail===0)return openNick(p);
      if(e.detail>=2||(tap?.n===p&&Date.now()-tap.t<470)){clearTimeout(tap?.timer);tap=null;return focusRoom(newPm(p))}
      clearTimeout(tap?.timer);
      tap={n:p,t:Date.now(),timer:setTimeout(()=>{if(small()||e.pointerType==='touch')openNick(p);else notice('Double-click '+p+' to open a PM. Right-click for nick actions.')},480)};
      break;
    case 'user':return userAction(p,q,v);
    case 'live':log.scrollTop=log.scrollHeight;reading=false;active.mentions=active.unread=0;renderNav();status();break;
  }
}
host.addEventListener('click',e=>{
  const target=e.target.closest('button[data-mt]');
  if(target)action(target.dataset.mt,e);
});
host.addEventListener('contextmenu',e=>{
  const btn=e.target.closest('[data-mt]');
  if(!btn||s.locked)return;
  const [kind,p,q]=btn.dataset.mt.split(':');
  e.preventDefault();clearTimeout(tap?.timer);tap=null;
  if(kind==='nick')return openNick(p);
  if(top())return back();
  if(kind==='net'){folded[p]=true;renderNav();return}
  if(kind!=='focus')return;
  const r=at(+p,q);if(!r||r.status)return;
  if(s.rightclick==='manage'&&!r.pm)return openChannel(r);
  if(s.confirm==='on'&&(pendingClose?.id!==r.id||Date.now()-pendingClose?.time>1500)){
    pendingClose={id:r.id,time:Date.now()};
    return notice('MATRIX: repeat right-click within 1.5 s to close the selected conversation.');
  }
  pendingClose=null;$('.mt-notice').hidden=true;remove(x=>x===r);
});
host.addEventListener('keydown',e=>{
  if(e.target.id==='mt-name'&&e.key==='Enter'){e.preventDefault();action('named:save',e);return}
  if(e.key==='Escape'&&(top()||page!=='chat')){e.preventDefault();e.stopPropagation();back()}
});
nav.addEventListener('dragstart',e=>{
  const b=e.target.closest('[draggable]');
  if(!b)return;
  dragging=rooms.find(r=>r.id===b.dataset.mt.slice(6));
  e.dataTransfer.setData('text/plain',roomLabel(dragging));e.dataTransfer.effectAllowed='move';
});
nav.addEventListener('dragover',e=>{
  if(!dragging)return;
  const target=e.target.closest('[draggable]');
  if(target){e.preventDefault();target.classList.add('mt-drag')}
});
nav.addEventListener('dragleave',e=>e.target.closest('[draggable]')?.classList.remove('mt-drag'));
nav.addEventListener('drop',e=>{
  e.preventDefault();
  const target=e.target.closest('[draggable]');
  if(!dragging||!target)return;
  const r=rooms.find(r=>r.id===target.dataset.mt.slice(6));
  if(!r||r===dragging)return;
  if(r.net!==dragging.net)return notice('Swap channels on the same network.');
  if(r.pin!==dragging.pin)return notice('Use /pin or /unpin before swapping across groups.');
  undo=[r,dragging];[r.n,dragging.n]=[dragging.n,r.n];dragging=null;renderNav();
});
nav.addEventListener('dragend',()=>{dragging=null;nav.querySelectorAll('.mt-drag').forEach(n=>n.classList.remove('mt-drag'))});
list.addEventListener('wheel',e=>{
  if(!e.deltaY||small())return;
  const prev=nickOffset;nickOffset+=3*Math.sign(e.deltaY);renderList();if(nickOffset!==prev)e.preventDefault();
},{passive:false});
log.addEventListener('scroll',()=>{
  const past=log.scrollHeight-log.scrollTop-log.clientHeight>5;
  if(past!==reading){reading=past;if(!past&&!s.locked){active.unread=active.mentions=0;renderNav()}status()}
  fx.canvas.style.top=log.scrollTop+'px';fx.mask();fx.frame(performance.now(),true);
},{passive:true});
function command(line){
  let [cmd,a,b,c,d]=line.toLowerCase().trim().split(/\s+/);
  if(cmd==='/matrix'&&a==='privacy'&&on.includes(b))return privacy(b==='on');
  if(s.locked&&!['/matrix','/rain'].includes(cmd))return;
  if(s.locked&&cmd==='/matrix'&&!['style','motion','privacy','rain','stars'].includes(a))return;
  if(cmd==='/rain'){d=c;c=b;b=a;a='rain';cmd='/matrix'}
  let k='',v='';
  if(cmd==='/matrix'){
    if(a==='menu')return b==='off'?(stack=[],page='chat',render()):action('menu');
    if(a==='doctor')return action('open:doctor');
    if(a==='profile'&&b==='list')return notice('Active: '+profileName+' · Saved: '+([...profiles.keys()].join(', ')||'none'));
    if(a==='profile'&&b==='save'&&(!c||/^[a-z0-9][a-z0-9_-]{0,15}$/.test(c))){
      profileName=c||profileName;profiles.set(profileName,saveProfile());render(true);return notice('Saved '+profileName+' in this tab.');
    }
    if(a==='profile'&&b==='load'&&profiles.has(c)){
      profileName=c;Object.assign(s,JSON.parse(JSON.stringify(profiles.get(c))));render(true);return notice('Loaded '+profileName+' in this tab.');
    }
    if(a==='unread')return action('open:all');
    if(a==='next')return focusRoom(rooms.find(r=>r.mentions||r.pm&&r.unread));
    if(a==='privacy'&&b==='effect'){k='privacy';v=c}
    if(a==='rain'||a==='stars'){
      if(on.includes(b)){k=s.locked?'privacy':'effect';v=b==='on'?a:'off'}
      else if(a==='rain'&&sizes.includes(b)){k='rain_density';v=b}
      else{k=['brightness','frequency'].includes(b)?b:a+'_'+(b==='color'?'colour':b);v=c}
    }
    if(['window','join','off','on'].includes(a)){k='switch';v=a==='on'?'window':a}
    if(['style','nickcolours','nickcolors','controls','colours','colors','cursor','motion','duration','whois','effect','screen','input'].includes(a)){
      k=({nickcolors:'nickcolours',colors:'colours',input:'typing'})[a]||a;v=b;
      if(a==='input'&&b==='duration'){k='flash';v=c}
      if(a==='screen'&&b==='input'){k='keys';v=c}
    }
    if(!a||a==='status')return notice('MATRIX: style='+s.style+', controls='+s.controls+', channel-effect='+s.effect+', privacy-effect='+s.privacy+'.');
  }
  if(cmd==='/matrixundo'&&undo){const [x,y]=undo;[x.n,y.n]=[y.n,x.n];undo=null;return renderNav()}
  if(cmd==='/matrixhelp')return action('open:help');
  if(cmd==='/inbox'){
    if(a==='off'){stack=[];page='chat';return render()}
    if(a&&/^\d+$/.test(a))return focusRoom(findRoom(a));
    return action(a==='all'?'open:all':'open:inbox');
  }
  if(cmd==='/nickalign'){k='align';v=a}
  if(cmd==='/nicklist'){k=a==='sort'?'sort':'nicks';v=a==='sort'?b:a}
  if(['/whois','/wi','/wii','/query','/nickmenu'].includes(cmd)){
    const n=active.members.find(n=>n.toLowerCase()===a);
    if(!n)return notice('Choose a nick from this simulated channel.');
    return cmd==='/nickmenu'?openNick(n):cmd==='/query'?focusRoom(newPm(n)):whois(n);
  }
  if(['/join','/j','/window'].includes(cmd)&&findRoom(a))return focusRoom(findRoom(a),false);
  if(cmd==='/me'&&a){add(active,'* mxl '+line.slice(4));return render()}
  if(['/collapse','/expand'].includes(cmd)){
    const i=a?net.findIndex(n=>n.toLowerCase()===a):active.net;
    if(i>=0){folded[i]=cmd==='/collapse';return renderNav()}
  }
  if(/^\/(un)?(hide|mute|pin)$/.test(cmd)){
    const prop=cmd.endsWith('pin')?'pin':cmd.endsWith('hide')?'hidden':'mute';
    if(cmd==='/unhide'&&a==='all'){rooms.forEach(r=>r.hidden=false);return render()}
    const r=a?findRoom(a):active;
    if(r&&!r.pm&&!r.status){if(r[prop]===cmd.startsWith('/un'))control(r,prop);return}
  }
  if(configure(k,v))return render();
  notice('Limited local preview. Try /matrix menu, /inbox or /whois mxl.');
}
input.addEventListener('keydown',e=>{
  if(e.key!=='Enter'||e.isComposing)return;
  e.preventDefault();const text=input.value.trim();input.value='';
  if(!text)return;
  if(text.startsWith('/'))return command(text);
  if(s.locked)return;
  if(active.status)return notice('Choose a channel or PM to type a local message.');
  add(active,'mxl '+text);reading=false;render();
});
input.addEventListener('input',e=>{
  if(s.locked||!e.data||e.data.length!==1||paused||!allowsMotion()||s.typing==='off'||s.keys==='off')return;
  const p=input.parentElement,old=p.querySelector('.mt-glyph');old?.remove();
  const ch=document.createElement('span');ch.className='mt-glyph';ch.textContent=alphabet[Math.floor(Math.random()*36)];
  ch.style.cssText='position:absolute;pointer-events:none;top:0;left:'+Math.max(0,input.selectionStart-1)+'ch;background:var(--mt-bg);color:var(--tone-typing)';
  if(input.selectionStart*simFont*.61<input.clientWidth){p.appendChild(ch);setTimeout(()=>ch.remove(),+s.flash)}
});
let pendingMessage;
function schedule(){
  clearTimeout(pendingMessage);
  if(paused||!visible||document.hidden||tick>=script.length)return;
  pendingMessage=setTimeout(()=>{
    if(dragging)return schedule();
    const [target,text]=script[tick++];
    let room=rooms.find(r=>r.name===target);
    if(!room&&!target.startsWith('#'))room=newPm(target,0);
    if(room){
      const accepted=add(room,text,true);
      if(accepted&&!s.locked&&room===active){
        const msg=format(room.log.at(-1));lines.insertAdjacentHTML('beforeend',msg);
        if(!reading)log.scrollTop=log.scrollHeight;
        fx.mask();fx.frame(performance.now(),true);
        if(s.sort==='activity'){list.dataset.recent=recentUsers(active).join(',');renderList()}
      }
      if(!top()||['all','inbox'].includes(top()))renderNav();
      status();
    }
    schedule();
  },3500+Math.random()*3400);
}
async function copy(text){
  try{await navigator.clipboard.writeText(text);return true}catch{
    const ta=document.createElement('textarea');ta.value=text;
    ta.style.cssText='position:fixed;left:0;top:0;opacity:0';document.body.appendChild(ta);
    try{ta.select();return document.execCommand('copy')}catch{return false}finally{ta.remove()}
  }
}
// Style lab. The clock previews privacy rendering; changing the effect
// sets both Channel FX and Privacy FX.
if(custom)custom.innerHTML=`<div class="mt-settings"><div class="mt-options"></div>
 <div class="mt-preview">
  <div class="mt-preview-area"><canvas class="mt-fx" aria-hidden="true"></canvas><div class="mt-mini-clock"></div></div>
 </div></div>`;
function settings(){
  if(!custom)return;
  const old=custom.querySelector(':focus')?.dataset.mt;
  const row=(title,k,values=options[k][1])=>'<div class="mt-custom-row" role="group" aria-label="'+title+'"><span>'+title+'</span><div class="mt-segment">'+values.map(v=>btn('lab:'+k+':'+v,(k==='style'?'<i style="--dot:'+palette[v][3]+'"></i>':'')+cap(v),'','aria-pressed="'+(s[k]===v)+'"')).join('')+'</div></div>';
  const effect=s.effect;
  let out=row('Style','style')+row('Channel & privacy effects','effect');
  if(effect!=='off'){
    const speed=effect+'_speed',density=effect+'_density';
    out+='<div class="mt-pair">'+row('Speed',speed,speeds)+row('Density',density,sizes)+'</div>';
  }
  if(!allowsMotion()||paused){
    const msg=s.style==='minimal'?'Minimal keeps the terminal still.':s.motion==='off'?'Motion is off in the terminal menu.':'Motion is paused. Use the play button on the live demo to resume.';
    out+='<div class="mt-unavailable">'+msg+'</div>';
  }
  custom.querySelector('.mt-options').innerHTML=out;
  if(old)custom.querySelector('button[data-mt="'+CSS.escape(old)+'"]')?.focus({preventScroll:true});
}
custom?.addEventListener('click',e=>{
  const b=e.target.closest('button[data-mt]');if(!b)return;
  const [kind,k,v]=b.dataset.mt.split(':');
  if(kind!=='lab'||!configure(k,v))return;
  if(k==='effect')configure('privacy',v);
  if(k==='style'){s.stars_colour=s.rain_colour='style'}
  render(true);
});
// The same per-cell alphabet, stream rates and density bands as MATRIX.
// Chat glyphs are opaque and render in front of this canvas, with one
// blank column padded at text edges to keep the simulated lines legible.
const alphabet='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';
let simFont=13;
class Effects {
  constructor(canvas,preview=false){
    this.canvas=canvas;this.preview=preview;this.ctx=canvas.getContext('2d');this.time=0;this.next=0;this.until=0;
  }
  size(){
    const c=this.canvas,w=c.clientWidth,h=c.clientHeight,style=getComputedStyle(c.parentElement);
    const scale=Math.min(2,window.devicePixelRatio||1);
    if(!w||!h){this.w=0;return}
    const font=parseFloat(style.fontSize);
    if(w===this.w&&h===this.h&&font===this.font&&scale===this.scale)return;
    this.w=w;this.h=h;this.font=font;this.scale=scale;
    c.width=Math.floor(w*scale);c.height=Math.floor(h*scale);
    const ctx=this.ctx;ctx.setTransform(scale,0,0,scale,0,0);ctx.font=font+'px '+style.fontFamily;
    this.dx=font*.60;this.dy=parseFloat(style.lineHeight);this.cols=Math.floor(w/this.dx);this.rows=Math.floor(h/this.dy);this.key='';this.atlasKey=null;
  }
  atlasFor(colours){
    if(this.atlasKey===colours)return;
    const c=document.createElement('canvas'),chars=alphabet+'.+*';
    const w=Math.ceil(this.dx*this.scale)+2,h=Math.ceil(this.dy*this.scale);
    c.width=w*chars.length;c.height=h*4;
    const ctx=c.getContext('2d');
    ctx.scale(this.scale,this.scale);
    ctx.font=this.ctx.font;
    for(let i=0;i<4;i++){
      ctx.fillStyle=i===3?'#effff3':colours[i];
      for(let j=0;j<chars.length;j++)ctx.fillText(chars[j],(1+w*j)/this.scale,(i+.73)*h/this.scale);
    }
    this.atlasKey=colours;this.atlas=c;this.gw=w;this.gh=h;
  }
  glyph(index,level,x,y){
    const w=this.gw,h=this.gh,d=this.scale;
    this.ctx.drawImage(this.atlas,index*w,level*h,w,h,(Math.round(x*this.dx*d)-1)/d,Math.round(y*this.dy*d)/d,w/d,h/d);
  }
  mask(){
    if(!this.w)return;
    const rect=this.canvas.getBoundingClientRect();
    const free=this.free=new Float32Array(this.rows);
    const overlay=this.preview?custom.querySelector('.mt-mini-clock'):s.locked?$('.mt-private'):null;
    this.block=null;
    if(overlay){
      const o=overlay.getBoundingClientRect();
      this.block=[(o.left-rect.left)/this.dx-2,(o.top-rect.top)/this.dy-1.6,(o.right-rect.left)/this.dx+1.5,(o.bottom-rect.top)/this.dy+1];
    }else{
      // Keep every visible text run and at least one following cell clear.
      for(const span of lines.querySelectorAll('.mt-msg > span')){
        for(const box of span.getClientRects()){
          if(box.bottom<rect.top||box.top>rect.bottom)continue;
          const lo=Math.max(0,Math.floor((box.top-rect.top+2)/this.dy));
          const hi=Math.min(this.rows-1,Math.floor((box.bottom-rect.top-2)/this.dy));
          for(let row=lo;row<=hi;row++)free[row]=Math.max(free[row],(box.right-rect.left)/this.dx+1.65);
        }
      }
    }
  }
  clearCell(x,y){
    if(this.block){
      const [l,t,r,b]=this.block;
      return x<l||x>r||y<t||y>b;
    }
    return x>=this.free[y];
  }
  transition(){this.until=performance.now()+Number(s.duration);this.next=0;this.frame(performance.now(),true)}
  frame(t,force=false){
    if(!this.w||!this.ctx)return;
    const transition=!s.locked&&!paused&&allowsMotion()&&this.until>t;
    if(!force&&t<this.next)return;
    const ctx=this.ctx;
    this.canvas.classList.toggle('mt-trans',transition);
    const effect=transition?'rain':!allowsMotion()?'off':this.preview?s.effect:s.locked?s.privacy:active.pm||active.status?'off':s.effect;
    const shade=transition?s.windows_colour:s[effect+'_colour'], colours=palette[!shade||shade==='style'?s.style:shade];
    const speed=transition?'fast':s[effect+'_speed'],density=transition?'heavy':s[effect+'_density'];
    this.next=t+(effect==='rain'?{slow:120,normal:80,fast:32}[speed]:effect==='stars'?(speed==='fast'?80:140):1000);
    const dt=paused?0:Math.min(.2,(t-this.time)/1000);this.time=t;
    const k=effect+':'+density+':'+s.frequency+':'+transition;
    if(effect==='off'&&this.key===k&&!force)return;
    ctx.clearRect(0,0,this.w,this.h);
    if(transition){ctx.fillStyle='#020505';ctx.fillRect(0,0,this.w,this.h)}
    const cols=this.cols,rows=this.rows;
    if(effect!=='off')this.atlasFor(colours);
    if(effect==='rain'){
      const [step,cap]={light:[14,16],normal:[8,30],heavy:[4,48]}[density];
      const count=Math.max(1,Math.min(cap,Math.round((cols-2)/step)));
      const [min,range]={slow:[2.4,2.1],normal:[5,4],fast:[17,14]}[speed];
      const make=(i,y)=>({x:1+Math.floor((i+.15+Math.random()*.7)*(cols-2)/count),y,len:6+Math.floor(Math.random()*5),seed:Math.random(),glyphs:Array.from({length:64},()=>Math.floor(Math.random()*36))});
      if(k!==this.key)this.streams=Array.from({length:count},(_,i)=>make(i,Math.random()*(rows+4)));
      this.streams.forEach((lane,i)=>{
        lane.y+=dt*(min+lane.seed*range);
        if(lane.y>=rows+lane.len){this.streams[i]=make(i,-Math.random()*4);return}
        for(let d=0;d<lane.len;d++){
          const y=Math.floor(lane.y)-d;
          if(y<0||y>=rows||(!transition&&!this.clearCell(lane.x,y)))continue;
          this.glyph(lane.glyphs[y%64],d===0?3:d<=2?2:d<lane.len-2?1:0,lane.x,y);
        }
      });
    }else if(effect==='stars'){
      const count=Math.max(1,Math.min(120,Math.round(cols*rows/{light:190,normal:102,heavy:56}[density]*(s.frequency==='rare'?.5:1))));
      const cycle={slow:1.8,normal:1,fast:.45}[speed],gap={rare:1.3,normal:.75,often:.12}[s.frequency];
      const make=now=>({x:Math.floor(Math.random()*cols),y:Math.floor(Math.random()*rows),age:now?Math.random():-Math.random()*gap,period:2.1+Math.random()*1.7});
      if(k!==this.key)this.stars=Array.from({length:count},()=>make(true));
      this.stars.forEach((star,i)=>{
        star.age+=dt/(cycle*star.period);
        if(star.age>=1){this.stars[i]=make(false);return}
        if(star.age<0||!this.clearCell(star.x,star.y))return;
        const d=Math.abs(.5-star.age),level=d<.1?2:d<.28?1:0;
        this.glyph(36+level,Math.max(0,level+({normal:0,bright:1,soft:-1})[s.brightness]),star.x,star.y);
      });
    }
    this.key=k;
  }
}
const fx=new Effects($('.mt-fx')),preview=custom?new Effects(custom.querySelector('.mt-fx'),true):null;
function measure(){
  simFont=parseFloat(getComputedStyle(sim).fontSize);
  if(visible){fx.size();fx.canvas.style.top=log.scrollTop+'px';fx.mask();fx.frame(performance.now(),true)}
  if(previewVisible){preview?.size();preview?.mask();preview?.frame(performance.now(),true)}
}
let raf=0;
function animate(t){
  raf=0;
  if((!visible&&!previewVisible)||paused||document.hidden||!allowsMotion())return;
  if(visible)fx.frame(t);
  if(previewVisible)preview?.frame(t);
  if((visible&&(fx.until>=t||fx.canvas.classList.contains('mt-trans')||(s.locked?s.privacy!=='off':!active.pm&&!active.status&&s.effect!=='off')))||(previewVisible&&s.effect!=='off'))raf=requestAnimationFrame(animate);
}
function resume(){if(!raf)raf=requestAnimationFrame(animate)}
function pause(value){
  paused=!!value;renderView();measure();settings();clock();resume();schedule();
}
function show(mode){
  if(mode==='privacy')return privacy(true);
  if(s.locked)privacy(false);
  if(mode==='menu')return action('menu');
  if(mode==='mentions')return action('open:inbox');
  if(mode==='pm'){
    const p=rooms.find(r=>r.pm&&r.unread)||newPm('NeoByte',0);
    if(!p.log.length)add(p,'NeoByte Hi mxl, are you around?');
    return focusRoom(p);
  }
  if(mode==='networks'){
    folded=[false,true];page='side';stack=[];render(true,true);return;
  }
  if(active.pm||active.status)focusRoom(at(0,'#ircnet')||rooms.find(r=>!r.status&&!r.pm),false);
  if(mode==='manage')return openChannel();
  if(mode==='colours'){stack=['home','colset'];page='side';render(true,true);return}
  if(mode==='activity'){s.nicks='screen';configure('sort','activity');stack=[];page=small()?'nick':'chat';render(true,true);return}
  if(mode==='whois'){s.whois='active';if(at(0,'#ircnet'))focusRoom(at(0,'#ircnet'),false);return whois('mxl')}
  if(mode==='nicklist'){s.nicks='screen';page=small()?'nick':'chat'}
  if(['rain','stars'].includes(mode)){s.effect=mode;page='chat'}
  stack=[];render();
}
reset();
window.matrixDemo=Object.freeze({reset,pause,show});
const observer=new IntersectionObserver(entries=>{
  for(const entry of entries){
    if(entry.target===host)visible=entry.isIntersecting;
    else previewVisible=entry.isIntersecting;
  }
  clock();measure();schedule();resume();
});
observer.observe(host);if(custom)observer.observe(custom);
const resize=new ResizeObserver(()=>{
  if(!reading)log.scrollTop=log.scrollHeight;
  renderList();status();measure();resume();
});
resize.observe(sim);resize.observe(log);if(custom)resize.observe(custom.querySelector('.mt-preview-area'));
document.fonts.ready.then(()=>{fx.font=0;if(preview)preview.font=0;renderList();measure();resume()});
document.addEventListener('visibilitychange',()=>{schedule();resume()});
setInterval(()=>{
  if(!paused&&(visible||previewVisible)&&!document.hidden)clock();
  if(visible&&!paused&&!document.hidden&&s.sort==='activity'&&list.dataset.recent!==recentUsers(active).join(',')){
    list.dataset.recent=recentUsers(active).join(',');renderList();
  }
},1000);
setInterval(()=>{
  if(visible&&!paused&&!document.hidden&&!top()&&!dragging&&!nav.contains(document.activeElement))renderNav();
},60000);
})();
