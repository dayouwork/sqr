
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C

 
 
function onEndCurrentAni_po_qq506807329new_gunner_24371(VkcxZOBMkFn)
{
 if(!VkcxZOBMkFn) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local vurKncnbKa = VkcxZOBMkFn.getVar("skill").get_vector(0);
 switch(vurKncnbKa)
 {
 case 232: 
 if(VkcxZOBMkFn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 233: 
 if(!VkcxZOBMkFn.isMyControlObject())return;
 local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
 switch(SSsGIeZQV0ILgHq)
 {
 case 1:
 local Ha7AArifZyABXgvuQ = VkcxZOBMkFn.getVar("state").get_vector(0); 
 switch(Ha7AArifZyABXgvuQ)
 {
 case 11: 
 case 13: 
 VkcxZOBMkFn.addSetStatePacket(Ha7AArifZyABXgvuQ + 1, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 14: 
 local JAbCuDmeR_P = VkcxZOBMkFn.getVar().get_vector(4); 
 if(JAbCuDmeR_P > 0)
 VkcxZOBMkFn.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 else
 VkcxZOBMkFn.addSetStatePacket(15, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 15: 
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 case 2:
 case 3:
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 case 234: 
 if(VkcxZOBMkFn.isMyControlObject() && VkcxZOBMkFn.getVar("state").get_vector(0) == 10)
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 235: 
 if(VkcxZOBMkFn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 236: 
 if(VkcxZOBMkFn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 237: 
 if(VkcxZOBMkFn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 240: 
 if(VkcxZOBMkFn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 242: 
 if(!VkcxZOBMkFn.isMyControlObject()) return;
 local Ha7AArifZyABXgvuQ = VkcxZOBMkFn.getVar("state").get_vector(0); 
 switch(Ha7AArifZyABXgvuQ)
 {
 case 12: 
 VkcxZOBMkFn.addSetStatePacket(13, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 14: 
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
//  case 243: 
//  if(!VkcxZOBMkFn.isMyControlObject()) return;
//  local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
//  if(SSsGIeZQV0ILgHq == 2) 
//  sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
//  break;
 case 244: 
 if(!VkcxZOBMkFn.isMyControlObject()) return;
 local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
 if(SSsGIeZQV0ILgHq == 1) 
 {
 local Ha7AArifZyABXgvuQ = VkcxZOBMkFn.getState(); 
 switch(Ha7AArifZyABXgvuQ)
 {
 case 13:
 VkcxZOBMkFn.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 14:
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 }
 else if(SSsGIeZQV0ILgHq == 2) 
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 case 245: 
 if(!VkcxZOBMkFn.isMyControlObject())return;
 local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
 local Ha7AArifZyABXgvuQ = VkcxZOBMkFn.getVar("state").get_vector(0); 
 if(SSsGIeZQV0ILgHq == 1) 
 {
 if(Ha7AArifZyABXgvuQ == 11)
 VkcxZOBMkFn.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else if(Ha7AArifZyABXgvuQ == 13)
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 }
 else if(SSsGIeZQV0ILgHq == 2) 
 switch(Ha7AArifZyABXgvuQ)
 {
 case 10:
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 case 246: 
 if(!VkcxZOBMkFn.isMyControlObject())return;
 local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
 switch(SSsGIeZQV0ILgHq)
 {
 case 1:
 local Ha7AArifZyABXgvuQ = VkcxZOBMkFn.getVar("state").get_vector(0); 
 switch(Ha7AArifZyABXgvuQ)
 {
 case 11: 
 local Df0UwnEclYNyO6k4UbAhZc = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(Df0UwnEclYNyO6k4UbAhZc); 
 sq_IntVectorPush(Df0UwnEclYNyO6k4UbAhZc, 1); 
 VkcxZOBMkFn.addSetStatePacket(12, Df0UwnEclYNyO6k4UbAhZc, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 12: 
 local yZ9x4ONMvDVMNuj_ALML = VkcxZOBMkFn.getVar().get_vector(1); 
 if(yZ9x4ONMvDVMNuj_ALML > 0)
 {
 local Df0UwnEclYNyO6k4UbAhZc = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(Df0UwnEclYNyO6k4UbAhZc); 
 sq_IntVectorPush(Df0UwnEclYNyO6k4UbAhZc, 2); 
 sq_IntVectorPush(Df0UwnEclYNyO6k4UbAhZc, sq_getRandom(0, 3)); 
 VkcxZOBMkFn.addSetStatePacket(12, Df0UwnEclYNyO6k4UbAhZc, STATE_PRIORITY_AUTO, false, ""); 
 }
 else 
 VkcxZOBMkFn.addSetStatePacket(13, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 13: 
 local bzF8zGun_nCR3AEM1hjG = VkcxZOBMkFn.getVar().get_vector(2); 
 local RX_SpdRNUpwg_CGg = VkcxZOBMkFn.sq_FindFirstTarget(0, bzF8zGun_nCR3AEM1hjG, 80, 200);
 if(RX_SpdRNUpwg_CGg) 
 {
 local Df0UwnEclYNyO6k4UbAhZc = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(Df0UwnEclYNyO6k4UbAhZc); 
 sq_IntVectorPush(Df0UwnEclYNyO6k4UbAhZc, RX_SpdRNUpwg_CGg.getXPos()); 
 sq_IntVectorPush(Df0UwnEclYNyO6k4UbAhZc, RX_SpdRNUpwg_CGg.getYPos()); 
 VkcxZOBMkFn.addSetStatePacket(14, Df0UwnEclYNyO6k4UbAhZc, STATE_PRIORITY_AUTO, false, ""); 
 }
 else 
 VkcxZOBMkFn.addSetStatePacket(16, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 15: 
 VkcxZOBMkFn.addSetStatePacket(16, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 16: 
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 case 2: 
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 case 247: 
 if(!VkcxZOBMkFn.isMyControlObject())return;
 local SSsGIeZQV0ILgHq = VkcxZOBMkFn.getVar("subType").get_vector(0); 
 switch(SSsGIeZQV0ILgHq)
 {
 case 2:
 case 3:
 sq_SendDestroyPacketPassiveObject(VkcxZOBMkFn); 
 break;
 }
 break;
 }
} 
 
