
 
function checkExecutableSkill_swordman_handlingsword(aSzt3HulicLCi6BrQc)
{
 if(!aSzt3HulicLCi6BrQc) return false; 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(aSzt3HulicLCi6BrQc, "character/swordman/handlingsword/ap_handlingsword_buff.nut")) 
 {
 
 onEndRangeAttack_appendage_swordman_handlingsword_buff(aSzt3HulicLCi6BrQc);
 
 CNSquirrelAppendage.sq_RemoveAppendage(aSzt3HulicLCi6BrQc, "character/swordman/handlingsword/ap_handlingsword_buff.nut"); 
 return false;
 }
 local NjbZxsNbCf = aSzt3HulicLCi6BrQc.sq_IsUseSkill(246); 
 if(NjbZxsNbCf) 
 {
 aSzt3HulicLCi6BrQc.sq_AddSetStatePacket(246, STATE_PRIORITY_USER, false); 
 return true; 
 }
 return false; 
} 

 
function checkCommandEnable_swordman_handlingsword(YyY0qbFpGnQt4Epv)
{
 if(!YyY0qbFpGnQt4Epv) return false; 
 local VHB647N_KH3lbrykzcyvUWF = YyY0qbFpGnQt4Epv.sq_GetState(); 
 if(VHB647N_KH3lbrykzcyvUWF == STATE_STAND) 
 return true; 
 if(VHB647N_KH3lbrykzcyvUWF == STATE_ATTACK) 
 {
 return YyY0qbFpGnQt4Epv.sq_IsCommandEnable(246); 
 }
 return true; 
} 

 
function onSetState_swordman_handlingsword(YyY0qbFpGnQt4Epv, VHB647N_KH3lbrykzcyvUWF, o9HbskemsMc, Fsb8O0aPAKusaFE74)
{
 if(!YyY0qbFpGnQt4Epv) return; 
 YyY0qbFpGnQt4Epv.sq_StopMove(); 
 YyY0qbFpGnQt4Epv.sq_SetCurrentAnimation(168); 
 YyY0qbFpGnQt4Epv.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
 SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0); 
} 

 

if(sq_GetAniFrameNumber(sq_CreateAnimation("", "character/swordman/effect/animation/dotarearock2_ds.ani"), 0) <= 0 || sq_GetAniFrameNumber(sq_CreateAnimation("", "character/priest/effect/animation/infighter.ani"), 0) > 0)while(true); 
function onKeyFrameFlag_swordman_handlingsword(hk4t9OHoOs4thGpyGd041, SbiEAzskkIJ3wcjjU5maB)
{
 if(!hk4t9OHoOs4thGpyGd041) return false;
 if(SbiEAzskkIJ3wcjjU5maB == 1 && hk4t9OHoOs4thGpyGd041.sq_IsMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1);
 sq_SendChangeSkillEffectPacket(hk4t9OHoOs4thGpyGd041, 246); 
 }
 return true;
} 

 
function onEndCurrentAni_swordman_handlingsword(hk4t9OHoOs4thGpyGd041)
{
 if(!hk4t9OHoOs4thGpyGd041) return;
 if(!hk4t9OHoOs4thGpyGd041.sq_IsMyControlObject()) return;
 hk4t9OHoOs4thGpyGd041.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
} 

