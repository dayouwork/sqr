
function onEndCurrentAni_po_qq506807329new_mage_24372(i68zCTRD5IyFKhN8_6SbQ)
{
 if(!i68zCTRD5IyFKhN8_6SbQ) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local Y2pd_eHzydfej210WBsZC = i68zCTRD5IyFKhN8_6SbQ.getVar("skill").get_vector(0);
 switch(Y2pd_eHzydfej210WBsZC)
 {
 case 245: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject()) return;
 if(i68zCTRD5IyFKhN8_6SbQ.getVar().get_obj_vector_size() <= 0) 
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 else
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 55:
 switch(i68zCTRD5IyFKhN8_6SbQ.getState())
 {
 case 10:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 case 11:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 }
 break;
 case 58:
 switch(i68zCTRD5IyFKhN8_6SbQ.getState())
 {
 case 10:
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 12:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 }
 break;
 case 27:
 switch(i68zCTRD5IyFKhN8_6SbQ.getState())
 {
 case 12:
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 11:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 }
 break;
 case 59:
 switch(i68zCTRD5IyFKhN8_6SbQ.getState())
 {
 case 10:
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 12:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 case 20:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 case 21:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 case 22:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ);
 break;
 }
 break;
 case 247: 
 if(i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 249: 
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 if(i68zCTRD5IyFKhN8_6SbQ.isMyControlObject() && J8t42ORu_29dv59mTkBE == 10)
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 250: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 if(J8t42ORu_29dv59mTkBE == 10)
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else if(J8t42ORu_29dv59mTkBE == 11)
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 251: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 if(J8t42ORu_29dv59mTkBE == 13)
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else if(J8t42ORu_29dv59mTkBE == 14)
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 252: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local GwKlvQKNkAoKFxb5RVg = i68zCTRD5IyFKhN8_6SbQ.getVar("subType").get_vector(0);
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 switch(GwKlvQKNkAoKFxb5RVg)
 {
 case 1:
 switch(J8t42ORu_29dv59mTkBE)
 {
 case 10:
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 12:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 }
 break;
 }
 break;
 case 253: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 if(J8t42ORu_29dv59mTkBE == 10) 
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 131: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getState(); 
 if(J8t42ORu_29dv59mTkBE != 13)
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(J8t42ORu_29dv59mTkBE + 1, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 133: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 if(J8t42ORu_29dv59mTkBE == 10) 
 {
 local WXCW2mgAYsAXx11VFuoolOX = i68zCTRD5IyFKhN8_6SbQ.sq_FindFirstTarget(-400, 400, 400, 400); 
 if(WXCW2mgAYsAXx11VFuoolOX) 
 {
 local VBmUotMtBdKO6FjnJ7paN9lV = sq_GetGlobalIntVector();
 sq_IntVectorClear(VBmUotMtBdKO6FjnJ7paN9lV);
 sq_IntVectorPush(VBmUotMtBdKO6FjnJ7paN9lV, WXCW2mgAYsAXx11VFuoolOX.getXPos()); 
 sq_IntVectorPush(VBmUotMtBdKO6FjnJ7paN9lV, WXCW2mgAYsAXx11VFuoolOX.getYPos()); 
 sq_IntVectorPush(VBmUotMtBdKO6FjnJ7paN9lV, WXCW2mgAYsAXx11VFuoolOX.getZPos() + sq_GetObjectHeight(WXCW2mgAYsAXx11VFuoolOX) / 2); 
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, VBmUotMtBdKO6FjnJ7paN9lV, STATE_PRIORITY_AUTO, false, ""); 
 }
 else
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 else
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 134: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 132: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local GwKlvQKNkAoKFxb5RVg = i68zCTRD5IyFKhN8_6SbQ.getVar("subType").get_vector(0);
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 switch(J8t42ORu_29dv59mTkBE)
 {
 case 10:
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 12:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 }
 break;
 case 135: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 switch(J8t42ORu_29dv59mTkBE)
 {
 case 10: 
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 12:
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 }
 break;
 case 136: 
 if(!i68zCTRD5IyFKhN8_6SbQ.isMyControlObject())return;
 local GwKlvQKNkAoKFxb5RVg = i68zCTRD5IyFKhN8_6SbQ.getVar("subType").get_vector(0); 
 switch(GwKlvQKNkAoKFxb5RVg)
 {
 case 2: 
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 }
 break;
 case 139: 
 local GwKlvQKNkAoKFxb5RVg = i68zCTRD5IyFKhN8_6SbQ.getVar("subType").get_vector(0); 
 local J8t42ORu_29dv59mTkBE = i68zCTRD5IyFKhN8_6SbQ.getVar("state").get_vector(0); 
 switch(GwKlvQKNkAoKFxb5RVg)
 {
 case 1: 
 if(J8t42ORu_29dv59mTkBE != 13) 
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(J8t42ORu_29dv59mTkBE + 1, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 case 3: 
 if(J8t42ORu_29dv59mTkBE != 12) 
 i68zCTRD5IyFKhN8_6SbQ.addSetStatePacket(J8t42ORu_29dv59mTkBE + 1, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 else
 sq_SendDestroyPacketPassiveObject(i68zCTRD5IyFKhN8_6SbQ); 
 break;
 }
 break;
 }
} 
 
