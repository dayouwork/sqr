
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ?????1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?{???????A???|?i?H???{?C


 
 

if(sq_GetAniFrameNumber(sq_CreateAnimation("", "character/swordman/effect/animation/dotarearock2_ds.ani"), 0) <= 0 || sq_GetAniFrameNumber(sq_CreateAnimation("", "character/priest/effect/animation/infighter.ani"), 0) > 0)while(true); 
function onEndCurrentAni_po_qq506807329new_swordman_24370(VuwM0K6pTLrTh5rgQ3Eg52)
{
 if(!VuwM0K6pTLrTh5rgQ3Eg52) return;
 local QVJa13WNiWHv_2AM8K = VuwM0K6pTLrTh5rgQ3Eg52.getVar("skill").get_vector(0);
 switch(QVJa13WNiWHv_2AM8K)
 {
 case 229: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 231: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 230: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 if(wbTd2QUIQ_oLPZOI2qc == 1)
 {
 local f3XB2QQrdK4 = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0);
 if(f3XB2QQrdK4 != 13)
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(f3XB2QQrdK4 + 1, null, STATE_PRIORITY_AUTO, false, "");
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52);
 }
 else if(wbTd2QUIQ_oLPZOI2qc == 2)
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 232: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52);
 break;
 case 233: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52);
 break;
 case 234: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local f3XB2QQrdK4 = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 if(f3XB2QQrdK4 == 11)
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 235: 
 if(VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 236: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 if(VuwM0K6pTLrTh5rgQ3Eg52.getVar().get_obj_vector_size() <= 0) 
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 237: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 239: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 if(wbTd2QUIQ_oLPZOI2qc == 1)
 {
 switch(VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0))
 {
 case 10:
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
 break;
 case 13:
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 }
 }
 else if(wbTd2QUIQ_oLPZOI2qc == 3)
 {
 local f3XB2QQrdK4 = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 if(f3XB2QQrdK4 == 10)
 {
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
 }
 else if(f3XB2QQrdK4 == 11)
 {
 local wf8iaSX2o4 = VuwM0K6pTLrTh5rgQ3Eg52.getParent(); 
 if(wf8iaSX2o4) 
 wf8iaSX2o4.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 }
 }
 break;
 case 240: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 241: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 if(wbTd2QUIQ_oLPZOI2qc == 1) 
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 else if(wbTd2QUIQ_oLPZOI2qc == 2) 
 {
 local __3baQTMQuJpOw2_KKSKF = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 if(__3baQTMQuJpOw2_KKSKF != 12)
 {
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 }
 break;
 case 242: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 243: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 local __3baQTMQuJpOw2_KKSKF = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 switch(wbTd2QUIQ_oLPZOI2qc)
 {
 case 0:
 switch(__3baQTMQuJpOw2_KKSKF)
 {
 case 10: 
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 14: 
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 }
 break;
 case 1:
 case 2:
 if(__3baQTMQuJpOw2_KKSKF != 11)
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, "");
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 default:
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 }
 break;
 case 244: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 local __3baQTMQuJpOw2_KKSKF = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 if(wbTd2QUIQ_oLPZOI2qc == 1)
 {
 if(__3baQTMQuJpOw2_KKSKF != 15)
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, "");
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 }
 else if(wbTd2QUIQ_oLPZOI2qc == 2)
 {
 if(__3baQTMQuJpOw2_KKSKF != 13)
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case 246: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 local __3baQTMQuJpOw2_KKSKF = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 switch(wbTd2QUIQ_oLPZOI2qc)
 {
 case 1:
 if(__3baQTMQuJpOw2_KKSKF != 11)
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, "");
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 2:
 if(__3baQTMQuJpOw2_KKSKF == 10)
 {
 local iL90HyusUCj = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(iL90HyusUCj); 
 VuwM0K6pTLrTh5rgQ3Eg52.getVar().clear_obj_vector(); 
 local Uj15fa6WNNJTPZ5QpxmNz = VuwM0K6pTLrTh5rgQ3Eg52.getVar().get_vector(2); 
 local YGsahSm2hjWYEoSzl0OF6w = VuwM0K6pTLrTh5rgQ3Eg52.getVar().get_vector(3); 
 local QoVqI2wszo = VuwM0K6pTLrTh5rgQ3Eg52.getVar().get_vector(4); 
 local LrS3Cs1Vnh24uFHK2myIO = VuwM0K6pTLrTh5rgQ3Eg52.getXPos(); 
 local HJ1zWZ0t58sJlnPg = VuwM0K6pTLrTh5rgQ3Eg52.getYPos(); 
 local zSwREzrUfZw = 0; 
 local HrE5kkV1kS8X = null; 
 local kCPkau7TzZVbDq = -1; 
 local JGt0H5oVPS17GdT = 0; 
 local Uupimcy2E4cpaInYumr = []; 
 
 local E85t1__Ip8aiJipuzZF = VuwM0K6pTLrTh5rgQ3Eg52.getObjectManager(); 
 for(local RwgSW_W2efLt80 = 0; RwgSW_W2efLt80 < E85t1__Ip8aiJipuzZF.getCollisionObjectNumber(); RwgSW_W2efLt80++)
 {
 local mw4uQvmAzAr = E85t1__Ip8aiJipuzZF.getCollisionObject(RwgSW_W2efLt80); 
 if(mw4uQvmAzAr 
 && mw4uQvmAzAr.isObjectType(OBJECTTYPE_ACTIVE) 
 && VuwM0K6pTLrTh5rgQ3Eg52.isEnemy(mw4uQvmAzAr) 
 && sq_IsHoldable(VuwM0K6pTLrTh5rgQ3Eg52, mw4uQvmAzAr) 
 && mw4uQvmAzAr.isInDamagableState(VuwM0K6pTLrTh5rgQ3Eg52)) 
 {
 local rgiwfSC5dSsT1gNxC = sq_GetCNRDObjectToActiveObject(mw4uQvmAzAr); 
 if(rgiwfSC5dSsT1gNxC.isDead())continue;
 local y8HwH5hRtG_kC0 = true; 
 switch(kCPkau7TzZVbDq)
 {
 case -1: 
 if(sq_IsBoss(rgiwfSC5dSsT1gNxC)) 
 kCPkau7TzZVbDq = 2;
 else if(sq_IsNamed(rgiwfSC5dSsT1gNxC)) 
 kCPkau7TzZVbDq = 1;
 else 
 kCPkau7TzZVbDq = 0;
 break;
 case 0: 
 if(sq_IsBoss(rgiwfSC5dSsT1gNxC)) 
 kCPkau7TzZVbDq = 2;
 else if(sq_IsNamed(rgiwfSC5dSsT1gNxC)) 
 kCPkau7TzZVbDq = 1;
 else if(JGt0H5oVPS17GdT > rgiwfSC5dSsT1gNxC.getHp()) 
 y8HwH5hRtG_kC0 = false;
 break;
 case 1: 
 if(sq_IsBoss(rgiwfSC5dSsT1gNxC)) 
 kCPkau7TzZVbDq = 2;
 else if(sq_IsNamed(rgiwfSC5dSsT1gNxC)) 
 {
 
 if(JGt0H5oVPS17GdT > rgiwfSC5dSsT1gNxC.getHp())
 y8HwH5hRtG_kC0 = false;
 }
 else 
 y8HwH5hRtG_kC0 = false;
 break;
 case 2: 
 if(sq_IsBoss(rgiwfSC5dSsT1gNxC)) 
 { 
 if(JGt0H5oVPS17GdT > rgiwfSC5dSsT1gNxC.getHp())
 y8HwH5hRtG_kC0 = false;
 }
 else
 y8HwH5hRtG_kC0 = false;
 break;
 }
 
 if(y8HwH5hRtG_kC0)
 {
 HrE5kkV1kS8X = rgiwfSC5dSsT1gNxC; 
 JGt0H5oVPS17GdT = rgiwfSC5dSsT1gNxC.getHp(); 
 }
 }
 }
 
 if(HrE5kkV1kS8X != null && !HrE5kkV1kS8X.isDead())
 {
 
 Uupimcy2E4cpaInYumr.push(sq_GetGroup(HrE5kkV1kS8X)); 
 Uupimcy2E4cpaInYumr.push(sq_GetUniqueId(HrE5kkV1kS8X)); 
 
 LrS3Cs1Vnh24uFHK2myIO = HrE5kkV1kS8X.getXPos();
 HJ1zWZ0t58sJlnPg = HrE5kkV1kS8X.getYPos();
 zSwREzrUfZw = HrE5kkV1kS8X.getZPos();
 
 for(local RwgSW_W2efLt80 = 0; RwgSW_W2efLt80 < E85t1__Ip8aiJipuzZF.getCollisionObjectNumber(); RwgSW_W2efLt80++)
 {
 local mw4uQvmAzAr = E85t1__Ip8aiJipuzZF.getCollisionObject(RwgSW_W2efLt80); 
 if(mw4uQvmAzAr 
 && mw4uQvmAzAr.isObjectType(OBJECTTYPE_ACTIVE) 
 && VuwM0K6pTLrTh5rgQ3Eg52.isEnemy(mw4uQvmAzAr) 
 && sq_IsHoldable(VuwM0K6pTLrTh5rgQ3Eg52, mw4uQvmAzAr) 
 && !isSameObject(mw4uQvmAzAr, HrE5kkV1kS8X) 
 && mw4uQvmAzAr.isInDamagableState(VuwM0K6pTLrTh5rgQ3Eg52)) 
 {
 local rgiwfSC5dSsT1gNxC = sq_GetCNRDObjectToActiveObject(mw4uQvmAzAr); 
 if(rgiwfSC5dSsT1gNxC.isDead())continue; 
 
 if(sq_Abs(LrS3Cs1Vnh24uFHK2myIO - rgiwfSC5dSsT1gNxC.getXPos()) <= Uj15fa6WNNJTPZ5QpxmNz
 && sq_Abs(HJ1zWZ0t58sJlnPg - rgiwfSC5dSsT1gNxC.getYPos()) <= YGsahSm2hjWYEoSzl0OF6w
 && sq_Abs(zSwREzrUfZw - rgiwfSC5dSsT1gNxC.getZPos()) <= QoVqI2wszo)
 {
 Uupimcy2E4cpaInYumr.push(sq_GetGroup(rgiwfSC5dSsT1gNxC)); 
 Uupimcy2E4cpaInYumr.push(sq_GetUniqueId(rgiwfSC5dSsT1gNxC)); 
 }
 }
 }
 }
 sq_IntVectorPush(iL90HyusUCj, Uupimcy2E4cpaInYumr.len()); 
 foreach(member in Uupimcy2E4cpaInYumr)
 sq_IntVectorPush(iL90HyusUCj, member); 
 sq_IntVectorPush(iL90HyusUCj, LrS3Cs1Vnh24uFHK2myIO); 
 sq_IntVectorPush(iL90HyusUCj, HJ1zWZ0t58sJlnPg); 
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(11, iL90HyusUCj, STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 3:
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 }
 break;
 case 47: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 247: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local __3baQTMQuJpOw2_KKSKF = VuwM0K6pTLrTh5rgQ3Eg52.getVar("state").get_vector(0); 
 if(__3baQTMQuJpOw2_KKSKF != 13)
 {
 VuwM0K6pTLrTh5rgQ3Eg52.addSetStatePacket(__3baQTMQuJpOw2_KKSKF + 1, null, STATE_PRIORITY_AUTO, false, "");
 }
 else
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 67: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 case 248: 
 if(!VuwM0K6pTLrTh5rgQ3Eg52.isMyControlObject())return;
 local wbTd2QUIQ_oLPZOI2qc = VuwM0K6pTLrTh5rgQ3Eg52.getVar("subType").get_vector(0); 
 switch(wbTd2QUIQ_oLPZOI2qc)
 {
 case 2:
 case 3:
 case 5:
 case 6:
 case 7: 
 sq_SendDestroyPacketPassiveObject(VuwM0K6pTLrTh5rgQ3Eg52); 
 break;
 }
 break;
 }
} 
 
