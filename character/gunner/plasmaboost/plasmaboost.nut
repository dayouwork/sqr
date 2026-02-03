
function checkExecutableSkill_gunner_plasmaboost(B3p4GgVvcfaY4iyj)
{
 if(!B3p4GgVvcfaY4iyj) return false; 
 local _sxeytChXJeVICR = B3p4GgVvcfaY4iyj.sq_IsUseSkill(234); 
 if(_sxeytChXJeVICR) 
 {
 
 B3p4GgVvcfaY4iyj.sq_IsEnterSkillLastKeyUnits(234);
 B3p4GgVvcfaY4iyj.sq_IntVectClear();
 B3p4GgVvcfaY4iyj.sq_IntVectPush(0); 
 B3p4GgVvcfaY4iyj.sq_AddSetStatePacket(234, STATE_PRIORITY_USER, true); 
 return true; 
 }
 return false; 
} 

 
function checkCommandEnable_gunner_plasmaboost(IyPoFmBxhqHYgzy9ujnE7)
{
 if(!IyPoFmBxhqHYgzy9ujnE7) return false; 
 local KxOTSRHW747i7s0keDouvn7w = IyPoFmBxhqHYgzy9ujnE7.sq_GetState(); 
 if(KxOTSRHW747i7s0keDouvn7w == STATE_STAND) 
 return true; 
 if(KxOTSRHW747i7s0keDouvn7w == STATE_ATTACK) 
 {
 return IyPoFmBxhqHYgzy9ujnE7.sq_IsCommandEnable(234); 
 }
 return true; 
} 

 
function onSetState_gunner_plasmaboost(IyPoFmBxhqHYgzy9ujnE7, KxOTSRHW747i7s0keDouvn7w, ZAAtefQUUh, Y8GaUH3Sb7dX9)
{
 if(!IyPoFmBxhqHYgzy9ujnE7) return; 
 local sFpKjufvQXZ5fCInWkVDJ3 = IyPoFmBxhqHYgzy9ujnE7.sq_GetVectorData(ZAAtefQUUh, 0); 
 IyPoFmBxhqHYgzy9ujnE7.setSkillSubState(sFpKjufvQXZ5fCInWkVDJ3); 
 IyPoFmBxhqHYgzy9ujnE7.sq_StopMove(); 
 switch(sFpKjufvQXZ5fCInWkVDJ3)
 {
 case 0:
 IyPoFmBxhqHYgzy9ujnE7.sq_SetCurrentAnimation(107);
 break;
 case 1:
 IyPoFmBxhqHYgzy9ujnE7.sq_SetCurrentAnimation(108);
 local MWOcdTBcJQhMWuHu9L5mCkQk = sq_GetSkillLevel(IyPoFmBxhqHYgzy9ujnE7, 234); 
 local r_vCMf_qHsy = (IyPoFmBxhqHYgzy9ujnE7.sq_GetLevelData(234, 2, MWOcdTBcJQhMWuHu9L5mCkQk) * 0.1).tointeger(); 
 IyPoFmBxhqHYgzy9ujnE7.sq_SetStaticMoveInfo(0, r_vCMf_qHsy, r_vCMf_qHsy, true); 
 IyPoFmBxhqHYgzy9ujnE7.sq_SetStaticMoveInfo(1, r_vCMf_qHsy, r_vCMf_qHsy, true); 
 IyPoFmBxhqHYgzy9ujnE7.sq_SetMoveDirection(IyPoFmBxhqHYgzy9ujnE7.getDirection(), ENUM_DIRECTION_NEUTRAL); 
 local G0LTg3cMB6oFwDXSc2b0 = IyPoFmBxhqHYgzy9ujnE7.sq_GetLevelData(234, 4, MWOcdTBcJQhMWuHu9L5mCkQk); 
 IyPoFmBxhqHYgzy9ujnE7.getVar().clear_vector(); 
 IyPoFmBxhqHYgzy9ujnE7.getVar().push_vector(G0LTg3cMB6oFwDXSc2b0); 
 IyPoFmBxhqHYgzy9ujnE7.getVar().setBool(0, false); 
 break;
 case 2:
 IyPoFmBxhqHYgzy9ujnE7.sq_SetCurrentAnimation(109);
 break;
 }
 IyPoFmBxhqHYgzy9ujnE7.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
} 

