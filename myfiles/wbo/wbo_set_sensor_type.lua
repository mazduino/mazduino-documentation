-- Mazduino WBO: set sensor type. Steps: wbo-can-controller page of the wiki
B=1 -- CAN bus: 1 = CAN1, 2 = CAN2
T=2 -- new type: 1 = LSU 4.2, 2 = LSU ADV
D=0x190 -- WBO data frame ID
setTickRate(10)
canRxAdd(B,0x727573)
canRxAdd(B,D)
s,n,k,p,h,y,a,f,ft=0,0,0,0,0,0,false,nil,-99
function onCanRx(b,id,l,d)
if id==D then f=d[2] ft=k
elseif l==8 then p=p+1 h=d[1] y=d[3]*12+d[4]
elseif l==0 then a=true end
end
function g(c,m) setLuaGauge(1,c) if m then print("WBO: "..m) end s=-1 end
print("WBO: looking for the wideband")
function onTick()
k=k+1 n=n+1
if s==0 and n>30 then p=0 n=0 s=1 txCan(B,0x0EF60000,1,{255})
elseif s==1 and n>10 then
if p==0 then setLuaGauge(1,1) print("WBO: no answer, check wiring and B") s=0 n=0
elseif p>1 then g(2,"more than one wideband, nothing changed")
elseif y<313 then g(3,"wideband firmware too old, update it first")
else s=2 n=0 end
elseif s==2 then
if k-ft>10 then if n>20 then g(1,"no data frame, check D") end
elseif f&2==0 then g(7,"type is not LSU 4.9 already, nothing changed")
elseif (getSensor("Rpm") or 0)>0 then setLuaGauge(1,4) if n==1 then print("WBO: engine running, stop it") end
else a=false txCan(B,0x0EF70000,1,{h,T}) setLuaGauge(1,5) s=3 n=0 end
elseif s==3 then
if a and k-ft<3 and f&2==0 then g(6,"done, turn the ignition off and on again")
elseif n>20 then g(8,"no confirmation, nothing changed") end
end
end
