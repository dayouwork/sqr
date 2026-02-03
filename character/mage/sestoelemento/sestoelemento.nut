
function checkExecutableSkill_mage_sestoelemento(WUt78Hfr5maOr61h)
{
 if(!WUt78Hfr5maOr61h) return false; 
 local VduwELL0Qd8fvf3X = WUt78Hfr5maOr61h.sq_IsUseSkill(253); 
 if(VduwELL0Qd8fvf3X) 
 {
 
 WUt78Hfr5maOr61h.sq_IsEnterSkillLastKeyUnits(253);
 WUt78Hfr5maOr61h.sq_IntVectClear();
 WUt78Hfr5maOr61h.sq_IntVectPush(0); 
 WUt78Hfr5maOr61h.sq_AddSetStatePacket(253, STATE_PRIORITY_USER, true); 
 return true; 
 }
 return false; 
} 

 
function checkCommandEnable_mage_sestoelemento(sKTs7Mge_dHObp08adng6)
{
 if(!sKTs7Mge_dHObp08adng6) return false; 
 local bkosumujWxp1t5 = sKTs7Mge_dHObp08adng6.sq_GetState(); 
 if(bkosumujWxp1t5 == STATE_STAND) 
 return true; 
 if(bkosumujWxp1t5 == STATE_ATTACK) 
 {
 return sKTs7Mge_dHObp08adng6.sq_IsCommandEnable(253); 
 }
 return true; 
} 

function onSetState_mage_sestoelemento(UsK7tOC3vhb1sGfkRSs, HKIXBymOsNnvUyL, dzu_8ogdiYVZFI9u2, KDTBw_8rOnL0s5VLe)
{
 if(!UsK7tOC3vhb1sGfkRSs) return; 
 UsK7tOC3vhb1sGfkRSs.sq_StopMove(); 
 local QfyclaRopIVR = UsK7tOC3vhb1sGfkRSs.sq_GetVectorData(dzu_8ogdiYVZFI9u2, 0); 
 UsK7tOC3vhb1sGfkRSs.setSkillSubState(QfyclaRopIVR); 
 switch(QfyclaRopIVR)
 {
 case 0: 
 UsK7tOC3vhb1sGfkRSs.sq_SetCurrentAnimation(120); 
 local gxek7LooiKCQJcupKBCc_S = sq_GetSkillLevel(UsK7tOC3vhb1sGfkRSs, 253); 
 local sapapZUlo4AQb8TH0CZr = sq_GetCastTime(UsK7tOC3vhb1sGfkRSs, 253, gxek7LooiKCQJcupKBCc_S); 
 sq_StartDrawCastGauge(UsK7tOC3vhb1sGfkRSs, sapapZUlo4AQb8TH0CZr, true); 
 local lCRHfMzA09JcHM7Hb = UsK7tOC3vhb1sGfkRSs.sq_GetLevelData(253, 5, gxek7LooiKCQJcupKBCc_S); 
 local cWgEv6CAqe8CQ6n9ZhIcBXrO = UsK7tOC3vhb1sGfkRSs.getCurrentAnimation(); 
 local VC4Oqb0zBxR8Ag = cWgEv6CAqe8CQ6n9ZhIcBXrO.getDelaySum(false); 
 
 UsK7tOC3vhb1sGfkRSs.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
 local VRHuW5mPNU6P821cg = cWgEv6CAqe8CQ6n9ZhIcBXrO.getDelaySum(false); 
 local kWwJ10U8lTRV0909Wp5 = VRHuW5mPNU6P821cg.tofloat() / VC4Oqb0zBxR8Ag.tofloat(); 
 local uedw724HZjCMtzhGs4EGQzTC = (sapapZUlo4AQb8TH0CZr.tofloat() * kWwJ10U8lTRV0909Wp5).tointeger(); 
 UsK7tOC3vhb1sGfkRSs.getVar().setBool(0, false); 
 UsK7tOC3vhb1sGfkRSs.getVar().clear_vector(); 
 UsK7tOC3vhb1sGfkRSs.getVar().push_vector(uedw724HZjCMtzhGs4EGQzTC); 
 UsK7tOC3vhb1sGfkRSs.getVar().push_vector(lCRHfMzA09JcHM7Hb); 
 break;
 case 1: 
 local wYBOMlOjkn7 = UsK7tOC3vhb1sGfkRSs.sq_GetVectorData(dzu_8ogdiYVZFI9u2, 1); 
 local sapapZUlo4AQb8TH0CZr = UsK7tOC3vhb1sGfkRSs.getVar().get_vector(0); 
 local lCRHfMzA09JcHM7Hb = UsK7tOC3vhb1sGfkRSs.getVar().get_vector(1); 
 UsK7tOC3vhb1sGfkRSs.sq_SetCurrentAnimation(119); 
 local gxek7LooiKCQJcupKBCc_S = sq_GetSkillLevel(UsK7tOC3vhb1sGfkRSs, 253); 
 local UHDs4n6ZWlTzq5hTjBy = UsK7tOC3vhb1sGfkRSs.sq_GetLevelData(253, 3, gxek7LooiKCQJcupKBCc_S); 
 local FyCQA2whP1OAlP13NLb = UsK7tOC3vhb1sGfkRSs.sq_GetLevelData(253, 4, gxek7LooiKCQJcupKBCc_S); 
 local llnSLIDVAkzRQyXfXwW = sq_GetUniformVelocity(UHDs4n6ZWlTzq5hTjBy, FyCQA2whP1OAlP13NLb, wYBOMlOjkn7 - sapapZUlo4AQb8TH0CZr, lCRHfMzA09JcHM7Hb); 
 UsK7tOC3vhb1sGfkRSs.getVar().clear_vector(); 
 UsK7tOC3vhb1sGfkRSs.getVar().push_vector(llnSLIDVAkzRQyXfXwW); 
 UsK7tOC3vhb1sGfkRSs.sq_PlaySound("WZ_SESTOELEMENTO_CAST");
 break;
 case 2: 
 UsK7tOC3vhb1sGfkRSs.sq_SetCurrentAnimation(121);
 UsK7tOC3vhb1sGfkRSs.sq_PlaySound("WZ_SESTOELEMENTO");
 break;
 case 3: 
 UsK7tOC3vhb1sGfkRSs.sq_SetCurrentAnimation(122);
 break;
 }
 if(QfyclaRopIVR != 0) 
 UsK7tOC3vhb1sGfkRSs.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
} 

