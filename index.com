<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>El gran quiz de Navidad</title>
<meta name="description" content="Quiz de Navidad para jugar en la tele y responder con el móvil.">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Baloo+2:wght@500;700;800&family=Mountains+of+Christmas:wght@700&display=swap">
<style>
:root{color-scheme:light;--ink:#4a0a1e;--card:#fffaf8;--red:#cf1b43;--dark:#4a0a1e;--c0:#ffd166;--c1:#9be7c4;--c2:#ffa9bd;--c3:#bfe6ff;--drip:radial-gradient(circle at 15px 0,#fff 14px,#fff0 15px) 0 0/30px 15px repeat-x}
*{box-sizing:border-box;min-width:0}html,body{height:100%}
body{margin:0;background:#c93a60;color:var(--ink);font:500 17px/1.45 "Baloo 2","Trebuchet MS",sans-serif;overflow-x:clip}
h1,h2{font-family:"Mountains of Christmas","Baloo 2",cursive;font-weight:700;line-height:1.05;margin:0;color:var(--red)}p{margin:.4em 0;max-width:62ch}
button,input,select{font:inherit;font-size:16px;font-weight:700;min-height:44px;border-radius:22px;border:3px solid #f5b3c0;background:#fff;color:var(--ink);padding:6px 18px}
button{cursor:pointer}button.go{background:var(--red);border-color:#fff;color:#fff;font-size:22px;padding:10px 32px;border-radius:32px;box-shadow:0 5px 0 #8c0f2e}button.go:active{transform:translateY(4px);box-shadow:0 1px 0 #8c0f2e}[aria-pressed=true]{background:var(--c1);border-color:#3f9f78}
:focus-visible{outline:4px solid #1b6b52;outline-offset:2px}.row{display:flex;flex-wrap:wrap;gap:10px;align-items:center}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
#bg{position:fixed;inset:0;z-index:-1;overflow:hidden;pointer-events:none}#bg>svg{position:absolute}#sky{inset:0;width:100%;height:100%}#gar{top:0;left:0;width:100%;height:58px}
#bg .side{display:none;bottom:0;height:min(82vh,42vw)}#bg #L{left:-1vw}#bg #R{right:0;height:min(56vh,30vw)}@media(min-width:1240px){#bg .side{display:block}}
.sn{position:absolute;top:-14px;border-radius:50%;background:#fff;animation:sn linear infinite}@keyframes sn{to{transform:translate(50px,106vh)}}
.tw{animation:tw 1.6s ease-in-out infinite alternate}.tw.b{animation-delay:-.8s}.tw.c{animation-delay:-1.3s}@keyframes tw{from{opacity:.5}to{opacity:1}}.party .tw{animation-duration:.18s}
.bob{animation:bob 1.1s ease-in-out infinite alternate}@keyframes bob{to{transform:translateY(-7px)}}
#app{min-height:100%;display:flex;flex-direction:column;gap:clamp(12px,2.2vh,22px);padding:62px max(3vw,14px) 22px;max-width:min(980px,100vw);margin:auto}
.box{position:relative;background:var(--card);border-radius:26px;padding:28px clamp(16px,3vw,30px) 20px}
.candy{border:11px solid transparent;border-radius:34px;background:linear-gradient(var(--card),var(--card)) padding-box,repeating-linear-gradient(45deg,#d81e46 0 15px,#fff 15px 30px) border-box}
.lob{display:grid;grid-template-columns:minmax(0,1.15fr) minmax(0,1fr);gap:20px;align-items:center}.lob h1{font-size:clamp(44px,7.4vw,74px)}.lob .candy{padding:clamp(16px,3vw,30px)}.lob svg.art{width:100%;max-height:430px;cursor:pointer}@media(max-width:640px){.lob{grid-template-columns:minmax(0,1fr)}.lob svg.art{max-height:300px;order:-1}}
.pl{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,200px),1fr));gap:34px 14px;margin-top:34px}.pl>div{position:relative;background:var(--card);border-radius:24px;padding:44px 14px 12px;text-align:center}.pl .av{position:absolute;width:84px;top:-42px;left:calc(50% - 42px)}.pl input{width:100%;text-align:center}
h2{font-size:32px;margin-bottom:8px}.box .row+.row{margin-top:12px}details{margin-top:12px;border-top:3px dotted #f5b3c0;padding-top:12px}summary{cursor:pointer;font-weight:700;min-height:32px}#own{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,220px),1fr));gap:10px;margin:12px 0}#own .w{grid-column:1/-1}#own label{display:grid;gap:4px}#mine{list-style:none;padding:0;margin:0}#mine li{display:flex;justify-content:space-between;gap:12px;align-items:center;border-top:2px dotted #f5b3c0;padding:8px 0}
.top{display:flex;justify-content:space-between;align-items:center;gap:10px;flex-wrap:wrap}.top>b{background:var(--card);border-radius:22px;padding:8px 18px}
.time{display:flex;align-items:center;gap:14px}.bar{flex:1;height:24px;border-radius:12px;background:#fff8;position:relative;margin-left:22px}.bar i{display:block;height:100%;border-radius:12px;background:repeating-linear-gradient(115deg,#d81e46 0 14px,#fff 14px 28px);width:100%;position:relative}.bar .av{position:absolute;right:-26px;top:-21px;width:58px}
.ball{flex:none;width:70px;height:70px;border-radius:50%;display:grid;place-items:center;background:radial-gradient(circle at 32% 28%,#ffe9a8 0 12%,#ffd166 13% 60%,#eeb23e 100%);font-weight:800;font-size:32px;position:relative}.ball::before{content:"";position:absolute;top:-9px;width:20px;height:13px;border-radius:4px;background:#c98a2b}.read .ball{width:140px;height:140px;font-size:74px;margin:auto}
.ask{margin:auto 0;padding-top:4px}.peek{display:flex;justify-content:center;gap:clamp(10px,5vw,60px);height:62px}.peek .av{width:82px;height:82px}.q{font:800 clamp(24px,4.2vw,44px)/1.15 "Baloo 2",sans-serif;color:var(--ink);text-align:center;position:relative;padding:clamp(12px,2.4vh,24px) 18px;text-wrap:balance}.q.win{font:700 clamp(38px,6.5vw,66px)/1.05 "Mountains of Christmas",cursive;color:var(--red)}
.tiles{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}.t{position:relative;overflow:hidden;border-radius:20px;color:var(--dark);padding:clamp(22px,3vh,30px) 58px clamp(12px,2vh,22px) clamp(12px,2vw,24px);font-size:clamp(17px,2.5vw,28px);font-weight:800;line-height:1.15;display:flex;gap:12px;align-items:center;flex-wrap:wrap}.t span{flex:1}.t.no{background:#f9e3e7;color:#8a5061}.t.no .bow,.t.no::after{opacity:.3}.t.yes{box-shadow:0 0 0 6px #fff,0 0 0 11px #1b6b52}.t small{flex-basis:100%;font-size:15px}
.t::before,.pad::before,.box:not(.candy)::before,.pl>div::before{content:"";position:absolute;left:0;right:0;top:0;height:15px;background:var(--drip)}.box:not(.candy)::before,.pad::before,.pl>div::before{background:radial-gradient(circle at 15px 0,#ffd3da 14px,#fff0 15px) 0 0/30px 15px repeat-x;border-radius:22px 22px 0 0}
.t::after{content:"";position:absolute;right:22px;top:0;bottom:0;width:16px;background:#d81e46}.bow{position:absolute;right:4px;top:50%;width:52px;height:40px;margin-top:-20px;z-index:1}
@media(max-width:520px){.t{padding-right:40px}.t::after{right:12px;width:10px}.bow{right:0;width:34px}}
svg.i{width:1.5em;height:1.5em;flex:none;fill:currentColor;vertical-align:middle}
.k0{background:radial-gradient(#ffffff66 3px,#fff0 4px) 0 0/26px 26px var(--c0)}.k1{background:repeating-linear-gradient(135deg,#fff0 0 14px,#ffffff44 14px 22px) var(--c1)}.k2{background:radial-gradient(#ffffff77 5px,#fff0 6px) 0 0/34px 34px var(--c2)}.k3{background:repeating-linear-gradient(90deg,#fff0 0 16px,#ffffff55 16px 24px) var(--c3)}
.pads{display:flex;gap:clamp(8px,1.6vw,18px)}.pad{flex:1;position:relative;text-align:center;background:var(--card);border-radius:22px;padding:18px 9px 10px;font-weight:800;overflow-wrap:anywhere}.pad>.av{width:38px;height:38px;vertical-align:middle;margin-right:4px}.pad>div{display:grid;grid-template-columns:1fr 1fr;gap:6px;margin-top:4px}.pad button{padding:4px;min-height:52px;border:0;border-radius:14px;color:var(--dark);touch-action:manipulation;user-select:none;-webkit-user-select:none;display:flex;gap:6px;align-items:center;justify-content:center;flex-wrap:wrap}.pad .in{display:grid;place-items:center;min-height:110px;grid-template-columns:1fr;font-size:20px;color:#1b6b52}.pad .in .av{width:70px}.pad b{display:block;font-size:28px;line-height:1.1}.pad.res>.av{display:block;width:76px;height:76px;margin:0 auto}
.kb{font-size:14px}@media(pointer:coarse){.kb{display:none}}
.rank{display:grid;gap:16px;margin:auto 0}.rank div{display:grid;grid-template-columns:64px minmax(60px,130px) minmax(0,1fr) 84px;gap:12px;align-items:center;font-size:clamp(17px,2.4vw,26px);font-weight:800}@media(max-width:520px){.rank div{grid-template-columns:48px minmax(0,1fr) 64px}.rank i{grid-column:1/-1;grid-row:2}}.rank i{display:block;height:44px;border-radius:22px;min-width:12px}.rank b{text-align:right}
.pod{display:flex;align-items:flex-end;justify-content:center;gap:14px;margin:auto auto 0;width:min(100%,760px);flex:1}.pod div{flex:1;text-align:center;font-weight:800;font-size:clamp(17px,2.4vw,24px);line-height:1.1;color:#fff;text-shadow:0 2px 0 #7a0d2c,0 0 8px #7a0d2c;overflow-wrap:anywhere}.pod .av{display:block;margin:0 auto 2px;width:min(120px,90%)}.pod i{position:relative;display:grid;place-items:center;font:700 clamp(38px,6vw,64px) "Mountains of Christmas",cursive;color:var(--dark);text-shadow:none;border-radius:14px 14px 0 0;margin-top:8px}.pod i::before{content:"";position:absolute;left:-5px;right:-5px;top:0;height:22px;border-radius:10px;background:#d81e46}.pod i span{background:#fffaf8;border-radius:50%;width:1.35em;height:1.35em;display:grid;place-items:center;margin-top:14px;z-index:1}.pod i .bow{right:auto;left:calc(50% - 40px);top:-22px;width:80px;height:56px;margin:0}
.fl{position:fixed;top:-20px;width:12px;height:17px;border-radius:3px;pointer-events:none;animation:f 4s linear infinite}@keyframes f{to{transform:translateY(110vh) rotate(700deg)}}
.time{flex:1 1 260px}
@media(max-width:640px){.time{order:3;flex-basis:100%}.top .row{gap:6px}.top button{padding:4px 11px;font-size:15px}.top>b{padding:8px 12px}}
@media(max-height:900px){#app{padding-top:50px;padding-bottom:12px;gap:11px}.play .ball{width:54px;height:54px;font-size:26px}.play .peek{height:44px}.play .peek .av{width:62px;height:62px}.play .ask,.reveal .ask{padding-top:0}.play .q,.reveal .q{font-size:clamp(20px,3.4vw,34px);padding:10px 16px}.play .t,.reveal .t{padding-top:20px;padding-bottom:10px;font-size:clamp(16px,2.2vw,24px)}.pad{padding:14px 8px 7px}.pad button{min-height:44px;flex-wrap:nowrap}.pad>.av{width:30px;height:30px}.pad .in{min-height:92px}.pad .in .av{width:52px}.pad.res>.av{width:62px;height:62px}}
@media(max-height:680px){.play .peek{display:none}.play .q,.reveal .q{font-size:clamp(19px,3vw,28px);padding:6px 14px}.play .t,.reveal .t{padding-top:17px;padding-bottom:6px}.pad.res>.av{width:46px;height:46px}.pod .av{width:72px}}
#mando{position:fixed;inset:0;z-index:9;display:none;background:#c93a60}#mando.on{display:grid;grid-template:1fr 1fr auto/1fr 1fr;gap:10px;padding:14px}#mando .m{border-radius:28px;border:6px solid #fff;display:grid;place-items:center;align-content:center;font-size:24px;padding:8px;touch-action:manipulation}#mando .m svg{width:min(26vw,17vh);height:min(26vw,17vh)}#mando .x{grid-column:1/-1}
#mando.big{display:grid;grid-template:1fr/1fr;padding:0}#mando .full{border:0;border-radius:0;display:grid;place-items:center;align-content:center;gap:12px;font-size:28px;font-weight:800}#mando .full svg{width:min(78vw,62vh);height:min(78vw,62vh)}
.tv .q{font-size:clamp(24px,4.4vw,52px)!important}
button.pad{font:inherit;font-weight:800;color:var(--ink);border:4px solid #fff0;border-radius:22px}button.pad[aria-pressed=true]{background:#d9f7e8;border-color:#1b6b52}
/* calm question screen: plain white answers, one colour block with the shape */
#bg::after{content:"";position:absolute;inset:0;background:#6d0b33;opacity:0;transition:opacity .5s}.calm #bg::after{opacity:.62}.calm .sn{display:none}
.t{background:#fff!important;padding:0 20px 0 0!important;flex-wrap:nowrap;gap:clamp(12px,2vw,26px);min-height:clamp(64px,11.500vh,130px);align-items:stretch;font-size:clamp(20px,3vw,38px)!important}.t::before,.t::after,.t .bow{display:none}.t>em{flex:none;width:clamp(56px,8vw,112px);display:grid;place-items:center}.t>em svg{width:clamp(34px,4.600vw,64px);height:clamp(34px,4.600vw,64px)}.t span{align-self:center;padding:8px 0}.t small{flex:none;align-self:center;font-size:16px;text-align:right;max-width:34%}
.t.k0>em,.pad .k0,#mando .k0{background:var(--c0)}.t.k1>em,.pad .k1,#mando .k1{background:var(--c1)}.t.k2>em,.pad .k2,#mando .k2{background:var(--c2)}.t.k3>em,.pad .k3,#mando .k3{background:var(--c3)}
.t.no{background:#ecd3da!important;color:#7b4757}.t.no>em{opacity:.45}.t.yes{background:#e2fbee!important;box-shadow:0 0 0 7px #2fa777}
.pad::before{display:none}.pad{padding-top:10px}.pad button svg.i{width:1.8em;height:1.8em}
@media(max-width:640px){.t{padding-right:10px!important;font-size:18px!important;line-height:1.1}.t>em{width:44px}.t>em svg{width:28px;height:28px}.t.yes small,.t.no small{display:none}}
#app.reveal .q{font-size:clamp(20px,3vw,34px)!important}@media(max-height:900px){#app.reveal .t{min-height:66px}}@media(max-height:680px){.t{min-height:62px}#app.reveal .t{min-height:54px}}
.join{display:grid;gap:10px;justify-items:center;text-align:center;line-height:1.25}.join svg.qr{width:min(260px,34vh);height:auto;border-radius:14px;background:#fff;display:block}.join .code{font-size:clamp(44px,6vw,68px);font-weight:800;letter-spacing:.12em;line-height:1;color:var(--red)}#phone .k0{background:var(--c0)}#phone .k1{background:var(--c1)}#phone .k2{background:var(--c2)}#phone .k3{background:var(--c3)}.in2{justify-content:center}
.in2{display:flex;flex-wrap:wrap;gap:12px;margin-top:12px}.in2>div{background:#fff;border:3px solid #f5b3c0;border-radius:20px;padding:8px 14px;font-weight:800;display:flex;gap:8px;align-items:center}.in2 .av{width:52px}.in2 .off{opacity:.45}.in2 button{min-height:36px;padding:2px 10px}
.pads{flex-wrap:wrap}.pad{min-width:120px}.pad .wait{min-height:52px;display:grid;place-items:center;grid-template-columns:1fr;font-size:18px}.pad.done{background:#d9f7e8}
#phone{position:fixed;inset:0;z-index:20;display:none;overflow:auto;color:#fff;font-weight:800}#phone.on{display:flex;flex-direction:column;gap:14px;padding:64px 16px 18px;text-align:center}#phone .mid{margin:auto;width:min(100%,420px)}#phone .av{width:min(46vw,190px)}#phone h1{color:#fff;font-size:48px;text-shadow:0 3px 8px #7a0d2c}#phone input{width:100%;text-align:center;font-size:22px;min-height:56px;margin:6px 0 12px;text-transform:none}#phone label{display:block}#phone .g{flex:1;display:grid;grid-template-columns:1fr 1fr;grid-auto-rows:1fr;gap:12px;min-height:300px}#phone .g button{border:6px solid #fff;border-radius:28px;display:grid;place-items:center}#phone .g svg{width:min(28vw,18vh);height:min(28vw,18vh)}#phone .bar2{display:flex;justify-content:space-between;align-items:center}#phone .bar2 .av{width:44px;vertical-align:middle}#phone.good{background:#1f8a63}#phone.bad{background:#8c1a3c}
</style></head><body><div id="bg" aria-hidden="true"><svg id="sky" viewBox="0 0 1600 900" preserveAspectRatio="xMidYMax slice"><defs><linearGradient id="g" x2="0" y2="1"><stop stop-color="#7a0d3a"/><stop offset=".45" stop-color="#cf3f68"/><stop offset=".8" stop-color="#ffb3bd"/></linearGradient></defs><path fill="url(#g)" d="M0 0h1600v900H0z"/><circle class="tw " cx="621" cy="112" r="4" fill="#fff"/><circle class="tw b" cx="980" cy="139" r="2" fill="#fff"/><circle class="tw " cx="40" cy="265" r="4" fill="#fff"/><circle class="tw b" cx="1567" cy="90" r="2" fill="#fff"/><circle class="tw c" cx="1099" cy="244" r="3" fill="#fff"/><circle class="tw " cx="217" cy="194" r="2" fill="#fff"/><circle class="tw " cx="1312" cy="193" r="3" fill="#fff"/><circle class="tw " cx="337" cy="218" r="3" fill="#fff"/><circle class="tw c" cx="1498" cy="250" r="2" fill="#fff"/><circle class="tw c" cx="691" cy="403" r="3" fill="#fff"/><circle class="tw c" cx="509" cy="151" r="2" fill="#fff"/><circle class="tw b" cx="573" cy="105" r="4" fill="#fff"/><circle class="tw b" cx="14" cy="209" r="4" fill="#fff"/><circle class="tw c" cx="638" cy="320" r="2" fill="#fff"/><circle class="tw b" cx="867" cy="366" r="3" fill="#fff"/><circle class="tw b" cx="924" cy="142" r="2" fill="#fff"/><circle class="tw b" cx="531" cy="82" r="2" fill="#fff"/><circle class="tw " cx="947" cy="380" r="3" fill="#fff"/><circle class="tw c" cx="1094" cy="391" r="3" fill="#fff"/><circle class="tw c" cx="702" cy="134" r="4" fill="#fff"/><circle class="tw " cx="136" cy="271" r="2" fill="#fff"/><circle class="tw c" cx="1295" cy="285" r="3" fill="#fff"/><circle class="tw " cx="728" cy="283" r="4" fill="#fff"/><circle class="tw c" cx="656" cy="384" r="4" fill="#fff"/><circle class="tw " cx="662" cy="111" r="2" fill="#fff"/><circle class="tw c" cx="468" cy="202" r="4" fill="#fff"/><circle class="tw c" cx="486" cy="122" r="3" fill="#fff"/><circle class="tw " cx="595" cy="295" r="2" fill="#fff"/><circle class="tw " cx="731" cy="417" r="2" fill="#fff"/><circle class="tw b" cx="1505" cy="405" r="3" fill="#fff"/><circle class="tw " cx="661" cy="207" r="3" fill="#fff"/><circle class="tw " cx="1587" cy="393" r="3" fill="#fff"/><circle class="tw c" cx="1392" cy="99" r="3" fill="#fff"/><circle class="tw c" cx="392" cy="287" r="3" fill="#fff"/><circle class="tw " cx="512" cy="255" r="4" fill="#fff"/><circle class="tw " cx="678" cy="353" r="2" fill="#fff"/><circle class="tw b" cx="91" cy="292" r="2" fill="#fff"/><circle class="tw b" cx="742" cy="208" r="4" fill="#fff"/><circle class="tw " cx="899" cy="166" r="3" fill="#fff"/><circle class="tw " cx="232" cy="90" r="2" fill="#fff"/><circle class="tw " cx="1509" cy="146" r="4" fill="#fff"/><circle class="tw c" cx="306" cy="370" r="2" fill="#fff"/><circle class="tw c" cx="1004" cy="358" r="2" fill="#fff"/><circle class="tw b" cx="72" cy="122" r="4" fill="#fff"/><circle class="tw b" cx="1584" cy="269" r="4" fill="#fff"/><circle class="tw " cx="978" cy="163" r="2" fill="#fff"/><circle cx="1090" cy="190" r="74" fill="#fff3d6"/><circle cx="1068" cy="172" r="12" fill="#ffe1b0"/><circle cx="1112" cy="212" r="17" fill="#ffe1b0"/>
<g fill="#5c0a2b"><path d="M905 205q24 18 74 6l18-20 4 26q-10 22-40 22h-34q-24-8-22-34"/><circle cx="944" cy="194" r="13"/><path d="M1004 214h48" stroke="#5c0a2b" stroke-width="3"/><path d="M1046 206h34l10-20 14 4-8 24-8 6 6 18h-6l-10-16h-18l-10 16h-6z"/></g>
<path fill="#ffc6d0" d="M0 640q200-130 420-30t420-20 420 10 340-40v340H0z"/><path fill="#ffdfe4" d="M0 700q220-100 480-30t520-10 600-10v250H0z"/><path fill="#2c8f6c" d="M120 560l34 60h-17l27 60h-88l27-60h-17z"/><path fill="#fff" d="M120 560l17 30q-17 15-34 0z"/><path fill="#1f7a5a" d="M470 590l26 46h-13l21 46h-68l21-46h-13z"/><path fill="#fff" d="M470 590l13 23q-13 12-26 0z"/><path fill="#2c8f6c" d="M620 560l34 60h-17l27 60h-88l27-60h-17z"/><path fill="#fff" d="M620 560l17 30q-17 15-34 0z"/><path fill="#1f7a5a" d="M985 570l30 54h-15l24 54h-78l24-54h-15z"/><path fill="#fff" d="M985 570l15 27q-15 14-30 0z"/><path fill="#2c8f6c" d="M1130 590l26 46h-13l21 46h-68l21-46h-13z"/><path fill="#fff" d="M1130 590l13 23q-13 12-26 0z"/><path fill="#1f7a5a" d="M1500 555l36 62h-18l29 62h-94l29-62h-18z"/><path fill="#fff" d="M1500 555l18 31q-18 16-36 0z"/><g transform="translate(300 712) scale(1)"><rect x="-55" y="-85" width="110" height="90" fill="#d9486b"/><path fill="#fff" d="M-76-78Q0-170 76-78q-10 16-24 4q-12 14-26 1q-12 13-26 0q-13 13-26 0q-13 13-26-1q-14 12-24-4"/><rect x="28" y="-158" width="20" height="44" fill="#d9486b"/><rect x="24" y="-164" width="28" height="12" rx="6" fill="#fff"/><g fill="#ffe29a"><rect class="tw b" x="-40" y="-60" width="26" height="28" rx="4"/><rect class="tw c" x="14" y="-60" width="26" height="28" rx="4"/></g><path fill="#7a2338" d="M-13 5v-32q13-16 26 0v32z"/></g><g transform="translate(760 706) scale(1.15)"><rect x="-55" y="-85" width="110" height="90" fill="#8c2a4a"/><path fill="#fff" d="M-76-78Q0-170 76-78q-10 16-24 4q-12 14-26 1q-12 13-26 0q-13 13-26 0q-13 13-26-1q-14 12-24-4"/><rect x="28" y="-158" width="20" height="44" fill="#8c2a4a"/><rect x="24" y="-164" width="28" height="12" rx="6" fill="#fff"/><g fill="#ffe29a"><rect class="tw b" x="-40" y="-60" width="26" height="28" rx="4"/><rect class="tw c" x="14" y="-60" width="26" height="28" rx="4"/></g><path fill="#7a2338" d="M-13 5v-32q13-16 26 0v32z"/></g><g transform="translate(880 722) scale(0.85)"><rect x="-55" y="-85" width="110" height="90" fill="#e0785a"/><path fill="#fff" d="M-76-78Q0-170 76-78q-10 16-24 4q-12 14-26 1q-12 13-26 0q-13 13-26 0q-13 13-26-1q-14 12-24-4"/><rect x="28" y="-158" width="20" height="44" fill="#e0785a"/><rect x="24" y="-164" width="28" height="12" rx="6" fill="#fff"/><g fill="#ffe29a"><rect class="tw b" x="-40" y="-60" width="26" height="28" rx="4"/><rect class="tw c" x="14" y="-60" width="26" height="28" rx="4"/></g><path fill="#7a2338" d="M-13 5v-32q13-16 26 0v32z"/></g><g transform="translate(1290 712) scale(1)"><rect x="-55" y="-85" width="110" height="90" fill="#d9486b"/><path fill="#fff" d="M-76-78Q0-170 76-78q-10 16-24 4q-12 14-26 1q-12 13-26 0q-13 13-26 0q-13 13-26-1q-14 12-24-4"/><rect x="28" y="-158" width="20" height="44" fill="#d9486b"/><rect x="24" y="-164" width="28" height="12" rx="6" fill="#fff"/><g fill="#ffe29a"><rect class="tw b" x="-40" y="-60" width="26" height="28" rx="4"/><rect class="tw c" x="14" y="-60" width="26" height="28" rx="4"/></g><path fill="#7a2338" d="M-13 5v-32q13-16 26 0v32z"/></g><path fill="#fff7f6" d="M0 760q240-70 560-20t560-14 480-6v180H0z"/><path fill="#ffe6ea" d="M0 850q400-60 800-10t800-20v80H0z"/></svg><svg id="L" class="side" viewBox="0 0 420 620"><ellipse cx="205" cy="600" rx="200" ry="24" fill="#f3c3cc"/><path fill="#7a4326" d="M170.88 533.6h58.24v62.400000000000006h-58.24z"/><path fill="#17634a" d="M200 352Q289 492 398 527Q365 561 332 527Q299 561 266 527Q233 561 200 527Q167 561 134 527Q101 561 68 527Q35 561 2 527Q111 492 200 352"/><path fill="#fff" d="M200 352q32 62 67 91q-24 8 -40 -6q-20 17 -43 2q-28 10 -51 4q40 -36 67 -91" opacity=".9"/><path d="M58 502Q200 548 342 502" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw " cx="86" cy="523" r="11.4" fill="#ffd166"/><circle cx="83" cy="519" r="3.1" fill="#fff"/><circle class="tw b" cx="143" cy="534" r="11.4" fill="#ff8fa8"/><circle cx="140" cy="530" r="3.1" fill="#fff"/><circle class="tw c" cx="200" cy="538" r="11.4" fill="#bfe6ff"/><circle cx="197" cy="534" r="3.1" fill="#fff"/><circle class="tw " cx="257" cy="534" r="11.4" fill="#fff3d6"/><circle cx="254" cy="530" r="3.1" fill="#fff"/><circle class="tw b" cx="314" cy="523" r="11.4" fill="#ff5d7d"/><circle cx="311" cy="519" r="3.1" fill="#fff"/><path fill="#1b7356" d="M200 253Q275 383 366 418Q339 451 311 418Q283 451 255 418Q228 451 200 418Q172 451 145 418Q117 451 89 418Q61 451 34 418Q125 383 200 253"/><path fill="#fff" d="M200 253q27 58 57 86q-20 8 -33 -6q-17 17 -37 2q-23 10 -43 4q33 -34 57 -86" opacity=".9"/><path d="M80 393Q200 439 320 393" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw b" cx="110" cy="416" r="11.4" fill="#ff8fa8"/><circle cx="107" cy="412" r="3.1" fill="#fff"/><circle class="tw c" cx="170" cy="427" r="11.4" fill="#bfe6ff"/><circle cx="167" cy="423" r="3.1" fill="#fff"/><circle class="tw " cx="230" cy="427" r="11.4" fill="#fff3d6"/><circle cx="227" cy="423" r="3.1" fill="#fff"/><circle class="tw b" cx="290" cy="416" r="11.4" fill="#ff5d7d"/><circle cx="287" cy="412" r="3.1" fill="#fff"/><path fill="#208462" d="M200 164Q259 279 331 314Q309 347 287 314Q266 347 244 314Q222 347 200 314Q178 347 156 314Q134 347 113 314Q91 347 69 314Q141 279 200 164"/><path fill="#fff" d="M200 164q21 53 45 78q-16 8 -26 -6q-13 17 -29 2q-18 10 -34 4q26 -31 45 -78" opacity=".9"/><path d="M106 289Q200 335 294 289" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw c" cx="137" cy="314" r="11.4" fill="#bfe6ff"/><circle cx="134" cy="310" r="3.1" fill="#fff"/><circle class="tw " cx="200" cy="325" r="11.4" fill="#fff3d6"/><circle cx="197" cy="320" r="3.1" fill="#fff"/><circle class="tw b" cx="263" cy="314" r="11.4" fill="#ff5d7d"/><circle cx="260" cy="310" r="3.1" fill="#fff"/><path fill="#26946e" d="M200 92Q241 180 292 215Q276 249 261 215Q246 249 231 215Q215 249 200 215Q185 249 169 215Q154 249 139 215Q124 249 108 215Q159 180 200 92"/><path fill="#fff" d="M200 92q15 44 31 65q-11 8 -18 -6q-9 17 -20 2q-13 10 -24 4q18 -26 31 -65" opacity=".9"/><path d="M134 190Q200 236 266 190" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw " cx="167" cy="220" r="11.4" fill="#fff3d6"/><circle cx="164" cy="216" r="3.1" fill="#fff"/><circle class="tw b" cx="233" cy="220" r="11.4" fill="#ff5d7d"/><circle cx="230" cy="216" r="3.1" fill="#fff"/><path transform="translate(156 44) scale(3.64)" fill="#ffd166" stroke="#fff" stroke-width=".8" d="M12 1l3.2 7 7.8.8-5.8 5.2 1.7 7.6L12 17.7 5.1 21.6l1.700-7.6L1 8.8 8.8 8z"/><rect x="50" y="534" width="92" height="70" rx="6" fill="#ffa9bd"/><rect x="89" y="534" width="15" height="70" fill="#cf1b43"/><rect x="46" y="534" width="100" height="17" rx="5" fill="#ffa9bd"/><path d="M46 551h100" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M96.0 534q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#cf1b43"/><rect x="154" y="504" width="76" height="100" rx="6" fill="#ffd166"/><rect x="186" y="504" width="12" height="100" fill="#1b6b52"/><rect x="150" y="504" width="84" height="24" rx="5" fill="#ffd166"/><path d="M150 528h84" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M192.0 504q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#1b6b52"/><rect x="242" y="546" width="100" height="58" rx="6" fill="#bfe6ff"/><rect x="284" y="546" width="16" height="58" fill="#cf1b43"/><rect x="238" y="546" width="108" height="14" rx="5" fill="#bfe6ff"/><path d="M238 560h108" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M292.0 546q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#cf1b43"/></svg><svg id="R" class="side" viewBox="0 0 360 430"><ellipse cx="180" cy="414" rx="170" ry="18" fill="#f3c3cc"/><g><path fill="#c97a3f" d="M20 240h150v170H20z"/><path fill="#fff" d="M0 246L95 130l95 116q-14 18-27 2-13 18-27 0-14 18-27 0-14 18-28 0-13 18-27 0-14 18-27 0-13 14-27-2z"/><g fill="#cf1b43"><circle cx="95" cy="172" r="9"/><circle cx="66" cy="206" r="9"/><circle cx="124" cy="206" r="9"/></g><path fill="#7a2338" d="M72 410v-70q23-30 46 0v70z"/><path d="M34 280h30v32H34zM126 280h30v32h-30z" fill="#ffe29a" stroke="#fff" stroke-width="6"/></g><g class="bob"><circle cx="260" cy="346" r="66" fill="#fff"/><path fill="#ffdfe4" d="M300 294a66 66 0 0 1-40 118q50-30 40-118"/><circle cx="260" cy="240" r="48" fill="#fff"/><path fill="#1b6b52" d="M212 268q48 28 96 0v20q-48 26-96 0zM286 280l34 62-22 8-26-60z"/><path fill="#3a0716" d="M222 200h76v12h-76zM232 140h56v62h-56z"/><path fill="#cf1b43" d="M232 184h56v14h-56z"/><circle cx="244" cy="234" r="5" fill="#3a0716"/><circle cx="276" cy="234" r="5" fill="#3a0716"/><path fill="#ff8a3c" d="M258 242l34 8-34 6z"/><path d="M244 260q14 10 28 0" fill="none" stroke="#3a0716" stroke-width="4" stroke-linecap="round"/><circle cx="260" cy="326" r="5" fill="#3a0716"/><circle cx="260" cy="350" r="5" fill="#3a0716"/><path d="M200 330l-44-34M168 306l-18 2" stroke="#7a4326" stroke-width="7" stroke-linecap="round"/></g></svg><svg id="gar" viewBox="0 0 1600 58" preserveAspectRatio="xMidYMin slice"><path fill="none" stroke="#14523f" stroke-width="7" d="M0 4Q100 52 200 4Q300 52 400 4Q500 52 600 4Q700 52 800 4Q900 52 1000 4Q1100 52 1200 4Q1300 52 1400 4Q1500 52 1600 4"/><path class="tw " fill="#ffd166" d="M18 21q-6 14 6 23q12-9 6-23z"/><rect x="19" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff8fa8" d="M56 32q-6 14 6 23q12-9 6-23z"/><rect x="57" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#bfe6ff" d="M94 35q-6 14 6 23q12-9 6-23z"/><rect x="95" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#fff3d6" d="M132 32q-6 14 6 23q12-9 6-23z"/><rect x="133" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff5d7d" d="M170 21q-6 14 6 23q12-9 6-23z"/><rect x="171" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff8fa8" d="M218 21q-6 14 6 23q12-9 6-23z"/><rect x="219" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#bfe6ff" d="M256 32q-6 14 6 23q12-9 6-23z"/><rect x="257" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#fff3d6" d="M294 35q-6 14 6 23q12-9 6-23z"/><rect x="295" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff5d7d" d="M332 32q-6 14 6 23q12-9 6-23z"/><rect x="333" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ffd166" d="M370 21q-6 14 6 23q12-9 6-23z"/><rect x="371" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#bfe6ff" d="M418 21q-6 14 6 23q12-9 6-23z"/><rect x="419" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#fff3d6" d="M456 32q-6 14 6 23q12-9 6-23z"/><rect x="457" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff5d7d" d="M494 35q-6 14 6 23q12-9 6-23z"/><rect x="495" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ffd166" d="M532 32q-6 14 6 23q12-9 6-23z"/><rect x="533" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff8fa8" d="M570 21q-6 14 6 23q12-9 6-23z"/><rect x="571" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#fff3d6" d="M618 21q-6 14 6 23q12-9 6-23z"/><rect x="619" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff5d7d" d="M656 32q-6 14 6 23q12-9 6-23z"/><rect x="657" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ffd166" d="M694 35q-6 14 6 23q12-9 6-23z"/><rect x="695" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff8fa8" d="M732 32q-6 14 6 23q12-9 6-23z"/><rect x="733" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#bfe6ff" d="M770 21q-6 14 6 23q12-9 6-23z"/><rect x="771" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ff5d7d" d="M818 21q-6 14 6 23q12-9 6-23z"/><rect x="819" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ffd166" d="M856 32q-6 14 6 23q12-9 6-23z"/><rect x="857" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff8fa8" d="M894 35q-6 14 6 23q12-9 6-23z"/><rect x="895" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#bfe6ff" d="M932 32q-6 14 6 23q12-9 6-23z"/><rect x="933" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#fff3d6" d="M970 21q-6 14 6 23q12-9 6-23z"/><rect x="971" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ffd166" d="M1018 21q-6 14 6 23q12-9 6-23z"/><rect x="1019" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff8fa8" d="M1056 32q-6 14 6 23q12-9 6-23z"/><rect x="1057" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#bfe6ff" d="M1094 35q-6 14 6 23q12-9 6-23z"/><rect x="1095" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#fff3d6" d="M1132 32q-6 14 6 23q12-9 6-23z"/><rect x="1133" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff5d7d" d="M1170 21q-6 14 6 23q12-9 6-23z"/><rect x="1171" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff8fa8" d="M1218 21q-6 14 6 23q12-9 6-23z"/><rect x="1219" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#bfe6ff" d="M1256 32q-6 14 6 23q12-9 6-23z"/><rect x="1257" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#fff3d6" d="M1294 35q-6 14 6 23q12-9 6-23z"/><rect x="1295" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff5d7d" d="M1332 32q-6 14 6 23q12-9 6-23z"/><rect x="1333" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ffd166" d="M1370 21q-6 14 6 23q12-9 6-23z"/><rect x="1371" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#bfe6ff" d="M1418 21q-6 14 6 23q12-9 6-23z"/><rect x="1419" y="14" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#fff3d6" d="M1456 32q-6 14 6 23q12-9 6-23z"/><rect x="1457" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw " fill="#ff5d7d" d="M1494 35q-6 14 6 23q12-9 6-23z"/><rect x="1495" y="28" width="10" height="9" rx="2" fill="#14523f"/><path class="tw b" fill="#ffd166" d="M1532 32q-6 14 6 23q12-9 6-23z"/><rect x="1533" y="25" width="10" height="9" rx="2" fill="#14523f"/><path class="tw c" fill="#ff8fa8" d="M1570 21q-6 14 6 23q12-9 6-23z"/><rect x="1571" y="14" width="10" height="9" rx="2" fill="#14523f"/></svg></div><main id="app"><div class="lob"><div class="candy"><h1>El gran quiz de Navidad</h1><p>Cuanto más rápido, más puntos.</p></div></div></main>
<div id="mando"></div><div id="phone"></div>
<script>(()=>{function e(e,t,n,r){Object.defineProperty(e,t,{get:n,set:r,enumerable:!0,configurable:!0})}function t(e){return e&&e.__esModule?e.default:e}class n{constructor(){this.chunkedMTU=16300,this._dataCount=1,this.chunk=e=>{let t=[],n=e.byteLength,r=Math.ceil(n/this.chunkedMTU),i=0,o=0;for(;o<n;){let s=Math.min(n,o+this.chunkedMTU),a=e.slice(o,s),c={__peerData:this._dataCount,n:i,data:a,total:r};t.push(c),o=s,i++}return this._dataCount++,t}}}class r{append_buffer(e){this.flush(),this._parts.push(e)}append(e){this._pieces.push(e)}flush(){if(this._pieces.length>0){let e=new Uint8Array(this._pieces);this._parts.push(e),this._pieces=[]}}toArrayBuffer(){let e=[];for(let t of this._parts)e.push(t);return function(e){let t=0;for(let n of e)t+=n.byteLength;let n=new Uint8Array(t),r=0;for(let t of e){let e=new Uint8Array(t.buffer,t.byteOffset,t.byteLength);n.set(e,r),r+=t.byteLength}return n}(e).buffer}constructor(){this.encoder=new TextEncoder,this._pieces=[],this._parts=[]}}function i(e){return new s(e).unpack()}function o(e){let t=new a,n=t.pack(e);return n instanceof Promise?n.then(()=>t.getBuffer()):t.getBuffer()}class s{unpack(){let e;let t=this.unpack_uint8();if(t<128)return t;if((224^t)<32)return(224^t)-32;if((e=160^t)<=15)return this.unpack_raw(e);if((e=176^t)<=15)return this.unpack_string(e);if((e=144^t)<=15)return this.unpack_array(e);if((e=128^t)<=15)return this.unpack_map(e);switch(t){case 192:return null;case 193:case 212:case 213:case 214:case 215:return;case 194:return!1;case 195:return!0;case 202:return this.unpack_float();case 203:return this.unpack_double();case 204:return this.unpack_uint8();case 205:return this.unpack_uint16();case 206:return this.unpack_uint32();case 207:return this.unpack_uint64();case 208:return this.unpack_int8();case 209:return this.unpack_int16();case 210:return this.unpack_int32();case 211:return this.unpack_int64();case 216:return e=this.unpack_uint16(),this.unpack_string(e);case 217:return e=this.unpack_uint32(),this.unpack_string(e);case 218:return e=this.unpack_uint16(),this.unpack_raw(e);case 219:return e=this.unpack_uint32(),this.unpack_raw(e);case 220:return e=this.unpack_uint16(),this.unpack_array(e);case 221:return e=this.unpack_uint32(),this.unpack_array(e);case 222:return e=this.unpack_uint16(),this.unpack_map(e);case 223:return e=this.unpack_uint32(),this.unpack_map(e)}}unpack_uint8(){let e=255&this.dataView[this.index];return this.index++,e}unpack_uint16(){let e=this.read(2),t=(255&e[0])*256+(255&e[1]);return this.index+=2,t}unpack_uint32(){let e=this.read(4),t=((256*e[0]+e[1])*256+e[2])*256+e[3];return this.index+=4,t}unpack_uint64(){let e=this.read(8),t=((((((256*e[0]+e[1])*256+e[2])*256+e[3])*256+e[4])*256+e[5])*256+e[6])*256+e[7];return this.index+=8,t}unpack_int8(){let e=this.unpack_uint8();return e<128?e:e-256}unpack_int16(){let e=this.unpack_uint16();return e<32768?e:e-65536}unpack_int32(){let e=this.unpack_uint32();return e<2147483648?e:e-4294967296}unpack_int64(){let e=this.unpack_uint64();return e<0x7fffffffffffffff?e:e-18446744073709552e3}unpack_raw(e){if(this.length<this.index+e)throw Error(`BinaryPackFailure: index is out of range ${this.index} ${e} ${this.length}`);let t=this.dataBuffer.slice(this.index,this.index+e);return this.index+=e,t}unpack_string(e){let t,n;let r=this.read(e),i=0,o="";for(;i<e;)(t=r[i])<160?(n=t,i++):(192^t)<32?(n=(31&t)<<6|63&r[i+1],i+=2):(224^t)<16?(n=(15&t)<<12|(63&r[i+1])<<6|63&r[i+2],i+=3):(n=(7&t)<<18|(63&r[i+1])<<12|(63&r[i+2])<<6|63&r[i+3],i+=4),o+=String.fromCodePoint(n);return this.index+=e,o}unpack_array(e){let t=Array(e);for(let n=0;n<e;n++)t[n]=this.unpack();return t}unpack_map(e){let t={};for(let n=0;n<e;n++)t[this.unpack()]=this.unpack();return t}unpack_float(){let e=this.unpack_uint32();return(0==e>>31?1:-1)*(8388607&e|8388608)*2**((e>>23&255)-127-23)}unpack_double(){let e=this.unpack_uint32(),t=this.unpack_uint32(),n=(e>>20&2047)-1023;return(0==e>>31?1:-1)*((1048575&e|1048576)*2**(n-20)+t*2**(n-52))}read(e){let t=this.index;if(t+e<=this.length)return this.dataView.subarray(t,t+e);throw Error("BinaryPackFailure: read index out of range")}constructor(e){this.index=0,this.dataBuffer=e,this.dataView=new Uint8Array(this.dataBuffer),this.length=this.dataBuffer.byteLength}}class a{getBuffer(){return this._bufferBuilder.toArrayBuffer()}pack(e){if("string"==typeof e)this.pack_string(e);else if("number"==typeof e)Math.floor(e)===e?this.pack_integer(e):this.pack_double(e);else if("boolean"==typeof e)!0===e?this._bufferBuilder.append(195):!1===e&&this._bufferBuilder.append(194);else if(void 0===e)this._bufferBuilder.append(192);else if("object"==typeof e){if(null===e)this._bufferBuilder.append(192);else{let t=e.constructor;if(e instanceof Array){let t=this.pack_array(e);if(t instanceof Promise)return t.then(()=>this._bufferBuilder.flush())}else if(e instanceof ArrayBuffer)this.pack_bin(new Uint8Array(e));else if("BYTES_PER_ELEMENT"in e)this.pack_bin(new Uint8Array(e.buffer,e.byteOffset,e.byteLength));else if(e instanceof Date)this.pack_string(e.toString());else if(e instanceof Blob)return e.arrayBuffer().then(e=>{this.pack_bin(new Uint8Array(e)),this._bufferBuilder.flush()});else if(t==Object||t.toString().startsWith("class")){let t=this.pack_object(e);if(t instanceof Promise)return t.then(()=>this._bufferBuilder.flush())}else throw Error(`Type "${t.toString()}" not yet supported`)}}else throw Error(`Type "${typeof e}" not yet supported`);this._bufferBuilder.flush()}pack_bin(e){let t=e.length;if(t<=15)this.pack_uint8(160+t);else if(t<=65535)this._bufferBuilder.append(218),this.pack_uint16(t);else if(t<=4294967295)this._bufferBuilder.append(219),this.pack_uint32(t);else throw Error("Invalid length");this._bufferBuilder.append_buffer(e)}pack_string(e){let t=this._textEncoder.encode(e),n=t.length;if(n<=15)this.pack_uint8(176+n);else if(n<=65535)this._bufferBuilder.append(216),this.pack_uint16(n);else if(n<=4294967295)this._bufferBuilder.append(217),this.pack_uint32(n);else throw Error("Invalid length");this._bufferBuilder.append_buffer(t)}pack_array(e){let t=e.length;if(t<=15)this.pack_uint8(144+t);else if(t<=65535)this._bufferBuilder.append(220),this.pack_uint16(t);else if(t<=4294967295)this._bufferBuilder.append(221),this.pack_uint32(t);else throw Error("Invalid length");let n=r=>{if(r<t){let t=this.pack(e[r]);return t instanceof Promise?t.then(()=>n(r+1)):n(r+1)}};return n(0)}pack_integer(e){if(e>=-32&&e<=127)this._bufferBuilder.append(255&e);else if(e>=0&&e<=255)this._bufferBuilder.append(204),this.pack_uint8(e);else if(e>=-128&&e<=127)this._bufferBuilder.append(208),this.pack_int8(e);else if(e>=0&&e<=65535)this._bufferBuilder.append(205),this.pack_uint16(e);else if(e>=-32768&&e<=32767)this._bufferBuilder.append(209),this.pack_int16(e);else if(e>=0&&e<=4294967295)this._bufferBuilder.append(206),this.pack_uint32(e);else if(e>=-2147483648&&e<=2147483647)this._bufferBuilder.append(210),this.pack_int32(e);else if(e>=-0x8000000000000000&&e<=0x7fffffffffffffff)this._bufferBuilder.append(211),this.pack_int64(e);else if(e>=0&&e<=18446744073709552e3)this._bufferBuilder.append(207),this.pack_uint64(e);else throw Error("Invalid integer")}pack_double(e){let t=0;e<0&&(t=1,e=-e);let n=Math.floor(Math.log(e)/Math.LN2),r=Math.floor((e/2**n-1)*4503599627370496),i=t<<31|n+1023<<20|r/4294967296&1048575;this._bufferBuilder.append(203),this.pack_int32(i),this.pack_int32(r%4294967296)}pack_object(e){let t=Object.keys(e),n=t.length;if(n<=15)this.pack_uint8(128+n);else if(n<=65535)this._bufferBuilder.append(222),this.pack_uint16(n);else if(n<=4294967295)this._bufferBuilder.append(223),this.pack_uint32(n);else throw Error("Invalid length");let r=n=>{if(n<t.length){let i=t[n];if(e.hasOwnProperty(i)){this.pack(i);let t=this.pack(e[i]);if(t instanceof Promise)return t.then(()=>r(n+1))}return r(n+1)}};return r(0)}pack_uint8(e){this._bufferBuilder.append(e)}pack_uint16(e){this._bufferBuilder.append(e>>8),this._bufferBuilder.append(255&e)}pack_uint32(e){let t=4294967295&e;this._bufferBuilder.append((4278190080&t)>>>24),this._bufferBuilder.append((16711680&t)>>>16),this._bufferBuilder.append((65280&t)>>>8),this._bufferBuilder.append(255&t)}pack_uint64(e){let t=e/4294967296,n=e%4294967296;this._bufferBuilder.append((4278190080&t)>>>24),this._bufferBuilder.append((16711680&t)>>>16),this._bufferBuilder.append((65280&t)>>>8),this._bufferBuilder.append(255&t),this._bufferBuilder.append((4278190080&n)>>>24),this._bufferBuilder.append((16711680&n)>>>16),this._bufferBuilder.append((65280&n)>>>8),this._bufferBuilder.append(255&n)}pack_int8(e){this._bufferBuilder.append(255&e)}pack_int16(e){this._bufferBuilder.append((65280&e)>>8),this._bufferBuilder.append(255&e)}pack_int32(e){this._bufferBuilder.append(e>>>24&255),this._bufferBuilder.append((16711680&e)>>>16),this._bufferBuilder.append((65280&e)>>>8),this._bufferBuilder.append(255&e)}pack_int64(e){let t=Math.floor(e/4294967296),n=e%4294967296;this._bufferBuilder.append((4278190080&t)>>>24),this._bufferBuilder.append((16711680&t)>>>16),this._bufferBuilder.append((65280&t)>>>8),this._bufferBuilder.append(255&t),this._bufferBuilder.append((4278190080&n)>>>24),this._bufferBuilder.append((16711680&n)>>>16),this._bufferBuilder.append((65280&n)>>>8),this._bufferBuilder.append(255&n)}constructor(){this._bufferBuilder=new r,this._textEncoder=new TextEncoder}}let c=!0,l=!0;function p(e,t,n){let r=e.match(t);return r&&r.length>=n&&parseInt(r[n],10)}function d(e,t,n){if(!e.RTCPeerConnection)return;let r=e.RTCPeerConnection.prototype,i=r.addEventListener;r.addEventListener=function(e,r){if(e!==t)return i.apply(this,arguments);let o=e=>{let t=n(e);t&&(r.handleEvent?r.handleEvent(t):r(t))};return this._eventMap=this._eventMap||{},this._eventMap[t]||(this._eventMap[t]=new Map),this._eventMap[t].set(r,o),i.apply(this,[e,o])};let o=r.removeEventListener;r.removeEventListener=function(e,n){if(e!==t||!this._eventMap||!this._eventMap[t]||!this._eventMap[t].has(n))return o.apply(this,arguments);let r=this._eventMap[t].get(n);return this._eventMap[t].delete(n),0===this._eventMap[t].size&&delete this._eventMap[t],0===Object.keys(this._eventMap).length&&delete this._eventMap,o.apply(this,[e,r])},Object.defineProperty(r,"on"+t,{get(){return this["_on"+t]},set(e){this["_on"+t]&&(this.removeEventListener(t,this["_on"+t]),delete this["_on"+t]),e&&this.addEventListener(t,this["_on"+t]=e)},enumerable:!0,configurable:!0})}function h(e){return"boolean"!=typeof e?Error("Argument type: "+typeof e+". Please use a boolean."):(c=e,e?"adapter.js logging disabled":"adapter.js logging enabled")}function u(e){return"boolean"!=typeof e?Error("Argument type: "+typeof e+". Please use a boolean."):(l=!e,"adapter.js deprecation warnings "+(e?"disabled":"enabled"))}function f(){"object"!=typeof window||c||"undefined"==typeof console||"function"!=typeof console.log||console.log.apply(console,arguments)}function m(e,t){l&&console.warn(e+" is deprecated, please use "+t+" instead.")}function g(e){return"[object Object]"===Object.prototype.toString.call(e)}function y(e,t,n){let r=n?"outbound-rtp":"inbound-rtp",i=new Map;if(null===t)return i;let o=[];return e.forEach(e=>{"track"===e.type&&e.trackIdentifier===t.id&&o.push(e)}),o.forEach(t=>{e.forEach(n=>{n.type===r&&n.trackId===t.id&&function e(t,n,r){!n||r.has(n.id)||(r.set(n.id,n),Object.keys(n).forEach(i=>{i.endsWith("Id")?e(t,t.get(n[i]),r):i.endsWith("Ids")&&n[i].forEach(n=>{e(t,t.get(n),r)})}))}(e,n,i)})}),i}var _,C,b,v,k,T,S,R,P,w,E,D,x,I,M,O,j={};function L(e,t){let n=e&&e.navigator;if(!n.mediaDevices)return;let r=function(e){if("object"!=typeof e||e.mandatory||e.optional)return e;let t={};return Object.keys(e).forEach(n=>{if("require"===n||"advanced"===n||"mediaSource"===n)return;let r="object"==typeof e[n]?e[n]:{ideal:e[n]};void 0!==r.exact&&"number"==typeof r.exact&&(r.min=r.max=r.exact);let i=function(e,t){return e?e+t.charAt(0).toUpperCase()+t.slice(1):"deviceId"===t?"sourceId":t};if(void 0!==r.ideal){t.optional=t.optional||[];let e={};"number"==typeof r.ideal?(e[i("min",n)]=r.ideal,t.optional.push(e),(e={})[i("max",n)]=r.ideal):e[i("",n)]=r.ideal,t.optional.push(e)}void 0!==r.exact&&"number"!=typeof r.exact?(t.mandatory=t.mandatory||{},t.mandatory[i("",n)]=r.exact):["min","max"].forEach(e=>{void 0!==r[e]&&(t.mandatory=t.mandatory||{},t.mandatory[i(e,n)]=r[e])})}),e.advanced&&(t.optional=(t.optional||[]).concat(e.advanced)),t},i=function(e,i){if(t.version>=61)return i(e);if((e=JSON.parse(JSON.stringify(e)))&&"object"==typeof e.audio){let t=function(e,t,n){t in e&&!(n in e)&&(e[n]=e[t],delete e[t])};t((e=JSON.parse(JSON.stringify(e))).audio,"autoGainControl","googAutoGainControl"),t(e.audio,"noiseSuppression","googNoiseSuppression"),e.audio=r(e.audio)}if(e&&"object"==typeof e.video){let o=e.video.facingMode;o=o&&("object"==typeof o?o:{ideal:o});let s=t.version<66;if(o&&("user"===o.exact||"environment"===o.exact||"user"===o.ideal||"environment"===o.ideal)&&!(n.mediaDevices.getSupportedConstraints&&n.mediaDevices.getSupportedConstraints().facingMode&&!s)){let t;if(delete e.video.facingMode,"environment"===o.exact||"environment"===o.ideal?t=["back","rear"]:("user"===o.exact||"user"===o.ideal)&&(t=["front"]),t)return n.mediaDevices.enumerateDevices().then(n=>{let s=(n=n.filter(e=>"videoinput"===e.kind)).find(e=>t.some(t=>e.label.toLowerCase().includes(t)));return!s&&n.length&&t.includes("back")&&(s=n[n.length-1]),s&&(e.video.deviceId=o.exact?{exact:s.deviceId}:{ideal:s.deviceId}),e.video=r(e.video),f("chrome: "+JSON.stringify(e)),i(e)})}e.video=r(e.video)}return f("chrome: "+JSON.stringify(e)),i(e)},o=function(e){return t.version>=64?e:{name:({PermissionDeniedError:"NotAllowedError",PermissionDismissedError:"NotAllowedError",InvalidStateError:"NotAllowedError",DevicesNotFoundError:"NotFoundError",ConstraintNotSatisfiedError:"OverconstrainedError",TrackStartError:"NotReadableError",MediaDeviceFailedDueToShutdown:"NotAllowedError",MediaDeviceKillSwitchOn:"NotAllowedError",TabCaptureError:"AbortError",ScreenCaptureError:"AbortError",DeviceCaptureError:"AbortError"})[e.name]||e.name,message:e.message,constraint:e.constraint||e.constraintName,toString(){return this.name+(this.message&&": ")+this.message}}};if(n.getUserMedia=(function(e,t,r){i(e,e=>{n.webkitGetUserMedia(e,t,e=>{r&&r(o(e))})})}).bind(n),n.mediaDevices.getUserMedia){let e=n.mediaDevices.getUserMedia.bind(n.mediaDevices);n.mediaDevices.getUserMedia=function(t){return i(t,t=>e(t).then(e=>{if(t.audio&&!e.getAudioTracks().length||t.video&&!e.getVideoTracks().length)throw e.getTracks().forEach(e=>{e.stop()}),new DOMException("","NotFoundError");return e},e=>Promise.reject(o(e))))}}}function A(e){e.MediaStream=e.MediaStream||e.webkitMediaStream}function B(e){if("object"!=typeof e||!e.RTCPeerConnection||"ontrack"in e.RTCPeerConnection.prototype)d(e,"track",e=>(e.transceiver||Object.defineProperty(e,"transceiver",{value:{receiver:e.receiver}}),e));else{Object.defineProperty(e.RTCPeerConnection.prototype,"ontrack",{get(){return this._ontrack},set(e){this._ontrack&&this.removeEventListener("track",this._ontrack),this.addEventListener("track",this._ontrack=e)},enumerable:!0,configurable:!0});let t=e.RTCPeerConnection.prototype.setRemoteDescription;e.RTCPeerConnection.prototype.setRemoteDescription=function(){return this._ontrackpoly||(this._ontrackpoly=t=>{t.stream.addEventListener("addtrack",n=>{let r;r=e.RTCPeerConnection.prototype.getReceivers?this.getReceivers().find(e=>e.track&&e.track.id===n.track.id):{track:n.track};let i=new Event("track");i.track=n.track,i.receiver=r,i.transceiver={receiver:r},i.streams=[t.stream],this.dispatchEvent(i)}),t.stream.getTracks().forEach(n=>{let r;r=e.RTCPeerConnection.prototype.getReceivers?this.getReceivers().find(e=>e.track&&e.track.id===n.id):{track:n};let i=new Event("track");i.track=n,i.receiver=r,i.transceiver={receiver:r},i.streams=[t.stream],this.dispatchEvent(i)})},this.addEventListener("addstream",this._ontrackpoly)),t.apply(this,arguments)}}}function F(e){if("object"==typeof e&&e.RTCPeerConnection&&!("getSenders"in e.RTCPeerConnection.prototype)&&"createDTMFSender"in e.RTCPeerConnection.prototype){let t=function(e,t){return{track:t,get dtmf(){return void 0===this._dtmf&&("audio"===t.kind?this._dtmf=e.createDTMFSender(t):this._dtmf=null),this._dtmf},_pc:e}};if(!e.RTCPeerConnection.prototype.getSenders){e.RTCPeerConnection.prototype.getSenders=function(){return this._senders=this._senders||[],this._senders.slice()};let n=e.RTCPeerConnection.prototype.addTrack;e.RTCPeerConnection.prototype.addTrack=function(e,r){let i=n.apply(this,arguments);return i||(i=t(this,e),this._senders.push(i)),i};let r=e.RTCPeerConnection.prototype.removeTrack;e.RTCPeerConnection.prototype.removeTrack=function(e){r.apply(this,arguments);let t=this._senders.indexOf(e);-1!==t&&this._senders.splice(t,1)}}let n=e.RTCPeerConnection.prototype.addStream;e.RTCPeerConnection.prototype.addStream=function(e){this._senders=this._senders||[],n.apply(this,[e]),e.getTracks().forEach(e=>{this._senders.push(t(this,e))})};let r=e.RTCPeerConnection.prototype.removeStream;e.RTCPeerConnection.prototype.removeStream=function(e){this._senders=this._senders||[],r.apply(this,[e]),e.getTracks().forEach(e=>{let t=this._senders.find(t=>t.track===e);t&&this._senders.splice(this._senders.indexOf(t),1)})}}else if("object"==typeof e&&e.RTCPeerConnection&&"getSenders"in e.RTCPeerConnection.prototype&&"createDTMFSender"in e.RTCPeerConnection.prototype&&e.RTCRtpSender&&!("dtmf"in e.RTCRtpSender.prototype)){let t=e.RTCPeerConnection.prototype.getSenders;e.RTCPeerConnection.prototype.getSenders=function(){let e=t.apply(this,[]);return e.forEach(e=>e._pc=this),e},Object.defineProperty(e.RTCRtpSender.prototype,"dtmf",{get(){return void 0===this._dtmf&&("audio"===this.track.kind?this._dtmf=this._pc.createDTMFSender(this.track):this._dtmf=null),this._dtmf}})}}function U(e){if(!("object"==typeof e&&e.RTCPeerConnection&&e.RTCRtpSender&&e.RTCRtpReceiver))return;if(!("getStats"in e.RTCRtpSender.prototype)){let t=e.RTCPeerConnection.prototype.getSenders;t&&(e.RTCPeerConnection.prototype.getSenders=function(){let e=t.apply(this,[]);return e.forEach(e=>e._pc=this),e});let n=e.RTCPeerConnection.prototype.addTrack;n&&(e.RTCPeerConnection.prototype.addTrack=function(){let e=n.apply(this,arguments);return e._pc=this,e}),e.RTCRtpSender.prototype.getStats=function(){let e=this;return this._pc.getStats().then(t=>y(t,e.track,!0))}}if(!("getStats"in e.RTCRtpReceiver.prototype)){let t=e.RTCPeerConnection.prototype.getReceivers;t&&(e.RTCPeerConnection.prototype.getReceivers=function(){let e=t.apply(this,[]);return e.forEach(e=>e._pc=this),e}),d(e,"track",e=>(e.receiver._pc=e.srcElement,e)),e.RTCRtpReceiver.prototype.getStats=function(){let e=this;return this._pc.getStats().then(t=>y(t,e.track,!1))}}if(!("getStats"in e.RTCRtpSender.prototype&&"getStats"in e.RTCRtpReceiver.prototype))return;let t=e.RTCPeerConnection.prototype.getStats;e.RTCPeerConnection.prototype.getStats=function(){if(arguments.length>0&&arguments[0]instanceof e.MediaStreamTrack){let e,t,n;let r=arguments[0];return(this.getSenders().forEach(t=>{t.track===r&&(e?n=!0:e=t)}),this.getReceivers().forEach(e=>(e.track===r&&(t?n=!0:t=e),e.track===r)),n||e&&t)?Promise.reject(new DOMException("There are more than one sender or receiver for the track.","InvalidAccessError")):e?e.getStats():t?t.getStats():Promise.reject(new DOMException("There is no sender or receiver for the track.","InvalidAccessError"))}return t.apply(this,arguments)}}function z(e){e.RTCPeerConnection.prototype.getLocalStreams=function(){return this._shimmedLocalStreams=this._shimmedLocalStreams||{},Object.keys(this._shimmedLocalStreams).map(e=>this._shimmedLocalStreams[e][0])};let t=e.RTCPeerConnection.prototype.addTrack;e.RTCPeerConnection.prototype.addTrack=function(e,n){if(!n)return t.apply(this,arguments);this._shimmedLocalStreams=this._shimmedLocalStreams||{};let r=t.apply(this,arguments);return this._shimmedLocalStreams[n.id]?-1===this._shimmedLocalStreams[n.id].indexOf(r)&&this._shimmedLocalStreams[n.id].push(r):this._shimmedLocalStreams[n.id]=[n,r],r};let n=e.RTCPeerConnection.prototype.addStream;e.RTCPeerConnection.prototype.addStream=function(e){this._shimmedLocalStreams=this._shimmedLocalStreams||{},e.getTracks().forEach(e=>{if(this.getSenders().find(t=>t.track===e))throw new DOMException("Track already exists.","InvalidAccessError")});let t=this.getSenders();n.apply(this,arguments);let r=this.getSenders().filter(e=>-1===t.indexOf(e));this._shimmedLocalStreams[e.id]=[e].concat(r)};let r=e.RTCPeerConnection.prototype.removeStream;e.RTCPeerConnection.prototype.removeStream=function(e){return this._shimmedLocalStreams=this._shimmedLocalStreams||{},delete this._shimmedLocalStreams[e.id],r.apply(this,arguments)};let i=e.RTCPeerConnection.prototype.removeTrack;e.RTCPeerConnection.prototype.removeTrack=function(e){return this._shimmedLocalStreams=this._shimmedLocalStreams||{},e&&Object.keys(this._shimmedLocalStreams).forEach(t=>{let n=this._shimmedLocalStreams[t].indexOf(e);-1!==n&&this._shimmedLocalStreams[t].splice(n,1),1===this._shimmedLocalStreams[t].length&&delete this._shimmedLocalStreams[t]}),i.apply(this,arguments)}}function N(e,t){if(!e.RTCPeerConnection)return;if(e.RTCPeerConnection.prototype.addTrack&&t.version>=65)return z(e);let n=e.RTCPeerConnection.prototype.getLocalStreams;e.RTCPeerConnection.prototype.getLocalStreams=function(){let e=n.apply(this);return this._reverseStreams=this._reverseStreams||{},e.map(e=>this._reverseStreams[e.id])};let r=e.RTCPeerConnection.prototype.addStream;e.RTCPeerConnection.prototype.addStream=function(t){if(this._streams=this._streams||{},this._reverseStreams=this._reverseStreams||{},t.getTracks().forEach(e=>{if(this.getSenders().find(t=>t.track===e))throw new DOMException("Track already exists.","InvalidAccessError")}),!this._reverseStreams[t.id]){let n=new e.MediaStream(t.getTracks());this._streams[t.id]=n,this._reverseStreams[n.id]=t,t=n}r.apply(this,[t])};let i=e.RTCPeerConnection.prototype.removeStream;function o(e,t){let n=t.sdp;return Object.keys(e._reverseStreams||[]).forEach(t=>{let r=e._reverseStreams[t],i=e._streams[r.id];n=n.replace(RegExp(i.id,"g"),r.id)}),new RTCSessionDescription({type:t.type,sdp:n})}e.RTCPeerConnection.prototype.removeStream=function(e){this._streams=this._streams||{},this._reverseStreams=this._reverseStreams||{},i.apply(this,[this._streams[e.id]||e]),delete this._reverseStreams[this._streams[e.id]?this._streams[e.id].id:e.id],delete this._streams[e.id]},e.RTCPeerConnection.prototype.addTrack=function(t,n){if("closed"===this.signalingState)throw new DOMException("The RTCPeerConnection's signalingState is 'closed'.","InvalidStateError");let r=[].slice.call(arguments,1);if(1!==r.length||!r[0].getTracks().find(e=>e===t))throw new DOMException("The adapter.js addTrack polyfill only supports a single  stream which is associated with the specified track.","NotSupportedError");if(this.getSenders().find(e=>e.track===t))throw new DOMException("Track already exists.","InvalidAccessError");this._streams=this._streams||{},this._reverseStreams=this._reverseStreams||{};let i=this._streams[n.id];if(i)i.addTrack(t),Promise.resolve().then(()=>{this.dispatchEvent(new Event("negotiationneeded"))});else{let r=new e.MediaStream([t]);this._streams[n.id]=r,this._reverseStreams[r.id]=n,this.addStream(r)}return this.getSenders().find(e=>e.track===t)},["createOffer","createAnswer"].forEach(function(t){let n=e.RTCPeerConnection.prototype[t];e.RTCPeerConnection.prototype[t]=({[t](){let e=arguments,t=arguments.length&&"function"==typeof arguments[0];return t?n.apply(this,[t=>{let n=o(this,t);e[0].apply(null,[n])},t=>{e[1]&&e[1].apply(null,t)},arguments[2]]):n.apply(this,arguments).then(e=>o(this,e))}})[t]});let s=e.RTCPeerConnection.prototype.setLocalDescription;e.RTCPeerConnection.prototype.setLocalDescription=function(){var e,t;let n;return arguments.length&&arguments[0].type&&(arguments[0]=(e=this,t=arguments[0],n=t.sdp,Object.keys(e._reverseStreams||[]).forEach(t=>{let r=e._reverseStreams[t],i=e._streams[r.id];n=n.replace(RegExp(r.id,"g"),i.id)}),new RTCSessionDescription({type:t.type,sdp:n}))),s.apply(this,arguments)};let a=Object.getOwnPropertyDescriptor(e.RTCPeerConnection.prototype,"localDescription");Object.defineProperty(e.RTCPeerConnection.prototype,"localDescription",{get(){let e=a.get.apply(this);return""===e.type?e:o(this,e)}}),e.RTCPeerConnection.prototype.removeTrack=function(e){let t;if("closed"===this.signalingState)throw new DOMException("The RTCPeerConnection's signalingState is 'closed'.","InvalidStateError");if(!e._pc)throw new DOMException("Argument 1 of RTCPeerConnection.removeTrack does not implement interface RTCRtpSender.","TypeError");if(e._pc!==this)throw new DOMException("Sender was not created by this connection.","InvalidAccessError");this._streams=this._streams||{},Object.keys(this._streams).forEach(n=>{this._streams[n].getTracks().find(t=>e.track===t)&&(t=this._streams[n])}),t&&(1===t.getTracks().length?this.removeStream(this._reverseStreams[t.id]):t.removeTrack(e.track),this.dispatchEvent(new Event("negotiationneeded")))}}function $(e,t){!e.RTCPeerConnection&&e.webkitRTCPeerConnection&&(e.RTCPeerConnection=e.webkitRTCPeerConnection),e.RTCPeerConnection&&t.version<53&&["setLocalDescription","setRemoteDescription","addIceCandidate"].forEach(function(t){let n=e.RTCPeerConnection.prototype[t];e.RTCPeerConnection.prototype[t]=({[t](){return arguments[0]=new("addIceCandidate"===t?e.RTCIceCandidate:e.RTCSessionDescription)(arguments[0]),n.apply(this,arguments)}})[t]})}function J(e,t){d(e,"negotiationneeded",e=>{let n=e.target;if(!(t.version<72)&&(!n.getConfiguration||"plan-b"!==n.getConfiguration().sdpSemantics)||"stable"===n.signalingState)return e})}e(j,"shimMediaStream",()=>A),e(j,"shimOnTrack",()=>B),e(j,"shimGetSendersWithDtmf",()=>F),e(j,"shimSenderReceiverGetStats",()=>U),e(j,"shimAddTrackRemoveTrackWithNative",()=>z),e(j,"shimAddTrackRemoveTrack",()=>N),e(j,"shimPeerConnection",()=>$),e(j,"fixNegotiationNeeded",()=>J),e(j,"shimGetUserMedia",()=>L);var V={};function G(e,t){let n=e&&e.navigator,r=e&&e.MediaStreamTrack;if(n.getUserMedia=function(e,t,r){m("navigator.getUserMedia","navigator.mediaDevices.getUserMedia"),n.mediaDevices.getUserMedia(e).then(t,r)},!(t.version>55&&"autoGainControl"in n.mediaDevices.getSupportedConstraints())){let e=function(e,t,n){t in e&&!(n in e)&&(e[n]=e[t],delete e[t])},t=n.mediaDevices.getUserMedia.bind(n.mediaDevices);if(n.mediaDevices.getUserMedia=function(n){return"object"==typeof n&&"object"==typeof n.audio&&(e((n=JSON.parse(JSON.stringify(n))).audio,"autoGainControl","mozAutoGainControl"),e(n.audio,"noiseSuppression","mozNoiseSuppression")),t(n)},r&&r.prototype.getSettings){let t=r.prototype.getSettings;r.prototype.getSettings=function(){let n=t.apply(this,arguments);return e(n,"mozAutoGainControl","autoGainControl"),e(n,"mozNoiseSuppression","noiseSuppression"),n}}if(r&&r.prototype.applyConstraints){let t=r.prototype.applyConstraints;r.prototype.applyConstraints=function(n){return"audio"===this.kind&&"object"==typeof n&&(e(n=JSON.parse(JSON.stringify(n)),"autoGainControl","mozAutoGainControl"),e(n,"noiseSuppression","mozNoiseSuppression")),t.apply(this,[n])}}}}function W(e,t){e.navigator.mediaDevices&&"getDisplayMedia"in e.navigator.mediaDevices||!e.navigator.mediaDevices||(e.navigator.mediaDevices.getDisplayMedia=function(n){if(!(n&&n.video)){let e=new DOMException("getDisplayMedia without video constraints is undefined");return e.name="NotFoundError",e.code=8,Promise.reject(e)}return!0===n.video?n.video={mediaSource:t}:n.video.mediaSource=t,e.navigator.mediaDevices.getUserMedia(n)})}function H(e){"object"==typeof e&&e.RTCTrackEvent&&"receiver"in e.RTCTrackEvent.prototype&&!("transceiver"in e.RTCTrackEvent.prototype)&&Object.defineProperty(e.RTCTrackEvent.prototype,"transceiver",{get(){return{receiver:this.receiver}}})}function Y(e,t){if("object"!=typeof e||!(e.RTCPeerConnection||e.mozRTCPeerConnection))return;!e.RTCPeerConnection&&e.mozRTCPeerConnection&&(e.RTCPeerConnection=e.mozRTCPeerConnection),t.version<53&&["setLocalDescription","setRemoteDescription","addIceCandidate"].forEach(function(t){let n=e.RTCPeerConnection.prototype[t];e.RTCPeerConnection.prototype[t]=({[t](){return arguments[0]=new("addIceCandidate"===t?e.RTCIceCandidate:e.RTCSessionDescription)(arguments[0]),n.apply(this,arguments)}})[t]});let n={inboundrtp:"inbound-rtp",outboundrtp:"outbound-rtp",candidatepair:"candidate-pair",localcandidate:"local-candidate",remotecandidate:"remote-candidate"},r=e.RTCPeerConnection.prototype.getStats;e.RTCPeerConnection.prototype.getStats=function(){let[e,i,o]=arguments;return r.apply(this,[e||null]).then(e=>{if(t.version<53&&!i)try{e.forEach(e=>{e.type=n[e.type]||e.type})}catch(t){if("TypeError"!==t.name)throw t;e.forEach((t,r)=>{e.set(r,Object.assign({},t,{type:n[t.type]||t.type}))})}return e}).then(i,o)}}function K(e){if(!("object"==typeof e&&e.RTCPeerConnection&&e.RTCRtpSender)||e.RTCRtpSender&&"getStats"in e.RTCRtpSender.prototype)return;let t=e.RTCPeerConnection.prototype.getSenders;t&&(e.RTCPeerConnection.prototype.getSenders=function(){let e=t.apply(this,[]);return e.forEach(e=>e._pc=this),e});let n=e.RTCPeerConnection.prototype.addTrack;n&&(e.RTCPeerConnection.prototype.addTrack=function(){let e=n.apply(this,arguments);return e._pc=this,e}),e.RTCRtpSender.prototype.getStats=function(){return this.track?this._pc.getStats(this.track):Promise.resolve(new Map)}}function X(e){if(!("object"==typeof e&&e.RTCPeerConnection&&e.RTCRtpSender)||e.RTCRtpSender&&"getStats"in e.RTCRtpReceiver.prototype)return;let t=e.RTCPeerConnection.prototype.getReceivers;t&&(e.RTCPeerConnection.prototype.getReceivers=function(){let e=t.apply(this,[]);return e.forEach(e=>e._pc=this),e}),d(e,"track",e=>(e.receiver._pc=e.srcElement,e)),e.RTCRtpReceiver.prototype.getStats=function(){return this._pc.getStats(this.track)}}function q(e){!e.RTCPeerConnection||"removeStream"in e.RTCPeerConnection.prototype||(e.RTCPeerConnection.prototype.removeStream=function(e){m("removeStream","removeTrack"),this.getSenders().forEach(t=>{t.track&&e.getTracks().includes(t.track)&&this.removeTrack(t)})})}function Q(e){e.DataChannel&&!e.RTCDataChannel&&(e.RTCDataChannel=e.DataChannel)}function Z(e){if(!("object"==typeof e&&e.RTCPeerConnection))return;let t=e.RTCPeerConnection.prototype.addTransceiver;t&&(e.RTCPeerConnection.prototype.addTransceiver=function(){this.setParametersPromises=[];let e=arguments[1]&&arguments[1].sendEncodings;void 0===e&&(e=[]);let n=(e=[...e]).length>0;n&&e.forEach(e=>{if("rid"in e&&!/^[a-z0-9]{0,16}$/i.test(e.rid))throw TypeError("Invalid RID value provided.");if("scaleResolutionDownBy"in e&&!(parseFloat(e.scaleResolutionDownBy)>=1))throw RangeError("scale_resolution_down_by must be >= 1.0");if("maxFramerate"in e&&!(parseFloat(e.maxFramerate)>=0))throw RangeError("max_framerate must be >= 0.0")});let r=t.apply(this,arguments);if(n){let{sender:t}=r,n=t.getParameters();"encodings"in n&&(1!==n.encodings.length||0!==Object.keys(n.encodings[0]).length)||(n.encodings=e,t.sendEncodings=e,this.setParametersPromises.push(t.setParameters(n).then(()=>{delete t.sendEncodings}).catch(()=>{delete t.sendEncodings})))}return r})}function ee(e){if(!("object"==typeof e&&e.RTCRtpSender))return;let t=e.RTCRtpSender.prototype.getParameters;t&&(e.RTCRtpSender.prototype.getParameters=function(){let e=t.apply(this,arguments);return"encodings"in e||(e.encodings=[].concat(this.sendEncodings||[{}])),e})}function et(e){if(!("object"==typeof e&&e.RTCPeerConnection))return;let t=e.RTCPeerConnection.prototype.createOffer;e.RTCPeerConnection.prototype.createOffer=function(){return this.setParametersPromises&&this.setParametersPromises.length?Promise.all(this.setParametersPromises).then(()=>t.apply(this,arguments)).finally(()=>{this.setParametersPromises=[]}):t.apply(this,arguments)}}function en(e){if(!("object"==typeof e&&e.RTCPeerConnection))return;let t=e.RTCPeerConnection.prototype.createAnswer;e.RTCPeerConnection.prototype.createAnswer=function(){return this.setParametersPromises&&this.setParametersPromises.length?Promise.all(this.setParametersPromises).then(()=>t.apply(this,arguments)).finally(()=>{this.setParametersPromises=[]}):t.apply(this,arguments)}}e(V,"shimOnTrack",()=>H),e(V,"shimPeerConnection",()=>Y),e(V,"shimSenderGetStats",()=>K),e(V,"shimReceiverGetStats",()=>X),e(V,"shimRemoveStream",()=>q),e(V,"shimRTCDataChannel",()=>Q),e(V,"shimAddTransceiver",()=>Z),e(V,"shimGetParameters",()=>ee),e(V,"shimCreateOffer",()=>et),e(V,"shimCreateAnswer",()=>en),e(V,"shimGetUserMedia",()=>G),e(V,"shimGetDisplayMedia",()=>W);var er={};function ei(e){if("object"==typeof e&&e.RTCPeerConnection){if("getLocalStreams"in e.RTCPeerConnection.prototype||(e.RTCPeerConnection.prototype.getLocalStreams=function(){return this._localStreams||(this._localStreams=[]),this._localStreams}),!("addStream"in e.RTCPeerConnection.prototype)){let t=e.RTCPeerConnection.prototype.addTrack;e.RTCPeerConnection.prototype.addStream=function(e){this._localStreams||(this._localStreams=[]),this._localStreams.includes(e)||this._localStreams.push(e),e.getAudioTracks().forEach(n=>t.call(this,n,e)),e.getVideoTracks().forEach(n=>t.call(this,n,e))},e.RTCPeerConnection.prototype.addTrack=function(e,...n){return n&&n.forEach(e=>{this._localStreams?this._localStreams.includes(e)||this._localStreams.push(e):this._localStreams=[e]}),t.apply(this,arguments)}}"removeStream"in e.RTCPeerConnection.prototype||(e.RTCPeerConnection.prototype.removeStream=function(e){this._localStreams||(this._localStreams=[]);let t=this._localStreams.indexOf(e);if(-1===t)return;this._localStreams.splice(t,1);let n=e.getTracks();this.getSenders().forEach(e=>{n.includes(e.track)&&this.removeTrack(e)})})}}function eo(e){if("object"==typeof e&&e.RTCPeerConnection&&("getRemoteStreams"in e.RTCPeerConnection.prototype||(e.RTCPeerConnection.prototype.getRemoteStreams=function(){return this._remoteStreams?this._remoteStreams:[]}),!("onaddstream"in e.RTCPeerConnection.prototype))){Object.defineProperty(e.RTCPeerConnection.prototype,"onaddstream",{get(){return this._onaddstream},set(e){this._onaddstream&&(this.removeEventListener("addstream",this._onaddstream),this.removeEventListener("track",this._onaddstreampoly)),this.addEventListener("addstream",this._onaddstream=e),this.addEventListener("track",this._onaddstreampoly=e=>{e.streams.forEach(e=>{if(this._remoteStreams||(this._remoteStreams=[]),this._remoteStreams.includes(e))return;this._remoteStreams.push(e);let t=new Event("addstream");t.stream=e,this.dispatchEvent(t)})})}});let t=e.RTCPeerConnection.prototype.setRemoteDescription;e.RTCPeerConnection.prototype.setRemoteDescription=function(){let e=this;return this._onaddstreampoly||this.addEventListener("track",this._onaddstreampoly=function(t){t.streams.forEach(t=>{if(e._remoteStreams||(e._remoteStreams=[]),e._remoteStreams.indexOf(t)>=0)return;e._remoteStreams.push(t);let n=new Event("addstream");n.stream=t,e.dispatchEvent(n)})}),t.apply(e,arguments)}}}function es(e){if("object"!=typeof e||!e.RTCPeerConnection)return;let t=e.RTCPeerConnection.prototype,n=t.createOffer,r=t.createAnswer,i=t.setLocalDescription,o=t.setRemoteDescription,s=t.addIceCandidate;t.createOffer=function(e,t){let r=arguments.length>=2?arguments[2]:arguments[0],i=n.apply(this,[r]);return t?(i.then(e,t),Promise.resolve()):i},t.createAnswer=function(e,t){let n=arguments.length>=2?arguments[2]:arguments[0],i=r.apply(this,[n]);return t?(i.then(e,t),Promise.resolve()):i};let a=function(e,t,n){let r=i.apply(this,[e]);return n?(r.then(t,n),Promise.resolve()):r};t.setLocalDescription=a,a=function(e,t,n){let r=o.apply(this,[e]);return n?(r.then(t,n),Promise.resolve()):r},t.setRemoteDescription=a,a=function(e,t,n){let r=s.apply(this,[e]);return n?(r.then(t,n),Promise.resolve()):r},t.addIceCandidate=a}function ea(e){let t=e&&e.navigator;if(t.mediaDevices&&t.mediaDevices.getUserMedia){let e=t.mediaDevices,n=e.getUserMedia.bind(e);t.mediaDevices.getUserMedia=e=>n(ec(e))}!t.getUserMedia&&t.mediaDevices&&t.mediaDevices.getUserMedia&&(t.getUserMedia=(function(e,n,r){t.mediaDevices.getUserMedia(e).then(n,r)}).bind(t))}function ec(e){return e&&void 0!==e.video?Object.assign({},e,{video:function e(t){return g(t)?Object.keys(t).reduce(function(n,r){let i=g(t[r]),o=i?e(t[r]):t[r],s=i&&!Object.keys(o).length;return void 0===o||s?n:Object.assign(n,{[r]:o})},{}):t}(e.video)}):e}function el(e){if(!e.RTCPeerConnection)return;let t=e.RTCPeerConnection;e.RTCPeerConnection=function(e,n){if(e&&e.iceServers){let t=[];for(let n=0;n<e.iceServers.length;n++){let r=e.iceServers[n];void 0===r.urls&&r.url?(m("RTCIceServer.url","RTCIceServer.urls"),(r=JSON.parse(JSON.stringify(r))).urls=r.url,delete r.url,t.push(r)):t.push(e.iceServers[n])}e.iceServers=t}return new t(e,n)},e.RTCPeerConnection.prototype=t.prototype,"generateCertificate"in t&&Object.defineProperty(e.RTCPeerConnection,"generateCertificate",{get:()=>t.generateCertificate})}function ep(e){"object"==typeof e&&e.RTCTrackEvent&&"receiver"in e.RTCTrackEvent.prototype&&!("transceiver"in e.RTCTrackEvent.prototype)&&Object.defineProperty(e.RTCTrackEvent.prototype,"transceiver",{get(){return{receiver:this.receiver}}})}function ed(e){let t=e.RTCPeerConnection.prototype.createOffer;e.RTCPeerConnection.prototype.createOffer=function(e){if(e){void 0!==e.offerToReceiveAudio&&(e.offerToReceiveAudio=!!e.offerToReceiveAudio);let t=this.getTransceivers().find(e=>"audio"===e.receiver.track.kind);!1===e.offerToReceiveAudio&&t?"sendrecv"===t.direction?t.setDirection?t.setDirection("sendonly"):t.direction="sendonly":"recvonly"===t.direction&&(t.setDirection?t.setDirection("inactive"):t.direction="inactive"):!0!==e.offerToReceiveAudio||t||this.addTransceiver("audio",{direction:"recvonly"}),void 0!==e.offerToReceiveVideo&&(e.offerToReceiveVideo=!!e.offerToReceiveVideo);let n=this.getTransceivers().find(e=>"video"===e.receiver.track.kind);!1===e.offerToReceiveVideo&&n?"sendrecv"===n.direction?n.setDirection?n.setDirection("sendonly"):n.direction="sendonly":"recvonly"===n.direction&&(n.setDirection?n.setDirection("inactive"):n.direction="inactive"):!0!==e.offerToReceiveVideo||n||this.addTransceiver("video",{direction:"recvonly"})}return t.apply(this,arguments)}}function eh(e){"object"!=typeof e||e.AudioContext||(e.AudioContext=e.webkitAudioContext)}e(er,"shimLocalStreamsAPI",()=>ei),e(er,"shimRemoteStreamsAPI",()=>eo),e(er,"shimCallbacksAPI",()=>es),e(er,"shimGetUserMedia",()=>ea),e(er,"shimConstraints",()=>ec),e(er,"shimRTCIceServerUrls",()=>el),e(er,"shimTrackEventTransceiver",()=>ep),e(er,"shimCreateOfferLegacy",()=>ed),e(er,"shimAudioContext",()=>eh);var eu={};e(eu,"shimRTCIceCandidate",()=>eg),e(eu,"shimRTCIceCandidateRelayProtocol",()=>ey),e(eu,"shimMaxMessageSize",()=>e_),e(eu,"shimSendThrowTypeError",()=>eC),e(eu,"shimConnectionState",()=>eb),e(eu,"removeExtmapAllowMixed",()=>ev),e(eu,"shimAddIceCandidateNullOrEmpty",()=>ek),e(eu,"shimParameterlessSetLocalDescription",()=>eT);var ef={};let em={};function eg(e){if(!e.RTCIceCandidate||e.RTCIceCandidate&&"foundation"in e.RTCIceCandidate.prototype)return;let n=e.RTCIceCandidate;e.RTCIceCandidate=function(e){if("object"==typeof e&&e.candidate&&0===e.candidate.indexOf("a=")&&((e=JSON.parse(JSON.stringify(e))).candidate=e.candidate.substring(2)),e.candidate&&e.candidate.length){let r=new n(e),i=t(ef).parseCandidate(e.candidate);for(let e in i)e in r||Object.defineProperty(r,e,{value:i[e]});return r.toJSON=function(){return{candidate:r.candidate,sdpMid:r.sdpMid,sdpMLineIndex:r.sdpMLineIndex,usernameFragment:r.usernameFragment}},r}return new n(e)},e.RTCIceCandidate.prototype=n.prototype,d(e,"icecandidate",t=>(t.candidate&&Object.defineProperty(t,"candidate",{value:new e.RTCIceCandidate(t.candidate),writable:"false"}),t))}function ey(e){!e.RTCIceCandidate||e.RTCIceCandidate&&"relayProtocol"in e.RTCIceCandidate.prototype||d(e,"icecandidate",e=>{if(e.candidate){let n=t(ef).parseCandidate(e.candidate.candidate);"relay"===n.type&&(e.candidate.relayProtocol=({0:"tls",1:"tcp",2:"udp"})[n.priority>>24])}return e})}function e_(e,n){if(!e.RTCPeerConnection)return;"sctp"in e.RTCPeerConnection.prototype||Object.defineProperty(e.RTCPeerConnection.prototype,"sctp",{get(){return void 0===this._sctp?null:this._sctp}});let r=function(e){if(!e||!e.sdp)return!1;let n=t(ef).splitSections(e.sdp);return n.shift(),n.some(e=>{let n=t(ef).parseMLine(e);return n&&"application"===n.kind&&-1!==n.protocol.indexOf("SCTP")})},i=function(e){let t=e.sdp.match(/mozilla...THIS_IS_SDPARTA-(\d+)/);if(null===t||t.length<2)return -1;let n=parseInt(t[1],10);return n!=n?-1:n},o=function(e){let t=65536;return"firefox"===n.browser&&(t=n.version<57?-1===e?16384:2147483637:n.version<60?57===n.version?65535:65536:2147483637),t},s=function(e,r){let i=65536;"firefox"===n.browser&&57===n.version&&(i=65535);let o=t(ef).matchPrefix(e.sdp,"a=max-message-size:");return o.length>0?i=parseInt(o[0].substring(19),10):"firefox"===n.browser&&-1!==r&&(i=2147483637),i},a=e.RTCPeerConnection.prototype.setRemoteDescription;e.RTCPeerConnection.prototype.setRemoteDescription=function(){if(this._sctp=null,"chrome"===n.browser&&n.version>=76){let{sdpSemantics:e}=this.getConfiguration();"plan-b"===e&&Object.defineProperty(this,"sctp",{get(){return void 0===this._sctp?null:this._sctp},enumerable:!0,configurable:!0})}if(r(arguments[0])){let e;let t=i(arguments[0]),n=o(t),r=s(arguments[0],t);e=0===n&&0===r?Number.POSITIVE_INFINITY:0===n||0===r?Math.max(n,r):Math.min(n,r);let a={};Object.defineProperty(a,"maxMessageSize",{get:()=>e}),this._sctp=a}return a.apply(this,arguments)}}function eC(e){if(!(e.RTCPeerConnection&&"createDataChannel"in e.RTCPeerConnection.prototype))return;function t(e,t){let n=e.send;e.send=function(){let r=arguments[0],i=r.length||r.size||r.byteLength;if("open"===e.readyState&&t.sctp&&i>t.sctp.maxMessageSize)throw TypeError("Message too large (can send a maximum of "+t.sctp.maxMessageSize+" bytes)");return n.apply(e,arguments)}}let n=e.RTCPeerConnection.prototype.createDataChannel;e.RTCPeerConnection.prototype.createDataChannel=function(){let e=n.apply(this,arguments);return t(e,this),e},d(e,"datachannel",e=>(t(e.channel,e.target),e))}function eb(e){if(!e.RTCPeerConnection||"connectionState"in e.RTCPeerConnection.prototype)return;let t=e.RTCPeerConnection.prototype;Object.defineProperty(t,"connectionState",{get(){return({completed:"connected",checking:"connecting"})[this.iceConnectionState]||this.iceConnectionState},enumerable:!0,configurable:!0}),Object.defineProperty(t,"onconnectionstatechange",{get(){return this._onconnectionstatechange||null},set(e){this._onconnectionstatechange&&(this.removeEventListener("connectionstatechange",this._onconnectionstatechange),delete this._onconnectionstatechange),e&&this.addEventListener("connectionstatechange",this._onconnectionstatechange=e)},enumerable:!0,configurable:!0}),["setLocalDescription","setRemoteDescription"].forEach(e=>{let n=t[e];t[e]=function(){return this._connectionstatechangepoly||(this._connectionstatechangepoly=e=>{let t=e.target;if(t._lastConnectionState!==t.connectionState){t._lastConnectionState=t.connectionState;let n=new Event("connectionstatechange",e);t.dispatchEvent(n)}return e},this.addEventListener("iceconnectionstatechange",this._connectionstatechangepoly)),n.apply(this,arguments)}})}function ev(e,t){if(!e.RTCPeerConnection||"chrome"===t.browser&&t.version>=71||"safari"===t.browser&&t.version>=605)return;let n=e.RTCPeerConnection.prototype.setRemoteDescription;e.RTCPeerConnection.prototype.setRemoteDescription=function(t){if(t&&t.sdp&&-1!==t.sdp.indexOf("\na=extmap-allow-mixed")){let n=t.sdp.split("\n").filter(e=>"a=extmap-allow-mixed"!==e.trim()).join("\n");e.RTCSessionDescription&&t instanceof e.RTCSessionDescription?arguments[0]=new e.RTCSessionDescription({type:t.type,sdp:n}):t.sdp=n}return n.apply(this,arguments)}}function ek(e,t){if(!(e.RTCPeerConnection&&e.RTCPeerConnection.prototype))return;let n=e.RTCPeerConnection.prototype.addIceCandidate;n&&0!==n.length&&(e.RTCPeerConnection.prototype.addIceCandidate=function(){return arguments[0]?("chrome"===t.browser&&t.version<78||"firefox"===t.browser&&t.version<68||"safari"===t.browser)&&arguments[0]&&""===arguments[0].candidate?Promise.resolve():n.apply(this,arguments):(arguments[1]&&arguments[1].apply(null),Promise.resolve())})}function eT(e,t){if(!(e.RTCPeerConnection&&e.RTCPeerConnection.prototype))return;let n=e.RTCPeerConnection.prototype.setLocalDescription;n&&0!==n.length&&(e.RTCPeerConnection.prototype.setLocalDescription=function(){let e=arguments[0]||{};if("object"!=typeof e||e.type&&e.sdp)return n.apply(this,arguments);if(!(e={type:e.type,sdp:e.sdp}).type)switch(this.signalingState){case"stable":case"have-local-offer":case"have-remote-pranswer":e.type="offer";break;default:e.type="answer"}return e.sdp||"offer"!==e.type&&"answer"!==e.type?n.apply(this,[e]):("offer"===e.type?this.createOffer:this.createAnswer).apply(this).then(e=>n.apply(this,[e]))})}em.generateIdentifier=function(){return Math.random().toString(36).substring(2,12)},em.localCName=em.generateIdentifier(),em.splitLines=function(e){return e.trim().split("\n").map(e=>e.trim())},em.splitSections=function(e){return e.split("\nm=").map((e,t)=>(t>0?"m="+e:e).trim()+"\r\n")},em.getDescription=function(e){let t=em.splitSections(e);return t&&t[0]},em.getMediaSections=function(e){let t=em.splitSections(e);return t.shift(),t},em.matchPrefix=function(e,t){return em.splitLines(e).filter(e=>0===e.indexOf(t))},em.parseCandidate=function(e){let t;let n={foundation:(t=0===e.indexOf("a=candidate:")?e.substring(12).split(" "):e.substring(10).split(" "))[0],component:{1:"rtp",2:"rtcp"}[t[1]]||t[1],protocol:t[2].toLowerCase(),priority:parseInt(t[3],10),ip:t[4],address:t[4],port:parseInt(t[5],10),type:t[7]};for(let e=8;e<t.length;e+=2)switch(t[e]){case"raddr":n.relatedAddress=t[e+1];break;case"rport":n.relatedPort=parseInt(t[e+1],10);break;case"tcptype":n.tcpType=t[e+1];break;case"ufrag":n.ufrag=t[e+1],n.usernameFragment=t[e+1];break;default:void 0===n[t[e]]&&(n[t[e]]=t[e+1])}return n},em.writeCandidate=function(e){let t=[];t.push(e.foundation);let n=e.component;"rtp"===n?t.push(1):"rtcp"===n?t.push(2):t.push(n),t.push(e.protocol.toUpperCase()),t.push(e.priority),t.push(e.address||e.ip),t.push(e.port);let r=e.type;return t.push("typ"),t.push(r),"host"!==r&&e.relatedAddress&&e.relatedPort&&(t.push("raddr"),t.push(e.relatedAddress),t.push("rport"),t.push(e.relatedPort)),e.tcpType&&"tcp"===e.protocol.toLowerCase()&&(t.push("tcptype"),t.push(e.tcpType)),(e.usernameFragment||e.ufrag)&&(t.push("ufrag"),t.push(e.usernameFragment||e.ufrag)),"candidate:"+t.join(" ")},em.parseIceOptions=function(e){return e.substring(14).split(" ")},em.parseRtpMap=function(e){let t=e.substring(9).split(" "),n={payloadType:parseInt(t.shift(),10)};return t=t[0].split("/"),n.name=t[0],n.clockRate=parseInt(t[1],10),n.channels=3===t.length?parseInt(t[2],10):1,n.numChannels=n.channels,n},em.writeRtpMap=function(e){let t=e.payloadType;void 0!==e.preferredPayloadType&&(t=e.preferredPayloadType);let n=e.channels||e.numChannels||1;return"a=rtpmap:"+t+" "+e.name+"/"+e.clockRate+(1!==n?"/"+n:"")+"\r\n"},em.parseExtmap=function(e){let t=e.substring(9).split(" ");return{id:parseInt(t[0],10),direction:t[0].indexOf("/")>0?t[0].split("/")[1]:"sendrecv",uri:t[1],attributes:t.slice(2).join(" ")}},em.writeExtmap=function(e){return"a=extmap:"+(e.id||e.preferredId)+(e.direction&&"sendrecv"!==e.direction?"/"+e.direction:"")+" "+e.uri+(e.attributes?" "+e.attributes:"")+"\r\n"},em.parseFmtp=function(e){let t;let n={},r=e.substring(e.indexOf(" ")+1).split(";");for(let e=0;e<r.length;e++)n[(t=r[e].trim().split("="))[0].trim()]=t[1];return n},em.writeFmtp=function(e){let t="",n=e.payloadType;if(void 0!==e.preferredPayloadType&&(n=e.preferredPayloadType),e.parameters&&Object.keys(e.parameters).length){let r=[];Object.keys(e.parameters).forEach(t=>{void 0!==e.parameters[t]?r.push(t+"="+e.parameters[t]):r.push(t)}),t+="a=fmtp:"+n+" "+r.join(";")+"\r\n"}return t},em.parseRtcpFb=function(e){let t=e.substring(e.indexOf(" ")+1).split(" ");return{type:t.shift(),parameter:t.join(" ")}},em.writeRtcpFb=function(e){let t="",n=e.payloadType;return void 0!==e.preferredPayloadType&&(n=e.preferredPayloadType),e.rtcpFeedback&&e.rtcpFeedback.length&&e.rtcpFeedback.forEach(e=>{t+="a=rtcp-fb:"+n+" "+e.type+(e.parameter&&e.parameter.length?" "+e.parameter:"")+"\r\n"}),t},em.parseSsrcMedia=function(e){let t=e.indexOf(" "),n={ssrc:parseInt(e.substring(7,t),10)},r=e.indexOf(":",t);return r>-1?(n.attribute=e.substring(t+1,r),n.value=e.substring(r+1)):n.attribute=e.substring(t+1),n},em.parseSsrcGroup=function(e){let t=e.substring(13).split(" ");return{semantics:t.shift(),ssrcs:t.map(e=>parseInt(e,10))}},em.getMid=function(e){let t=em.matchPrefix(e,"a=mid:")[0];if(t)return t.substring(6)},em.parseFingerprint=function(e){let t=e.substring(14).split(" ");return{algorithm:t[0].toLowerCase(),value:t[1].toUpperCase()}},em.getDtlsParameters=function(e,t){return{role:"auto",fingerprints:em.matchPrefix(e+t,"a=fingerprint:").map(em.parseFingerprint)}},em.writeDtlsParameters=function(e,t){let n="a=setup:"+t+"\r\n";return e.fingerprints.forEach(e=>{n+="a=fingerprint:"+e.algorithm+" "+e.value+"\r\n"}),n},em.parseCryptoLine=function(e){let t=e.substring(9).split(" ");return{tag:parseInt(t[0],10),cryptoSuite:t[1],keyParams:t[2],sessionParams:t.slice(3)}},em.writeCryptoLine=function(e){return"a=crypto:"+e.tag+" "+e.cryptoSuite+" "+("object"==typeof e.keyParams?em.writeCryptoKeyParams(e.keyParams):e.keyParams)+(e.sessionParams?" "+e.sessionParams.join(" "):"")+"\r\n"},em.parseCryptoKeyParams=function(e){if(0!==e.indexOf("inline:"))return null;let t=e.substring(7).split("|");return{keyMethod:"inline",keySalt:t[0],lifeTime:t[1],mkiValue:t[2]?t[2].split(":")[0]:void 0,mkiLength:t[2]?t[2].split(":")[1]:void 0}},em.writeCryptoKeyParams=function(e){return e.keyMethod+":"+e.keySalt+(e.lifeTime?"|"+e.lifeTime:"")+(e.mkiValue&&e.mkiLength?"|"+e.mkiValue+":"+e.mkiLength:"")},em.getCryptoParameters=function(e,t){return em.matchPrefix(e+t,"a=crypto:").map(em.parseCryptoLine)},em.getIceParameters=function(e,t){let n=em.matchPrefix(e+t,"a=ice-ufrag:")[0],r=em.matchPrefix(e+t,"a=ice-pwd:")[0];return n&&r?{usernameFragment:n.substring(12),password:r.substring(10)}:null},em.writeIceParameters=function(e){let t="a=ice-ufrag:"+e.usernameFragment+"\r\na=ice-pwd:"+e.password+"\r\n";return e.iceLite&&(t+="a=ice-lite\r\n"),t},em.parseRtpParameters=function(e){let t={codecs:[],headerExtensions:[],fecMechanisms:[],rtcp:[]},n=em.splitLines(e)[0].split(" ");t.profile=n[2];for(let r=3;r<n.length;r++){let i=n[r],o=em.matchPrefix(e,"a=rtpmap:"+i+" ")[0];if(o){let n=em.parseRtpMap(o),r=em.matchPrefix(e,"a=fmtp:"+i+" ");switch(n.parameters=r.length?em.parseFmtp(r[0]):{},n.rtcpFeedback=em.matchPrefix(e,"a=rtcp-fb:"+i+" ").map(em.parseRtcpFb),t.codecs.push(n),n.name.toUpperCase()){case"RED":case"ULPFEC":t.fecMechanisms.push(n.name.toUpperCase())}}}em.matchPrefix(e,"a=extmap:").forEach(e=>{t.headerExtensions.push(em.parseExtmap(e))});let r=em.matchPrefix(e,"a=rtcp-fb:* ").map(em.parseRtcpFb);return t.codecs.forEach(e=>{r.forEach(t=>{e.rtcpFeedback.find(e=>e.type===t.type&&e.parameter===t.parameter)||e.rtcpFeedback.push(t)})}),t},em.writeRtpDescription=function(e,t){let n="";n+="m="+e+" "+(t.codecs.length>0?"9":"0")+" "+(t.profile||"UDP/TLS/RTP/SAVPF")+" "+t.codecs.map(e=>void 0!==e.preferredPayloadType?e.preferredPayloadType:e.payloadType).join(" ")+"\r\nc=IN IP4 0.0.0.0\r\na=rtcp:9 IN IP4 0.0.0.0\r\n",t.codecs.forEach(e=>{n+=em.writeRtpMap(e)+em.writeFmtp(e)+em.writeRtcpFb(e)});let r=0;return t.codecs.forEach(e=>{e.maxptime>r&&(r=e.maxptime)}),r>0&&(n+="a=maxptime:"+r+"\r\n"),t.headerExtensions&&t.headerExtensions.forEach(e=>{n+=em.writeExtmap(e)}),n},em.parseRtpEncodingParameters=function(e){let t;let n=[],r=em.parseRtpParameters(e),i=-1!==r.fecMechanisms.indexOf("RED"),o=-1!==r.fecMechanisms.indexOf("ULPFEC"),s=em.matchPrefix(e,"a=ssrc:").map(e=>em.parseSsrcMedia(e)).filter(e=>"cname"===e.attribute),a=s.length>0&&s[0].ssrc,c=em.matchPrefix(e,"a=ssrc-group:FID").map(e=>e.substring(17).split(" ").map(e=>parseInt(e,10)));c.length>0&&c[0].length>1&&c[0][0]===a&&(t=c[0][1]),r.codecs.forEach(e=>{if("RTX"===e.name.toUpperCase()&&e.parameters.apt){let r={ssrc:a,codecPayloadType:parseInt(e.parameters.apt,10)};a&&t&&(r.rtx={ssrc:t}),n.push(r),i&&((r=JSON.parse(JSON.stringify(r))).fec={ssrc:a,mechanism:o?"red+ulpfec":"red"},n.push(r))}}),0===n.length&&a&&n.push({ssrc:a});let l=em.matchPrefix(e,"b=");return l.length&&(l=0===l[0].indexOf("b=TIAS:")?parseInt(l[0].substring(7),10):0===l[0].indexOf("b=AS:")?950*parseInt(l[0].substring(5),10)-16e3:void 0,n.forEach(e=>{e.maxBitrate=l})),n},em.parseRtcpParameters=function(e){let t={},n=em.matchPrefix(e,"a=ssrc:").map(e=>em.parseSsrcMedia(e)).filter(e=>"cname"===e.attribute)[0];n&&(t.cname=n.value,t.ssrc=n.ssrc);let r=em.matchPrefix(e,"a=rtcp-rsize");t.reducedSize=r.length>0,t.compound=0===r.length;let i=em.matchPrefix(e,"a=rtcp-mux");return t.mux=i.length>0,t},em.writeRtcpParameters=function(e){let t="";return e.reducedSize&&(t+="a=rtcp-rsize\r\n"),e.mux&&(t+="a=rtcp-mux\r\n"),void 0!==e.ssrc&&e.cname&&(t+="a=ssrc:"+e.ssrc+" cname:"+e.cname+"\r\n"),t},em.parseMsid=function(e){let t;let n=em.matchPrefix(e,"a=msid:");if(1===n.length)return{stream:(t=n[0].substring(7).split(" "))[0],track:t[1]};let r=em.matchPrefix(e,"a=ssrc:").map(e=>em.parseSsrcMedia(e)).filter(e=>"msid"===e.attribute);if(r.length>0)return{stream:(t=r[0].value.split(" "))[0],track:t[1]}},em.parseSctpDescription=function(e){let t;let n=em.parseMLine(e),r=em.matchPrefix(e,"a=max-message-size:");r.length>0&&(t=parseInt(r[0].substring(19),10)),isNaN(t)&&(t=65536);let i=em.matchPrefix(e,"a=sctp-port:");if(i.length>0)return{port:parseInt(i[0].substring(12),10),protocol:n.fmt,maxMessageSize:t};let o=em.matchPrefix(e,"a=sctpmap:");if(o.length>0){let e=o[0].substring(10).split(" ");return{port:parseInt(e[0],10),protocol:e[1],maxMessageSize:t}}},em.writeSctpDescription=function(e,t){let n=[];return n="DTLS/SCTP"!==e.protocol?["m="+e.kind+" 9 "+e.protocol+" "+t.protocol+"\r\n","c=IN IP4 0.0.0.0\r\n","a=sctp-port:"+t.port+"\r\n"]:["m="+e.kind+" 9 "+e.protocol+" "+t.port+"\r\n","c=IN IP4 0.0.0.0\r\n","a=sctpmap:"+t.port+" "+t.protocol+" 65535\r\n"],void 0!==t.maxMessageSize&&n.push("a=max-message-size:"+t.maxMessageSize+"\r\n"),n.join("")},em.generateSessionId=function(){return Math.random().toString().substr(2,22)},em.writeSessionBoilerplate=function(e,t,n){return"v=0\r\no="+(n||"thisisadapterortc")+" "+(e||em.generateSessionId())+" "+(void 0!==t?t:2)+" IN IP4 127.0.0.1\r\ns=-\r\nt=0 0\r\n"},em.getDirection=function(e,t){let n=em.splitLines(e);for(let e=0;e<n.length;e++)switch(n[e]){case"a=sendrecv":case"a=sendonly":case"a=recvonly":case"a=inactive":return n[e].substring(2)}return t?em.getDirection(t):"sendrecv"},em.getKind=function(e){return em.splitLines(e)[0].split(" ")[0].substring(2)},em.isRejected=function(e){return"0"===e.split(" ",2)[1]},em.parseMLine=function(e){let t=em.splitLines(e)[0].substring(2).split(" ");return{kind:t[0],port:parseInt(t[1],10),protocol:t[2],fmt:t.slice(3).join(" ")}},em.parseOLine=function(e){let t=em.matchPrefix(e,"o=")[0].substring(2).split(" ");return{username:t[0],sessionId:t[1],sessionVersion:parseInt(t[2],10),netType:t[3],addressType:t[4],address:t[5]}},em.isValidSDP=function(e){if("string"!=typeof e||0===e.length)return!1;let t=em.splitLines(e);for(let e=0;e<t.length;e++)if(t[e].length<2||"="!==t[e].charAt(1))return!1;return!0},ef=em;let eS=function({window:e}={},t={shimChrome:!0,shimFirefox:!0,shimSafari:!0}){let n=function(e){let t={browser:null,version:null};if(void 0===e||!e.navigator||!e.navigator.userAgent)return t.browser="Not a browser.",t;let{navigator:n}=e;if(n.userAgentData&&n.userAgentData.brands){let e=n.userAgentData.brands.find(e=>"Chromium"===e.brand);if(e)return{browser:"chrome",version:parseInt(e.version,10)}}return n.mozGetUserMedia?(t.browser="firefox",t.version=p(n.userAgent,/Firefox\/(\d+)\./,1)):n.webkitGetUserMedia||!1===e.isSecureContext&&e.webkitRTCPeerConnection?(t.browser="chrome",t.version=p(n.userAgent,/Chrom(e|ium)\/(\d+)\./,2)):e.RTCPeerConnection&&n.userAgent.match(/AppleWebKit\/(\d+)\./)?(t.browser="safari",t.version=p(n.userAgent,/AppleWebKit\/(\d+)\./,1),t.supportsUnifiedPlan=e.RTCRtpTransceiver&&"currentDirection"in e.RTCRtpTransceiver.prototype):t.browser="Not a supported browser.",t}(e),r={browserDetails:n,commonShim:eu,extractVersion:p,disableLog:h,disableWarnings:u,sdp:ef};switch(n.browser){case"chrome":if(!j||!j.shimPeerConnection||!t.shimChrome){f("Chrome shim is not included in this adapter release.");break}if(null===n.version){f("Chrome shim can not determine version, not shimming.");break}f("adapter.js shimming chrome."),r.browserShim=j,ek(e,n),eT(e,n),j.shimGetUserMedia(e,n),j.shimMediaStream(e,n),j.shimPeerConnection(e,n),j.shimOnTrack(e,n),j.shimAddTrackRemoveTrack(e,n),j.shimGetSendersWithDtmf(e,n),j.shimSenderReceiverGetStats(e,n),j.fixNegotiationNeeded(e,n),eg(e,n),ey(e,n),eb(e,n),e_(e,n),eC(e,n),ev(e,n);break;case"firefox":if(!V||!V.shimPeerConnection||!t.shimFirefox){f("Firefox shim is not included in this adapter release.");break}f("adapter.js shimming firefox."),r.browserShim=V,ek(e,n),eT(e,n),V.shimGetUserMedia(e,n),V.shimPeerConnection(e,n),V.shimOnTrack(e,n),V.shimRemoveStream(e,n),V.shimSenderGetStats(e,n),V.shimReceiverGetStats(e,n),V.shimRTCDataChannel(e,n),V.shimAddTransceiver(e,n),V.shimGetParameters(e,n),V.shimCreateOffer(e,n),V.shimCreateAnswer(e,n),eg(e,n),eb(e,n),e_(e,n),eC(e,n);break;case"safari":if(!er||!t.shimSafari){f("Safari shim is not included in this adapter release.");break}f("adapter.js shimming safari."),r.browserShim=er,ek(e,n),eT(e,n),er.shimRTCIceServerUrls(e,n),er.shimCreateOfferLegacy(e,n),er.shimCallbacksAPI(e,n),er.shimLocalStreamsAPI(e,n),er.shimRemoteStreamsAPI(e,n),er.shimTrackEventTransceiver(e,n),er.shimGetUserMedia(e,n),er.shimAudioContext(e,n),eg(e,n),ey(e,n),e_(e,n),eC(e,n),ev(e,n);break;default:f("Unsupported browser!")}return r}({window:"undefined"==typeof window?void 0:window}),eR=eS.default||eS,eP=new class{isWebRTCSupported(){return"undefined"!=typeof RTCPeerConnection}isBrowserSupported(){let e=this.getBrowser(),t=this.getVersion();return!!this.supportedBrowsers.includes(e)&&("chrome"===e?t>=this.minChromeVersion:"firefox"===e?t>=this.minFirefoxVersion:"safari"===e&&!this.isIOS&&t>=this.minSafariVersion)}getBrowser(){return eR.browserDetails.browser}getVersion(){return eR.browserDetails.version||0}isUnifiedPlanSupported(){let e;let t=this.getBrowser(),n=eR.browserDetails.version||0;if("chrome"===t&&n<this.minChromeVersion)return!1;if("firefox"===t&&n>=this.minFirefoxVersion)return!0;if(!window.RTCRtpTransceiver||!("currentDirection"in RTCRtpTransceiver.prototype))return!1;let r=!1;try{(e=new RTCPeerConnection).addTransceiver("audio"),r=!0}catch(e){}finally{e&&e.close()}return r}toString(){return`Supports:
    browser:${this.getBrowser()}
    version:${this.getVersion()}
    isIOS:${this.isIOS}
    isWebRTCSupported:${this.isWebRTCSupported()}
    isBrowserSupported:${this.isBrowserSupported()}
    isUnifiedPlanSupported:${this.isUnifiedPlanSupported()}`}constructor(){this.isIOS="undefined"!=typeof navigator&&["iPad","iPhone","iPod"].includes(navigator.platform),this.supportedBrowsers=["firefox","chrome","safari"],this.minFirefoxVersion=59,this.minChromeVersion=72,this.minSafariVersion=605}},ew=e=>!e||/^[A-Za-z0-9]+(?:[ _-][A-Za-z0-9]+)*$/.test(e),eE=()=>Math.random().toString(36).slice(2),eD={iceServers:[{urls:"stun:stun.l.google.com:19302"},{urls:["turn:eu-0.turn.peerjs.com:3478","turn:us-0.turn.peerjs.com:3478"],username:"peerjs",credential:"peerjsp"}],sdpSemantics:"unified-plan"},ex=new class extends n{noop(){}blobToArrayBuffer(e,t){let n=new FileReader;return n.onload=function(e){e.target&&t(e.target.result)},n.readAsArrayBuffer(e),n}binaryStringToArrayBuffer(e){let t=new Uint8Array(e.length);for(let n=0;n<e.length;n++)t[n]=255&e.charCodeAt(n);return t.buffer}isSecure(){return"https:"===location.protocol}constructor(...e){super(...e),this.CLOUD_HOST="0.peerjs.com",this.CLOUD_PORT=443,this.chunkedBrowsers={Chrome:1,chrome:1},this.defaultConfig=eD,this.browser=eP.getBrowser(),this.browserVersion=eP.getVersion(),this.pack=o,this.unpack=i,this.supports=function(){let e;let t={browser:eP.isBrowserSupported(),webRTC:eP.isWebRTCSupported(),audioVideo:!1,data:!1,binaryBlob:!1,reliable:!1};if(!t.webRTC)return t;try{let n;e=new RTCPeerConnection(eD),t.audioVideo=!0;try{n=e.createDataChannel("_PEERJSTEST",{ordered:!0}),t.data=!0,t.reliable=!!n.ordered;try{n.binaryType="blob",t.binaryBlob=!eP.isIOS}catch(e){}}catch(e){}finally{n&&n.close()}}catch(e){}finally{e&&e.close()}return t}(),this.validateId=ew,this.randomToken=eE}};(_=P||(P={}))[_.Disabled=0]="Disabled",_[_.Errors=1]="Errors",_[_.Warnings=2]="Warnings",_[_.All=3]="All";var eI=new class{get logLevel(){return this._logLevel}set logLevel(e){this._logLevel=e}log(...e){this._logLevel>=3&&this._print(3,...e)}warn(...e){this._logLevel>=2&&this._print(2,...e)}error(...e){this._logLevel>=1&&this._print(1,...e)}setLogFunction(e){this._print=e}_print(e,...t){let n=["PeerJS: ",...t];for(let e in n)n[e]instanceof Error&&(n[e]="("+n[e].name+") "+n[e].message);e>=3?console.log(...n):e>=2?console.warn("WARNING",...n):e>=1&&console.error("ERROR",...n)}constructor(){this._logLevel=0}},eM={},eO=Object.prototype.hasOwnProperty,ej="~";function eL(){}function eA(e,t,n){this.fn=e,this.context=t,this.once=n||!1}function eB(e,t,n,r,i){if("function"!=typeof n)throw TypeError("The listener must be a function");var o=new eA(n,r||e,i),s=ej?ej+t:t;return e._events[s]?e._events[s].fn?e._events[s]=[e._events[s],o]:e._events[s].push(o):(e._events[s]=o,e._eventsCount++),e}function eF(e,t){0==--e._eventsCount?e._events=new eL:delete e._events[t]}function eU(){this._events=new eL,this._eventsCount=0}Object.create&&(eL.prototype=Object.create(null),new eL().__proto__||(ej=!1)),eU.prototype.eventNames=function(){var e,t,n=[];if(0===this._eventsCount)return n;for(t in e=this._events)eO.call(e,t)&&n.push(ej?t.slice(1):t);return Object.getOwnPropertySymbols?n.concat(Object.getOwnPropertySymbols(e)):n},eU.prototype.listeners=function(e){var t=ej?ej+e:e,n=this._events[t];if(!n)return[];if(n.fn)return[n.fn];for(var r=0,i=n.length,o=Array(i);r<i;r++)o[r]=n[r].fn;return o},eU.prototype.listenerCount=function(e){var t=ej?ej+e:e,n=this._events[t];return n?n.fn?1:n.length:0},eU.prototype.emit=function(e,t,n,r,i,o){var s=ej?ej+e:e;if(!this._events[s])return!1;var a,c,l=this._events[s],p=arguments.length;if(l.fn){switch(l.once&&this.removeListener(e,l.fn,void 0,!0),p){case 1:return l.fn.call(l.context),!0;case 2:return l.fn.call(l.context,t),!0;case 3:return l.fn.call(l.context,t,n),!0;case 4:return l.fn.call(l.context,t,n,r),!0;case 5:return l.fn.call(l.context,t,n,r,i),!0;case 6:return l.fn.call(l.context,t,n,r,i,o),!0}for(c=1,a=Array(p-1);c<p;c++)a[c-1]=arguments[c];l.fn.apply(l.context,a)}else{var d,h=l.length;for(c=0;c<h;c++)switch(l[c].once&&this.removeListener(e,l[c].fn,void 0,!0),p){case 1:l[c].fn.call(l[c].context);break;case 2:l[c].fn.call(l[c].context,t);break;case 3:l[c].fn.call(l[c].context,t,n);break;case 4:l[c].fn.call(l[c].context,t,n,r);break;default:if(!a)for(d=1,a=Array(p-1);d<p;d++)a[d-1]=arguments[d];l[c].fn.apply(l[c].context,a)}}return!0},eU.prototype.on=function(e,t,n){return eB(this,e,t,n,!1)},eU.prototype.once=function(e,t,n){return eB(this,e,t,n,!0)},eU.prototype.removeListener=function(e,t,n,r){var i=ej?ej+e:e;if(!this._events[i])return this;if(!t)return eF(this,i),this;var o=this._events[i];if(o.fn)o.fn!==t||r&&!o.once||n&&o.context!==n||eF(this,i);else{for(var s=0,a=[],c=o.length;s<c;s++)(o[s].fn!==t||r&&!o[s].once||n&&o[s].context!==n)&&a.push(o[s]);a.length?this._events[i]=1===a.length?a[0]:a:eF(this,i)}return this},eU.prototype.removeAllListeners=function(e){var t;return e?(t=ej?ej+e:e,this._events[t]&&eF(this,t)):(this._events=new eL,this._eventsCount=0),this},eU.prototype.off=eU.prototype.removeListener,eU.prototype.addListener=eU.prototype.on,eU.prefixed=ej,eU.EventEmitter=eU,eM=eU,(C=w||(w={})).Data="data",C.Media="media",(b=E||(E={})).BrowserIncompatible="browser-incompatible",b.Disconnected="disconnected",b.InvalidID="invalid-id",b.InvalidKey="invalid-key",b.Network="network",b.PeerUnavailable="peer-unavailable",b.SslUnavailable="ssl-unavailable",b.ServerError="server-error",b.SocketError="socket-error",b.SocketClosed="socket-closed",b.UnavailableID="unavailable-id",b.WebRTC="webrtc",(v=D||(D={})).NegotiationFailed="negotiation-failed",v.ConnectionClosed="connection-closed",(k=x||(x={})).NotOpenYet="not-open-yet",k.MessageToBig="message-too-big",(T=I||(I={})).Binary="binary",T.BinaryUTF8="binary-utf8",T.JSON="json",T.None="raw",(S=M||(M={})).Message="message",S.Disconnected="disconnected",S.Error="error",S.Close="close",(R=O||(O={})).Heartbeat="HEARTBEAT",R.Candidate="CANDIDATE",R.Offer="OFFER",R.Answer="ANSWER",R.Open="OPEN",R.Error="ERROR",R.IdTaken="ID-TAKEN",R.InvalidKey="INVALID-KEY",R.Leave="LEAVE",R.Expire="EXPIRE";var ez={};ez=JSON.parse('{"name":"peerjs","version":"1.5.4","keywords":["peerjs","webrtc","p2p","rtc"],"description":"PeerJS client","homepage":"https://peerjs.com","bugs":{"url":"https://github.com/peers/peerjs/issues"},"repository":{"type":"git","url":"https://github.com/peers/peerjs"},"license":"MIT","contributors":["Michelle Bu <michelle@michellebu.com>","afrokick <devbyru@gmail.com>","ericz <really.ez@gmail.com>","Jairo <kidandcat@gmail.com>","Jonas Gloning <34194370+jonasgloning@users.noreply.github.com>","Jairo Caro-Accino Viciana <jairo@galax.be>","Carlos Caballero <carlos.caballero.gonzalez@gmail.com>","hc <hheennrryy@gmail.com>","Muhammad Asif <capripio@gmail.com>","PrashoonB <prashoonbhattacharjee@gmail.com>","Harsh Bardhan Mishra <47351025+HarshCasper@users.noreply.github.com>","akotynski <aleksanderkotbury@gmail.com>","lmb <i@lmb.io>","Jairooo <jairocaro@msn.com>","Moritz Stückler <moritz.stueckler@gmail.com>","Simon <crydotsnakegithub@gmail.com>","Denis Lukov <denismassters@gmail.com>","Philipp Hancke <fippo@andyet.net>","Hans Oksendahl <hansoksendahl@gmail.com>","Jess <jessachandler@gmail.com>","khankuan <khankuan@gmail.com>","DUODVK <kurmanov.work@gmail.com>","XiZhao <kwang1imsa@gmail.com>","Matthias Lohr <matthias@lohr.me>","=frank tree <=frnktrb@googlemail.com>","Andre Eckardt <aeckardt@outlook.com>","Chris Cowan <agentme49@gmail.com>","Alex Chuev <alex@chuev.com>","alxnull <alxnull@e.mail.de>","Yemel Jardi <angel.jardi@gmail.com>","Ben Parnell <benjaminparnell.94@gmail.com>","Benny Lichtner <bennlich@gmail.com>","fresheneesz <bitetrudpublic@gmail.com>","bob.barstead@exaptive.com <bob.barstead@exaptive.com>","chandika <chandika@gmail.com>","emersion <contact@emersion.fr>","Christopher Van <cvan@users.noreply.github.com>","eddieherm <edhermoso@gmail.com>","Eduardo Pinho <enet4mikeenet@gmail.com>","Evandro Zanatta <ezanatta@tray.net.br>","Gardner Bickford <gardner@users.noreply.github.com>","Gian Luca <gianluca.cecchi@cynny.com>","PatrickJS <github@gdi2290.com>","jonnyf <github@jonathanfoss.co.uk>","Hizkia Felix <hizkifw@gmail.com>","Hristo Oskov <hristo.oskov@gmail.com>","Isaac Madwed <i.madwed@gmail.com>","Ilya Konanykhin <ilya.konanykhin@gmail.com>","jasonbarry <jasbarry@me.com>","Jonathan Burke <jonathan.burke.1311@googlemail.com>","Josh Hamit <josh.hamit@gmail.com>","Jordan Austin <jrax86@gmail.com>","Joel Wetzell <jwetzell@yahoo.com>","xizhao <kevin.wang@cloudera.com>","Alberto Torres <kungfoobar@gmail.com>","Jonathan Mayol <mayoljonathan@gmail.com>","Jefferson Felix <me@jsfelix.dev>","Rolf Erik Lekang <me@rolflekang.com>","Kevin Mai-Husan Chia <mhchia@users.noreply.github.com>","Pepijn de Vos <pepijndevos@gmail.com>","JooYoung <qkdlql@naver.com>","Tobias Speicher <rootcommander@gmail.com>","Steve Blaurock <sblaurock@gmail.com>","Kyrylo Shegeda <shegeda@ualberta.ca>","Diwank Singh Tomer <singh@diwank.name>","Sören Balko <Soeren.Balko@gmail.com>","Arpit Solanki <solankiarpit1997@gmail.com>","Yuki Ito <yuki@gnnk.net>","Artur Zayats <zag2art@gmail.com>"],"funding":{"type":"opencollective","url":"https://opencollective.com/peer"},"collective":{"type":"opencollective","url":"https://opencollective.com/peer"},"files":["dist/*"],"sideEffects":["lib/global.ts","lib/supports.ts"],"main":"dist/bundler.cjs","module":"dist/bundler.mjs","browser-minified":"dist/peerjs.min.js","browser-unminified":"dist/peerjs.js","browser-minified-msgpack":"dist/serializer.msgpack.mjs","types":"dist/types.d.ts","engines":{"node":">= 14"},"targets":{"types":{"source":"lib/exports.ts"},"main":{"source":"lib/exports.ts","sourceMap":{"inlineSources":true}},"module":{"source":"lib/exports.ts","includeNodeModules":["eventemitter3"],"sourceMap":{"inlineSources":true}},"browser-minified":{"context":"browser","outputFormat":"global","optimize":true,"engines":{"browsers":"chrome >= 83, edge >= 83, firefox >= 80, safari >= 15"},"source":"lib/global.ts"},"browser-unminified":{"context":"browser","outputFormat":"global","optimize":false,"engines":{"browsers":"chrome >= 83, edge >= 83, firefox >= 80, safari >= 15"},"source":"lib/global.ts"},"browser-minified-msgpack":{"context":"browser","outputFormat":"esmodule","isLibrary":true,"optimize":true,"engines":{"browsers":"chrome >= 83, edge >= 83, firefox >= 102, safari >= 15"},"source":"lib/dataconnection/StreamConnection/MsgPack.ts"}},"scripts":{"contributors":"git-authors-cli --print=false && prettier --write package.json && git add package.json package-lock.json && git commit -m \\"chore(contributors): update and sort contributors list\\"","check":"tsc --noEmit && tsc -p e2e/tsconfig.json --noEmit","watch":"parcel watch","build":"rm -rf dist && parcel build","prepublishOnly":"npm run build","test":"jest","test:watch":"jest --watch","coverage":"jest --coverage --collectCoverageFrom=\\"./lib/**\\"","format":"prettier --write .","format:check":"prettier --check .","semantic-release":"semantic-release","e2e":"wdio run e2e/wdio.local.conf.ts","e2e:bstack":"wdio run e2e/wdio.bstack.conf.ts"},"devDependencies":{"@parcel/config-default":"^2.9.3","@parcel/packager-ts":"^2.9.3","@parcel/transformer-typescript-tsc":"^2.9.3","@parcel/transformer-typescript-types":"^2.9.3","@semantic-release/changelog":"^6.0.1","@semantic-release/git":"^10.0.1","@swc/core":"^1.3.27","@swc/jest":"^0.2.24","@types/jasmine":"^4.3.4","@wdio/browserstack-service":"^8.11.2","@wdio/cli":"^8.11.2","@wdio/globals":"^8.11.2","@wdio/jasmine-framework":"^8.11.2","@wdio/local-runner":"^8.11.2","@wdio/spec-reporter":"^8.11.2","@wdio/types":"^8.10.4","http-server":"^14.1.1","jest":"^29.3.1","jest-environment-jsdom":"^29.3.1","mock-socket":"^9.0.0","parcel":"^2.9.3","prettier":"^3.0.0","semantic-release":"^21.0.0","ts-node":"^10.9.1","typescript":"^5.0.0","wdio-geckodriver-service":"^5.0.1"},"dependencies":{"@msgpack/msgpack":"^2.8.0","eventemitter3":"^4.0.7","peerjs-js-binarypack":"^2.1.0","webrtc-adapter":"^9.0.0"},"alias":{"process":false,"buffer":false}}');class eN extends eM.EventEmitter{start(e,t){this._id=e;let n=`${this._baseUrl}&id=${e}&token=${t}`;!this._socket&&this._disconnected&&(this._socket=new WebSocket(n+"&version="+ez.version),this._disconnected=!1,this._socket.onmessage=e=>{let t;try{t=JSON.parse(e.data),eI.log("Server message received:",t)}catch(t){eI.log("Invalid server message",e.data);return}this.emit(M.Message,t)},this._socket.onclose=e=>{this._disconnected||(eI.log("Socket closed.",e),this._cleanup(),this._disconnected=!0,this.emit(M.Disconnected))},this._socket.onopen=()=>{this._disconnected||(this._sendQueuedMessages(),eI.log("Socket open"),this._scheduleHeartbeat())})}_scheduleHeartbeat(){this._wsPingTimer=setTimeout(()=>{this._sendHeartbeat()},this.pingInterval)}_sendHeartbeat(){if(!this._wsOpen()){eI.log("Cannot send heartbeat, because socket closed");return}let e=JSON.stringify({type:O.Heartbeat});this._socket.send(e),this._scheduleHeartbeat()}_wsOpen(){return!!this._socket&&1===this._socket.readyState}_sendQueuedMessages(){let e=[...this._messagesQueue];for(let t of(this._messagesQueue=[],e))this.send(t)}send(e){if(this._disconnected)return;if(!this._id){this._messagesQueue.push(e);return}if(!e.type){this.emit(M.Error,"Invalid message");return}if(!this._wsOpen())return;let t=JSON.stringify(e);this._socket.send(t)}close(){this._disconnected||(this._cleanup(),this._disconnected=!0)}_cleanup(){this._socket&&(this._socket.onopen=this._socket.onmessage=this._socket.onclose=null,this._socket.close(),this._socket=void 0),clearTimeout(this._wsPingTimer)}constructor(e,t,n,r,i,o=5e3){super(),this.pingInterval=o,this._disconnected=!0,this._messagesQueue=[],this._baseUrl=(e?"wss://":"ws://")+t+":"+n+r+"peerjs?key="+i}}class e${startConnection(e){let t=this._startPeerConnection();if(this.connection.peerConnection=t,this.connection.type===w.Media&&e._stream&&this._addTracksToConnection(e._stream,t),e.originator){let n=this.connection,r={ordered:!!e.reliable},i=t.createDataChannel(n.label,r);n._initializeDataChannel(i),this._makeOffer()}else this.handleSDP("OFFER",e.sdp)}_startPeerConnection(){eI.log("Creating RTCPeerConnection.");let e=new RTCPeerConnection(this.connection.provider.options.config);return this._setupListeners(e),e}_setupListeners(e){let t=this.connection.peer,n=this.connection.connectionId,r=this.connection.type,i=this.connection.provider;eI.log("Listening for ICE candidates."),e.onicecandidate=e=>{e.candidate&&e.candidate.candidate&&(eI.log(`Received ICE candidates for ${t}:`,e.candidate),i.socket.send({type:O.Candidate,payload:{candidate:e.candidate,type:r,connectionId:n},dst:t}))},e.oniceconnectionstatechange=()=>{switch(e.iceConnectionState){case"failed":eI.log("iceConnectionState is failed, closing connections to "+t),this.connection.emitError(D.NegotiationFailed,"Negotiation of connection to "+t+" failed."),this.connection.close();break;case"closed":eI.log("iceConnectionState is closed, closing connections to "+t),this.connection.emitError(D.ConnectionClosed,"Connection to "+t+" closed."),this.connection.close();break;case"disconnected":eI.log("iceConnectionState changed to disconnected on the connection with "+t);break;case"completed":e.onicecandidate=()=>{}}this.connection.emit("iceStateChanged",e.iceConnectionState)},eI.log("Listening for data channel"),e.ondatachannel=e=>{eI.log("Received data channel");let r=e.channel;i.getConnection(t,n)._initializeDataChannel(r)},eI.log("Listening for remote stream"),e.ontrack=e=>{eI.log("Received remote stream");let r=e.streams[0],o=i.getConnection(t,n);o.type===w.Media&&this._addStreamToMediaConnection(r,o)}}cleanup(){eI.log("Cleaning up PeerConnection to "+this.connection.peer);let e=this.connection.peerConnection;if(!e)return;this.connection.peerConnection=null,e.onicecandidate=e.oniceconnectionstatechange=e.ondatachannel=e.ontrack=()=>{};let t="closed"!==e.signalingState,n=!1,r=this.connection.dataChannel;r&&(n=!!r.readyState&&"closed"!==r.readyState),(t||n)&&e.close()}async _makeOffer(){let e=this.connection.peerConnection,t=this.connection.provider;try{let n=await e.createOffer(this.connection.options.constraints);eI.log("Created offer."),this.connection.options.sdpTransform&&"function"==typeof this.connection.options.sdpTransform&&(n.sdp=this.connection.options.sdpTransform(n.sdp)||n.sdp);try{await e.setLocalDescription(n),eI.log("Set localDescription:",n,`for:${this.connection.peer}`);let r={sdp:n,type:this.connection.type,connectionId:this.connection.connectionId,metadata:this.connection.metadata};if(this.connection.type===w.Data){let e=this.connection;r={...r,label:e.label,reliable:e.reliable,serialization:e.serialization}}t.socket.send({type:O.Offer,payload:r,dst:this.connection.peer})}catch(e){"OperationError: Failed to set local offer sdp: Called in wrong state: kHaveRemoteOffer"!=e&&(t.emitError(E.WebRTC,e),eI.log("Failed to setLocalDescription, ",e))}}catch(e){t.emitError(E.WebRTC,e),eI.log("Failed to createOffer, ",e)}}async _makeAnswer(){let e=this.connection.peerConnection,t=this.connection.provider;try{let n=await e.createAnswer();eI.log("Created answer."),this.connection.options.sdpTransform&&"function"==typeof this.connection.options.sdpTransform&&(n.sdp=this.connection.options.sdpTransform(n.sdp)||n.sdp);try{await e.setLocalDescription(n),eI.log("Set localDescription:",n,`for:${this.connection.peer}`),t.socket.send({type:O.Answer,payload:{sdp:n,type:this.connection.type,connectionId:this.connection.connectionId},dst:this.connection.peer})}catch(e){t.emitError(E.WebRTC,e),eI.log("Failed to setLocalDescription, ",e)}}catch(e){t.emitError(E.WebRTC,e),eI.log("Failed to create answer, ",e)}}async handleSDP(e,t){t=new RTCSessionDescription(t);let n=this.connection.peerConnection,r=this.connection.provider;eI.log("Setting remote description",t);try{await n.setRemoteDescription(t),eI.log(`Set remoteDescription:${e} for:${this.connection.peer}`),"OFFER"===e&&await this._makeAnswer()}catch(e){r.emitError(E.WebRTC,e),eI.log("Failed to setRemoteDescription, ",e)}}async handleCandidate(e){eI.log("handleCandidate:",e);try{await this.connection.peerConnection.addIceCandidate(e),eI.log(`Added ICE candidate for:${this.connection.peer}`)}catch(e){this.connection.provider.emitError(E.WebRTC,e),eI.log("Failed to handleCandidate, ",e)}}_addTracksToConnection(e,t){if(eI.log(`add tracks from stream ${e.id} to peer connection`),!t.addTrack)return eI.error("Your browser does't support RTCPeerConnection#addTrack. Ignored.");e.getTracks().forEach(n=>{t.addTrack(n,e)})}_addStreamToMediaConnection(e,t){eI.log(`add stream ${e.id} to media connection ${t.connectionId}`),t.addStream(e)}constructor(e){this.connection=e}}class eJ extends eM.EventEmitter{emitError(e,t){eI.error("Error:",t),this.emit("error",new eV(`${e}`,t))}}class eV extends Error{constructor(e,t){"string"==typeof t?super(t):(super(),Object.assign(this,t)),this.type=e}}class eG extends eJ{get open(){return this._open}constructor(e,t,n){super(),this.peer=e,this.provider=t,this.options=n,this._open=!1,this.metadata=n.metadata}}class eW extends eG{get type(){return w.Media}get localStream(){return this._localStream}get remoteStream(){return this._remoteStream}_initializeDataChannel(e){this.dataChannel=e,this.dataChannel.onopen=()=>{eI.log(`DC#${this.connectionId} dc connection success`),this.emit("willCloseOnRemote")},this.dataChannel.onclose=()=>{eI.log(`DC#${this.connectionId} dc closed for:`,this.peer),this.close()}}addStream(e){eI.log("Receiving stream",e),this._remoteStream=e,super.emit("stream",e)}handleMessage(e){let t=e.type,n=e.payload;switch(e.type){case O.Answer:this._negotiator.handleSDP(t,n.sdp),this._open=!0;break;case O.Candidate:this._negotiator.handleCandidate(n.candidate);break;default:eI.warn(`Unrecognized message type:${t} from peer:${this.peer}`)}}answer(e,t={}){if(this._localStream){eI.warn("Local stream already exists on this MediaConnection. Are you answering a call twice?");return}for(let n of(this._localStream=e,t&&t.sdpTransform&&(this.options.sdpTransform=t.sdpTransform),this._negotiator.startConnection({...this.options._payload,_stream:e}),this.provider._getMessages(this.connectionId)))this.handleMessage(n);this._open=!0}close(){this._negotiator&&(this._negotiator.cleanup(),this._negotiator=null),this._localStream=null,this._remoteStream=null,this.provider&&(this.provider._removeConnection(this),this.provider=null),this.options&&this.options._stream&&(this.options._stream=null),this.open&&(this._open=!1,super.emit("close"))}constructor(e,t,n){super(e,t,n),this._localStream=this.options._stream,this.connectionId=this.options.connectionId||eW.ID_PREFIX+ex.randomToken(),this._negotiator=new e$(this),this._localStream&&this._negotiator.startConnection({_stream:this._localStream,originator:!0})}}eW.ID_PREFIX="mc_";class eH{_buildRequest(e){let t=this._options.secure?"https":"http",{host:n,port:r,path:i,key:o}=this._options,s=new URL(`${t}://${n}:${r}${i}${o}/${e}`);return s.searchParams.set("ts",`${Date.now()}${Math.random()}`),s.searchParams.set("version",ez.version),fetch(s.href,{referrerPolicy:this._options.referrerPolicy})}async retrieveId(){try{let e=await this._buildRequest("id");if(200!==e.status)throw Error(`Error. Status:${e.status}`);return e.text()}catch(t){eI.error("Error retrieving ID",t);let e="";throw"/"===this._options.path&&this._options.host!==ex.CLOUD_HOST&&(e=" If you passed in a `path` to your self-hosted PeerServer, you'll also need to pass in that same path when creating a new Peer."),Error("Could not get an ID from the server."+e)}}async listAllPeers(){try{let e=await this._buildRequest("peers");if(200!==e.status){if(401===e.status){let e="";throw e=this._options.host===ex.CLOUD_HOST?"It looks like you're using the cloud server. You can email team@peerjs.com to enable peer listing for your API key.":"You need to enable `allow_discovery` on your self-hosted PeerServer to use this feature.",Error("It doesn't look like you have permission to list peers IDs. "+e)}throw Error(`Error. Status:${e.status}`)}return e.json()}catch(e){throw eI.error("Error retrieving list peers",e),Error("Could not get list peers from the server."+e)}}constructor(e){this._options=e}}class eY extends eG{get type(){return w.Data}_initializeDataChannel(e){this.dataChannel=e,this.dataChannel.onopen=()=>{eI.log(`DC#${this.connectionId} dc connection success`),this._open=!0,this.emit("open")},this.dataChannel.onmessage=e=>{eI.log(`DC#${this.connectionId} dc onmessage:`,e.data)},this.dataChannel.onclose=()=>{eI.log(`DC#${this.connectionId} dc closed for:`,this.peer),this.close()}}close(e){if(e?.flush){this.send({__peerData:{type:"close"}});return}this._negotiator&&(this._negotiator.cleanup(),this._negotiator=null),this.provider&&(this.provider._removeConnection(this),this.provider=null),this.dataChannel&&(this.dataChannel.onopen=null,this.dataChannel.onmessage=null,this.dataChannel.onclose=null,this.dataChannel=null),this.open&&(this._open=!1,super.emit("close"))}send(e,t=!1){if(!this.open){this.emitError(x.NotOpenYet,"Connection is not open. You should listen for the `open` event before sending messages.");return}return this._send(e,t)}async handleMessage(e){let t=e.payload;switch(e.type){case O.Answer:await this._negotiator.handleSDP(e.type,t.sdp);break;case O.Candidate:await this._negotiator.handleCandidate(t.candidate);break;default:eI.warn("Unrecognized message type:",e.type,"from peer:",this.peer)}}constructor(e,t,n){super(e,t,n),this.connectionId=this.options.connectionId||eY.ID_PREFIX+eE(),this.label=this.options.label||this.connectionId,this.reliable=!!this.options.reliable,this._negotiator=new e$(this),this._negotiator.startConnection(this.options._payload||{originator:!0,reliable:this.reliable})}}eY.ID_PREFIX="dc_",eY.MAX_BUFFERED_AMOUNT=8388608;class eK extends eY{get bufferSize(){return this._bufferSize}_initializeDataChannel(e){super._initializeDataChannel(e),this.dataChannel.binaryType="arraybuffer",this.dataChannel.addEventListener("message",e=>this._handleDataMessage(e))}_bufferedSend(e){(this._buffering||!this._trySend(e))&&(this._buffer.push(e),this._bufferSize=this._buffer.length)}_trySend(e){if(!this.open)return!1;if(this.dataChannel.bufferedAmount>eY.MAX_BUFFERED_AMOUNT)return this._buffering=!0,setTimeout(()=>{this._buffering=!1,this._tryBuffer()},50),!1;try{this.dataChannel.send(e)}catch(e){return eI.error(`DC#:${this.connectionId} Error when sending:`,e),this._buffering=!0,this.close(),!1}return!0}_tryBuffer(){if(!this.open||0===this._buffer.length)return;let e=this._buffer[0];this._trySend(e)&&(this._buffer.shift(),this._bufferSize=this._buffer.length,this._tryBuffer())}close(e){if(e?.flush){this.send({__peerData:{type:"close"}});return}this._buffer=[],this._bufferSize=0,super.close()}constructor(...e){super(...e),this._buffer=[],this._bufferSize=0,this._buffering=!1}}class eX extends eK{close(e){super.close(e),this._chunkedData={}}_handleDataMessage({data:e}){let t=i(e),n=t.__peerData;if(n){if("close"===n.type){this.close();return}this._handleChunk(t);return}this.emit("data",t)}_handleChunk(e){let t=e.__peerData,n=this._chunkedData[t]||{data:[],count:0,total:e.total};if(n.data[e.n]=new Uint8Array(e.data),n.count++,this._chunkedData[t]=n,n.total===n.count){delete this._chunkedData[t];let e=function(e){let t=0;for(let n of e)t+=n.byteLength;let n=new Uint8Array(t),r=0;for(let t of e)n.set(t,r),r+=t.byteLength;return n}(n.data);this._handleDataMessage({data:e})}}_send(e,t){let n=o(e);if(n instanceof Promise)return this._send_blob(n);if(!t&&n.byteLength>this.chunker.chunkedMTU){this._sendChunks(n);return}this._bufferedSend(n)}async _send_blob(e){let t=await e;if(t.byteLength>this.chunker.chunkedMTU){this._sendChunks(t);return}this._bufferedSend(t)}_sendChunks(e){let t=this.chunker.chunk(e);for(let e of(eI.log(`DC#${this.connectionId} Try to send ${t.length} chunks...`),t))this.send(e,!0)}constructor(e,t,r){super(e,t,r),this.chunker=new n,this.serialization=I.Binary,this._chunkedData={}}}class eq extends eK{_handleDataMessage({data:e}){super.emit("data",e)}_send(e,t){this._bufferedSend(e)}constructor(...e){super(...e),this.serialization=I.None}}class eQ extends eK{_handleDataMessage({data:e}){let t=this.parse(this.decoder.decode(e)),n=t.__peerData;if(n&&"close"===n.type){this.close();return}this.emit("data",t)}_send(e,t){let n=this.encoder.encode(this.stringify(e));if(n.byteLength>=ex.chunkedMTU){this.emitError(x.MessageToBig,"Message too big for JSON channel");return}this._bufferedSend(n)}constructor(...e){super(...e),this.serialization=I.JSON,this.encoder=new TextEncoder,this.decoder=new TextDecoder,this.stringify=JSON.stringify,this.parse=JSON.parse}}class eZ extends eJ{get id(){return this._id}get options(){return this._options}get open(){return this._open}get socket(){return this._socket}get connections(){let e=Object.create(null);for(let[t,n]of this._connections)e[t]=n;return e}get destroyed(){return this._destroyed}get disconnected(){return this._disconnected}_createServerConnection(){let e=new eN(this._options.secure,this._options.host,this._options.port,this._options.path,this._options.key,this._options.pingInterval);return e.on(M.Message,e=>{this._handleMessage(e)}),e.on(M.Error,e=>{this._abort(E.SocketError,e)}),e.on(M.Disconnected,()=>{this.disconnected||(this.emitError(E.Network,"Lost connection to server."),this.disconnect())}),e.on(M.Close,()=>{this.disconnected||this._abort(E.SocketClosed,"Underlying socket is already closed.")}),e}_initialize(e){this._id=e,this.socket.start(e,this._options.token)}_handleMessage(e){let t=e.type,n=e.payload,r=e.src;switch(t){case O.Open:this._lastServerId=this.id,this._open=!0,this.emit("open",this.id);break;case O.Error:this._abort(E.ServerError,n.msg);break;case O.IdTaken:this._abort(E.UnavailableID,`ID "${this.id}" is taken`);break;case O.InvalidKey:this._abort(E.InvalidKey,`API KEY "${this._options.key}" is invalid`);break;case O.Leave:eI.log(`Received leave message from ${r}`),this._cleanupPeer(r),this._connections.delete(r);break;case O.Expire:this.emitError(E.PeerUnavailable,`Could not connect to peer ${r}`);break;case O.Offer:{let e=n.connectionId,t=this.getConnection(r,e);if(t&&(t.close(),eI.warn(`Offer received for existing Connection ID:${e}`)),n.type===w.Media){let i=new eW(r,this,{connectionId:e,_payload:n,metadata:n.metadata});t=i,this._addConnection(r,t),this.emit("call",i)}else if(n.type===w.Data){let i=new this._serializers[n.serialization](r,this,{connectionId:e,_payload:n,metadata:n.metadata,label:n.label,serialization:n.serialization,reliable:n.reliable});t=i,this._addConnection(r,t),this.emit("connection",i)}else{eI.warn(`Received malformed connection type:${n.type}`);return}for(let n of this._getMessages(e))t.handleMessage(n);break}default:{if(!n){eI.warn(`You received a malformed message from ${r} of type ${t}`);return}let i=n.connectionId,o=this.getConnection(r,i);o&&o.peerConnection?o.handleMessage(e):i?this._storeMessage(i,e):eI.warn("You received an unrecognized message:",e)}}}_storeMessage(e,t){this._lostMessages.has(e)||this._lostMessages.set(e,[]),this._lostMessages.get(e).push(t)}_getMessages(e){let t=this._lostMessages.get(e);return t?(this._lostMessages.delete(e),t):[]}connect(e,t={}){if(t={serialization:"default",...t},this.disconnected){eI.warn("You cannot connect to a new Peer because you called .disconnect() on this Peer and ended your connection with the server. You can create a new Peer to reconnect, or call reconnect on this peer if you believe its ID to still be available."),this.emitError(E.Disconnected,"Cannot connect to new Peer after disconnecting from server.");return}let n=new this._serializers[t.serialization](e,this,t);return this._addConnection(e,n),n}call(e,t,n={}){if(this.disconnected){eI.warn("You cannot connect to a new Peer because you called .disconnect() on this Peer and ended your connection with the server. You can create a new Peer to reconnect."),this.emitError(E.Disconnected,"Cannot connect to new Peer after disconnecting from server.");return}if(!t){eI.error("To call a peer, you must provide a stream from your browser's `getUserMedia`.");return}let r=new eW(e,this,{...n,_stream:t});return this._addConnection(e,r),r}_addConnection(e,t){eI.log(`add connection ${t.type}:${t.connectionId} to peerId:${e}`),this._connections.has(e)||this._connections.set(e,[]),this._connections.get(e).push(t)}_removeConnection(e){let t=this._connections.get(e.peer);if(t){let n=t.indexOf(e);-1!==n&&t.splice(n,1)}this._lostMessages.delete(e.connectionId)}getConnection(e,t){let n=this._connections.get(e);if(!n)return null;for(let e of n)if(e.connectionId===t)return e;return null}_delayedAbort(e,t){setTimeout(()=>{this._abort(e,t)},0)}_abort(e,t){eI.error("Aborting!"),this.emitError(e,t),this._lastServerId?this.disconnect():this.destroy()}destroy(){this.destroyed||(eI.log(`Destroy peer with ID:${this.id}`),this.disconnect(),this._cleanup(),this._destroyed=!0,this.emit("close"))}_cleanup(){for(let e of this._connections.keys())this._cleanupPeer(e),this._connections.delete(e);this.socket.removeAllListeners()}_cleanupPeer(e){let t=this._connections.get(e);if(t)for(let e of t)e.close()}disconnect(){if(this.disconnected)return;let e=this.id;eI.log(`Disconnect peer with ID:${e}`),this._disconnected=!0,this._open=!1,this.socket.close(),this._lastServerId=e,this._id=null,this.emit("disconnected",e)}reconnect(){if(this.disconnected&&!this.destroyed)eI.log(`Attempting reconnection to server with ID ${this._lastServerId}`),this._disconnected=!1,this._initialize(this._lastServerId);else if(this.destroyed)throw Error("This peer cannot reconnect to the server. It has already been destroyed.");else if(this.disconnected||this.open)throw Error(`Peer ${this.id} cannot reconnect because it is not disconnected from the server!`);else eI.error("In a hurry? We're still trying to make the initial connection!")}listAllPeers(e=e=>{}){this._api.listAllPeers().then(t=>e(t)).catch(e=>this._abort(E.ServerError,e))}constructor(e,t){let n;if(super(),this._serializers={raw:eq,json:eQ,binary:eX,"binary-utf8":eX,default:eX},this._id=null,this._lastServerId=null,this._destroyed=!1,this._disconnected=!1,this._open=!1,this._connections=new Map,this._lostMessages=new Map,e&&e.constructor==Object?t=e:e&&(n=e.toString()),t={debug:0,host:ex.CLOUD_HOST,port:ex.CLOUD_PORT,path:"/",key:eZ.DEFAULT_KEY,token:ex.randomToken(),config:ex.defaultConfig,referrerPolicy:"strict-origin-when-cross-origin",serializers:{},...t},this._options=t,this._serializers={...this._serializers,...this.options.serializers},"/"===this._options.host&&(this._options.host=window.location.hostname),this._options.path&&("/"!==this._options.path[0]&&(this._options.path="/"+this._options.path),"/"!==this._options.path[this._options.path.length-1]&&(this._options.path+="/")),void 0===this._options.secure&&this._options.host!==ex.CLOUD_HOST?this._options.secure=ex.isSecure():this._options.host==ex.CLOUD_HOST&&(this._options.secure=!0),this._options.logFunction&&eI.setLogFunction(this._options.logFunction),eI.logLevel=this._options.debug||0,this._api=new eH(t),this._socket=this._createServerConnection(),!ex.supports.audioVideo&&!ex.supports.data){this._delayedAbort(E.BrowserIncompatible,"The current browser does not support WebRTC");return}if(n&&!ex.validateId(n)){this._delayedAbort(E.InvalidID,`ID "${n}" is invalid`);return}n?this._initialize(n):this._api.retrieveId().then(e=>this._initialize(e)).catch(e=>this._abort(E.ServerError,e))}}eZ.DEFAULT_KEY="peerjs",window.peerjs={Peer:eZ,util:ex},window.Peer=eZ})();


//---------------------------------------------------------------------
//
// QR Code Generator for JavaScript
//
// Copyright (c) 2009 Kazuhiko Arase
//
// URL: http://www.d-project.com/
//
// Licensed under the MIT license:
//  http://www.opensource.org/licenses/mit-license.php
//
// The word 'QR Code' is registered trademark of
// DENSO WAVE INCORPORATED
//  http://www.denso-wave.com/qrcode/faqpatent-e.html
//
//---------------------------------------------------------------------

var qrcode = function() {

  //---------------------------------------------------------------------
  // qrcode
  //---------------------------------------------------------------------

  /**
   * qrcode
   * @param typeNumber 1 to 40
   * @param errorCorrectionLevel 'L','M','Q','H'
   */
  var qrcode = function(typeNumber, errorCorrectionLevel) {

    var PAD0 = 0xEC;
    var PAD1 = 0x11;

    var _typeNumber = typeNumber;
    var _errorCorrectionLevel = QRErrorCorrectionLevel[errorCorrectionLevel];
    var _modules = null;
    var _moduleCount = 0;
    var _dataCache = null;
    var _dataList = [];

    var _this = {};

    var makeImpl = function(test, maskPattern) {

      _moduleCount = _typeNumber * 4 + 17;
      _modules = function(moduleCount) {
        var modules = new Array(moduleCount);
        for (var row = 0; row < moduleCount; row += 1) {
          modules[row] = new Array(moduleCount);
          for (var col = 0; col < moduleCount; col += 1) {
            modules[row][col] = null;
          }
        }
        return modules;
      }(_moduleCount);

      setupPositionProbePattern(0, 0);
      setupPositionProbePattern(_moduleCount - 7, 0);
      setupPositionProbePattern(0, _moduleCount - 7);
      setupPositionAdjustPattern();
      setupTimingPattern();
      setupTypeInfo(test, maskPattern);

      if (_typeNumber >= 7) {
        setupTypeNumber(test);
      }

      if (_dataCache == null) {
        _dataCache = createData(_typeNumber, _errorCorrectionLevel, _dataList);
      }

      mapData(_dataCache, maskPattern);
    };

    var setupPositionProbePattern = function(row, col) {

      for (var r = -1; r <= 7; r += 1) {

        if (row + r <= -1 || _moduleCount <= row + r) continue;

        for (var c = -1; c <= 7; c += 1) {

          if (col + c <= -1 || _moduleCount <= col + c) continue;

          if ( (0 <= r && r <= 6 && (c == 0 || c == 6) )
              || (0 <= c && c <= 6 && (r == 0 || r == 6) )
              || (2 <= r && r <= 4 && 2 <= c && c <= 4) ) {
            _modules[row + r][col + c] = true;
          } else {
            _modules[row + r][col + c] = false;
          }
        }
      }
    };

    var getBestMaskPattern = function() {

      var minLostPoint = 0;
      var pattern = 0;

      for (var i = 0; i < 8; i += 1) {

        makeImpl(true, i);

        var lostPoint = QRUtil.getLostPoint(_this);

        if (i == 0 || minLostPoint > lostPoint) {
          minLostPoint = lostPoint;
          pattern = i;
        }
      }

      return pattern;
    };

    var setupTimingPattern = function() {

      for (var r = 8; r < _moduleCount - 8; r += 1) {
        if (_modules[r][6] != null) {
          continue;
        }
        _modules[r][6] = (r % 2 == 0);
      }

      for (var c = 8; c < _moduleCount - 8; c += 1) {
        if (_modules[6][c] != null) {
          continue;
        }
        _modules[6][c] = (c % 2 == 0);
      }
    };

    var setupPositionAdjustPattern = function() {

      var pos = QRUtil.getPatternPosition(_typeNumber);

      for (var i = 0; i < pos.length; i += 1) {

        for (var j = 0; j < pos.length; j += 1) {

          var row = pos[i];
          var col = pos[j];

          if (_modules[row][col] != null) {
            continue;
          }

          for (var r = -2; r <= 2; r += 1) {

            for (var c = -2; c <= 2; c += 1) {

              if (r == -2 || r == 2 || c == -2 || c == 2
                  || (r == 0 && c == 0) ) {
                _modules[row + r][col + c] = true;
              } else {
                _modules[row + r][col + c] = false;
              }
            }
          }
        }
      }
    };

    var setupTypeNumber = function(test) {

      var bits = QRUtil.getBCHTypeNumber(_typeNumber);

      for (var i = 0; i < 18; i += 1) {
        var mod = (!test && ( (bits >> i) & 1) == 1);
        _modules[Math.floor(i / 3)][i % 3 + _moduleCount - 8 - 3] = mod;
      }

      for (var i = 0; i < 18; i += 1) {
        var mod = (!test && ( (bits >> i) & 1) == 1);
        _modules[i % 3 + _moduleCount - 8 - 3][Math.floor(i / 3)] = mod;
      }
    };

    var setupTypeInfo = function(test, maskPattern) {

      var data = (_errorCorrectionLevel << 3) | maskPattern;
      var bits = QRUtil.getBCHTypeInfo(data);

      // vertical
      for (var i = 0; i < 15; i += 1) {

        var mod = (!test && ( (bits >> i) & 1) == 1);

        if (i < 6) {
          _modules[i][8] = mod;
        } else if (i < 8) {
          _modules[i + 1][8] = mod;
        } else {
          _modules[_moduleCount - 15 + i][8] = mod;
        }
      }

      // horizontal
      for (var i = 0; i < 15; i += 1) {

        var mod = (!test && ( (bits >> i) & 1) == 1);

        if (i < 8) {
          _modules[8][_moduleCount - i - 1] = mod;
        } else if (i < 9) {
          _modules[8][15 - i - 1 + 1] = mod;
        } else {
          _modules[8][15 - i - 1] = mod;
        }
      }

      // fixed module
      _modules[_moduleCount - 8][8] = (!test);
    };

    var mapData = function(data, maskPattern) {

      var inc = -1;
      var row = _moduleCount - 1;
      var bitIndex = 7;
      var byteIndex = 0;
      var maskFunc = QRUtil.getMaskFunction(maskPattern);

      for (var col = _moduleCount - 1; col > 0; col -= 2) {

        if (col == 6) col -= 1;

        while (true) {

          for (var c = 0; c < 2; c += 1) {

            if (_modules[row][col - c] == null) {

              var dark = false;

              if (byteIndex < data.length) {
                dark = ( ( (data[byteIndex] >>> bitIndex) & 1) == 1);
              }

              var mask = maskFunc(row, col - c);

              if (mask) {
                dark = !dark;
              }

              _modules[row][col - c] = dark;
              bitIndex -= 1;

              if (bitIndex == -1) {
                byteIndex += 1;
                bitIndex = 7;
              }
            }
          }

          row += inc;

          if (row < 0 || _moduleCount <= row) {
            row -= inc;
            inc = -inc;
            break;
          }
        }
      }
    };

    var createBytes = function(buffer, rsBlocks) {

      var offset = 0;

      var maxDcCount = 0;
      var maxEcCount = 0;

      var dcdata = new Array(rsBlocks.length);
      var ecdata = new Array(rsBlocks.length);

      for (var r = 0; r < rsBlocks.length; r += 1) {

        var dcCount = rsBlocks[r].dataCount;
        var ecCount = rsBlocks[r].totalCount - dcCount;

        maxDcCount = Math.max(maxDcCount, dcCount);
        maxEcCount = Math.max(maxEcCount, ecCount);

        dcdata[r] = new Array(dcCount);

        for (var i = 0; i < dcdata[r].length; i += 1) {
          dcdata[r][i] = 0xff & buffer.getBuffer()[i + offset];
        }
        offset += dcCount;

        var rsPoly = QRUtil.getErrorCorrectPolynomial(ecCount);
        var rawPoly = qrPolynomial(dcdata[r], rsPoly.getLength() - 1);

        var modPoly = rawPoly.mod(rsPoly);
        ecdata[r] = new Array(rsPoly.getLength() - 1);
        for (var i = 0; i < ecdata[r].length; i += 1) {
          var modIndex = i + modPoly.getLength() - ecdata[r].length;
          ecdata[r][i] = (modIndex >= 0)? modPoly.getAt(modIndex) : 0;
        }
      }

      var totalCodeCount = 0;
      for (var i = 0; i < rsBlocks.length; i += 1) {
        totalCodeCount += rsBlocks[i].totalCount;
      }

      var data = new Array(totalCodeCount);
      var index = 0;

      for (var i = 0; i < maxDcCount; i += 1) {
        for (var r = 0; r < rsBlocks.length; r += 1) {
          if (i < dcdata[r].length) {
            data[index] = dcdata[r][i];
            index += 1;
          }
        }
      }

      for (var i = 0; i < maxEcCount; i += 1) {
        for (var r = 0; r < rsBlocks.length; r += 1) {
          if (i < ecdata[r].length) {
            data[index] = ecdata[r][i];
            index += 1;
          }
        }
      }

      return data;
    };

    var createData = function(typeNumber, errorCorrectionLevel, dataList) {

      var rsBlocks = QRRSBlock.getRSBlocks(typeNumber, errorCorrectionLevel);

      var buffer = qrBitBuffer();

      for (var i = 0; i < dataList.length; i += 1) {
        var data = dataList[i];
        buffer.put(data.getMode(), 4);
        buffer.put(data.getLength(), QRUtil.getLengthInBits(data.getMode(), typeNumber) );
        data.write(buffer);
      }

      // calc num max data.
      var totalDataCount = 0;
      for (var i = 0; i < rsBlocks.length; i += 1) {
        totalDataCount += rsBlocks[i].dataCount;
      }

      if (buffer.getLengthInBits() > totalDataCount * 8) {
        throw 'code length overflow. ('
          + buffer.getLengthInBits()
          + '>'
          + totalDataCount * 8
          + ')';
      }

      // end code
      if (buffer.getLengthInBits() + 4 <= totalDataCount * 8) {
        buffer.put(0, 4);
      }

      // padding
      while (buffer.getLengthInBits() % 8 != 0) {
        buffer.putBit(false);
      }

      // padding
      while (true) {

        if (buffer.getLengthInBits() >= totalDataCount * 8) {
          break;
        }
        buffer.put(PAD0, 8);

        if (buffer.getLengthInBits() >= totalDataCount * 8) {
          break;
        }
        buffer.put(PAD1, 8);
      }

      return createBytes(buffer, rsBlocks);
    };

    _this.addData = function(data, mode) {

      mode = mode || 'Byte';

      var newData = null;

      switch(mode) {
      case 'Numeric' :
        newData = qrNumber(data);
        break;
      case 'Alphanumeric' :
        newData = qrAlphaNum(data);
        break;
      case 'Byte' :
        newData = qr8BitByte(data);
        break;
      case 'Kanji' :
        newData = qrKanji(data);
        break;
      default :
        throw 'mode:' + mode;
      }

      _dataList.push(newData);
      _dataCache = null;
    };

    _this.isDark = function(row, col) {
      if (row < 0 || _moduleCount <= row || col < 0 || _moduleCount <= col) {
        throw row + ',' + col;
      }
      return _modules[row][col];
    };

    _this.getModuleCount = function() {
      return _moduleCount;
    };

    _this.make = function() {
      if (_typeNumber < 1) {
        var typeNumber = 1;

        for (; typeNumber < 40; typeNumber++) {
          var rsBlocks = QRRSBlock.getRSBlocks(typeNumber, _errorCorrectionLevel);
          var buffer = qrBitBuffer();

          for (var i = 0; i < _dataList.length; i++) {
            var data = _dataList[i];
            buffer.put(data.getMode(), 4);
            buffer.put(data.getLength(), QRUtil.getLengthInBits(data.getMode(), typeNumber) );
            data.write(buffer);
          }

          var totalDataCount = 0;
          for (var i = 0; i < rsBlocks.length; i++) {
            totalDataCount += rsBlocks[i].dataCount;
          }

          if (buffer.getLengthInBits() <= totalDataCount * 8) {
            break;
          }
        }

        _typeNumber = typeNumber;
      }

      makeImpl(false, getBestMaskPattern() );
    };

    _this.createTableTag = function(cellSize, margin) {

      cellSize = cellSize || 2;
      margin = (typeof margin == 'undefined')? cellSize * 4 : margin;

      var qrHtml = '';

      qrHtml += '<table style="';
      qrHtml += ' border-width: 0px; border-style: none;';
      qrHtml += ' border-collapse: collapse;';
      qrHtml += ' padding: 0px; margin: ' + margin + 'px;';
      qrHtml += '">';
      qrHtml += '<tbody>';

      for (var r = 0; r < _this.getModuleCount(); r += 1) {

        qrHtml += '<tr>';

        for (var c = 0; c < _this.getModuleCount(); c += 1) {
          qrHtml += '<td style="';
          qrHtml += ' border-width: 0px; border-style: none;';
          qrHtml += ' border-collapse: collapse;';
          qrHtml += ' padding: 0px; margin: 0px;';
          qrHtml += ' width: ' + cellSize + 'px;';
          qrHtml += ' height: ' + cellSize + 'px;';
          qrHtml += ' background-color: ';
          qrHtml += _this.isDark(r, c)? '#000000' : '#ffffff';
          qrHtml += ';';
          qrHtml += '"/>';
        }

        qrHtml += '</tr>';
      }

      qrHtml += '</tbody>';
      qrHtml += '</table>';

      return qrHtml;
    };

    _this.createSvgTag = function(cellSize, margin, alt, title) {

      var opts = {};
      if (typeof arguments[0] == 'object') {
        // Called by options.
        opts = arguments[0];
        // overwrite cellSize and margin.
        cellSize = opts.cellSize;
        margin = opts.margin;
        alt = opts.alt;
        title = opts.title;
      }

      cellSize = cellSize || 2;
      margin = (typeof margin == 'undefined')? cellSize * 4 : margin;

      // Compose alt property surrogate
      alt = (typeof alt === 'string') ? {text: alt} : alt || {};
      alt.text = alt.text || null;
      alt.id = (alt.text) ? alt.id || 'qrcode-description' : null;

      // Compose title property surrogate
      title = (typeof title === 'string') ? {text: title} : title || {};
      title.text = title.text || null;
      title.id = (title.text) ? title.id || 'qrcode-title' : null;

      var size = _this.getModuleCount() * cellSize + margin * 2;
      var c, mc, r, mr, qrSvg='', rect;

      rect = 'l' + cellSize + ',0 0,' + cellSize +
        ' -' + cellSize + ',0 0,-' + cellSize + 'z ';

      qrSvg += '<svg version="1.1" xmlns="http://www.w3.org/2000/svg"';
      qrSvg += !opts.scalable ? ' width="' + size + 'px" height="' + size + 'px"' : '';
      qrSvg += ' viewBox="0 0 ' + size + ' ' + size + '" ';
      qrSvg += ' preserveAspectRatio="xMinYMin meet"';
      qrSvg += (title.text || alt.text) ? ' role="img" aria-labelledby="' +
          escapeXml([title.id, alt.id].join(' ').trim() ) + '"' : '';
      qrSvg += '>';
      qrSvg += (title.text) ? '<title id="' + escapeXml(title.id) + '">' +
          escapeXml(title.text) + '</title>' : '';
      qrSvg += (alt.text) ? '<description id="' + escapeXml(alt.id) + '">' +
          escapeXml(alt.text) + '</description>' : '';
      qrSvg += '<rect width="100%" height="100%" fill="white" cx="0" cy="0"/>';
      qrSvg += '<path d="';

      for (r = 0; r < _this.getModuleCount(); r += 1) {
        mr = r * cellSize + margin;
        for (c = 0; c < _this.getModuleCount(); c += 1) {
          if (_this.isDark(r, c) ) {
            mc = c*cellSize+margin;
            qrSvg += 'M' + mc + ',' + mr + rect;
          }
        }
      }

      qrSvg += '" stroke="transparent" fill="black"/>';
      qrSvg += '</svg>';

      return qrSvg;
    };

    _this.createDataURL = function(cellSize, margin) {

      cellSize = cellSize || 2;
      margin = (typeof margin == 'undefined')? cellSize * 4 : margin;

      var size = _this.getModuleCount() * cellSize + margin * 2;
      var min = margin;
      var max = size - margin;

      return createDataURL(size, size, function(x, y) {
        if (min <= x && x < max && min <= y && y < max) {
          var c = Math.floor( (x - min) / cellSize);
          var r = Math.floor( (y - min) / cellSize);
          return _this.isDark(r, c)? 0 : 1;
        } else {
          return 1;
        }
      } );
    };

    _this.createImgTag = function(cellSize, margin, alt) {

      cellSize = cellSize || 2;
      margin = (typeof margin == 'undefined')? cellSize * 4 : margin;

      var size = _this.getModuleCount() * cellSize + margin * 2;

      var img = '';
      img += '<img';
      img += '\u0020src="';
      img += _this.createDataURL(cellSize, margin);
      img += '"';
      img += '\u0020width="';
      img += size;
      img += '"';
      img += '\u0020height="';
      img += size;
      img += '"';
      if (alt) {
        img += '\u0020alt="';
        img += escapeXml(alt);
        img += '"';
      }
      img += '/>';

      return img;
    };

    var escapeXml = function(s) {
      var escaped = '';
      for (var i = 0; i < s.length; i += 1) {
        var c = s.charAt(i);
        switch(c) {
        case '<': escaped += '&lt;'; break;
        case '>': escaped += '&gt;'; break;
        case '&': escaped += '&amp;'; break;
        case '"': escaped += '&quot;'; break;
        default : escaped += c; break;
        }
      }
      return escaped;
    };

    var _createHalfASCII = function(margin) {
      var cellSize = 1;
      margin = (typeof margin == 'undefined')? cellSize * 2 : margin;

      var size = _this.getModuleCount() * cellSize + margin * 2;
      var min = margin;
      var max = size - margin;

      var y, x, r1, r2, p;

      var blocks = {
        '██': '█',
        '█ ': '▀',
        ' █': '▄',
        '  ': ' '
      };

      var blocksLastLineNoMargin = {
        '██': '▀',
        '█ ': '▀',
        ' █': ' ',
        '  ': ' '
      };

      var ascii = '';
      for (y = 0; y < size; y += 2) {
        r1 = Math.floor((y - min) / cellSize);
        r2 = Math.floor((y + 1 - min) / cellSize);
        for (x = 0; x < size; x += 1) {
          p = '█';

          if (min <= x && x < max && min <= y && y < max && _this.isDark(r1, Math.floor((x - min) / cellSize))) {
            p = ' ';
          }

          if (min <= x && x < max && min <= y+1 && y+1 < max && _this.isDark(r2, Math.floor((x - min) / cellSize))) {
            p += ' ';
          }
          else {
            p += '█';
          }

          // Output 2 characters per pixel, to create full square. 1 character per pixels gives only half width of square.
          ascii += (margin < 1 && y+1 >= max) ? blocksLastLineNoMargin[p] : blocks[p];
        }

        ascii += '\n';
      }

      if (size % 2 && margin > 0) {
        return ascii.substring(0, ascii.length - size - 1) + Array(size+1).join('▀');
      }

      return ascii.substring(0, ascii.length-1);
    };

    _this.createASCII = function(cellSize, margin) {
      cellSize = cellSize || 1;

      if (cellSize < 2) {
        return _createHalfASCII(margin);
      }

      cellSize -= 1;
      margin = (typeof margin == 'undefined')? cellSize * 2 : margin;

      var size = _this.getModuleCount() * cellSize + margin * 2;
      var min = margin;
      var max = size - margin;

      var y, x, r, p;

      var white = Array(cellSize+1).join('██');
      var black = Array(cellSize+1).join('  ');

      var ascii = '';
      var line = '';
      for (y = 0; y < size; y += 1) {
        r = Math.floor( (y - min) / cellSize);
        line = '';
        for (x = 0; x < size; x += 1) {
          p = 1;

          if (min <= x && x < max && min <= y && y < max && _this.isDark(r, Math.floor((x - min) / cellSize))) {
            p = 0;
          }

          // Output 2 characters per pixel, to create full square. 1 character per pixels gives only half width of square.
          line += p ? white : black;
        }

        for (r = 0; r < cellSize; r += 1) {
          ascii += line + '\n';
        }
      }

      return ascii.substring(0, ascii.length-1);
    };

    _this.renderTo2dContext = function(context, cellSize) {
      cellSize = cellSize || 2;
      var length = _this.getModuleCount();
      for (var row = 0; row < length; row++) {
        for (var col = 0; col < length; col++) {
          context.fillStyle = _this.isDark(row, col) ? 'black' : 'white';
          context.fillRect(row * cellSize, col * cellSize, cellSize, cellSize);
        }
      }
    }

    return _this;
  };

  //---------------------------------------------------------------------
  // qrcode.stringToBytes
  //---------------------------------------------------------------------

  qrcode.stringToBytesFuncs = {
    'default' : function(s) {
      var bytes = [];
      for (var i = 0; i < s.length; i += 1) {
        var c = s.charCodeAt(i);
        bytes.push(c & 0xff);
      }
      return bytes;
    }
  };

  qrcode.stringToBytes = qrcode.stringToBytesFuncs['default'];

  //---------------------------------------------------------------------
  // qrcode.createStringToBytes
  //---------------------------------------------------------------------

  /**
   * @param unicodeData base64 string of byte array.
   * [16bit Unicode],[16bit Bytes], ...
   * @param numChars
   */
  qrcode.createStringToBytes = function(unicodeData, numChars) {

    // create conversion map.

    var unicodeMap = function() {

      var bin = base64DecodeInputStream(unicodeData);
      var read = function() {
        var b = bin.read();
        if (b == -1) throw 'eof';
        return b;
      };

      var count = 0;
      var unicodeMap = {};
      while (true) {
        var b0 = bin.read();
        if (b0 == -1) break;
        var b1 = read();
        var b2 = read();
        var b3 = read();
        var k = String.fromCharCode( (b0 << 8) | b1);
        var v = (b2 << 8) | b3;
        unicodeMap[k] = v;
        count += 1;
      }
      if (count != numChars) {
        throw count + ' != ' + numChars;
      }

      return unicodeMap;
    }();

    var unknownChar = '?'.charCodeAt(0);

    return function(s) {
      var bytes = [];
      for (var i = 0; i < s.length; i += 1) {
        var c = s.charCodeAt(i);
        if (c < 128) {
          bytes.push(c);
        } else {
          var b = unicodeMap[s.charAt(i)];
          if (typeof b == 'number') {
            if ( (b & 0xff) == b) {
              // 1byte
              bytes.push(b);
            } else {
              // 2bytes
              bytes.push(b >>> 8);
              bytes.push(b & 0xff);
            }
          } else {
            bytes.push(unknownChar);
          }
        }
      }
      return bytes;
    };
  };

  //---------------------------------------------------------------------
  // QRMode
  //---------------------------------------------------------------------

  var QRMode = {
    MODE_NUMBER :    1 << 0,
    MODE_ALPHA_NUM : 1 << 1,
    MODE_8BIT_BYTE : 1 << 2,
    MODE_KANJI :     1 << 3
  };

  //---------------------------------------------------------------------
  // QRErrorCorrectionLevel
  //---------------------------------------------------------------------

  var QRErrorCorrectionLevel = {
    L : 1,
    M : 0,
    Q : 3,
    H : 2
  };

  //---------------------------------------------------------------------
  // QRMaskPattern
  //---------------------------------------------------------------------

  var QRMaskPattern = {
    PATTERN000 : 0,
    PATTERN001 : 1,
    PATTERN010 : 2,
    PATTERN011 : 3,
    PATTERN100 : 4,
    PATTERN101 : 5,
    PATTERN110 : 6,
    PATTERN111 : 7
  };

  //---------------------------------------------------------------------
  // QRUtil
  //---------------------------------------------------------------------

  var QRUtil = function() {

    var PATTERN_POSITION_TABLE = [
      [],
      [6, 18],
      [6, 22],
      [6, 26],
      [6, 30],
      [6, 34],
      [6, 22, 38],
      [6, 24, 42],
      [6, 26, 46],
      [6, 28, 50],
      [6, 30, 54],
      [6, 32, 58],
      [6, 34, 62],
      [6, 26, 46, 66],
      [6, 26, 48, 70],
      [6, 26, 50, 74],
      [6, 30, 54, 78],
      [6, 30, 56, 82],
      [6, 30, 58, 86],
      [6, 34, 62, 90],
      [6, 28, 50, 72, 94],
      [6, 26, 50, 74, 98],
      [6, 30, 54, 78, 102],
      [6, 28, 54, 80, 106],
      [6, 32, 58, 84, 110],
      [6, 30, 58, 86, 114],
      [6, 34, 62, 90, 118],
      [6, 26, 50, 74, 98, 122],
      [6, 30, 54, 78, 102, 126],
      [6, 26, 52, 78, 104, 130],
      [6, 30, 56, 82, 108, 134],
      [6, 34, 60, 86, 112, 138],
      [6, 30, 58, 86, 114, 142],
      [6, 34, 62, 90, 118, 146],
      [6, 30, 54, 78, 102, 126, 150],
      [6, 24, 50, 76, 102, 128, 154],
      [6, 28, 54, 80, 106, 132, 158],
      [6, 32, 58, 84, 110, 136, 162],
      [6, 26, 54, 82, 110, 138, 166],
      [6, 30, 58, 86, 114, 142, 170]
    ];
    var G15 = (1 << 10) | (1 << 8) | (1 << 5) | (1 << 4) | (1 << 2) | (1 << 1) | (1 << 0);
    var G18 = (1 << 12) | (1 << 11) | (1 << 10) | (1 << 9) | (1 << 8) | (1 << 5) | (1 << 2) | (1 << 0);
    var G15_MASK = (1 << 14) | (1 << 12) | (1 << 10) | (1 << 4) | (1 << 1);

    var _this = {};

    var getBCHDigit = function(data) {
      var digit = 0;
      while (data != 0) {
        digit += 1;
        data >>>= 1;
      }
      return digit;
    };

    _this.getBCHTypeInfo = function(data) {
      var d = data << 10;
      while (getBCHDigit(d) - getBCHDigit(G15) >= 0) {
        d ^= (G15 << (getBCHDigit(d) - getBCHDigit(G15) ) );
      }
      return ( (data << 10) | d) ^ G15_MASK;
    };

    _this.getBCHTypeNumber = function(data) {
      var d = data << 12;
      while (getBCHDigit(d) - getBCHDigit(G18) >= 0) {
        d ^= (G18 << (getBCHDigit(d) - getBCHDigit(G18) ) );
      }
      return (data << 12) | d;
    };

    _this.getPatternPosition = function(typeNumber) {
      return PATTERN_POSITION_TABLE[typeNumber - 1];
    };

    _this.getMaskFunction = function(maskPattern) {

      switch (maskPattern) {

      case QRMaskPattern.PATTERN000 :
        return function(i, j) { return (i + j) % 2 == 0; };
      case QRMaskPattern.PATTERN001 :
        return function(i, j) { return i % 2 == 0; };
      case QRMaskPattern.PATTERN010 :
        return function(i, j) { return j % 3 == 0; };
      case QRMaskPattern.PATTERN011 :
        return function(i, j) { return (i + j) % 3 == 0; };
      case QRMaskPattern.PATTERN100 :
        return function(i, j) { return (Math.floor(i / 2) + Math.floor(j / 3) ) % 2 == 0; };
      case QRMaskPattern.PATTERN101 :
        return function(i, j) { return (i * j) % 2 + (i * j) % 3 == 0; };
      case QRMaskPattern.PATTERN110 :
        return function(i, j) { return ( (i * j) % 2 + (i * j) % 3) % 2 == 0; };
      case QRMaskPattern.PATTERN111 :
        return function(i, j) { return ( (i * j) % 3 + (i + j) % 2) % 2 == 0; };

      default :
        throw 'bad maskPattern:' + maskPattern;
      }
    };

    _this.getErrorCorrectPolynomial = function(errorCorrectLength) {
      var a = qrPolynomial([1], 0);
      for (var i = 0; i < errorCorrectLength; i += 1) {
        a = a.multiply(qrPolynomial([1, QRMath.gexp(i)], 0) );
      }
      return a;
    };

    _this.getLengthInBits = function(mode, type) {

      if (1 <= type && type < 10) {

        // 1 - 9

        switch(mode) {
        case QRMode.MODE_NUMBER    : return 10;
        case QRMode.MODE_ALPHA_NUM : return 9;
        case QRMode.MODE_8BIT_BYTE : return 8;
        case QRMode.MODE_KANJI     : return 8;
        default :
          throw 'mode:' + mode;
        }

      } else if (type < 27) {

        // 10 - 26

        switch(mode) {
        case QRMode.MODE_NUMBER    : return 12;
        case QRMode.MODE_ALPHA_NUM : return 11;
        case QRMode.MODE_8BIT_BYTE : return 16;
        case QRMode.MODE_KANJI     : return 10;
        default :
          throw 'mode:' + mode;
        }

      } else if (type < 41) {

        // 27 - 40

        switch(mode) {
        case QRMode.MODE_NUMBER    : return 14;
        case QRMode.MODE_ALPHA_NUM : return 13;
        case QRMode.MODE_8BIT_BYTE : return 16;
        case QRMode.MODE_KANJI     : return 12;
        default :
          throw 'mode:' + mode;
        }

      } else {
        throw 'type:' + type;
      }
    };

    _this.getLostPoint = function(qrcode) {

      var moduleCount = qrcode.getModuleCount();

      var lostPoint = 0;

      // LEVEL1

      for (var row = 0; row < moduleCount; row += 1) {
        for (var col = 0; col < moduleCount; col += 1) {

          var sameCount = 0;
          var dark = qrcode.isDark(row, col);

          for (var r = -1; r <= 1; r += 1) {

            if (row + r < 0 || moduleCount <= row + r) {
              continue;
            }

            for (var c = -1; c <= 1; c += 1) {

              if (col + c < 0 || moduleCount <= col + c) {
                continue;
              }

              if (r == 0 && c == 0) {
                continue;
              }

              if (dark == qrcode.isDark(row + r, col + c) ) {
                sameCount += 1;
              }
            }
          }

          if (sameCount > 5) {
            lostPoint += (3 + sameCount - 5);
          }
        }
      };

      // LEVEL2

      for (var row = 0; row < moduleCount - 1; row += 1) {
        for (var col = 0; col < moduleCount - 1; col += 1) {
          var count = 0;
          if (qrcode.isDark(row, col) ) count += 1;
          if (qrcode.isDark(row + 1, col) ) count += 1;
          if (qrcode.isDark(row, col + 1) ) count += 1;
          if (qrcode.isDark(row + 1, col + 1) ) count += 1;
          if (count == 0 || count == 4) {
            lostPoint += 3;
          }
        }
      }

      // LEVEL3

      for (var row = 0; row < moduleCount; row += 1) {
        for (var col = 0; col < moduleCount - 6; col += 1) {
          if (qrcode.isDark(row, col)
              && !qrcode.isDark(row, col + 1)
              &&  qrcode.isDark(row, col + 2)
              &&  qrcode.isDark(row, col + 3)
              &&  qrcode.isDark(row, col + 4)
              && !qrcode.isDark(row, col + 5)
              &&  qrcode.isDark(row, col + 6) ) {
            lostPoint += 40;
          }
        }
      }

      for (var col = 0; col < moduleCount; col += 1) {
        for (var row = 0; row < moduleCount - 6; row += 1) {
          if (qrcode.isDark(row, col)
              && !qrcode.isDark(row + 1, col)
              &&  qrcode.isDark(row + 2, col)
              &&  qrcode.isDark(row + 3, col)
              &&  qrcode.isDark(row + 4, col)
              && !qrcode.isDark(row + 5, col)
              &&  qrcode.isDark(row + 6, col) ) {
            lostPoint += 40;
          }
        }
      }

      // LEVEL4

      var darkCount = 0;

      for (var col = 0; col < moduleCount; col += 1) {
        for (var row = 0; row < moduleCount; row += 1) {
          if (qrcode.isDark(row, col) ) {
            darkCount += 1;
          }
        }
      }

      var ratio = Math.abs(100 * darkCount / moduleCount / moduleCount - 50) / 5;
      lostPoint += ratio * 10;

      return lostPoint;
    };

    return _this;
  }();

  //---------------------------------------------------------------------
  // QRMath
  //---------------------------------------------------------------------

  var QRMath = function() {

    var EXP_TABLE = new Array(256);
    var LOG_TABLE = new Array(256);

    // initialize tables
    for (var i = 0; i < 8; i += 1) {
      EXP_TABLE[i] = 1 << i;
    }
    for (var i = 8; i < 256; i += 1) {
      EXP_TABLE[i] = EXP_TABLE[i - 4]
        ^ EXP_TABLE[i - 5]
        ^ EXP_TABLE[i - 6]
        ^ EXP_TABLE[i - 8];
    }
    for (var i = 0; i < 255; i += 1) {
      LOG_TABLE[EXP_TABLE[i] ] = i;
    }

    var _this = {};

    _this.glog = function(n) {

      if (n < 1) {
        throw 'glog(' + n + ')';
      }

      return LOG_TABLE[n];
    };

    _this.gexp = function(n) {

      while (n < 0) {
        n += 255;
      }

      while (n >= 256) {
        n -= 255;
      }

      return EXP_TABLE[n];
    };

    return _this;
  }();

  //---------------------------------------------------------------------
  // qrPolynomial
  //---------------------------------------------------------------------

  function qrPolynomial(num, shift) {

    if (typeof num.length == 'undefined') {
      throw num.length + '/' + shift;
    }

    var _num = function() {
      var offset = 0;
      while (offset < num.length && num[offset] == 0) {
        offset += 1;
      }
      var _num = new Array(num.length - offset + shift);
      for (var i = 0; i < num.length - offset; i += 1) {
        _num[i] = num[i + offset];
      }
      return _num;
    }();

    var _this = {};

    _this.getAt = function(index) {
      return _num[index];
    };

    _this.getLength = function() {
      return _num.length;
    };

    _this.multiply = function(e) {

      var num = new Array(_this.getLength() + e.getLength() - 1);

      for (var i = 0; i < _this.getLength(); i += 1) {
        for (var j = 0; j < e.getLength(); j += 1) {
          num[i + j] ^= QRMath.gexp(QRMath.glog(_this.getAt(i) ) + QRMath.glog(e.getAt(j) ) );
        }
      }

      return qrPolynomial(num, 0);
    };

    _this.mod = function(e) {

      if (_this.getLength() - e.getLength() < 0) {
        return _this;
      }

      var ratio = QRMath.glog(_this.getAt(0) ) - QRMath.glog(e.getAt(0) );

      var num = new Array(_this.getLength() );
      for (var i = 0; i < _this.getLength(); i += 1) {
        num[i] = _this.getAt(i);
      }

      for (var i = 0; i < e.getLength(); i += 1) {
        num[i] ^= QRMath.gexp(QRMath.glog(e.getAt(i) ) + ratio);
      }

      // recursive call
      return qrPolynomial(num, 0).mod(e);
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // QRRSBlock
  //---------------------------------------------------------------------

  var QRRSBlock = function() {

    var RS_BLOCK_TABLE = [

      // L
      // M
      // Q
      // H

      // 1
      [1, 26, 19],
      [1, 26, 16],
      [1, 26, 13],
      [1, 26, 9],

      // 2
      [1, 44, 34],
      [1, 44, 28],
      [1, 44, 22],
      [1, 44, 16],

      // 3
      [1, 70, 55],
      [1, 70, 44],
      [2, 35, 17],
      [2, 35, 13],

      // 4
      [1, 100, 80],
      [2, 50, 32],
      [2, 50, 24],
      [4, 25, 9],

      // 5
      [1, 134, 108],
      [2, 67, 43],
      [2, 33, 15, 2, 34, 16],
      [2, 33, 11, 2, 34, 12],

      // 6
      [2, 86, 68],
      [4, 43, 27],
      [4, 43, 19],
      [4, 43, 15],

      // 7
      [2, 98, 78],
      [4, 49, 31],
      [2, 32, 14, 4, 33, 15],
      [4, 39, 13, 1, 40, 14],

      // 8
      [2, 121, 97],
      [2, 60, 38, 2, 61, 39],
      [4, 40, 18, 2, 41, 19],
      [4, 40, 14, 2, 41, 15],

      // 9
      [2, 146, 116],
      [3, 58, 36, 2, 59, 37],
      [4, 36, 16, 4, 37, 17],
      [4, 36, 12, 4, 37, 13],

      // 10
      [2, 86, 68, 2, 87, 69],
      [4, 69, 43, 1, 70, 44],
      [6, 43, 19, 2, 44, 20],
      [6, 43, 15, 2, 44, 16],

      // 11
      [4, 101, 81],
      [1, 80, 50, 4, 81, 51],
      [4, 50, 22, 4, 51, 23],
      [3, 36, 12, 8, 37, 13],

      // 12
      [2, 116, 92, 2, 117, 93],
      [6, 58, 36, 2, 59, 37],
      [4, 46, 20, 6, 47, 21],
      [7, 42, 14, 4, 43, 15],

      // 13
      [4, 133, 107],
      [8, 59, 37, 1, 60, 38],
      [8, 44, 20, 4, 45, 21],
      [12, 33, 11, 4, 34, 12],

      // 14
      [3, 145, 115, 1, 146, 116],
      [4, 64, 40, 5, 65, 41],
      [11, 36, 16, 5, 37, 17],
      [11, 36, 12, 5, 37, 13],

      // 15
      [5, 109, 87, 1, 110, 88],
      [5, 65, 41, 5, 66, 42],
      [5, 54, 24, 7, 55, 25],
      [11, 36, 12, 7, 37, 13],

      // 16
      [5, 122, 98, 1, 123, 99],
      [7, 73, 45, 3, 74, 46],
      [15, 43, 19, 2, 44, 20],
      [3, 45, 15, 13, 46, 16],

      // 17
      [1, 135, 107, 5, 136, 108],
      [10, 74, 46, 1, 75, 47],
      [1, 50, 22, 15, 51, 23],
      [2, 42, 14, 17, 43, 15],

      // 18
      [5, 150, 120, 1, 151, 121],
      [9, 69, 43, 4, 70, 44],
      [17, 50, 22, 1, 51, 23],
      [2, 42, 14, 19, 43, 15],

      // 19
      [3, 141, 113, 4, 142, 114],
      [3, 70, 44, 11, 71, 45],
      [17, 47, 21, 4, 48, 22],
      [9, 39, 13, 16, 40, 14],

      // 20
      [3, 135, 107, 5, 136, 108],
      [3, 67, 41, 13, 68, 42],
      [15, 54, 24, 5, 55, 25],
      [15, 43, 15, 10, 44, 16],

      // 21
      [4, 144, 116, 4, 145, 117],
      [17, 68, 42],
      [17, 50, 22, 6, 51, 23],
      [19, 46, 16, 6, 47, 17],

      // 22
      [2, 139, 111, 7, 140, 112],
      [17, 74, 46],
      [7, 54, 24, 16, 55, 25],
      [34, 37, 13],

      // 23
      [4, 151, 121, 5, 152, 122],
      [4, 75, 47, 14, 76, 48],
      [11, 54, 24, 14, 55, 25],
      [16, 45, 15, 14, 46, 16],

      // 24
      [6, 147, 117, 4, 148, 118],
      [6, 73, 45, 14, 74, 46],
      [11, 54, 24, 16, 55, 25],
      [30, 46, 16, 2, 47, 17],

      // 25
      [8, 132, 106, 4, 133, 107],
      [8, 75, 47, 13, 76, 48],
      [7, 54, 24, 22, 55, 25],
      [22, 45, 15, 13, 46, 16],

      // 26
      [10, 142, 114, 2, 143, 115],
      [19, 74, 46, 4, 75, 47],
      [28, 50, 22, 6, 51, 23],
      [33, 46, 16, 4, 47, 17],

      // 27
      [8, 152, 122, 4, 153, 123],
      [22, 73, 45, 3, 74, 46],
      [8, 53, 23, 26, 54, 24],
      [12, 45, 15, 28, 46, 16],

      // 28
      [3, 147, 117, 10, 148, 118],
      [3, 73, 45, 23, 74, 46],
      [4, 54, 24, 31, 55, 25],
      [11, 45, 15, 31, 46, 16],

      // 29
      [7, 146, 116, 7, 147, 117],
      [21, 73, 45, 7, 74, 46],
      [1, 53, 23, 37, 54, 24],
      [19, 45, 15, 26, 46, 16],

      // 30
      [5, 145, 115, 10, 146, 116],
      [19, 75, 47, 10, 76, 48],
      [15, 54, 24, 25, 55, 25],
      [23, 45, 15, 25, 46, 16],

      // 31
      [13, 145, 115, 3, 146, 116],
      [2, 74, 46, 29, 75, 47],
      [42, 54, 24, 1, 55, 25],
      [23, 45, 15, 28, 46, 16],

      // 32
      [17, 145, 115],
      [10, 74, 46, 23, 75, 47],
      [10, 54, 24, 35, 55, 25],
      [19, 45, 15, 35, 46, 16],

      // 33
      [17, 145, 115, 1, 146, 116],
      [14, 74, 46, 21, 75, 47],
      [29, 54, 24, 19, 55, 25],
      [11, 45, 15, 46, 46, 16],

      // 34
      [13, 145, 115, 6, 146, 116],
      [14, 74, 46, 23, 75, 47],
      [44, 54, 24, 7, 55, 25],
      [59, 46, 16, 1, 47, 17],

      // 35
      [12, 151, 121, 7, 152, 122],
      [12, 75, 47, 26, 76, 48],
      [39, 54, 24, 14, 55, 25],
      [22, 45, 15, 41, 46, 16],

      // 36
      [6, 151, 121, 14, 152, 122],
      [6, 75, 47, 34, 76, 48],
      [46, 54, 24, 10, 55, 25],
      [2, 45, 15, 64, 46, 16],

      // 37
      [17, 152, 122, 4, 153, 123],
      [29, 74, 46, 14, 75, 47],
      [49, 54, 24, 10, 55, 25],
      [24, 45, 15, 46, 46, 16],

      // 38
      [4, 152, 122, 18, 153, 123],
      [13, 74, 46, 32, 75, 47],
      [48, 54, 24, 14, 55, 25],
      [42, 45, 15, 32, 46, 16],

      // 39
      [20, 147, 117, 4, 148, 118],
      [40, 75, 47, 7, 76, 48],
      [43, 54, 24, 22, 55, 25],
      [10, 45, 15, 67, 46, 16],

      // 40
      [19, 148, 118, 6, 149, 119],
      [18, 75, 47, 31, 76, 48],
      [34, 54, 24, 34, 55, 25],
      [20, 45, 15, 61, 46, 16]
    ];

    var qrRSBlock = function(totalCount, dataCount) {
      var _this = {};
      _this.totalCount = totalCount;
      _this.dataCount = dataCount;
      return _this;
    };

    var _this = {};

    var getRsBlockTable = function(typeNumber, errorCorrectionLevel) {

      switch(errorCorrectionLevel) {
      case QRErrorCorrectionLevel.L :
        return RS_BLOCK_TABLE[(typeNumber - 1) * 4 + 0];
      case QRErrorCorrectionLevel.M :
        return RS_BLOCK_TABLE[(typeNumber - 1) * 4 + 1];
      case QRErrorCorrectionLevel.Q :
        return RS_BLOCK_TABLE[(typeNumber - 1) * 4 + 2];
      case QRErrorCorrectionLevel.H :
        return RS_BLOCK_TABLE[(typeNumber - 1) * 4 + 3];
      default :
        return undefined;
      }
    };

    _this.getRSBlocks = function(typeNumber, errorCorrectionLevel) {

      var rsBlock = getRsBlockTable(typeNumber, errorCorrectionLevel);

      if (typeof rsBlock == 'undefined') {
        throw 'bad rs block @ typeNumber:' + typeNumber +
            '/errorCorrectionLevel:' + errorCorrectionLevel;
      }

      var length = rsBlock.length / 3;

      var list = [];

      for (var i = 0; i < length; i += 1) {

        var count = rsBlock[i * 3 + 0];
        var totalCount = rsBlock[i * 3 + 1];
        var dataCount = rsBlock[i * 3 + 2];

        for (var j = 0; j < count; j += 1) {
          list.push(qrRSBlock(totalCount, dataCount) );
        }
      }

      return list;
    };

    return _this;
  }();

  //---------------------------------------------------------------------
  // qrBitBuffer
  //---------------------------------------------------------------------

  var qrBitBuffer = function() {

    var _buffer = [];
    var _length = 0;

    var _this = {};

    _this.getBuffer = function() {
      return _buffer;
    };

    _this.getAt = function(index) {
      var bufIndex = Math.floor(index / 8);
      return ( (_buffer[bufIndex] >>> (7 - index % 8) ) & 1) == 1;
    };

    _this.put = function(num, length) {
      for (var i = 0; i < length; i += 1) {
        _this.putBit( ( (num >>> (length - i - 1) ) & 1) == 1);
      }
    };

    _this.getLengthInBits = function() {
      return _length;
    };

    _this.putBit = function(bit) {

      var bufIndex = Math.floor(_length / 8);
      if (_buffer.length <= bufIndex) {
        _buffer.push(0);
      }

      if (bit) {
        _buffer[bufIndex] |= (0x80 >>> (_length % 8) );
      }

      _length += 1;
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // qrNumber
  //---------------------------------------------------------------------

  var qrNumber = function(data) {

    var _mode = QRMode.MODE_NUMBER;
    var _data = data;

    var _this = {};

    _this.getMode = function() {
      return _mode;
    };

    _this.getLength = function(buffer) {
      return _data.length;
    };

    _this.write = function(buffer) {

      var data = _data;

      var i = 0;

      while (i + 2 < data.length) {
        buffer.put(strToNum(data.substring(i, i + 3) ), 10);
        i += 3;
      }

      if (i < data.length) {
        if (data.length - i == 1) {
          buffer.put(strToNum(data.substring(i, i + 1) ), 4);
        } else if (data.length - i == 2) {
          buffer.put(strToNum(data.substring(i, i + 2) ), 7);
        }
      }
    };

    var strToNum = function(s) {
      var num = 0;
      for (var i = 0; i < s.length; i += 1) {
        num = num * 10 + chatToNum(s.charAt(i) );
      }
      return num;
    };

    var chatToNum = function(c) {
      if ('0' <= c && c <= '9') {
        return c.charCodeAt(0) - '0'.charCodeAt(0);
      }
      throw 'illegal char :' + c;
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // qrAlphaNum
  //---------------------------------------------------------------------

  var qrAlphaNum = function(data) {

    var _mode = QRMode.MODE_ALPHA_NUM;
    var _data = data;

    var _this = {};

    _this.getMode = function() {
      return _mode;
    };

    _this.getLength = function(buffer) {
      return _data.length;
    };

    _this.write = function(buffer) {

      var s = _data;

      var i = 0;

      while (i + 1 < s.length) {
        buffer.put(
          getCode(s.charAt(i) ) * 45 +
          getCode(s.charAt(i + 1) ), 11);
        i += 2;
      }

      if (i < s.length) {
        buffer.put(getCode(s.charAt(i) ), 6);
      }
    };

    var getCode = function(c) {

      if ('0' <= c && c <= '9') {
        return c.charCodeAt(0) - '0'.charCodeAt(0);
      } else if ('A' <= c && c <= 'Z') {
        return c.charCodeAt(0) - 'A'.charCodeAt(0) + 10;
      } else {
        switch (c) {
        case ' ' : return 36;
        case '$' : return 37;
        case '%' : return 38;
        case '*' : return 39;
        case '+' : return 40;
        case '-' : return 41;
        case '.' : return 42;
        case '/' : return 43;
        case ':' : return 44;
        default :
          throw 'illegal char :' + c;
        }
      }
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // qr8BitByte
  //---------------------------------------------------------------------

  var qr8BitByte = function(data) {

    var _mode = QRMode.MODE_8BIT_BYTE;
    var _data = data;
    var _bytes = qrcode.stringToBytes(data);

    var _this = {};

    _this.getMode = function() {
      return _mode;
    };

    _this.getLength = function(buffer) {
      return _bytes.length;
    };

    _this.write = function(buffer) {
      for (var i = 0; i < _bytes.length; i += 1) {
        buffer.put(_bytes[i], 8);
      }
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // qrKanji
  //---------------------------------------------------------------------

  var qrKanji = function(data) {

    var _mode = QRMode.MODE_KANJI;
    var _data = data;

    var stringToBytes = qrcode.stringToBytesFuncs['SJIS'];
    if (!stringToBytes) {
      throw 'sjis not supported.';
    }
    !function(c, code) {
      // self test for sjis support.
      var test = stringToBytes(c);
      if (test.length != 2 || ( (test[0] << 8) | test[1]) != code) {
        throw 'sjis not supported.';
      }
    }('\u53cb', 0x9746);

    var _bytes = stringToBytes(data);

    var _this = {};

    _this.getMode = function() {
      return _mode;
    };

    _this.getLength = function(buffer) {
      return ~~(_bytes.length / 2);
    };

    _this.write = function(buffer) {

      var data = _bytes;

      var i = 0;

      while (i + 1 < data.length) {

        var c = ( (0xff & data[i]) << 8) | (0xff & data[i + 1]);

        if (0x8140 <= c && c <= 0x9FFC) {
          c -= 0x8140;
        } else if (0xE040 <= c && c <= 0xEBBF) {
          c -= 0xC140;
        } else {
          throw 'illegal char at ' + (i + 1) + '/' + c;
        }

        c = ( (c >>> 8) & 0xff) * 0xC0 + (c & 0xff);

        buffer.put(c, 13);

        i += 2;
      }

      if (i < data.length) {
        throw 'illegal char at ' + (i + 1);
      }
    };

    return _this;
  };

  //=====================================================================
  // GIF Support etc.
  //

  //---------------------------------------------------------------------
  // byteArrayOutputStream
  //---------------------------------------------------------------------

  var byteArrayOutputStream = function() {

    var _bytes = [];

    var _this = {};

    _this.writeByte = function(b) {
      _bytes.push(b & 0xff);
    };

    _this.writeShort = function(i) {
      _this.writeByte(i);
      _this.writeByte(i >>> 8);
    };

    _this.writeBytes = function(b, off, len) {
      off = off || 0;
      len = len || b.length;
      for (var i = 0; i < len; i += 1) {
        _this.writeByte(b[i + off]);
      }
    };

    _this.writeString = function(s) {
      for (var i = 0; i < s.length; i += 1) {
        _this.writeByte(s.charCodeAt(i) );
      }
    };

    _this.toByteArray = function() {
      return _bytes;
    };

    _this.toString = function() {
      var s = '';
      s += '[';
      for (var i = 0; i < _bytes.length; i += 1) {
        if (i > 0) {
          s += ',';
        }
        s += _bytes[i];
      }
      s += ']';
      return s;
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // base64EncodeOutputStream
  //---------------------------------------------------------------------

  var base64EncodeOutputStream = function() {

    var _buffer = 0;
    var _buflen = 0;
    var _length = 0;
    var _base64 = '';

    var _this = {};

    var writeEncoded = function(b) {
      _base64 += String.fromCharCode(encode(b & 0x3f) );
    };

    var encode = function(n) {
      if (n < 0) {
        // error.
      } else if (n < 26) {
        return 0x41 + n;
      } else if (n < 52) {
        return 0x61 + (n - 26);
      } else if (n < 62) {
        return 0x30 + (n - 52);
      } else if (n == 62) {
        return 0x2b;
      } else if (n == 63) {
        return 0x2f;
      }
      throw 'n:' + n;
    };

    _this.writeByte = function(n) {

      _buffer = (_buffer << 8) | (n & 0xff);
      _buflen += 8;
      _length += 1;

      while (_buflen >= 6) {
        writeEncoded(_buffer >>> (_buflen - 6) );
        _buflen -= 6;
      }
    };

    _this.flush = function() {

      if (_buflen > 0) {
        writeEncoded(_buffer << (6 - _buflen) );
        _buffer = 0;
        _buflen = 0;
      }

      if (_length % 3 != 0) {
        // padding
        var padlen = 3 - _length % 3;
        for (var i = 0; i < padlen; i += 1) {
          _base64 += '=';
        }
      }
    };

    _this.toString = function() {
      return _base64;
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // base64DecodeInputStream
  //---------------------------------------------------------------------

  var base64DecodeInputStream = function(str) {

    var _str = str;
    var _pos = 0;
    var _buffer = 0;
    var _buflen = 0;

    var _this = {};

    _this.read = function() {

      while (_buflen < 8) {

        if (_pos >= _str.length) {
          if (_buflen == 0) {
            return -1;
          }
          throw 'unexpected end of file./' + _buflen;
        }

        var c = _str.charAt(_pos);
        _pos += 1;

        if (c == '=') {
          _buflen = 0;
          return -1;
        } else if (c.match(/^\s$/) ) {
          // ignore if whitespace.
          continue;
        }

        _buffer = (_buffer << 6) | decode(c.charCodeAt(0) );
        _buflen += 6;
      }

      var n = (_buffer >>> (_buflen - 8) ) & 0xff;
      _buflen -= 8;
      return n;
    };

    var decode = function(c) {
      if (0x41 <= c && c <= 0x5a) {
        return c - 0x41;
      } else if (0x61 <= c && c <= 0x7a) {
        return c - 0x61 + 26;
      } else if (0x30 <= c && c <= 0x39) {
        return c - 0x30 + 52;
      } else if (c == 0x2b) {
        return 62;
      } else if (c == 0x2f) {
        return 63;
      } else {
        throw 'c:' + c;
      }
    };

    return _this;
  };

  //---------------------------------------------------------------------
  // gifImage (B/W)
  //---------------------------------------------------------------------

  var gifImage = function(width, height) {

    var _width = width;
    var _height = height;
    var _data = new Array(width * height);

    var _this = {};

    _this.setPixel = function(x, y, pixel) {
      _data[y * _width + x] = pixel;
    };

    _this.write = function(out) {

      //---------------------------------
      // GIF Signature

      out.writeString('GIF87a');

      //---------------------------------
      // Screen Descriptor

      out.writeShort(_width);
      out.writeShort(_height);

      out.writeByte(0x80); // 2bit
      out.writeByte(0);
      out.writeByte(0);

      //---------------------------------
      // Global Color Map

      // black
      out.writeByte(0x00);
      out.writeByte(0x00);
      out.writeByte(0x00);

      // white
      out.writeByte(0xff);
      out.writeByte(0xff);
      out.writeByte(0xff);

      //---------------------------------
      // Image Descriptor

      out.writeString(',');
      out.writeShort(0);
      out.writeShort(0);
      out.writeShort(_width);
      out.writeShort(_height);
      out.writeByte(0);

      //---------------------------------
      // Local Color Map

      //---------------------------------
      // Raster Data

      var lzwMinCodeSize = 2;
      var raster = getLZWRaster(lzwMinCodeSize);

      out.writeByte(lzwMinCodeSize);

      var offset = 0;

      while (raster.length - offset > 255) {
        out.writeByte(255);
        out.writeBytes(raster, offset, 255);
        offset += 255;
      }

      out.writeByte(raster.length - offset);
      out.writeBytes(raster, offset, raster.length - offset);
      out.writeByte(0x00);

      //---------------------------------
      // GIF Terminator
      out.writeString(';');
    };

    var bitOutputStream = function(out) {

      var _out = out;
      var _bitLength = 0;
      var _bitBuffer = 0;

      var _this = {};

      _this.write = function(data, length) {

        if ( (data >>> length) != 0) {
          throw 'length over';
        }

        while (_bitLength + length >= 8) {
          _out.writeByte(0xff & ( (data << _bitLength) | _bitBuffer) );
          length -= (8 - _bitLength);
          data >>>= (8 - _bitLength);
          _bitBuffer = 0;
          _bitLength = 0;
        }

        _bitBuffer = (data << _bitLength) | _bitBuffer;
        _bitLength = _bitLength + length;
      };

      _this.flush = function() {
        if (_bitLength > 0) {
          _out.writeByte(_bitBuffer);
        }
      };

      return _this;
    };

    var getLZWRaster = function(lzwMinCodeSize) {

      var clearCode = 1 << lzwMinCodeSize;
      var endCode = (1 << lzwMinCodeSize) + 1;
      var bitLength = lzwMinCodeSize + 1;

      // Setup LZWTable
      var table = lzwTable();

      for (var i = 0; i < clearCode; i += 1) {
        table.add(String.fromCharCode(i) );
      }
      table.add(String.fromCharCode(clearCode) );
      table.add(String.fromCharCode(endCode) );

      var byteOut = byteArrayOutputStream();
      var bitOut = bitOutputStream(byteOut);

      // clear code
      bitOut.write(clearCode, bitLength);

      var dataIndex = 0;

      var s = String.fromCharCode(_data[dataIndex]);
      dataIndex += 1;

      while (dataIndex < _data.length) {

        var c = String.fromCharCode(_data[dataIndex]);
        dataIndex += 1;

        if (table.contains(s + c) ) {

          s = s + c;

        } else {

          bitOut.write(table.indexOf(s), bitLength);

          if (table.size() < 0xfff) {

            if (table.size() == (1 << bitLength) ) {
              bitLength += 1;
            }

            table.add(s + c);
          }

          s = c;
        }
      }

      bitOut.write(table.indexOf(s), bitLength);

      // end code
      bitOut.write(endCode, bitLength);

      bitOut.flush();

      return byteOut.toByteArray();
    };

    var lzwTable = function() {

      var _map = {};
      var _size = 0;

      var _this = {};

      _this.add = function(key) {
        if (_this.contains(key) ) {
          throw 'dup key:' + key;
        }
        _map[key] = _size;
        _size += 1;
      };

      _this.size = function() {
        return _size;
      };

      _this.indexOf = function(key) {
        return _map[key];
      };

      _this.contains = function(key) {
        return typeof _map[key] != 'undefined';
      };

      return _this;
    };

    return _this;
  };

  var createDataURL = function(width, height, getPixel) {
    var gif = gifImage(width, height);
    for (var y = 0; y < height; y += 1) {
      for (var x = 0; x < width; x += 1) {
        gif.setPixel(x, y, getPixel(x, y) );
      }
    }

    var b = byteArrayOutputStream();
    gif.write(b);

    var base64 = base64EncodeOutputStream();
    var bytes = b.toByteArray();
    for (var i = 0; i < bytes.length; i += 1) {
      base64.writeByte(bytes[i]);
    }
    base64.flush();

    return 'data:image/gif;base64,' + base64;
  };

  //---------------------------------------------------------------------
  // returns qrcode function.

  return qrcode;
}();

// multibyte support
!function() {

  qrcode.stringToBytesFuncs['UTF-8'] = function(s) {
    // http://stackoverflow.com/questions/18729405/how-to-convert-utf8-string-to-byte-array
    function toUTF8Array(str) {
      var utf8 = [];
      for (var i=0; i < str.length; i++) {
        var charcode = str.charCodeAt(i);
        if (charcode < 0x80) utf8.push(charcode);
        else if (charcode < 0x800) {
          utf8.push(0xc0 | (charcode >> 6),
              0x80 | (charcode & 0x3f));
        }
        else if (charcode < 0xd800 || charcode >= 0xe000) {
          utf8.push(0xe0 | (charcode >> 12),
              0x80 | ((charcode>>6) & 0x3f),
              0x80 | (charcode & 0x3f));
        }
        // surrogate pair
        else {
          i++;
          // UTF-16 encodes 0x10000-0x10FFFF by
          // subtracting 0x10000 and splitting the
          // 20 bits of 0x0-0xFFFFF into two halves
          charcode = 0x10000 + (((charcode & 0x3ff)<<10)
            | (str.charCodeAt(i) & 0x3ff));
          utf8.push(0xf0 | (charcode >>18),
              0x80 | ((charcode>>12) & 0x3f),
              0x80 | ((charcode>>6) & 0x3f),
              0x80 | (charcode & 0x3f));
        }
      }
      return utf8;
    }
    return toUTF8Array(s);
  };

}();

(function (factory) {
  if (typeof define === 'function' && define.amd) {
      define([], factory);
  } else if (typeof exports === 'object') {
      module.exports = factory();
  }
}(function () {
    return qrcode;
}));
</script>
<script>{
{const f=document.getElementById('bg');for(let i=0;i<46;i++){const e=document.createElement('i'),z=4+i*7%9;e.className='sn';e.style.cssText=`left:${(i*37)%104-3}%;width:${z}px;height:${z}px;opacity:${.55+i%4*.15};animation-duration:${7+i*5%9}s;animation-delay:-${i*3.7%16}s`;f.append(e)}}
const app=document.getElementById('app'),$=i=>document.getElementById(i),esc=s=>String(s).replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const P=['M12 1l3.2 7 7.8.8-5.800 5.200 1.700 7.600L12 17.700 5.100 21.600l1.700-7.600L1 8.800 8.800 8z','M12 1l6 8h-3l5 7h-6v5h-4v-5H4l5-7H6z','M10 2h4v3a8.500 8.500 0 1 1-4 0z','M12 2a2 2 0 0 1 2 2.300c3 .9 4.500 3.500 4.500 6.700 0 3 1 4.500 2.500 6H3c1.500-1.500 2.500-3 2.500-6 0-3.200 1.500-5.800 4.500-6.700A2 2 0 0 1 12 2zM9.500 18.500h5a2.500 2.500 0 0 1-5 0z'],icon=i=>`<svg class="i" viewBox="0 0 24 24" aria-hidden="true"><path d="${P[i]}"/></svg>`,shape=['Estrella','Árbol','Bola','Campana'];
const keys=[['KeyQ','KeyW','KeyA','KeyS'],['KeyT','KeyY','KeyG','KeyH'],['KeyO','KeyP','KeyK','KeyL'],['Numpad7','Numpad8','Numpad4','Numpad5']],lab=k=>k.replace('Key','').replace('Numpad','');
// [level 1-3, question, correct, wrong...]; answers are shuffled for each game, except true/false
const V='Verdadero',X='Falso',B={
'Emojis':[[1,'🏠👦🎄 ¿Qué película es?','Solo en casa','Elf','El Grinch','Polar Express'],[1,'🐀👨‍🍳🍲 ¿Qué película es?','Ratatouille','Stuart Little','Zootrópolis','El chef'],[1,'🎈🏠👴 ¿Qué película es?','Up','Coco','El castillo ambulante','Encanto'],[2,'🤫🐑 ¿Qué película es?','El silencio de los corderos','Babe, el cerdito valiente','Un lugar tranquilo','La oveja Shaun'],[2,'🤖🌱🚀 ¿Qué película es?','WALL·E','Robot salvaje','Big Hero 6','Yo, robot'],[2,'👠😈📰 ¿Qué película es?','El diablo viste de Prada','Cruella','Sexo en Nueva York','Una rubia muy legal'],[2,'🎹💃🌆 ¿Qué película es?','La La Land','Whiplash','Chicago','Mamma Mia!'],[2,'⛵🐅🌊 ¿Qué película es?','La vida de Pi','Náufrago','El libro de la selva','Jumanji'],[2,'🚪🦁❄️ ¿Qué película es?','Las crónicas de Narnia','Frozen','El rey león','La brújula dorada'],[3,'👨‍🚀🌽⏳ ¿Qué película es?','Interstellar','Marte','Gravity','La llegada'],[3,'😴🏙️🌀 ¿Qué película es?','Origen','Matrix','Shutter Island','Doctor Strange'],[3,'👩🧪🐟💧 ¿Qué película es?','La forma del agua','La sirenita','Splash','Luca'],[3,'🏨🎀🖼️ ¿Qué película es?','El gran hotel Budapest','El resplandor','Psicosis','Hotel Transilvania']],
'Verdadero o falso':[[1,'La miel bien guardada puede durar miles de años.',V,X],[1,'El pelo crece más grueso si te lo afeitas.',X,V],[2,'Los plátanos son bayas, pero las fresas no.',V,X],[2,'Los murciélagos son ciegos.',X,V],[2,'La Gran Muralla China se ve a simple vista desde la Luna.',X,V],[2,'Las nutrias marinas a veces se dan la pata mientras duermen.',V,X],[2,'El animal nacional de Escocia es el unicornio.',V,X],[3,'Un día en Venus dura más que un año en Venus.',V,X],[3,'Las huellas dactilares de los koalas se parecen mucho a las humanas.',V,X],[3,'La Universidad de Oxford es más antigua que el Imperio azteca.',V,X],[3,'Cleopatra vivió más cerca de la llegada a la Luna que de la construcción de la Gran Pirámide.',V,X],[3,'Los tiburones existían antes que los árboles.',V,X],[3,'El Sáhara es el desierto más grande del mundo.',X,V]],
'Animales':[[1,'¿Por qué son rosas los flamencos?','Por lo que comen','Por el sol','Por el agua salada','Por el frío'],[1,'¿En qué animal es el macho quien lleva el embarazo?','Caballito de mar','Pingüino','Delfín','Canguro'],[2,'¿Qué animal hace caca en forma de cubo?','El wómbat','El koala','El castor','El perezoso'],[2,'¿Cuántos corazones tiene un pulpo?','3','1','2','8'],[2,'¿Qué mamífero pone huevos?','El ornitorrinco','El armadillo','El murciélago','El manatí'],[2,'¿Qué animal tiene la lengua de color morado oscuro?','La jirafa','La cebra','El conejo','El camello'],[3,'¿De qué color es la piel del oso polar debajo del pelo?','Negra','Blanca','Rosa','Marrón'],[3,'¿Qué animal puede volver a su etapa joven y empezar de nuevo?','Un tipo de medusa','Un tipo de rana','Una tortuga gigante','Un tipo de tiburón'],[3,'¿Cuál de estos animales tiene la sangre azul?','El pulpo','El delfín','El pingüino','La foca'],[3,'¿Cuántas horas al día puede dormir un koala?','Unas 20','Unas 6','Unas 10','Unas 14']],
'Cultura general':[[1,'¿Cuál es el planeta más grande del sistema solar?','Júpiter','Saturno','Neptuno','La Tierra'],[1,'¿Cuál es el país más pequeño del mundo?','Ciudad del Vaticano','Mónaco','Malta','San Marino'],[1,'¿Cuál es el órgano más grande del cuerpo humano?','La piel','El hígado','El cerebro','El intestino'],[2,'¿Cuál es la capital de Australia?','Canberra','Sídney','Melbourne','Perth'],[2,'¿Quién escribió Frankenstein?','Mary Shelley','Bram Stoker','Edgar Allan Poe','Jane Austen'],[2,'¿Qué metal es líquido a temperatura ambiente?','El mercurio','El plomo','El estaño','La plata'],[2,'¿En qué año cayó el Muro de Berlín?','1989','1979','1985','1993'],[2,'¿Qué idioma tiene más hablantes nativos?','El chino mandarín','El inglés','El hindi','El árabe'],[3,'¿Qué se inventó primero?','El fax','El teléfono','La televisión','La bombilla de Edison'],[3,'¿Cuántas teclas tiene un piano normal?','88','72','96','100'],[3,'¿Cuál es la capital de Nueva Zelanda?','Wellington','Auckland','Christchurch','Queenstown'],[3,'Contando sus territorios, ¿qué país tiene más husos horarios?','Francia','Rusia','Estados Unidos','China'],[3,'Medida desde su base bajo el mar, ¿cuál es la montaña más alta?','Mauna Kea','El Everest','El K2','El Kilimanjaro']],
'Buenas noticias':[[1,'En 2026, cuatro astronautas viajaron alrededor de…','La Luna','Marte','Venus','El Sol'],[2,'¿Qué animal dejó de estar en peligro de extinción en 2025?','La tortuga verde','El oso polar','El gorila','El orangután'],[2,'¿A qué superaron las renovables como fuente de electricidad en el mundo?','Al carbón','A la leña','A las pilas','A la nuclear'],[2,'Dos mejores amigas de 109 años fueron noticia en 2026. ¿Cuál era su secreto?','Bailar y reírse','Comer solo fruta','Dormir 14 horas','Bañarse en hielo'],[3,'¿Cómo llegan los libros a algunos niños de Vanuatu?','A caballo','En dron','En canoa','En globo'],[3,'¿Qué animales consiguieron nueva protección internacional en 2025?','Tiburones y rayas','Pulpos y calamares','Cuervos y urracas','Ratas y ratones'],[3,'¿Qué ayudó a un hombre que perdió la voz a hablar otra vez con su familia?','Un implante cerebral','Unas gafas','Un perro entrenado','Un reloj']],
'Navidad':[[1,'¿Qué comida rápida es típica de Navidad en Japón?','Pollo frito','Pizza','Hamburguesas','Perritos calientes'],[1,'¿Dónde cae la Navidad en pleno verano?','Australia','Islandia','Japón','Escocia'],[2,'¿Dónde se cantó por primera vez Noche de paz?','Austria','Inglaterra','Suecia','Italia'],[2,'¿Qué país regala cada año un árbol gigante a Londres?','Noruega','Finlandia','Canadá','Alemania'],[2,'¿De qué país viene la flor de Pascua?','México','China','Holanda','Sudáfrica'],[2,'¿De qué ciudad es el panettone?','Milán','Nápoles','Roma','Venecia'],[3,'¿Qué adorno da suerte en los árboles de Ucrania?','Una telaraña','Un pez','Un zapato','Una patata'],[3,'¿Cuántos «hombres de la Navidad» visitan a los niños en Islandia?','13','3','7','24'],[3,'¿Qué canción fue la primera que se tocó en el espacio?','Jingle Bells','Noche de paz','White Christmas','Let It Snow'],[3,'En la canción Los doce días de Navidad, ¿cuántos regalos hay en total?','364','12','78','144']]};
const mando=$('mando');let pick=null;
const paddle=()=>{const on=location.hash==='#mando';mando.className=on?(pick===null?'on':'big'):'';mando.innerHTML=!on?'':pick===null?[0,1,2,3].map(i=>`<button class="m k${i}" data-m="${i}">${icon(i)}${shape[i]}</button>`).join('')+'<button class="x" data-m="x">Volver al quiz</button>':`<button class="full k${pick}" data-m="b">${icon(pick)}¡Levanta el móvil!<small>Toca para cambiar</small></button>`};
mando.onclick=e=>{const b=e.target.closest('[data-m]');if(!b)return;e.stopPropagation();const m=b.dataset.m;if(m==='x'){location.hash='quiz'}else pick=m==='b'?null:+m;paddle()};
addEventListener('hashchange',()=>{pick=null;paddle()});paddle();
const face=(m,y,c='#3a0716')=>`<g fill="none" stroke="${c}" stroke-width="4.500" stroke-linecap="round">${m>0?`<path d="M33 ${y}q5-8 10 0M57 ${y}q5-8 10 0"/>`:`<path stroke-width="8" d="M38 ${y-2}v1M62 ${y-2}v1"/>`}</g><ellipse cx="28" cy="${y+10}" rx="6" ry="4" fill="#ff8fa8"/><ellipse cx="72" cy="${y+10}" rx="6" ry="4" fill="#ff8fa8"/>`,mouth=(m,y)=>`<path d="${m>0?`M42 ${y}q8 12 16 0z`:m<0?`M43 ${y+6}q7-8 14 0`:`M43 ${y}q7 7 14 0`}" fill="${m>0?'#cf1b43':'none'}" stroke="#3a0716" stroke-width="3.500" stroke-linecap="round" stroke-linejoin="round"/>`;
const hat='<path fill="#cf1b43" d="M20 36Q34-2 78 12q10 4 8 14-10-6-14 0l6 12z"/><circle cx="86" cy="28" r="8" fill="#fff"/><rect x="14" y="30" width="70" height="13" rx="6.500" fill="#fff"/>';
const av=(i,m=0)=>`<svg class="av" viewBox="0 0 100 100" aria-hidden="true">${[
`<path d="M32 30Q14 24 14 6M20 20L8 18M68 30Q86 24 86 6M80 20l12-2" fill="none" stroke="#7a4326" stroke-width="7" stroke-linecap="round"/><path fill="#a8623a" d="M24 44Q4 34 6 46t22 12zM76 44q20-10 18 2t-22 12z"/><ellipse cx="50" cy="60" rx="30" ry="34" fill="#b8703f"/><ellipse cx="50" cy="76" rx="21" ry="16" fill="#f0c79c"/>${face(m,52)}<circle cx="50" cy="69" r="9" fill="#e3224d"/><circle cx="47" cy="66" r="2.500" fill="#fff"/>${mouth(m,81)}`,
`<circle cx="50" cy="60" r="35" fill="#fff" stroke="#f3c3cc" stroke-width="2"/><path fill="#3a0716" d="M22 28h56v8H22zM32 2h36v28H32z"/><path fill="#cf1b43" d="M32 20h36v8H32z"/>${face(m,54)}<path fill="#ff8a3c" d="M48 60l24 5-24 5z"/>${mouth(m,75)}<path fill="#1b6b52" d="M20 82q30 18 60 0v10q-30 16-60 0z"/>`,
`<circle cx="50" cy="56" r="36" fill="#cd8044"/><path d="M22 38q5-8 10-2t9-5 9 0 9 0 9 5 10 2" fill="none" stroke="#fff" stroke-width="4.500" stroke-linecap="round"/>${face(m,54)}${mouth(m,69)}<path fill="#ff5d7d" d="M50 20Q26 0 24 18t26 6q24 14 26-4T50 20"/><circle cx="50" cy="20" r="6" fill="#ffd166"/>`,
`<ellipse cx="50" cy="62" rx="35" ry="36" fill="#34506b"/><path fill="#fff" d="M50 50q-14-14-24 2t24 42q34-26 24-42t-24-2"/>${face(m,58)}<path fill="#ff9d3c" d="M41 66q9-7 18 0-9 12-18 0"/>${m<0?'<path d="M43 84q7-7 14 0" fill="none" stroke="#3a0716" stroke-width="3" stroke-linecap="round"/>':''}${hat}`][i%4]}</svg>`;
const Q=new URLSearchParams(location.search),opts=Q.get('dev')?{host:'localhost',port:+Q.get('dev'),path:'/',secure:false}:{},PRE='quiznavidad-v1-';
// ---- phone side ----
const phone=code0=>{const el=$('phone'),ls=(k,v)=>{try{if(v===undefined)return localStorage.getItem(k);localStorage.setItem(k,v)}catch(e){}};let me=ls('qn-id');if(!me){me=Math.random().toString(36).slice(2)+Date.now().toString(36);ls('qn-id',me)}
 let peer,conn,code=(code0||'').toUpperCase(),nm=ls('qn-name')||'',st=null,sent=null,joined=false,timer;el.className='on';app.style.display='none';document.body.classList.add('calm');
 const form=msg=>{el.className='on';el.innerHTML=`<div class="mid">${av(0,1)}<h1>¡A jugar!</h1><p role="alert">${esc(msg||'')}</p><form><label for="pn">Tu nombre</label><input id="pn" maxlength="14" autocomplete="off" required value="${esc(nm)}"><label for="pc">Código de la tele</label><input id="pc" maxlength="4" autocomplete="off" autocapitalize="characters" required value="${esc(code)}"><button class="go">Entrar</button></form></div>`;el.querySelector('form').onsubmit=e=>{e.preventDefault();nm=$('pn').value.trim();code=$('pc').value.trim().toUpperCase();if(!nm||!code)return;ls('qn-name',nm);joined=true;navigator.wakeLock?.request('screen').catch(()=>{});note('Conectando…');link()}};
 const note=t=>{el.className='on';el.innerHTML=`<div class="mid">${av(st?st.i:0,0)}<h1>${esc(t)}</h1></div>`};
 let tries=0;const link=()=>{clearTimeout(timer);try{peer?.destroy()}catch(e){}peer=new Peer(opts);let ok=false;const again=()=>{clearTimeout(timer);if(!joined)return;if(++tries>7&&!st){joined=false;tries=0;peer.destroy();form('No encuentro esa sala. Mira el código de la tele y comprueba que tenéis internet.');return}timer=setTimeout(link,1500)};
  timer=setTimeout(()=>{if(!ok)again()},9000);
  peer.on('open',()=>{conn=peer.connect(PRE+code,{reliable:true});conn.on('open',()=>{ok=true;tries=0;clearTimeout(timer);conn.send({t:'join',id:me,name:nm})});conn.on('data',d=>{if(d&&d.t==='s'){if(!st||st.k!==d.k||st.ph!==d.ph)sent=null;st=d;view()}if(d&&d.t==='bye'){joined=false;st=null;form('Has salido de la partida.')}});conn.on('close',()=>{if(joined){note('Reconectando…');again()}})});
  peer.on('error',()=>{if(!ok)again()})};
 document.addEventListener('visibilitychange',()=>{if(!document.hidden&&joined){navigator.wakeLock?.request('screen').catch(()=>{});if(!conn||!conn.open)link()}});
 const view=()=>{const a=st.i,b=`<div class="bar2"><span>${av(a)} ${esc(st.name)}</span><span>${st.pts} puntos</span></div>`,big=(m,t,x)=>`${b}<div class="mid">${av(a,m)}<h1>${t}</h1><p style="font-size:22px">${x}</p></div>`;el.className='on'+(st.ph==='reveal'?(st.gain?' good':' bad'):'');
  if(st.ph==='lobby')el.innerHTML=big(1,'¡Estás dentro!','Mira la tele. Ahora empezamos.');
  else if(st.ph==='read')el.innerHTML=big(0,'Lee la pregunta','Prepara el dedo…');
  else if(st.ph==='play'){if(st.lock||sent!==null)el.innerHTML=big(1,'¡Enviada!','A ver qué pasa…');else{el.innerHTML=b+`<div class="g">${Array.from({length:st.n},(x,i)=>`<button class="k${i}" data-o="${i}" aria-label="${shape[i]}">${icon(i)}</button>`).join('')}</div>`;el.querySelector('.g').onclick=e=>{const o=e.target.closest('[data-o]');if(!o||sent!==null)return;sent=+o.dataset.o;navigator.vibrate?.(40);conn.send({t:'a',k:st.k,o:sent});view()}}}
  else if(st.ph==='reveal')el.innerHTML=big(st.gain?1:-1,st.gain?'¡Correcto!':st.ans?'¡Uy, no!':'Se acabó el tiempo',st.gain?'+'+st.gain+' puntos':'La próxima es tuya');
  else if(st.ph==='board')el.innerHTML=big(st.rank===1?1:0,'Vas en el puesto '+st.rank,st.pts+' puntos');
  else el.innerHTML=big(st.rank===1?1:0,st.rank===1?'¡Has ganado!':'Puesto '+st.rank,st.pts+' puntos')};
 form()};
const boot=hot=>{
let S={names:['Jugador 1','Jugador 2','Jugador 3'],theme:'Mezcla',n:15,sec:20,mode:'net',music:true,own:[]},G={ph:'lobby'};
try{Object.assign(S,JSON.parse(localStorage.getItem('quiznavidad')||'{}'))}catch(e){}
if(S.v!==2){S.theme='Mezcla';S.n=15;S.v=2;hot=null}
if(hot&&hot.G){G=hot.G;Object.assign(S,hot.S);if(G.ph==='play'||G.ph==='read'){G.ph='read';G.ans=[]}}
let draft=hot&&hot.draft||{};
window.claude?.hot?.snapshot?.(()=>({S,G,draft}));
const save=()=>{try{localStorage.setItem('quiznavidad',JSON.stringify(net()?{...S,names:S.local||['Jugador 1','Jugador 2','Jugador 3']}:S))}catch(e){}};
const name=i=>S.names[i].trim()||'Jugador '+(i+1),mix=a=>{a=[...a];for(let i=a.length-1;i>0;i--){const j=Math.random()*(i+1)|0;[a[i],a[j]]=[a[j],a[i]]}return a};
const tv=()=>S.mode==='tv',tvp=i=>1000*(G.list[G.k].lv===3?2:1)+(G.str[i]>1?100:0);
const canNet=(location.protocol==='https:'||location.hostname==='localhost')&&window.self===window.top;if(!canNet&&S.mode==='net')S.mode='tv';
let nag=false;const net=()=>S.mode==='net',room={list:[],code:'',up:false,err:''};
const place0=i=>G.pts?G.pts.filter(v=>v>G.pts[i]).length+1:1;
const push=()=>{if(!net())return;const q=G.list&&G.list[G.k];room.list.forEach((p,i)=>{if(p.c&&p.c.open)p.c.send({t:'s',ph:G.ph,i,name:p.name,k:G.k??-1,n:q?q.o.length:0,pts:G.pts?G.pts[i]||0:0,gain:G.ph==='reveal'&&G.gain?G.gain[i]||0:0,ans:!!(G.ans&&G.ans[i]),lock:!!(G.ans&&G.ans[i]),rank:place0(i)})})};
const sync=()=>{S.names=room.list.map(p=>p.name)};
const drop=i=>{const p=room.list[i];try{p.c?.send({t:'bye'})}catch(e){}room.list.splice(i,1);sync();draw()};
const openRoom=()=>{if(room.peer)return;try{room.code=room.code||sessionStorage.getItem('qn-room')||''}catch(e){}if(!room.code)room.code=Array.from({length:4},()=>'ABCDEFGHJKLMNPQRSTUVWXYZ'[Math.random()*24|0]).join('');try{sessionStorage.setItem('qn-room',room.code)}catch(e){}
 const pr=room.peer=new Peer(PRE+room.code,opts);
 setTimeout(()=>{if(room.peer===pr&&!room.up){room.err='No hay conexión con la sala. Recarga la página, o elegid «Tarjetas».';if(G.ph==='lobby')draw()}},9000);
 pr.on('open',()=>{room.up=true;room.err='';if(G.ph==='lobby')draw()});
 pr.on('disconnected',()=>{setTimeout(()=>{if(room.peer===pr&&!pr.destroyed)pr.reconnect()},1500)});
 pr.on('error',e=>{if(e.type==='unavailable-id'){room.peer=null;room.code='';try{sessionStorage.removeItem('qn-room')}catch(x){}pr.destroy();openRoom()}else if(!room.up){room.err='No hay conexión con la sala. Recarga la página, o elegid «Tarjetas».';if(G.ph==='lobby')draw()}});
 pr.on('connection',c=>{let id=null;c.on('data',d=>{if(!d||typeof d!=='object')return;
  if(d.t==='join'&&typeof d.id==='string'){id=d.id;const nm=String(d.name||'').trim().slice(0,14)||'Jugador';let i=room.list.findIndex(p=>p.id===id);if(i<0){if(room.list.length>=8){c.send({t:'bye'});return}room.list.push({id,name:nm,c});i=room.list.length-1;if(G.pts){G.pts[i]=0;G.str[i]=0;if(G.gain)G.gain[i]=0}tone(784,0,.2,.06);tone(1047,.1,.3,.06)}else{room.list[i].c=c;room.list[i].name=nm}sync();if(G.ph==='lobby')draw();else push()}
  if(d.t==='a'&&id&&d.k===G.k&&Number.isInteger(d.o)&&d.o>=0){const i=room.list.findIndex(p=>p.id===id);if(i>-1)answer(i,d.o)}});
  c.on('close',()=>{const p=room.list.find(p=>p.c===c);if(p){p.c=null;if(G.ph==='lobby')draw()}})})};
const closeRoom=()=>{room.list.forEach(p=>{try{p.c?.send({t:'bye'})}catch(e){}});const pr=room.peer;room.peer=null;room.list=[];room.up=false;setTimeout(()=>pr?.destroy(),200)};
const url=()=>location.origin+location.pathname+'?sala='+room.code+(Q.get('dev')?'&dev='+Q.get('dev'):'');
const qr=()=>{const q=qrcode(0,'M');q.addData(url());q.make();return q.createSvgTag({cellSize:6,margin:12,scalable:true}).replace('<svg','<svg class="qr" role="img" aria-label="Código QR para entrar"')};
const joinBox=()=>room.up?`<div class="join">${qr()}<div><p style="margin:0">Escanea con la cámara del móvil, o entra en <b style="overflow-wrap:anywhere">${esc((location.host+location.pathname).replace(/index\.html$/,''))}</b> y escribe:</p><div class="code">${room.code}</div></div></div><div class="in2">${room.list.map((p,i)=>`<div class="${p.c?'':'off'}">${av(i,1)}${esc(p.name)}<button data-x="${i}" aria-label="Quitar a ${esc(p.name)}">×</button></div>`).join('')||'<p>Esperando jugadores…</p>'}</div>`:`<p>${room.err||'Abriendo la sala…'}</p>`;
let tick,ac,mus,paused=false;
const tone=(f,at,len,vol=.05,type='triangle')=>{if(!S.music||!ac)return;const o=ac.createOscillator(),g=ac.createGain();o.type=type;o.frequency.value=f;g.gain.setValueAtTime(vol,ac.currentTime+at);g.gain.exponentialRampToValueAtTime(.0001,ac.currentTime+at+len);o.connect(g).connect(ac.destination);o.start(ac.currentTime+at);o.stop(ac.currentTime+at+len)};
const E=659,F=698,Gn=784,C=523,D=587,tune=[[E,1],[E,1],[E,2],[E,1],[E,1],[E,2],[E,1],[Gn,1],[C,1.5],[D,.5],[E,4],[F,1],[F,1],[F,1.5],[F,.5],[F,1],[E,1],[E,1],[E,.5],[E,.5],[E,1],[D,1],[D,1],[E,1],[D,2],[Gn,2]];
const play=()=>{stop();let i=0;const go=()=>{const[f,b]=tune[i++%tune.length];tone(f,0,b*.24,.035);mus=setTimeout(go,b*250)};go()},stop=()=>clearTimeout(mus);
const fin=()=>{clearInterval(tick);stop();G.ph='reveal';const q=G.list[G.k];if(tv()){G.ok=[];[523,659,784,1047].forEach((f,i)=>tone(f,i*.09,.35));draw();return}G.gain=S.names.map((x,i)=>{const a=G.ans[i];if(a&&a.o===q.ok){G.str[i]++;const p=(500+Math.round(500*a.f))*(q.lv===3?2:1)+(G.str[i]>2?100:0);G.pts[i]+=p;return p}G.str[i]=0;return 0});G.gain.some(x=>x)?[523,659,784,1047].forEach((f,i)=>tone(f,i*.09,.35)):[330,262].forEach((f,i)=>tone(f,i*.2,.4));draw()};
const count=(ms,on,end)=>{clearInterval(tick);let left=ms,last=performance.now();tick=setInterval(()=>{const n=performance.now();if(!paused)left-=n-last;last=n;if(left<=0){clearInterval(tick);end()}else{G.f=left/ms;on(left)}},60)};
const ask=()=>{paused=false;G.ph='read';G.ans=[];draw();count(3500,l=>{const e=$('cd');if(e)e.textContent=Math.ceil(l/1000)},()=>{G.ph='play';G.f=1;draw();play();let s=0;count(S.sec*1000,l=>{const b=$('b');if(b)b.style.width=G.f*100+'%';const c=Math.ceil(l/1000);if($('cd'))$('cd').textContent=c;if(c!==s){s=c;if(c<6)tone(1000,0,.08,.06,'square')}},fin)})};
const answer=(p,o)=>{if(G.ph!=='play'||tv()||paused||p>=S.names.length||o>=G.list[G.k].o.length||G.ans[p])return;G.ans[p]={o,f:G.f};tone(440+p*110,0,.15,.07);const d=$('pad'+p);if(d&&net()){d.classList.add('done');d.innerHTML=av(p,1)+esc(name(p))+'<div class="wait">¡Listo!</div>'}else if(d)d.innerHTML=esc(name(p))+'<div class="in">'+av(p,1)+'¡Listo!</div>';if(S.names.every((x,i)=>G.ans[i]))setTimeout(()=>G.ph==='play'&&fin(),350);push()};
const start=()=>{if(net()&&!room.list.length){nag=true;draw();return}nag=false;const own=mix(S.own).map(q=>[2,...q]);let L;
 if(S.theme==='Las nuestras')L=own.slice(0,S.n);else if(B[S.theme])L=mix(B[S.theme]).slice(0,S.n);
 else{L=own.slice(0,Math.ceil(S.n/2));const m=S.n-L.length,cap=Math.ceil(S.n/5),used={},all=mix(Object.entries(B).flatMap(([t,a])=>a.map(q=>({t,q}))));
  const take=(lv,k,c)=>{for(const x of all){if(!k||L.length>=S.n)return;if(x.done||lv&&x.q[0]!==lv||(used[x.t]||0)>=c)continue;x.done=1;used[x.t]=(used[x.t]||0)+1;L.push(x.q);k--}};
  const e=Math.round(m*.2),h=Math.round(m*.4);take(1,e,cap);take(3,h,cap);take(2,m-e-h,cap);take(0,S.n,99)}
 L.sort((a,b)=>a[0]-b[0]);
 G={ph:'read',k:0,ans:[],pts:S.names.map(()=>0),str:S.names.map(()=>0),list:L.map(q=>{const a=q.slice(2),o=a.length===2?(a[0]===V?[0,1]:[1,0]):mix([0,1,2,3]);return{lv:q[0],q:q[1],o:o.map(i=>a[i]),ok:o.indexOf(0)}})};
 try{ac??=new(window.AudioContext||window.webkitAudioContext)();ac.resume()}catch(e){}ask()};
const next=()=>{if(G.ph==='reveal'){if(tv())S.names.forEach((x,i)=>{if(G.ok[i]){G.pts[i]+=tvp(i);G.str[i]++}else G.str[i]=0});G.ph=G.k+1<G.list.length?'board':'end';if(G.ph==='end')[523,523,523,698,880,1047].forEach((f,i)=>tone(f,i*.16,.5,.07));draw()}else if(G.ph==='board'){G.k++;ask()}};
const top=()=>`<div class="top"><b>${G.k+1} de ${G.list.length}${G.list[G.k].lv===3?' <span style="background:var(--c0);color:var(--dark);border-radius:8px;padding:4px 10px;margin-left:8px">Difícil: puntos dobles</span>':''}</b><div class="row">${G.ph==='play'||G.ph==='read'?'<button data-a="pause">Pausa</button>':''}<button data-a="music" aria-pressed="${S.music}">Sonido</button><button data-a="quit">Salir</button></div></div>`;
const bow='<svg class="bow" viewBox="0 0 52 40" aria-hidden="true"><path fill="#b5143a" d="M22 22l-12 18h10l8-14 8 14h8L32 22z"/><path fill="#e3224d" d="M26 18Q6-6 2 8t24 14q20 4 24-14T26 18"/><circle cx="26" cy="19" r="7" fill="#ff7d97"/></svg>';
const art=`<svg class="art" id="art" viewBox="0 0 420 640" role="img" aria-label="Un gran árbol de Navidad con luces, regalos, un reno y un muñeco de nieve"><ellipse cx="210" cy="606" rx="205" ry="24" fill="#fff"/><path fill="#7a4326" d="M180.32 538.4h59.36v63.6h-59.36z"/><path fill="#17634a" d="M210 353Q301 496 411 532Q378 566 344 532Q311 566 277 532Q244 566 210 532Q176 566 143 532Q109 566 76 532Q42 566 9 532Q119 496 210 353"/><path fill="#fff" d="M210 353q32 63 68 93q-24 8 -40 -6q-20 17 -44 2q-28 11 -52 4q40 -37 68 -93" opacity=".9"/><path d="M65 507Q210 553 355 507" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw " cx="94" cy="528" r="11.7" fill="#ffd166"/><circle cx="91" cy="523" r="3.2" fill="#fff"/><circle class="tw b" cx="152" cy="539" r="11.7" fill="#ff8fa8"/><circle cx="149" cy="535" r="3.2" fill="#fff"/><circle class="tw c" cx="210" cy="543" r="11.7" fill="#bfe6ff"/><circle cx="207" cy="538" r="3.2" fill="#fff"/><circle class="tw " cx="268" cy="539" r="11.7" fill="#fff3d6"/><circle cx="265" cy="535" r="3.2" fill="#fff"/><circle class="tw b" cx="326" cy="528" r="11.7" fill="#ff5d7d"/><circle cx="323" cy="523" r="3.2" fill="#fff"/><path fill="#1b7356" d="M210 252Q286 385 380 421Q351 455 323 421Q295 455 267 421Q238 455 210 421Q182 455 153 421Q125 455 97 421Q69 455 40 421Q134 385 210 252"/><path fill="#fff" d="M210 252q27 59 58 87q-20 8 -34 -6q-17 17 -37 2q-24 11 -44 4q34 -35 58 -87" opacity=".9"/><path d="M88 395Q210 442 332 395" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw b" cx="118" cy="418" r="11.7" fill="#ff8fa8"/><circle cx="115" cy="414" r="3.2" fill="#fff"/><circle class="tw c" cx="179" cy="430" r="11.7" fill="#bfe6ff"/><circle cx="176" cy="426" r="3.2" fill="#fff"/><circle class="tw " cx="241" cy="430" r="11.7" fill="#fff3d6"/><circle cx="237" cy="426" r="3.2" fill="#fff"/><circle class="tw b" cx="302" cy="418" r="11.7" fill="#ff5d7d"/><circle cx="298" cy="414" r="3.2" fill="#fff"/><path fill="#208462" d="M210 162Q270 279 344 315Q321 349 299 315Q277 349 255 315Q232 349 210 315Q188 349 165 315Q143 349 121 315Q99 349 76 315Q150 279 210 162"/><path fill="#fff" d="M210 162q21 54 45 80q-16 8 -27 -6q-13 17 -29 2q-19 11 -35 4q27 -32 45 -80" opacity=".9"/><path d="M114 289Q210 336 306 289" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw c" cx="146" cy="315" r="11.7" fill="#bfe6ff"/><circle cx="143" cy="311" r="3.2" fill="#fff"/><circle class="tw " cx="210" cy="325" r="11.7" fill="#fff3d6"/><circle cx="207" cy="321" r="3.2" fill="#fff"/><circle class="tw b" cx="274" cy="315" r="11.7" fill="#ff5d7d"/><circle cx="271" cy="311" r="3.2" fill="#fff"/><path fill="#26946e" d="M210 88Q252 178 303 214Q288 248 272 214Q257 248 241 214Q226 248 210 214Q194 248 179 214Q163 248 148 214Q132 248 117 214Q168 178 210 88"/><path fill="#fff" d="M210 88q15 45 32 66q-11 8 -19 -6q-9 17 -21 2q-13 11 -24 4q19 -26 32 -66" opacity=".9"/><path d="M143 189Q210 235 277 189" fill="none" stroke="#ffd166" stroke-width="4.2"/><circle class="tw " cx="176" cy="219" r="11.7" fill="#fff3d6"/><circle cx="173" cy="215" r="3.2" fill="#fff"/><circle class="tw b" cx="244" cy="219" r="11.7" fill="#ff5d7d"/><circle cx="240" cy="215" r="3.2" fill="#fff"/><path transform="translate(165 39) scale(3.71)" fill="#ffd166" stroke="#fff" stroke-width=".8" d="M12 1l3.2 7 7.8.8-5.8 5.2 1.7 7.6L12 17.7 5.1 21.6l1.700-7.6L1 8.8 8.8 8z"/><rect x="64" y="548" width="92" height="70" rx="6" fill="#ffa9bd"/><rect x="103" y="548" width="15" height="70" fill="#cf1b43"/><rect x="60" y="548" width="100" height="17" rx="5" fill="#ffa9bd"/><path d="M60 565h100" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M110.0 548q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#cf1b43"/><rect x="168" y="518" width="76" height="100" rx="6" fill="#ffd166"/><rect x="200" y="518" width="12" height="100" fill="#1b6b52"/><rect x="164" y="518" width="84" height="24" rx="5" fill="#ffd166"/><path d="M164 542h84" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M206.0 518q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#1b6b52"/><rect x="256" y="560" width="100" height="58" rx="6" fill="#bfe6ff"/><rect x="298" y="560" width="16" height="58" fill="#cf1b43"/><rect x="252" y="560" width="108" height="14" rx="5" fill="#bfe6ff"/><path d="M252 574h108" stroke="#4a0a1e" stroke-opacity=".18" stroke-width="4"/><path d="M306.0 560q-34-34-38-8q2 14 38 8q34-34 38-8q-2 14-38 8" fill="#cf1b43"/>${[[0,0,470],[1,300,478]].map(([i,x,y])=>`<g class="bob" ${i?'style="animation-delay:-.6s"':''}><svg x="${x}" y="${y}" width="128" height="128">${av(i,1)}</svg></g>`).join('')}</svg>`;
const sorted=()=>S.names.map((x,i)=>i).sort((a,b)=>G.pts[b]-G.pts[a]);
const draw=()=>{setTimeout(push);document.body.classList.toggle('calm',['read','play','reveal'].includes(G.ph));const q=G.list&&G.list[G.k];
 if(G.ph==='lobby'){app.className='';const th=['Mezcla',...Object.keys(B),...(S.own.length?['Las nuestras']:[])];if(!th.includes(S.theme))S.theme='Mezcla';
  app.innerHTML=`<div class="lob"><div class="candy"><h1>El gran quiz de Navidad</h1><p>${net()?'Poned esto en la tele y entrad con el móvil. Cuanto más rápido respondáis, más puntos. Las difíciles valen el doble.':tv()?'Poned esto en la tele. Elegid vuestra tarjeta o el dibujo en el móvil y levantadlo todos a la vez. Las difíciles valen el doble.':'Pulsa tu tecla con el dibujo de la respuesta: cuanto más rápido, más puntos. Las difíciles valen el doble.'}</p><button class="go" data-a="start">Empezar</button>${!canNet?'<p><b>Vista previa.</b> Aquí se juega con tarjetas. Los móviles funcionan cuando la página está en GitHub.</p>':nag&&net()&&!room.list.length?'<p role="alert"><b>Todavía no ha entrado nadie.</b> Escanead el código con el móvil.</p><button data-mode="tv">Jugar sin móviles</button>':''}</div>${net()?`<div class="box candy">${joinBox()}</div>`:art}</div>
${net()?'':`<div class="pl">${S.names.map((x,i)=>`<div>${av(i,1)}<label for="n${i}">Jugador ${i+1}</label><input id="n${i}" data-n="${i}" maxlength="16" value="${esc(x)}"><span class="kb" ${tv()?'hidden':''}>${i<3?'Teclas':'Teclado numérico'} ${keys[i].map(lab).join(' ')}</span></div>`).join('')}</div>`}
  <div class="box"><div class="row">${!net()&&S.names.length<4?'<button data-a="add">Añadir jugador</button>':''}${!net()&&S.names.length>2?'<button data-a="drop">Quitar el último</button>':''}</div>
  <h2 style="margin-top:14px">Cómo respondéis</h2><div class="row">${canNet?`<button data-mode="net" aria-pressed="${net()}">Con el móvil</button>`:''}<button data-mode="tv" aria-pressed="${tv()}">Tarjetas</button><button data-mode="keys" aria-pressed="${S.mode==='keys'}">Teclas o tablet</button><button data-a="mando">Usar este móvil como tarjeta</button><button data-a="full">Pantalla completa</button></div>
  <h2 style="margin-top:14px">Tema</h2><div class="row">${th.map(t=>`<button data-t="${t}" aria-pressed="${t===S.theme}">${t==='Las nuestras'?'Las nuestras ('+S.own.length+')':t}</button>`).join('')}</div>
  <div class="row"><label for="len">Preguntas</label><select id="len">${[6,10,15,20].map(v=>`<option ${v===S.n?'selected':''}>${v}</option>`).join('')}</select><label for="sec">Segundos</label><select id="sec">${[10,20,30].map(v=>`<option ${v===S.sec?'selected':''}>${v}</option>`).join('')}</select><button data-a="music" aria-pressed="${S.music}">Sonido</button></div><p>La mezcla empieza fácil y acaba difícil. Cada tema suelto tiene entre 7 y 13 preguntas.</p>
  <details ${S.open?'open':''}><summary>Escribe tus propias preguntas</summary><form id="own"><label class="w">Pregunta<input id="q0" maxlength="140" required placeholder="¿Qué se le olvida siempre a Papá?"></label><label>Respuesta correcta<input id="q1" maxlength="50" required></label>${[2,3,4].map(i=>`<label>Respuesta incorrecta<input id="q${i}" maxlength="50" required></label>`).join('')}<button>Añadir pregunta</button></form><p>Se añaden solas a la mezcla y se guardan en este dispositivo.</p><ul id="mine">${S.own.map((o,i)=>`<li><span>${esc(o[0])}</span><button data-d="${i}">Borrar</button></li>`).join('')}</ul></details></div>`;
  for(const k in draft)if($(k))$(k).value=draft[k];
  document.querySelector('details').ontoggle=e=>{S.open=e.target.open}}
 else{app.className=G.ph+(tv()?' tv':'');}
 const card=m=>`<div class="ask"><div class="peek">${S.names.map((x,p)=>av(p,m?m(p):0)).join('')}</div><h1 class="q candy">${esc(q.q)}</h1></div>`,mood=p=>G.gain[p]?1:-1;
 if(G.ph==='lobby')return;
 if(G.ph==='read')app.innerHTML=top()+card()+`<div class="ball" id="cd">3</div><p style="text-align:center;margin:auto;color:#fff;font-weight:800;font-size:24px;text-shadow:0 2px 6px #7a0d2c">${tv()?'Preparad las tarjetas':net()?'Preparad los móviles':'Preparad los dedos'}</p>`;
 else if(G.ph==='play')app.innerHTML=top().replace('</b><div class="row">',`</b><div class="time"><div class="bar"><i id="b">${av(0,1)}</i></div><div class="ball" id="cd">${S.sec}</div></div><div class="row">`)+card()+`<div class="tiles">${q.o.map((o,i)=>`<div class="t k${i}"><em>${icon(i)}</em><span>${esc(o)}</span></div>`).join('')}</div>`+(tv()?'<div style="text-align:center"><button class="go" data-a="fin">Ver respuesta</button></div>':`<div class="pads">${S.names.map((x,p)=>`<div class="pad" id="pad${p}">${av(p)}${esc(name(p))}${net()?'<div class="wait">Pensando…</div></div>':`<div>${q.o.map((z,i)=>`<button class="k${i}" data-p="${p}" data-o="${i}" aria-label="${esc(name(p))}: ${shape[i]}">${icon(i)}<span class="kb">${lab(keys[p][i])}</span></button>`).join('')}</div></div>`}`).join('')}</div>`);
 else if(G.ph==='reveal')app.innerHTML=top()+`<div class="ask"><h1 class="q candy">${esc(q.q)}</h1></div><div class="tiles">${q.o.map((o,i)=>{const w=S.names.map((x,p)=>p).filter(p=>G.ans[p]&&G.ans[p].o===i).map(p=>esc(name(p)));return`<div class="t k${i} ${i===q.ok?'yes':'no'}"><em>${icon(i)}</em><span>${esc(o)}</span>${w.length?`<small>${w.join(', ')}</small>`:''}</div>`}).join('')}</div>${tv()?'<p style="text-align:center;margin:0 auto;color:#fff;font-weight:800;font-size:20px;text-shadow:0 2px 6px #7a0d2c">Toca a quien haya acertado</p>':''}<div class="pads">${S.names.map((x,p)=>tv()?`<button class="pad res" data-w="${p}" aria-pressed="${!!G.ok[p]}">${av(p,G.ok[p]?1:0)}${esc(name(p))}<b>+${G.ok[p]?tvp(p):0}</b></button>`:`<div class="pad res">${av(p,mood(p))}${esc(name(p))}<b>+${G.gain[p]}</b>${G.str[p]>2?G.str[p]+' seguidas':G.ans[p]?'':'Sin respuesta'}</div>`).join('')}</div><div style="text-align:center"><button class="go" data-a="next">${G.k+1<G.list.length?'Puntos':'¿Quién ha ganado?'}</button></div>`;
 else if(G.ph==='board'){const m=Math.max(1,...G.pts);app.innerHTML=top()+`<div class="box candy rank"><h1 style="font-size:48px;text-align:center">Puntos</h1>${sorted().map((p,n)=>`<div>${av(p,n?0:1)}<span>${esc(name(p))}</span><i class="k${p}" style="width:${G.pts[p]/m*100}%"></i><b>${G.pts[p]}</b></div>`).join('')}</div><div style="text-align:center"><button class="go" data-a="next">Siguiente pregunta</button></div>`}
 else{const r=sorted(),place=p=>G.pts.filter(v=>v>G.pts[p]).length+1,w=r.filter(p=>place(p)===1),ord=[r[1],r[0],...r.slice(2)].filter(p=>p!==undefined);app.innerHTML=`<h1 class="q candy win">¡${w.map(p=>esc(name(p))).join(' y ')} ${w.length>1?'comparten la corona':'gana la Navidad'}!</h1><div class="pod">${ord.map(p=>`<div><div class="${place(p)===1?'bob':''}">${av(p,place(p)===1?1:0)}</div>${esc(name(p))}<br>${G.pts[p]}<i class="k${p}" style="margin-top:26px;height:${([0,24,17,12,9][place(p)]||6)}vh">${bow}<span>${place(p)}</span></i></div>`).join('')}</div><div class="row" style="justify-content:center"><button class="go" data-a="start">Jugar otra vez</button><button data-a="quit">Cambiar jugadores o tema</button></div>${Array.from({length:36},(x,i)=>`<i class="fl k${i%4}" style="left:${i*2.8}%;animation-delay:${-(i*7%40)/10}s;animation-duration:${3+i%4}s"></i>`).join('')}`}
};
document.addEventListener('pointerdown',e=>{const b=e.target.closest('[data-p]');if(b)answer(+b.dataset.p,+b.dataset.o)});
document.addEventListener('click',e=>{if(e.target.closest('#phone'))return;if(e.target.closest('#art')){try{ac??=new(window.AudioContext||window.webkitAudioContext)();ac.resume()}catch(x){}document.body.classList.add('party');[1319,1568,2093,1568,2093,2637].forEach((f,i)=>tone(f,i*.11,.4,.04,'sine'));setTimeout(()=>document.body.classList.remove('party'),2500);return}const b=e.target.closest('button');if(!b)return;const d=b.dataset;
 if(d.p){answer(+d.p,+d.o);return}
 if(d.w){G.ok[d.w]=!G.ok[d.w];if(G.ok[d.w])tone(1047,0,.25,.05);draw()}
 if(d.x){drop(+d.x);return}if(d.mode&&d.mode!==S.mode){if(net()){closeRoom();S.names=S.local||['Jugador 1','Jugador 2','Jugador 3']}else if(d.mode==='net')S.local=S.names;S.mode=d.mode;if(net()){S.names=[];openRoom()}save();draw()}if(d.a==='mando')location.hash='mando';if(d.a==='fin')fin();if(d.a==='full'){const f=document.fullscreenElement?document.exitFullscreen():document.documentElement.requestFullscreen?.();f?.catch?.(()=>{})}
 if(d.t){S.theme=d.t;save();draw()}
 if(d.d){S.own.splice(+d.d,1);save();draw()}
 if(d.a==='start')start();if(d.a==='next')next();
 if(d.a==='pause'){paused=!paused;b.textContent=paused?'Seguir':'Pausa';if(paused)stop();else if(G.ph==='play')play()}
 if(d.a==='music'){S.music=!S.music;b.setAttribute('aria-pressed',S.music);save()}
 if(d.a==='quit'){clearInterval(tick);stop();G={ph:'lobby'};draw()}
 if(d.a==='add'){S.names.push('Jugador '+(S.names.length+1));save();draw()}if(d.a==='drop'){S.names.pop();save();draw()}});
document.addEventListener('keydown',e=>{if(e.target.matches('input,select')||e.repeat||e.ctrlKey||e.metaKey||e.altKey)return;if(!net())for(let p=0;p<4;p++){const o=keys[p].indexOf(e.code);if(o>-1&&G.ph==='play'){e.preventDefault();answer(p,o);return}}if(tv()&&G.ph==='reveal'&&/^Digit[1-4]$/.test(e.code)){const i=e.code[5]-1;if(i<S.names.length){G.ok[i]=!G.ok[i];draw()}return}if((e.code==='Space'||e.code==='Enter')&&!e.target.closest('button')&&tv()&&G.ph==='play'){e.preventDefault();fin();return}
if((e.code==='Space'||e.code==='Enter')&&!e.target.closest('button')&&(G.ph==='reveal'||G.ph==='board')){e.preventDefault();next()}});
app.addEventListener('input',e=>{if(e.target.dataset.n){S.names[e.target.dataset.n]=e.target.value;save()}else if(/^q\d/.test(e.target.id))draft[e.target.id]=e.target.value});
app.addEventListener('change',e=>{if(e.target.id==='len')S.n=+e.target.value;if(e.target.id==='sec')S.sec=+e.target.value;save()});
app.addEventListener('submit',e=>{e.preventDefault();const v=[0,1,2,3,4].map(i=>$('q'+i).value.trim());if(v.some(x=>!x))return;S.own.push(v);draft={};S.open=true;save();draw();$('q0').focus()});
if(net()){S.local=S.names;S.names=[];G={ph:'lobby'};openRoom()}draw();if(G.ph==='read')ask()};
if(Q.has('sala')||Q.has('jugar'))phone(Q.get('sala'));else 
boot();
}</script></body></html>