function onChangeSkillEffect_gunner_plasmaboost(DCsoZlcaJ01MvqWwxunAPwYv, hNwF2obX6z18SGmC01Z, DnZJaeAIFubuHYQx)
{
 if(!DCsoZlcaJ01MvqWwxunAPwYv) return;
 local EGPx4jOQ3Al_HO = DCsoZlcaJ01MvqWwxunAPwYv.getSkillSubState();
 if(EGPx4jOQ3Al_HO == 1)
 {
 local F6CS4dlJnK7H = DnZJaeAIFubuHYQx.readWord(); 
 switch(F6CS4dlJnK7H)
 {
 case 1:
 local Gp5r4WztwVY8wyiliONngcI = DCsoZlcaJ01MvqWwxunAPwYv.getDirection(); 
 sq_CreateParticle("common/commoneffect/particle/dustmove.ptl", DCsoZlcaJ01MvqWwxunAPwYv, 0, 0, 0, true, 80, 0, 999); 
 sq_CreateParticle("common/commoneffect/particle/dustmove.ptl", DCsoZlcaJ01MvqWwxunAPwYv, sq_GetDistancePos(0, Gp5r4WztwVY8wyiliONngcI, 20), 10, 0, true, 80, 0, 999); 
 sq_CreateParticle("common/commoneffect/particle/dustmove.ptl", DCsoZlcaJ01MvqWwxunAPwYv, sq_GetDistancePos(0, Gp5r4WztwVY8wyiliONngcI, 55), 0, 0, true, 80, 0, 999); 
 sq_CreateParticle("common/commoneffect/particle/dustmove.ptl", DCsoZlcaJ01MvqWwxunAPwYv, sq_GetDistancePos(0, Gp5r4WztwVY8wyiliONngcI, 95), 6, 0, true, 80, 0, 999); 
 break;
 case 2:
 sq_RemoveParticle("common/commoneffect/particle/dustmove.ptl", DCsoZlcaJ01MvqWwxunAPwYv); 
 break;
 }
 }
} 

function onEndState_gunner_plasmaboost(v5SvLEbpAGvMJfQ, cIALYZy5V3LWUBcNoI9i1xL)
{
 if(!v5SvLEbpAGvMJfQ) return;
 sq_RemoveParticle("common/commoneffect/particle/dustmove.ptl", v5SvLEbpAGvMJfQ); 
} 

function onKeyFrameFlag_gunner_plasmaboost(v5SvLEbpAGvMJfQ, cIALYZy5V3LWUBcNoI9i1xL)
{
 if(!v5SvLEbpAGvMJfQ) return false;
 local z9JscqGlBehdB_IbKYWGAC = v5SvLEbpAGvMJfQ.getSkillSubState(); 
 switch(z9JscqGlBehdB_IbKYWGAC)
 {
 case 0:
 if(cIALYZy5V3LWUBcNoI9i1xL == 1 && v5SvLEbpAGvMJfQ.sq_IsMyControlObject())
 {
 local HonU9raZCGXcc3CQSuj = sq_GetSkillLevel(v5SvLEbpAGvMJfQ, 234); 
 v5SvLEbpAGvMJfQ.sq_StartWrite();
 v5SvLEbpAGvMJfQ.sq_WriteDword(234); 
 v5SvLEbpAGvMJfQ.sq_WriteDword(v5SvLEbpAGvMJfQ.sq_GetBonusRateWithPassive(234, 234, 1, 1.0)); 
 v5SvLEbpAGvMJfQ.sq_WriteDword(v5SvLEbpAGvMJfQ.sq_GetLevelData(234, 0, HonU9raZCGXcc3CQSuj)); 
 v5SvLEbpAGvMJfQ.sq_WriteDword(v5SvLEbpAGvMJfQ.sq_GetLevelData(234, 3, HonU9raZCGXcc3CQSuj)); 
 v5SvLEbpAGvMJfQ.sq_SendCreatePassiveObjectPacket(24371, 0, 106, 0, 80);
 }
 break;
 }
 return true;
} 

