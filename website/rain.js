(() => {
  'use strict';
  const display = document.querySelector('canvas');
  const ctx = display.getContext('2d', {alpha:true});
  if (!ctx) return;
  const motion = matchMedia('(prefers-reduced-motion: reduce)');
  const symbols = '0123456789ABCDEFHMNPRSTXYZ#$%&*+/><:=?[]{}';
  const rand = (a,b) => a + Math.random()*(b-a);
  const glyph = () => Math.floor(Math.random()*symbols.length);
  const layers = [
    {size:10, pitch:14, density:.84, speed:47, alpha:.32},
    {size:14, pitch:20, density:.86, speed:86, alpha:.76},
    {size:18, pitch:35, density:.49, speed:137, alpha:1}
  ];
  let width, height, ratio, drops=[], last=0, frame;
  function makeAtlas(size) {
    const sheet = document.createElement('canvas');
    const cell = Math.ceil(size*2*ratio);
    sheet.width = cell*symbols.length;
    sheet.height = cell*3;
    const c = sheet.getContext('2d');
    c.scale(ratio,ratio);
    c.font = size+'px DM, monospace';
    c.textAlign='center';
    c.textBaseline='middle';
    ['#14dc73','#54ffa4','#dcffeb'].forEach((colour,row)=>{
      c.fillStyle=colour;
      c.shadowColor='#12ff81';
      c.shadowBlur=row ? size*.35*ratio : 0;
      for(let i=0;i<symbols.length;i++){
        c.fillText(symbols[i],(i+.5)*cell/ratio,(row+.5)*cell/ratio);
      }
    });
    return {sheet,cell};
  }
  function seed(d,first) {
    d.speed=d.layer.speed*rand(.66,1.42);
    d.step=Math.round(d.layer.size*1.27);
    d.length=Math.floor(rand(9,Math.max(18,Math.min(49,height/d.step*.9))));
    d.y=first ? rand(0,height+d.length*d.step*.82) : -rand(0,height*.28);
    d.chars=Array.from({length:d.length},glyph);
    d.opacity=d.layer.alpha*rand(.55,1);
    d.next=0;
  }
  function resize(){
    width=display.clientWidth;
    height=display.clientHeight;
    ratio=Math.min(devicePixelRatio||1,2,Math.sqrt(6000000/Math.max(1,width*height)));
    display.width=Math.ceil(width*ratio);
    display.height=Math.ceil(height*ratio);
    ctx.setTransform(ratio,0,0,ratio,0,0);
    drops=[];
    for(const layer of layers){
      const atlas=makeAtlas(layer.size);
      for(let x=rand(0,layer.pitch);x<width;x+=layer.pitch){
        if(Math.random()>layer.density)continue;
        const d={x:Math.round(x),layer,atlas};
        seed(d,true);
        drops.push(d);
      }
    }
    draw(0);
  }
  function draw(dt){
    ctx.clearRect(0,0,width,height);
    for(const d of drops){
      const {sheet,cell}=d.atlas;
      const unit=cell/ratio;
      d.y+=dt*d.speed;
      if(d.y-d.length*d.step>height)seed(d,false);
      if(d.y<0)continue;
      if(d.y>=d.next){
        d.next=d.y+d.step*.7;
        d.chars[0]=glyph();
        d.chars[Math.floor(Math.random()*d.length)]=glyph();
      }
      for(let j=0;j<d.length;j++){
        const y=d.y-j*d.step;
        if(y < -d.step) break;
        if(y > height+d.step)continue;
        const row=j===0?2:j<3?1:0;
        ctx.globalAlpha=d.opacity*(j===0?1:.73*(1-j/d.length)**1.5);
        ctx.drawImage(sheet,d.chars[j]*cell,row*cell,cell,cell,d.x-unit/2,y-unit/2,unit,unit);
      }
    }
    ctx.globalAlpha=1;
  }
  function tick(now){
    if(now-last>=1000/30-1){
      draw(Math.min(.08,(now-last)/1000));
      last=now;
    }
    frame=requestAnimationFrame(tick);
  }
  function sync(){
    cancelAnimationFrame(frame);
    if(!motion.matches && !document.hidden){
      last=performance.now();
      frame=requestAnimationFrame(tick);
    }
  }
  let resizeFrame;
  window.addEventListener('resize',()=>{
    cancelAnimationFrame(resizeFrame);
    resizeFrame=requestAnimationFrame(resize);
  });
  document.addEventListener('visibilitychange',sync);
  if(motion.addEventListener)motion.addEventListener('change',sync);
  else motion.addListener(sync);
  resize();
  sync();
  if(document.fonts) document.fonts.load('14px DM').then(resize,()=>{});
})();