function onKeyFrameFlag_mage_sestoelemento(yfomiVbKSHOa6XPVU, FSycI4zhW64r8Kuy)
{
 if(!yfomiVbKSHOa6XPVU)return false;
 local Aqy2dRsvQS5C160n3Z5 = yfomiVbKSHOa6XPVU.getSkillSubState(); 
 switch(Aqy2dRsvQS5C160n3Z5)
 {
 case 1: 
 if(FSycI4zhW64r8Kuy == 2)
 {
 if(yfomiVbKSHOa6XPVU.sq_IsMyControlObject())
 {
 local YUr6ZsjDbIL4Lo = sq_GetSkillLevel(yfomiVbKSHOa6XPVU, 253); 
 
 yfomiVbKSHOa6XPVU.sq_StartWrite();
 yfomiVbKSHOa6XPVU.sq_WriteDword(253); 
 yfomiVbKSHOa6XPVU.sq_WriteDword(yfomiVbKSHOa6XPVU.sq_GetBonusRateWithPassive(253, 253, 1, 1.0)); 
 yfomiVbKSHOa6XPVU.sq_WriteDword(yfomiVbKSHOa6XPVU.sq_GetBonusRateWithPassive(253, 253, 2, 1.0)); 
 yfomiVbKSHOa6XPVU.sq_WriteDword(yfomiVbKSHOa6XPVU.sq_GetLevelData(253, 0, YUr6ZsjDbIL4Lo)); 
 yfomiVbKSHOa6XPVU.sq_WriteDword(yfomiVbKSHOa6XPVU.getVar().get_vector(0)); 
 yfomiVbKSHOa6XPVU.sq_SendCreatePassiveObjectPacket(24372, 0, 290, -150, 0);
 }
 }
 break;
 case 3: 
 if(FSycI4zhW64r8Kuy == 1)
 {
 if(yfomiVbKSHOa6XPVU.sq_IsMyControlObject()) 
 {
 local Fkkh7CM7af = yfomiVbKSHOa6XPVU.getMyPassiveObjectCount(24372); 
 if(Fkkh7CM7af > 0)
 {
 for(local R_3U5MqM01B991rmM = 0; R_3U5MqM01B991rmM < Fkkh7CM7af; R_3U5MqM01B991rmM++)
 {
 local C03A5u6RzMdRmXPgDjOKWZX = yfomiVbKSHOa6XPVU.getMyPassiveObject(24372, R_3U5MqM01B991rmM); 
 if(!C03A5u6RzMdRmXPgDjOKWZX) continue; 
 if(C03A5u6RzMdRmXPgDjOKWZX.getVar("skill").get_vector(0) == 253
 && C03A5u6RzMdRmXPgDjOKWZX.getVar("state").get_vector(0) != 10)
 {
 
 local h0GiigCsMrkfkJCGmzceEgl = sq_GetGlobalIntVector();
 sq_IntVectorClear(h0GiigCsMrkfkJCGmzceEgl);
 C03A5u6RzMdRmXPgDjOKWZX.addSetStatePacket(10, h0GiigCsMrkfkJCGmzceEgl, STATE_PRIORITY_AUTO, false, "");
 }
 }
 }
 }
 }
 break;
 }
 return true;
} 