function onProcCon_gunner_plasmaboost(KQBoMs3quKri)
{
 if(!KQBoMs3quKri) return;
 local XNrO6nKajxmQNqASxlM = KQBoMs3quKri.getSkillSubState(); 
 switch(XNrO6nKajxmQNqASxlM)
 {
 case 1:
 local VGOu3hdbAbyPi2CVVqu0 = KQBoMs3quKri.getVar(); 
 
 if(!KQBoMs3quKri.isDownSkillLastKey() || KQBoMs3quKri.sq_GetStateTimer() >= VGOu3hdbAbyPi2CVVqu0.get_vector(0))
 {
 KQBoMs3quKri.sq_IntVectClear();
 KQBoMs3quKri.sq_IntVectPush(XNrO6nKajxmQNqASxlM + 1); 
 KQBoMs3quKri.sq_AddSetStatePacket(234, STATE_PRIORITY_USER, true); 
 return;
 }
 local Zg6gP1qphFgtEP3uNTIwaWZt = KQBoMs3quKri.getVar().getBool(0); 
 if(Zg6gP1qphFgtEP3uNTIwaWZt == false) 
 {
 
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL)
 || sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)
 || sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL)
 || sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
 {
 KQBoMs3quKri.getVar().setBool(0, true); 
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_SendChangeSkillEffectPacket(KQBoMs3quKri, 234); 
 }
 }
 else if(Zg6gP1qphFgtEP3uNTIwaWZt == true) 
 {
 
 if(!sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL)
 && !sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)
 && !sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL)
 && !sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
 {
 KQBoMs3quKri.getVar().setBool(0, false); 
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(2); 
 sq_SendChangeSkillEffectPacket(KQBoMs3quKri, 234); 
 }
 }
 break;
 }
} 

 
function onEndCurrentAni_gunner_plasmaboost(aBFABU674jeiouBYnNB6wJY)
{
 if(!aBFABU674jeiouBYnNB6wJY) return;
 if(!aBFABU674jeiouBYnNB6wJY.sq_IsMyControlObject()) return;
 local oz_QvoZLx5er3bQVj397 = aBFABU674jeiouBYnNB6wJY.getSkillSubState(); 
 if(oz_QvoZLx5er3bQVj397 != 2)
 {
 aBFABU674jeiouBYnNB6wJY.sq_IntVectClear();
 aBFABU674jeiouBYnNB6wJY.sq_IntVectPush(oz_QvoZLx5er3bQVj397 + 1); 
 aBFABU674jeiouBYnNB6wJY.sq_AddSetStatePacket(234, STATE_PRIORITY_USER, true); 
 }
 else
 aBFABU674jeiouBYnNB6wJY.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
} 

 
function getScrollBasisPos_gunner_plasmaboost(UkMv2gRMWzCW6DpNKfS5K)
{
 if(!UkMv2gRMWzCW6DpNKfS5K) return false;
 if(UkMv2gRMWzCW6DpNKfS5K.sq_IsMyControlObject())
 {
 local CqGdoPWJJXKaKRi = UkMv2gRMWzCW6DpNKfS5K.getSkillSubState();
 if(CqGdoPWJJXKaKRi < 2)
 {
 local tkQRK16uDc8 = (CqGdoPWJJXKaKRi == 1)? 200: UkMv2gRMWzCW6DpNKfS5K.sq_GetStateTimer(); 
 local ljQhZybHOI6CfDR = sq_GetDistancePos(UkMv2gRMWzCW6DpNKfS5K.getXPos(), UkMv2gRMWzCW6DpNKfS5K.getDirection(), sq_GetUniformVelocity(0, 250, tkQRK16uDc8, 200));
 UkMv2gRMWzCW6DpNKfS5K.sq_SetCameraScrollPosition(ljQhZybHOI6CfDR, UkMv2gRMWzCW6DpNKfS5K.getYPos(), 0);
 return true;
 }
 else if(CqGdoPWJJXKaKRi == 2)
 {
 local tkQRK16uDc8 = UkMv2gRMWzCW6DpNKfS5K.sq_GetStateTimer(); 
 local ljQhZybHOI6CfDR = sq_GetDistancePos(UkMv2gRMWzCW6DpNKfS5K.getXPos(), UkMv2gRMWzCW6DpNKfS5K.getDirection(), sq_GetUniformVelocity(250, 0, tkQRK16uDc8, 200));
 UkMv2gRMWzCW6DpNKfS5K.sq_SetCameraScrollPosition(ljQhZybHOI6CfDR, UkMv2gRMWzCW6DpNKfS5K.getYPos(), 0);
 return true;
 }
 }
 return false;
} 

