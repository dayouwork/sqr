
 
function checkExecutableSkill_mage_elementalquake(HLrLrVOxtR6uisx)
{
 if(!HLrLrVOxtR6uisx) return false; 
 local kisvDp6j7QYsXywdtJXAv = HLrLrVOxtR6uisx.sq_IsUseSkill(250); 
 if(kisvDp6j7QYsXywdtJXAv) 
 {
 HLrLrVOxtR6uisx.sq_IntVectClear();
 HLrLrVOxtR6uisx.sq_IntVectPush(0); 
 HLrLrVOxtR6uisx.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true); 
 return true; 
 }
 return false; 
} 

 
function checkCommandEnable_mage_elementalquake(ashRaTtaDUHm)
{
 if(!ashRaTtaDUHm) return false; 
 local LK5RI9vlKsZ = ashRaTtaDUHm.sq_GetState(); 
 if(LK5RI9vlKsZ == STATE_STAND) 
 return true; 
 if(LK5RI9vlKsZ == STATE_ATTACK) 
 {
 return ashRaTtaDUHm.sq_IsCommandEnable(250); 
 }
 return true; 
} 

 
function onSetState_mage_elementalquake(ashRaTtaDUHm, LK5RI9vlKsZ, mNxMF8gE4bqArlop9t8Rj, pEvlvpyPs0vLJ)
{
 if(!ashRaTtaDUHm) return; 
 ashRaTtaDUHm.sq_StopMove(); 
 local FdMnjN0oIsjtLrpEruar = ashRaTtaDUHm.sq_GetVectorData(mNxMF8gE4bqArlop9t8Rj, 0); 
 ashRaTtaDUHm.setSkillSubState(FdMnjN0oIsjtLrpEruar); 
 switch(FdMnjN0oIsjtLrpEruar)
 {
 case 0: 
 ashRaTtaDUHm.sq_IsEnterSkillLastKeyUnits(250); 
 ashRaTtaDUHm.sq_SetCurrentAnimation(113); 
 
 sq_CreateDrawOnlyObject(ashRaTtaDUHm, "character/mage/effect/animation/elementalquake/castingstart_crack.ani", ENUM_DRAWLAYER_BOTTOM, true);
 local XzsR5dsw9tsEWmFyWrzuZ = sq_GetSkillLevel(ashRaTtaDUHm, 250); 
 local p1il2jAFynTVLXTCaWY6b75 = sq_GetCastTime(ashRaTtaDUHm, 250, XzsR5dsw9tsEWmFyWrzuZ); 
 sq_StartDrawCastGauge(ashRaTtaDUHm, p1il2jAFynTVLXTCaWY6b75, true); 
 local fTvfR3LNZNopsRaVlfM = ashRaTtaDUHm.sq_GetLevelData(250, 4, XzsR5dsw9tsEWmFyWrzuZ); 
 local MUIXWUZLWFf3BYwgXdqeU = ashRaTtaDUHm.getCurrentAnimation(); 
 local eCWsmOiATq8oYWNEDBqM = MUIXWUZLWFf3BYwgXdqeU.getDelaySum(false); 
 
 ashRaTtaDUHm.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
 local yQtdIlV16eF7iRD = MUIXWUZLWFf3BYwgXdqeU.getDelaySum(false); 
 local f7wQL8rVY_WkoQ = yQtdIlV16eF7iRD.tofloat() / eCWsmOiATq8oYWNEDBqM.tofloat(); 
 local wIsBaf_LydOnN = (p1il2jAFynTVLXTCaWY6b75.tofloat() * f7wQL8rVY_WkoQ).tointeger(); 
 ashRaTtaDUHm.getVar().setBool(0, false); 
 ashRaTtaDUHm.getVar().clear_vector(); 
 ashRaTtaDUHm.getVar().push_vector(wIsBaf_LydOnN); 
 ashRaTtaDUHm.getVar().push_vector(fTvfR3LNZNopsRaVlfM); 
 ashRaTtaDUHm.sq_PlaySound("WZ_ELEMENTALQUAKE_02_1", 9004); 
 break;
 case 1: 
 local pgNwpvJ_hxNfoII = ashRaTtaDUHm.sq_GetVectorData(mNxMF8gE4bqArlop9t8Rj, 1); 
 local p1il2jAFynTVLXTCaWY6b75 = ashRaTtaDUHm.getVar().get_vector(0); 
 local fTvfR3LNZNopsRaVlfM = ashRaTtaDUHm.getVar().get_vector(1); 
 ashRaTtaDUHm.sq_SetCurrentAnimation(114);
 ashRaTtaDUHm.getVar().clear_vector(); 
 ashRaTtaDUHm.getVar().push_vector(sq_GetObjectTime(ashRaTtaDUHm)); 
 ashRaTtaDUHm.sq_PlaySound("WZ_ELEMENTALQUAKE_02_2"); 
 if(ashRaTtaDUHm.sq_IsMyControlObject())
 {
 local XzsR5dsw9tsEWmFyWrzuZ = sq_GetSkillLevel(ashRaTtaDUHm, 250); 
 local tOcKM4bfwnu2 = ashRaTtaDUHm.sq_GetLevelData(250, 0, XzsR5dsw9tsEWmFyWrzuZ); 
 local ofvWKFM6vEHg54wEtEfHQ = ashRaTtaDUHm.sq_GetLevelData(250, 1, XzsR5dsw9tsEWmFyWrzuZ); 
 local RtbuvbG9HZYlBKP = sq_GetUniformVelocity(tOcKM4bfwnu2, ofvWKFM6vEHg54wEtEfHQ, pgNwpvJ_hxNfoII - p1il2jAFynTVLXTCaWY6b75, fTvfR3LNZNopsRaVlfM); 
 
 ashRaTtaDUHm.sq_StartWrite();
 ashRaTtaDUHm.sq_WriteDword(250); 
 ashRaTtaDUHm.sq_WriteDword(ashRaTtaDUHm.sq_GetBonusRateWithPassive(250, 250, 2, 1.0)); 
 ashRaTtaDUHm.sq_WriteDword(RtbuvbG9HZYlBKP);
 ashRaTtaDUHm.sq_WriteDword(ashRaTtaDUHm.sq_GetBonusRateWithPassive(250, 250, 3, 1.0)); 
 ashRaTtaDUHm.sq_SendCreatePassiveObjectPacket(24372, 0, 380, 0, 0);
 }
 break;
 case 2: 
 ashRaTtaDUHm.sq_SetCurrentAnimation(115);
 break;
 case 3: 
 ashRaTtaDUHm.sq_SetCurrentAnimation(116);
 break;
 }
 if(FdMnjN0oIsjtLrpEruar != 0) 
 ashRaTtaDUHm.sq_SetStaticSpeedInfo(SPEED_TYPE_CAST_SPEED, SPEED_TYPE_CAST_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
} 

function onKeyFrameFlag_mage_elementalquake(G3z4zDgNjVeeMR, YCtn_vPw6roelIxXeB)
{
 if(!G3z4zDgNjVeeMR) return false;
 if(!G3z4zDgNjVeeMR.sq_IsMyControlObject()) return true;
 local U1GpJljVLIhhAf2kHJz4D2L = G3z4zDgNjVeeMR.getSkillSubState(); 
 if(U1GpJljVLIhhAf2kHJz4D2L == 0)
 {
 switch(YCtn_vPw6roelIxXeB)
 {
 case 1:
 case 2:sq_SetMyShake(G3z4zDgNjVeeMR, 2, 160); break;
 }
 }
 return true;
} 

function onEndState_mage_elementalquake(G3z4zDgNjVeeMR, YCtn_vPw6roelIxXeB)
{
 if(!G3z4zDgNjVeeMR) return;
 if(YCtn_vPw6roelIxXeB != 250)
 sq_EndDrawCastGauge(G3z4zDgNjVeeMR); 
 G3z4zDgNjVeeMR.stopSound(9004); 
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(G3z4zDgNjVeeMR, "character/mage/appendage/ap_chargingeffect.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(G3z4zDgNjVeeMR, "character/mage/appendage/ap_chargingeffect.nut");
} 

function onProcCon_mage_elementalquake(ntZolVjBaPIepJnaJUA)
{
 if(!ntZolVjBaPIepJnaJUA) return;
 local bkDUv36Lmg7 = ntZolVjBaPIepJnaJUA.getSkillSubState(); 
 if(bkDUv36Lmg7 == 0)
 {
 local zxpiO2CAL5U7cK_V9o1 = ntZolVjBaPIepJnaJUA.getVar().get_vector(0); 
 local Dir2zrFhHnfVE3HH = ntZolVjBaPIepJnaJUA.sq_GetStateTimer(); 
 
 if(Dir2zrFhHnfVE3HH >= zxpiO2CAL5U7cK_V9o1)
 {
 if(ntZolVjBaPIepJnaJUA.isDownSkillLastKey()) 
 {
 
 if(ntZolVjBaPIepJnaJUA.getVar().getBool(0) == false)
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_BinaryWriteDword(ntZolVjBaPIepJnaJUA.getVar().get_vector(1)); 
 sq_SendChangeSkillEffectPacket(ntZolVjBaPIepJnaJUA, 250); 
 ntZolVjBaPIepJnaJUA.getVar().setBool(0, true); 
 }
 }
 else
 {
 ntZolVjBaPIepJnaJUA.sq_IntVectClear();
 ntZolVjBaPIepJnaJUA.sq_IntVectPush(1); 
 ntZolVjBaPIepJnaJUA.sq_IntVectPush(Dir2zrFhHnfVE3HH);
 ntZolVjBaPIepJnaJUA.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true); 
 }
 }
 }
} 

 
function onEndCurrentAni_mage_elementalquake(XP54mYBGLDhc7aCR7)
{
 if(!XP54mYBGLDhc7aCR7) return;
 if(!XP54mYBGLDhc7aCR7.sq_IsMyControlObject()) return;
 local R77N09qBh0T = XP54mYBGLDhc7aCR7.getSkillSubState(); 
 switch(R77N09qBh0T)
 {
 case 1:
 XP54mYBGLDhc7aCR7.sq_IntVectClear();
 XP54mYBGLDhc7aCR7.sq_IntVectPush(2); 
 XP54mYBGLDhc7aCR7.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true); 
 break;
 case 3:
 XP54mYBGLDhc7aCR7.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
 break;
 }
} 

 
function getScrollBasisPos_mage_elementalquake(RCconHMDSmXckbCd3cAy2Y)
{
 if(!RCconHMDSmXckbCd3cAy2Y) return false;
 if(!RCconHMDSmXckbCd3cAy2Y.sq_IsMyControlObject()) return false;
 local SlOakbJi69pTNJdvbxG = RCconHMDSmXckbCd3cAy2Y.getSkillSubState(); 
 switch(SlOakbJi69pTNJdvbxG)
 {
 case 1:
 case 2:
 local nGhzNyX_M2xF = sq_GetObjectTime(RCconHMDSmXckbCd3cAy2Y) - RCconHMDSmXckbCd3cAy2Y.getVar().get_vector(0); 
 if(nGhzNyX_M2xF <= 150)
 return false;
 else
 nGhzNyX_M2xF -= 150;
 local jFKKcbyCiGd7ZNvI_rDtx8X = sq_GetDistancePos(RCconHMDSmXckbCd3cAy2Y.getXPos(),
 RCconHMDSmXckbCd3cAy2Y.getDirection(), 
 sq_GetUniformVelocity(0, 350, nGhzNyX_M2xF, 200)); 
 RCconHMDSmXckbCd3cAy2Y.sq_SetCameraScrollPosition(jFKKcbyCiGd7ZNvI_rDtx8X, RCconHMDSmXckbCd3cAy2Y.getYPos(), 0); 
 return true;
 case 3:
 local ddwTJo3YvS = RCconHMDSmXckbCd3cAy2Y.sq_GetCurrentAni(); 
 local nGhzNyX_M2xF = sq_GetCurrentTime(ddwTJo3YvS); 
 local pLGE9dE4MAIE7oxw = ddwTJo3YvS.getDelaySum(false); 
 local jFKKcbyCiGd7ZNvI_rDtx8X = sq_GetDistancePos(RCconHMDSmXckbCd3cAy2Y.getXPos(),
 RCconHMDSmXckbCd3cAy2Y.getDirection(),
 sq_GetUniformVelocity(350, 0, nGhzNyX_M2xF, pLGE9dE4MAIE7oxw)); 
 RCconHMDSmXckbCd3cAy2Y.sq_SetCameraScrollPosition(jFKKcbyCiGd7ZNvI_rDtx8X, RCconHMDSmXckbCd3cAy2Y.getYPos(), 0); 
 return true;
 }
 return false;
} 


