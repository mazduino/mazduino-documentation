-- Mazduino WBO: lower the pump control gain. Steps: wbo-can-controller page of the wiki
G=50 -- pump gain in percent: 100 = firmware default, do not go under 40
B=getCalibration("widebandOnSecondBus")==1 and 2 or 1 -- CAN bus of the wideband
-- Needs wideband firmware from 2025-07 or newer; older units ignore this frame.
-- The gain is not stored in the wideband, so it is sent again every second.
-- The frame repeats the ECU's own status: battery voltage and heater allowed.
setTickRate(1)
function onTick()
local v=math.floor((getSensor("BatteryVoltage") or 0)*10)
if v>255 then v=255 end
local h=0
if getCalibration("forceO2Heating")==1 or getEngineState()==2 then h=1 end
txCan(B,0x0EF50000,1,{v,h,G})
end
print("WBO: pump gain "..G.."% on CAN"..B)