function onEndState_mage_sestoelemento(XtaFd_6Y5lh, RG4UJAB_Fk7IIHP5VQv)
{
 if(!XtaFd_6Y5lh) return;
 if(RG4UJAB_Fk7IIHP5VQv != 253)
 sq_EndDrawCastGauge(XtaFd_6Y5lh); 
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(XtaFd_6Y5lh, "character/mage/appendage/ap_chargingeffect.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(XtaFd_6Y5lh, "character/mage/appendage/ap_chargingeffect.nut");
} 

function onProcCon_mage_sestoelemento(XtaFd_6Y5lh)
{
 if(!XtaFd_6Y5lh) return;
 local RG4UJAB_Fk7IIHP5VQv = XtaFd_6Y5lh.getSkillSubState(); 
 if(RG4UJAB_Fk7IIHP5VQv == 0)
 {
 local bYTReoPkItJd84YRazPrk = XtaFd_6Y5lh.getVar().get_vector(0); 
 local hl6T5ni1PcVYeX9lz = XtaFd_6Y5lh.sq_GetStateTimer(); 
 
 if(hl6T5ni1PcVYeX9lz >= bYTReoPkItJd84YRazPrk)
 {
 if(XtaFd_6Y5lh.isDownSkillLastKey()) 
 {
 
 if(XtaFd_6Y5lh.getVar().getBool(0) == false)
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_BinaryWriteDword(XtaFd_6Y5lh.getVar().get_vector(1)); 
 sq_SendChangeSkillEffectPacket(XtaFd_6Y5lh, 253); 
 XtaFd_6Y5lh.getVar().setBool(0, true); 
 }
 }
 else
 {
 XtaFd_6Y5lh.sq_IntVectClear();
 XtaFd_6Y5lh.sq_IntVectPush(1); 
 XtaFd_6Y5lh.sq_IntVectPush(hl6T5ni1PcVYeX9lz);
 XtaFd_6Y5lh.sq_AddSetStatePacket(253, STATE_PRIORITY_USER, true); 
 }
 }
 }
} 

 
function onEndCurrentAni_mage_sestoelemento(hObmzORvEc7Nfpk_89S_lMd)
{
 if(!hObmzORvEc7Nfpk_89S_lMd) return;
 if(!hObmzORvEc7Nfpk_89S_lMd.sq_IsMyControlObject()) return;
 local lO0t06zFHXo3 = hObmzORvEc7Nfpk_89S_lMd.getSkillSubState(); 
 
 if(lO0t06zFHXo3 == 2)
 {
 hObmzORvEc7Nfpk_89S_lMd.sq_IntVectClear();
 hObmzORvEc7Nfpk_89S_lMd.sq_IntVectPush(3); 
 hObmzORvEc7Nfpk_89S_lMd.sq_AddSetStatePacket(253, STATE_PRIORITY_USER, true); 
 }
 else if(lO0t06zFHXo3 == 3)
 hObmzORvEc7Nfpk_89S_lMd.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
} 

 
function getScrollBasisPos_mage_sestoelemento(_XBFlZYcvoENIc)
{
 if(!_XBFlZYcvoENIc) return;
 if(!_XBFlZYcvoENIc.sq_IsMyControlObject()) return;
 local S2QB7gUBPRzVTX1U = _XBFlZYcvoENIc.getSkillSubState(); 
 switch(S2QB7gUBPRzVTX1U)
 {
 case 1:
 case 2:
 local sx_paEatoNsOk = (S2QB7gUBPRzVTX1U == 1)
 ?_XBFlZYcvoENIc.sq_GetStateTimer()
 : 200; 
 local iYj4OADOZpBt9MN0WcW = sq_GetDistancePos(_XBFlZYcvoENIc.getXPos(), 
 _XBFlZYcvoENIc.getDirection(), 
 sq_GetUniformVelocity(0, 300, sx_paEatoNsOk, 200)); 
 _XBFlZYcvoENIc.sq_SetCameraScrollPosition(iYj4OADOZpBt9MN0WcW, _XBFlZYcvoENIc.getYPos(), 0); 
 return true;
 case 3:
 local Fev7gkuPHjayi0a = _XBFlZYcvoENIc.sq_GetCurrentAni(); 
 local sx_paEatoNsOk = sq_GetCurrentTime(Fev7gkuPHjayi0a); 
 local Z63ZV8oIux2XzMI = Fev7gkuPHjayi0a.getDelaySum(0, 0); 
 local iYj4OADOZpBt9MN0WcW = sq_GetDistancePos(_XBFlZYcvoENIc.getXPos(),
 _XBFlZYcvoENIc.getDirection(),
 sq_GetUniformVelocity(380, 0, sx_paEatoNsOk, Z63ZV8oIux2XzMI)); 
 _XBFlZYcvoENIc.sq_SetCameraScrollPosition(iYj4OADOZpBt9MN0WcW, _XBFlZYcvoENIc.getYPos(), 0); 
 return true;
 }
 return false;
} 