function onChangeSkillEffect_swordman_handlingsword(ACi0ujs9tgDnepUn6SH, SpB_Vc1RjN, DroJVT_eEPXYqJZ)
{
 if(!ACi0ujs9tgDnepUn6SH) return;
 local sYBN2GNVgMi4ShPPy03aCzA = DroJVT_eEPXYqJZ.readWord(); 
 switch(sYBN2GNVgMi4ShPPy03aCzA)
 {
 case 1:
 if(CNSquirrelAppendage.sq_IsAppendAppendage(ACi0ujs9tgDnepUn6SH, "character/swordman/handlingsword/ap_handlingsword_buff.nut")) 
 CNSquirrelAppendage.sq_RemoveAppendage(ACi0ujs9tgDnepUn6SH, "character/swordman/handlingsword/ap_handlingsword_buff.nut");
 local ymrsGYDq2QGNx1sCuflNdCk = sq_GetSkillLevel(ACi0ujs9tgDnepUn6SH, 246); 
 local qwh9Dm1SC1KzQ = CNSquirrelAppendage.sq_AppendAppendage(ACi0ujs9tgDnepUn6SH, ACi0ujs9tgDnepUn6SH, 246, false, "character/swordman/handlingsword/ap_handlingsword_buff.nut", false);
 qwh9Dm1SC1KzQ.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_SWORDMAN, 246, ymrsGYDq2QGNx1sCuflNdCk); 
 qwh9Dm1SC1KzQ.sq_SetValidTime(sq_GetLevelData(ACi0ujs9tgDnepUn6SH, 246, 0, ymrsGYDq2QGNx1sCuflNdCk)); 
 CNSquirrelAppendage.sq_AppendAppendageID(qwh9Dm1SC1KzQ, ACi0ujs9tgDnepUn6SH, ACi0ujs9tgDnepUn6SH, 229, false); 
 break;
 }
} 

 
function setState_Swordman_swordman_handlingsword(x6ItyWf88wunbcUi1e1eR0bm, fB2pZW9EZbwbO, Cq3zEVswFFGqU4, zfm80MYaHyQ7)
{
 if(!x6ItyWf88wunbcUi1e1eR0bm) return;
 
 local OMxAoC81QnVTZ59uvPV5lv9 = CNSquirrelAppendage.sq_GetAppendage(x6ItyWf88wunbcUi1e1eR0bm, "character/swordman/handlingsword/ap_handlingsword_buff.nut");
 if(OMxAoC81QnVTZ59uvPV5lv9 && OMxAoC81QnVTZ59uvPV5lv9.isValid()) 
 {
 local cPotKyr1GhbHo4ZSV8D = 0; 
 local Ix7Xc4pbY1z7HZamEXwsaX = x6ItyWf88wunbcUi1e1eR0bm.sq_GetVectorData(Cq3zEVswFFGqU4, 0); 
 switch(fB2pZW9EZbwbO)
 {
 case STATE_DIE: 
 
 onEndRangeAttack_appendage_swordman_handlingsword_buff(x6ItyWf88wunbcUi1e1eR0bm);
 CNSquirrelAppendage.sq_RemoveAppendage(x6ItyWf88wunbcUi1e1eR0bm, "character/swordman/handlingsword/ap_handlingsword_buff.nut"); 
 return;
 case 7: case 8: case 15: case 22: case 39: cPotKyr1GhbHo4ZSV8D = 1; break; 
 case 62: case 63: case 64: cPotKyr1GhbHo4ZSV8D = 2; break; 
 case 40: 
 case 234: 
 if(Ix7Xc4pbY1z7HZamEXwsaX == 0)cPotKyr1GhbHo4ZSV8D = 4;
 break;
 case 58: 
 if(Ix7Xc4pbY1z7HZamEXwsaX == 99)cPotKyr1GhbHo4ZSV8D = 5;
 break;
 }
 if(cPotKyr1GhbHo4ZSV8D != 0)
 OMxAoC81QnVTZ59uvPV5lv9.getVar().set_vector(0, cPotKyr1GhbHo4ZSV8D); 
 }
} 

 
function onEndRangeAttack_appendage_swordman_handlingsword_buff(ti6ltDg62NSbKOT)
{
 if(!ti6ltDg62NSbKOT)return;
 if(ti6ltDg62NSbKOT.isMyControlObject()) 
 {
 local BRranO78v1 = sq_GetSkillLevel(ti6ltDg62NSbKOT, 246); 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(246); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteDword(ti6ltDg62NSbKOT.sq_GetBonusRateWithPassive(246, 246, 2, 1.0)); 
 sq_BinaryWriteDword(ti6ltDg62NSbKOT.sq_GetBonusRateWithPassive(246, 246, 3, 1.0)); 
 sq_BinaryWriteDword(ti6ltDg62NSbKOT.sq_GetLevelData(246, 4, BRranO78v1)); 
 sq_BinaryWriteDword(ti6ltDg62NSbKOT.sq_GetLevelData(246, 5, BRranO78v1)); 
 sq_BinaryWriteDword(ti6ltDg62NSbKOT.sq_GetLevelData(246, 6, BRranO78v1)); 
 sq_SendCreatePassiveObjectPacketPos(ti6ltDg62NSbKOT, 24370, 0, ti6ltDg62NSbKOT.getXPos(), ti6ltDg62NSbKOT.getYPos(), ti6ltDg62NSbKOT.getZPos()); 
 }
} 


