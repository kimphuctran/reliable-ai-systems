<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>@@TOPIC@@ · Book labs · Kim Phuc Tran</title>
<meta name="description" content="@@QUESTION@@ An interactive companion to @@NAME@@">
<style>
*{box-sizing:border-box}
:root{--ink:#142d3b;--acc:#006e67;--ground:#f7f5ef;--soft:#526569;--line:#d5dad6;--gold:#ffcf80;--terra:#ad4a2a}
body{margin:0;color:var(--ink);background:var(--ground);font:16px/1.5 system-ui,-apple-system,'Segoe UI',sans-serif}
button,select,input{font:inherit;color:inherit;cursor:pointer;accent-color:var(--acc)}
button,select{border:1px solid #b6c4c0;background:white;font-size:14px;padding:8px 13px;border-radius:6px}
button:hover,select:hover{border-color:var(--acc);background:#eff8f5}
a{color:var(--acc);text-underline-offset:4px}a:hover{text-decoration-thickness:2px}
:focus-visible{outline:3px solid #cc7e2b;outline-offset:3px}
.wrap{width:min(1180px,91%);margin:auto}
header{background:var(--ink);color:#fffdf6;border-top:4px solid #7fd0bf}
nav,.line,.actions,.pills,footer{display:flex;align-items:center;gap:12px;flex-wrap:wrap}
nav,.line,footer{justify-content:space-between}
nav{min-height:60px;border-bottom:1px solid #44616d;font-size:14px;padding:12px 0}
nav a,.book a{color:inherit;text-decoration:none}
nav a:hover,.book a:hover{text-decoration:underline}
nav strong{font:600 19px Georgia,serif}nav .actions{gap:20px}
.hero{display:grid;grid-template-columns:1.55fr 1fr;gap:6%;padding:33px 0 36px;align-items:center}
.kicker{font-weight:680;letter-spacing:1.7px;font-size:11px;text-transform:uppercase;color:var(--acc)}
.hero .kicker{color:#97decf}
h1,h2,p{margin:0}
h1{font:normal clamp(33px,3.55vw,52px)/1.07 Georgia,'Times New Roman',serif;letter-spacing:-.9px;margin:9px 0 0;text-wrap:balance}
.book{border-left:2px solid var(--gold);padding-left:21px}
.book a{display:block;font:normal 20px/1.25 Georgia,serif;margin:7px 0 9px}
.book p{font-size:13px;color:#d4e5e9}
.book .kicker{color:var(--gold);letter-spacing:1.1px}
.intro{font-size:17px;color:#324d56;padding:20px 0 21px;max-width:970px}
.grid{display:grid;grid-template-columns:325px minmax(0,1fr);align-items:start;gap:22px}
.panel,details{border:1px solid var(--line);border-radius:11px;background:#fff}
.panel{padding:21px 23px}
h2{font:normal 25px/1.15 Georgia,serif;letter-spacing:-.3px}
#reset{border:none;background:none;text-decoration:underline;text-underline-offset:4px;padding:3px 0;color:var(--acc)}
.control{display:block;font-size:14px;font-weight:600;margin-top:19px;border-top:1px solid #e6e9e5;padding-top:16px}
.control output{font-size:16px;font-weight:700;color:var(--acc);font-variant-numeric:tabular-nums}
input[type=range]{width:100%;margin:12px 0 2px;height:20px;display:block}
.ends{font-size:11px;color:var(--soft);font-weight:500}
.pills{gap:5px;margin-top:10px}
.pills button{padding:6px 10px;font-size:13px}
.pills button[aria-pressed=true],.primary{background:var(--acc);border-color:var(--acc);color:white}
.primary:hover,.pills button[aria-pressed=true]:hover{background:#005750}
.prompt{background:#e5efea;border-radius:9px;padding:17px 20px;margin-top:15px}
.prompt p{font:normal 18px/1.4 Georgia,serif;margin-top:6px}
.rhead{margin-bottom:20px}.rhead h2{margin-top:5px}.rhead select{max-width:100%}
.bar{display:grid;grid-template-columns:minmax(108px,25%) 1fr 99px;gap:12px;align-items:center;font-size:14px;padding:8px 0;font-weight:560}
.bar .val{text-align:right;font-size:15px;font-variant-numeric:tabular-nums}
.track{background:#e8eeed;min-width:0;height:20px;border-radius:3px;position:relative}
.track i{display:block;height:100%;background:#167f77;border-radius:3px}
.bar.alt i{background:#30526b}
.bar.mark i{background:#ad4a2a}
.track em{position:absolute;height:calc(100% + 6px);top:-3px;border-left:2px solid #192327;box-shadow:0 0 0 1px #fff}
#readout{margin:16px -1px 14px;padding:14px 16px;font-size:15px;border-left:3px solid var(--acc);background:#eff6f2}
#notes{font-size:13px;color:var(--soft)}
#pinned{display:block;color:#264855;font-size:13px;line-height:1.4;margin-bottom:8px}
.actions{gap:9px}
.panel .actions{padding-top:17px;margin-top:16px;border-top:1px solid #e1e6e2}
details{margin-top:15px;overflow:hidden}
summary{padding:14px 18px;cursor:pointer;font-size:14px;font-weight:650}
.scroll{overflow:auto;max-height:360px;margin:0 12px 14px}
table{width:100%;border-collapse:collapse;font-variant-numeric:tabular-nums;font-size:13px}
td,th{padding:8px 11px;text-align:right;border-bottom:1px solid var(--line);white-space:nowrap}td:first-child,th:first-child{text-align:left}
th{background:#edf4f2;position:sticky;top:0}
.run{padding:0 18px 17px;color:var(--soft);font-size:14px}
code{display:block;font-size:13px;white-space:pre-wrap;word-break:break-word;background:#142d3b;color:white;padding:13px;margin:10px 0;border-radius:5px}
footer{padding:24px 0 31px;margin-top:15px;color:var(--soft);font-size:13px}
@media(max-width:900px){.grid{grid-template-columns:270px minmax(0,1fr);gap:14px}.panel{padding:17px}.bar{grid-template-columns:108px 1fr 86px;gap:8px;font-size:13px}.bar .val{font-size:13px}.book a{font-size:18px}}
@media(max-width:735px){.hero,.grid{display:block}.hero{padding:22px 0}.book{margin:20px 0 0;padding-left:13px}.book a{font-size:17px}.intro{font-size:15px}.prompt{margin:12px 0}.prompt p{font-size:16px}nav{gap:8px;font-size:13px}nav strong{font-size:17px}nav .actions{gap:13px}.bar{grid-template-columns:92px 1fr 79px}.track{height:16px}.kicker{letter-spacing:1px}.pills{gap:8px}.panel{padding:16px}.book p{font-size:12px}}
@media(max-width:355px){.bar{grid-template-columns:82px 1fr 71px;gap:5px}.bar,.bar .val{font-size:12px}.wrap{width:94%}}
</style>
</head>
<body>
<header><div class="wrap">
<nav><a href="https://kimphuctran.github.io/book-labs/"><strong>Book labs</strong>　/　Kim Phuc Tran</a><div class="actions"><a href="https://kimphuctran.github.io/book-labs/">All books</a><a href="@@GIT@@">GitHub ↗</a></div></nav>
<div class="hero"><div><div class="kicker">Lab @@NUM@@　 /　@@TOPIC@@</div><h1>@@QUESTION@@</h1></div>
<div class="book"><div class="kicker">@@PUB@@ · @@DATE@@</div><a href="@@URL@@">@@NAME@@ ↗</a><p>@@CREDIT@@</p></div></div>
</div></header>
<main class="wrap">
<p class="intro">@@DESC@@</p>
<div class="grid"><aside><div class="panel"><div class="line"><h2>Experiment</h2><button id="reset">Reset</button></div><div id="inputs"></div></div>
<div class="prompt"><div class="kicker">Try this</div><p>@@STUDY@@</p></div></aside>
<div>
<section class="panel"><div class="line rhead"><div><div class="kicker">Synthetic data</div><h2 id="heading">Comparison</h2></div><select id="measure" aria-label="Measure"></select></div>
<div id="pinned"></div><div id="bars"></div><p id="readout" role="status"></p><p id="notes"></p>
<div class="actions"><button id="pin">Pin comparison</button><button class="primary" id="export">Export CSV ↓</button><a href="@@EXERCISES@@" style="font-size:14px;margin-left:auto">Exercises ↗</a></div>
</section>
<details><summary>Inspect all values</summary><div class="scroll"><table id="values"></table></div></details>
<details><summary>Reproduce this setting in Python</summary><div class="run">Each setting uses the output of the accompanying Python script. Open a terminal in this book’s folder and run<code id="command"></code><a href="@@SRC@@">View the model</a> · <a href="@@GIT@@">Download instructions</a></div></details>
</div></div>
</main>
<footer class="wrap"><span>Independent teaching example · Synthetic results · Runs offline</span><a href="@@URL@@">@@PUB@@ · ISBN @@ISBN@@ ↗</a></footer>
<script>
'use strict';
const slug='@@SLUG@@', model=@@DATA@@;
const el=id=>document.getElementById(id);
const {axes,metrics,label,context,header,table}=model;
let pos=axes.map(a=>a[2].indexOf(a[3])), pin=null;
const point=()=>pos.map((j,i)=>axes[i][2][j]);
const rows=()=>table[pos.join(',')].map(r=>Object.fromEntries(header.map((h,j)=>[h,r[j]])));
function nameOf(r){
 return r.site==='Pooled'?'Pooled':'Site '+r.site;
}
function takeaway(a){
 const d=(s,k=2)=>Number(s).toFixed(k);
 return 'At site D the raw model has an RMSE of '+d(a[3].raw_rmse,3)+' °C. With the heat balance it is '+d(a[3].heat_rmse,3)+' °C.';
}
function controls(){
 el('inputs').innerHTML=axes.map(([key,title,v],i)=>'<div class="control"><label class="line" for="x'+i+'">'+title+' <output id="v'+i+'"></output></label><input id="x'+i+'" type="range" min="0" max="'+(v.length-1)+'" step="1" value="'+pos[i]+'"><div class="line ends"><span>'+v[0]+'</span><span>'+v[v.length-1]+'</span></div></div>').join('');
 axes.forEach((a,i)=>el('x'+i).oninput=e=>{pos[i]=+e.target.value;render()});
}
function render(){
 const a=rows(),values=point(),[key,title,unit,mult,dp]=metrics[+el('measure').value];
 values.forEach((v,i)=>{el('v'+i).textContent=v;el('x'+i).setAttribute('aria-valuetext',String(v))});
 const old=pin?new Map(pin.rows.map(r=>[nameOf(r),Number(r[key])*mult])):new Map();
 const vals=a.map(r=>Number(r[key])*mult),maximum=Math.max(...vals,...old.values())||1;
 el('heading').textContent=title;
 el('pinned').textContent=pin?'Black ticks show matching rows at '+pin.values.map((n,i)=>axes[i][1]+' '+n).join(' · ')+'.':'';
 el('bars').innerHTML=a.map((r,j)=>{
  const nm=nameOf(r),val=vals[j],v=old.get(nm);
  const marker=v===undefined?'':'<em title="Pinned '+v.toFixed(dp)+unit+'" style="left:'+100*v/maximum+'%"></em>';
  return '<div class="bar '+(r.alert==='True'?'mark':(j%2?'alt':''))+'"><span>'+nm+'</span><div class="track"><i style="width:'+100*val/maximum+'%"></i>'+marker+'</div><b class="val">'+val.toFixed(dp)+unit+'</b></div>';
 }).join('');
 el('readout').textContent=takeaway(a);
 el('notes').textContent=context;
 el('command').textContent='python lab.py '+values.map((v,i)=>'--'+axes[i][0]+' '+v).join(' ')+' --csv results.csv';
 el('values').innerHTML='<thead><tr>'+header.map(h=>'<th scope="col">'+h.replaceAll('_',' ')+'</th>').join('')+'</tr></thead><tbody>'+a.map(r=>'<tr>'+header.map(h=>'<td>'+(r[h]===''?'—':r[h])+'</td>').join('')+'</tr>').join('')+'</tbody>';
 el('pin').textContent=pin?'Clear comparison':'Pin comparison';
 el('pin').setAttribute('aria-pressed',String(!!pin));
}
el('measure').innerHTML=metrics.map((m,i)=>'<option value="'+i+'">'+m[1]+'</option>').join('');
el('measure').onchange=render;
el('pin').onclick=()=>{pin=pin?null:{values:point(),rows:rows()};render()};
el('reset').onclick=()=>{pin=null;pos=axes.map(a=>a[2].indexOf(a[3]));el('measure').value='0';controls();render()};
el('export').onclick=()=>{
 const lines=[header,...table[pos.join(',')]].map(row=>row.map(c=>/[",\n\r]/.test(c)?'"'+c.replaceAll('"','""')+'"':c).join(',')).join('\r\n')+'\r\n';
 const url=URL.createObjectURL(new Blob([lines],{type:'text/csv;charset=utf-8'}));
 const a=document.createElement('a');a.href=url;a.download=slug+'-'+point().join('_')+'.csv';document.body.appendChild(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),2000);
};
controls();render();
</script>
</body></html>
