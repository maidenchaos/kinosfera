class VoiceCapture extends AudioWorkletProcessor {
 constructor(){
  super()
  this.sum=this.count=this.phase=this.index=0
  this.chunk=new Uint8Array(2400)
 }
 process(inputs){
  const samples=inputs[0]?.[0]
  if(samples)for(const x of samples){
   this.sum+=x;this.count++;this.phase+=12000
   if(this.phase>=sampleRate){
    const y=Math.min(1,Math.max(-1,this.sum/this.count))
    this.chunk[this.index++]=128+Math.round(127*Math.sign(y)*Math.log1p(255*Math.abs(y))/Math.log(256))
    this.phase-=sampleRate;this.count=this.sum=0
    if(this.index===this.chunk.length){
     this.port.postMessage(this.chunk)
     this.index=0
    }
   }
  }
  return true
 }
}
registerProcessor('voice-capture',VoiceCapture)
