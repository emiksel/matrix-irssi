'use strict';
(() => {
 const byId = id => document.getElementById(id);
 const lang = byId('lang');
 lang.onchange = () => { location.href = lang.value + location.hash; };
 for (const button of document.querySelectorAll('.copy')) button.onclick = async () => {
   const source = button.closest('.code').querySelector('code'), label = button.querySelector('span');
   try {
     await navigator.clipboard.writeText(source.textContent);
     label.textContent = button.dataset.success;
   } catch {
     getSelection().selectAllChildren(source);
     label.textContent = button.dataset.error;
   }
   setTimeout(() => label.textContent = button.dataset.copy, 2400);
 };
 const search = byId('search');
 if (!search) return;
 const details = search.parentNode.querySelector('details');
 const results = document.createElement('div'), counter = byId('counter');
 results.id = 'results';
 counter.after(results);
 if (innerWidth <= 800) details.open = false;
 const norm = s => s.toLowerCase().normalize('NFD').replace(/\p{M}/gu,'').replaceAll('ł','l');
 const rows = [...document.querySelectorAll('article h2,article h3,article p,article tr,article li:not(:has(ul)),article pre')];
 let heading = '';
 const index = rows.map((el,i) => {
   const label = el.innerText.trim().replace(/\s+/g,' ');
   if (/^H/.test(el.tagName)) heading = label;
   if (!el.id) el.id = 'ref-' + i;
   return {id:el.id, text:norm(label), label:label===heading?label:((heading?heading+' · ':'')+label).slice(0,112)};
 });
 search.oninput = () => {
   const q = norm(search.value.trim());
   results.replaceChildren();
   details.hidden = !!q;
   counter.textContent = '';
   if (!q) return;
   const hit = index.filter(row => row.text.includes(q));
   counter.textContent = counter.dataset.label + ' · ' + hit.length;
   for (const row of hit) {
     const a = document.createElement('a');
     a.href = '#' + row.id;
     a.textContent = row.label;
     results.append(a);
   }
 };
 search.onkeydown = e => {
   if(e.key==='Enter') results.firstElementChild?.click();
   if(e.key==='Escape'){search.value='';search.oninput();}
 };
 const current = () => {
   for(const a of document.querySelectorAll('#toc a')) a.classList.toggle('active',a.hash===location.hash);
 };
 addEventListener('hashchange',current);
 current();
 if (location.hash) byId(location.hash.slice(1))?.scrollIntoView();
})();
