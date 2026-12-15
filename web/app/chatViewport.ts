'use client'
import {useEffect, useRef} from 'react'

export function chatSize(width:number,height:number){
 const side=width>=500 && width>height*1.35
 const video=side?Math.min(Math.round(width*.49),Math.round(height*16/9)):
 Math.max(0,Math.floor(Math.min(width*9/16,height*.53,height-76)))
 return {side,video}
}

// Android WebView resizes its window. Mobile browsers may only pan/resize
// the visual viewport, leaving the layout viewport behind the keyboard.
export function useChatViewport(enabled:boolean){
 const layout=useRef<HTMLDivElement>(null)
 useEffect(()=>{
 const root=layout.current
 if(!root||!enabled)return
 const input=root.querySelector<HTMLInputElement>('.compose input')
 const feed=root.querySelector<HTMLElement>('aside .body')
 if(!input||!feed)return
 const vv=window.visualViewport
 const phone=matchMedia('(max-width:870px), (pointer:coarse) and (max-width:1200px)')
 let frame=0,active=false,follow=true
 function reset(){
 active=false
 root!.classList.remove('roomFixed','sideChat','compact','writing')
 document.documentElement.classList.remove('chatOpen')
 }
 function sync(){
 if(!phone.matches){if(active)reset();return}
 const width=vv?.width||innerWidth
 const limit=document.documentElement.clientWidth||width
 const w=Math.floor(Math.min(width,limit)),h=Math.floor(vv?.height||innerHeight)
 // Ignore sideways viewport bounce during keyboard animations, but allow pinch zoom.
 const x=(vv?.scale??1)>1?Math.max(0,Math.min(vv?.offsetLeft||0,limit-w)):0
 const writing=document.activeElement===input
 const {side}=chatSize(w,h)
 const compact=h<585||side
 const top=compact?0:Math.ceil(document.querySelector('header')?.getBoundingClientRect().height||0)
 const video=Math.floor(Math.min((w-14)*9/16,(h-top)*.49))
 if(!active){follow=true;active=true}
 document.documentElement.classList.add('chatOpen')
 root!.classList.add('roomFixed');root!.classList.toggle('writing',writing)
 root!.classList.toggle('sideChat',side)
 root!.classList.toggle('compact',compact)
 const vars={'--chat-w':w,'--chat-h':h-top,'--chat-y':(vv?.offsetTop||0)+top,'--chat-x':x,'--video-size':video}
 for(const [key,value] of Object.entries(vars))root!.style.setProperty(key,value+'px')
 if(follow)feed!.scrollTop=feed!.scrollHeight
 }
 function update(){cancelAnimationFrame(frame);frame=requestAnimationFrame(sync)}
 function track(){if(active)follow=feed!.scrollHeight-feed!.scrollTop-feed!.clientHeight<40}
 input.addEventListener('focus',sync)
 input.addEventListener('blur',update)
 feed.addEventListener('scroll',track)
 window.addEventListener('resize',update)
 window.addEventListener('scroll',update)
 vv?.addEventListener('resize',update)
 vv?.addEventListener('scroll',update)
 sync()
 return()=>{
 cancelAnimationFrame(frame);reset()
 input.removeEventListener('focus',sync)
 input.removeEventListener('blur',update)
 feed.removeEventListener('scroll',track)
 window.removeEventListener('resize',update)
 window.removeEventListener('scroll',update)
 vv?.removeEventListener('resize',update)
 vv?.removeEventListener('scroll',update)
 }
 },[enabled])
 return layout
}
