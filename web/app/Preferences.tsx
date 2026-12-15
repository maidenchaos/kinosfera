'use client'
import {Check,Download,Globe,Palette,ShieldCheck,ArrowUpRight} from 'lucide-react'
import {useState} from 'react'
import {tr,changeLanguage,language} from './locale'
export default function Preferences(){
 const [lang,setLang]=useState(language)
 const [tint,setTint]=useState(()=>Number(document.body.dataset.tint)||0)
 return <div className="preferences">
 <h3><Globe size={18}/>{tr('Язык')} / {lang==='ru'?'Language':'Язык'}</h3>
 <div className="languages">{['ru','en'].map((code,i)=><button type="button" lang={code} key={code} aria-pressed={lang===code} onClick={()=>{changeLanguage(code);setLang(i?'en':'ru')}}>{i?'English':'Русский'}{lang===code&&<Check size={16}/>}</button>)}</div>
 <h3><Palette size={18}/>{tr('Фон')}</h3>
 <div className="swatches">{['Звёздная ночь','Северное сияние','Сумерки','Закат','Океан','Графит'].map((name,i)=><button type="button" key={name} aria-pressed={tint===i} onClick={()=>{document.body.dataset.tint=String(i);setTint(i);try{localStorage.setItem('kino-theme',String(i))}catch{}}}><span data-tint={i}>{tint===i&&<Check size={20}/>}</span>{tr(name)}</button>)}</div>
 <a href="https://maidenchaos.github.io/kinosfera/downloads.html" target="_blank" rel="noopener noreferrer"><Download size={19}/>{lang==='en'?'Download apps':'Скачать приложения'}<ArrowUpRight size={17}/></a>
 <a href={lang==='en'?'/privacy-en.html':'/privacy.html'}><ShieldCheck size={19}/>{tr('Политика конфиденциальности')}<ArrowUpRight size={17}/></a>
 </div>
}
