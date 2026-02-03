
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C



 
 
function onAttack_po_qq506807329new_gunner_24371(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T, cGtgsTS4OhhJjbNr, xNUyE7EJtXGs_AWmoSkkCz)
{
 if(!ieiLAasIqSRdEfXYrP9yYoG)return 0;
 local vh0HUc6eQ3nD6MwFUEn6 = ieiLAasIqSRdEfXYrP9yYoG.getVar("skill").get_vector(0);
 switch(vh0HUc6eQ3nD6MwFUEn6)
 {
 case 232: 
 if(xNUyE7EJtXGs_AWmoSkkCz || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE)) return; 
 local BAPUHi8FvDVCoyKEpBs7I = ieiLAasIqSRdEfXYrP9yYoG.getVar("state").get_vector(0); 
 if(BAPUHi8FvDVCoyKEpBs7I < 12) 
 {
 
 if(sq_IsHoldable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T)
 && sq_IsGrabable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T)
 && !sq_IsFixture(pxOr5sbAnig94T))
 {
 ieiLAasIqSRdEfXYrP9yYoG.getVar().push_obj_vector(pxOr5sbAnig94T); 
 }
 else if(ieiLAasIqSRdEfXYrP9yYoG.isMyControlObject())
 {
 ieiLAasIqSRdEfXYrP9yYoG.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 return;
 }
 if(BAPUHi8FvDVCoyKEpBs7I == 10 && ieiLAasIqSRdEfXYrP9yYoG.isMyControlObject())
 ieiLAasIqSRdEfXYrP9yYoG.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 234: 
 
 if(xNUyE7EJtXGs_AWmoSkkCz
 || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE)
 || CNSquirrelAppendage.sq_IsAppendAppendage(pxOr5sbAnig94T, "character/gunner/plasmaboost/ap_plasmaboost.nut")
 || !sq_IsHoldable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T)) return;
 local gkMcQ7NDJdfBx = CNSquirrelAppendage.sq_AppendAppendage(pxOr5sbAnig94T, ieiLAasIqSRdEfXYrP9yYoG, 234, true, "character/gunner/plasmaboost/ap_plasmaboost.nut", true);
 sq_HoldAndDelayDie(pxOr5sbAnig94T, ieiLAasIqSRdEfXYrP9yYoG, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, gkMcQ7NDJdfBx);
 gkMcQ7NDJdfBx.getVar().clear_vector(); 
 gkMcQ7NDJdfBx.getVar().push_vector(ieiLAasIqSRdEfXYrP9yYoG.getVar().get_vector(0)); 
 break;
 case 235: 
 if(xNUyE7EJtXGs_AWmoSkkCz || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE)) return;
 local h9LtMh4iEKHPawdYr_1O = ieiLAasIqSRdEfXYrP9yYoG.getVar("subType").get_vector(0); 
 if(h9LtMh4iEKHPawdYr_1O == 1) 
 {
 if(sq_IsHoldable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T) && sq_IsGrabable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T) && !sq_IsFixture(pxOr5sbAnig94T))
 {
 local gIaI1HABQnsDwpq5 = ieiLAasIqSRdEfXYrP9yYoG.getTopCharacter(); 
 if(gIaI1HABQnsDwpq5)
 {
 local io90J7ULFFh = CNSquirrelAppendage.sq_GetAppendage(pxOr5sbAnig94T, "character/gunner/bursterbeamnew/ap_bursterbeamnew.nut"); 
 if(io90J7ULFFh)io90J7ULFFh.setValid(false); 
 
 io90J7ULFFh = CNSquirrelAppendage.sq_AppendAppendage(pxOr5sbAnig94T, gIaI1HABQnsDwpq5, 235, true, "character/gunner/bursterbeamnew/ap_bursterbeamnew.nut", true); 
 if(io90J7ULFFh)
 {
 sq_HoldAndDelayDie(pxOr5sbAnig94T, gIaI1HABQnsDwpq5, true, true, true, 80, 200, ENUM_DIRECTION_NEUTRAL, io90J7ULFFh); 
 sq_MoveToAppendage(pxOr5sbAnig94T, gIaI1HABQnsDwpq5, gIaI1HABQnsDwpq5, 445, 0, gIaI1HABQnsDwpq5.getZPos() / -1, 200, true, io90J7ULFFh); 
 }
 }
 }
 }
 break;
 case 239: 
 
 if(!pxOr5sbAnig94T || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE) || xNUyE7EJtXGs_AWmoSkkCz) return;
 local ifCDr0lbbNWp = sq_GetWidthObject(pxOr5sbAnig94T) / 2 / 2; 
 local wpzN9LeQ7KAmllm = sq_GetCenterZPos(cGtgsTS4OhhJjbNr); 
 
 local Lt1sDlwk_NoPnmqOJYF = sq_CreateAnimation("", "character/gunner/effect/animation/fastdraw/hit_light.ani"); 
 local aXRCrW1vweSmZXOAm_QQ72 = sq_CreatePooledObject(Lt1sDlwk_NoPnmqOJYF, true); 
 sq_SetCurrentDirection(aXRCrW1vweSmZXOAm_QQ72, ieiLAasIqSRdEfXYrP9yYoG.getDirection()); 
 aXRCrW1vweSmZXOAm_QQ72.setCurrentPos(sq_GetDistancePos(pxOr5sbAnig94T.getXPos(), ieiLAasIqSRdEfXYrP9yYoG.getDirection(), ifCDr0lbbNWp), pxOr5sbAnig94T.getYPos(), pxOr5sbAnig94T.getZPos() + wpzN9LeQ7KAmllm); 
 aXRCrW1vweSmZXOAm_QQ72 = sq_SetEnumDrawLayer(aXRCrW1vweSmZXOAm_QQ72, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(ieiLAasIqSRdEfXYrP9yYoG, aXRCrW1vweSmZXOAm_QQ72, OBJECTTYPE_DRAWONLY, false); 
 break;
 case 240: 
 
 if(!pxOr5sbAnig94T || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE) || xNUyE7EJtXGs_AWmoSkkCz) return;
 
 local Lt1sDlwk_NoPnmqOJYF = sq_CreateAnimation("", "character/gunner/effect/animation/seventhflow/add_attack/attack_normal.ani"); 
 local aXRCrW1vweSmZXOAm_QQ72 = sq_CreatePooledObject(Lt1sDlwk_NoPnmqOJYF, true); 
 sq_SetCurrentDirection(aXRCrW1vweSmZXOAm_QQ72, sq_GetOppositeDirection(sq_GetDirection(pxOr5sbAnig94T))); 
 aXRCrW1vweSmZXOAm_QQ72.setCurrentPos(pxOr5sbAnig94T.getXPos(), pxOr5sbAnig94T.getYPos() + 1, pxOr5sbAnig94T.getZPos() + sq_GetCenterZPos(cGtgsTS4OhhJjbNr)); 
 aXRCrW1vweSmZXOAm_QQ72 = sq_SetEnumDrawLayer(aXRCrW1vweSmZXOAm_QQ72, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(ieiLAasIqSRdEfXYrP9yYoG, aXRCrW1vweSmZXOAm_QQ72, OBJECTTYPE_DRAWONLY, false); 
 break;
 case 245: 
 local BAPUHi8FvDVCoyKEpBs7I = ieiLAasIqSRdEfXYrP9yYoG.getVar("state").get_vector(0);
 if(BAPUHi8FvDVCoyKEpBs7I != 11) return; 
 
 if(!pxOr5sbAnig94T 
 || !pxOr5sbAnig94T.isObjectType(OBJECTTYPE_ACTIVE) 
 || xNUyE7EJtXGs_AWmoSkkCz 
 || !sq_IsHoldable(ieiLAasIqSRdEfXYrP9yYoG, pxOr5sbAnig94T)) return;
 if(!CNSquirrelAppendage.sq_IsAppendAppendage(pxOr5sbAnig94T, "character/gunner/supernova/ap_supernova.nut")) 
 {
 local gkMcQ7NDJdfBx = CNSquirrelAppendage.sq_AppendAppendage(pxOr5sbAnig94T, ieiLAasIqSRdEfXYrP9yYoG, 245, true, "character/gunner/supernova/ap_supernova.nut", true); 
 }
 local tpOMU4tgFkc6 = ENUM_DIRECTION_RIGHT; 
 local JQiQyc5wGBUc = pxOr5sbAnig94T.getXPos(); 
 local aTUJD2BwQVqC3sHZwAiuh8 = ieiLAasIqSRdEfXYrP9yYoG.getXPos(); 
 if(aTUJD2BwQVqC3sHZwAiuh8 > JQiQyc5wGBUc) 
 tpOMU4tgFkc6 = ENUM_DIRECTION_LEFT; 
 
 local Lt1sDlwk_NoPnmqOJYF = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/hit_shadow.ani"); 
 local aXRCrW1vweSmZXOAm_QQ72 = sq_CreatePooledObject(Lt1sDlwk_NoPnmqOJYF, true); 
 sq_SetCurrentDirection(aXRCrW1vweSmZXOAm_QQ72, tpOMU4tgFkc6); 
 aXRCrW1vweSmZXOAm_QQ72.setCurrentPos(JQiQyc5wGBUc, pxOr5sbAnig94T.getYPos(), pxOr5sbAnig94T.getZPos() + sq_GetObjectHeight(pxOr5sbAnig94T) / 2); 
 aXRCrW1vweSmZXOAm_QQ72 = sq_SetEnumDrawLayer(aXRCrW1vweSmZXOAm_QQ72, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(ieiLAasIqSRdEfXYrP9yYoG, aXRCrW1vweSmZXOAm_QQ72, OBJECTTYPE_DRAWONLY, false); 
 break;
 }
} 
 


 
 
function onKeyFrameFlag_po_qq506807329new_gunner_24371(aBFABU674jeiouBYnNB6wJY, oz_QvoZLx5er3bQVj397)
{
 if(!aBFABU674jeiouBYnNB6wJY) return false;
 local ob29YWvvgPfi5QzUbWDnsGe = aBFABU674jeiouBYnNB6wJY.getVar("skill").get_vector(0);
 switch(ob29YWvvgPfi5QzUbWDnsGe)
 {
 case 232: 
 local FW0g0I8UnGM = aBFABU674jeiouBYnNB6wJY.getVar("state").get_vector(0); 
 if(FW0g0I8UnGM == 12 && oz_QvoZLx5er3bQVj397 == 1) 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 10, 120); 
 break;
 case 233: 
 local NjLOds5fHVMN6yXlgQmdsNh = aBFABU674jeiouBYnNB6wJY.getVar("subType").get_vector(0); 
 if(NjLOds5fHVMN6yXlgQmdsNh == 1)
 {
 local FW0g0I8UnGM = aBFABU674jeiouBYnNB6wJY.getVar("state").get_vector(0); 
 if(FW0g0I8UnGM == 13) 
 {
 switch(oz_QvoZLx5er3bQVj397)
 {
 case 1: aBFABU674jeiouBYnNB6wJY.resetHitObjectList(); break;
 case 2: sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 3, 150); break;
 }
 }
 else if(FW0g0I8UnGM == 15 && oz_QvoZLx5er3bQVj397 == 2) 
 if(aBFABU674jeiouBYnNB6wJY.isMyControlObject())
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 0, 80, 100, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 }
 break;
 case 235: 
 local NjLOds5fHVMN6yXlgQmdsNh = aBFABU674jeiouBYnNB6wJY.getVar("subType").get_vector(0); 
 if(NjLOds5fHVMN6yXlgQmdsNh == 2 && aBFABU674jeiouBYnNB6wJY.isMyControlObject()) 
 switch(oz_QvoZLx5er3bQVj397)
 {
 case 1: 
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 40, 60, 80, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 2, 240); 
 break;
 case 2: 
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 40, 60, 80, 165, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 3, 180); 
 break;
 case 3: 
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 40, 60, 160, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 5, 120); 
 break;
 case 4: 
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 80, 480, 480, 229, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 20, 2000); 
 break;
 case 5: 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 1, 480); 
 break;
 }
 break;
 case 242: 
 if(aBFABU674jeiouBYnNB6wJY.isMyControlObject())
 if(aBFABU674jeiouBYnNB6wJY.getVar("state").get_vector(0) == 14) 
 switch(oz_QvoZLx5er3bQVj397)
 {
 case 1:
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 0, 50, 0, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 break;
 case 2:
 sq_flashScreen(aBFABU674jeiouBYnNB6wJY, 0, 20, 180, 127, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 3, 200); 
 break;
 }
 break;
 case 245: 
 local NjLOds5fHVMN6yXlgQmdsNh = aBFABU674jeiouBYnNB6wJY.getVar("subType").get_vector(0); 
 if(NjLOds5fHVMN6yXlgQmdsNh == 1)
 {
 local FW0g0I8UnGM = aBFABU674jeiouBYnNB6wJY.getVar("state").get_vector(0); 
 if(FW0g0I8UnGM == 11) 
 {
 switch(oz_QvoZLx5er3bQVj397)
 {
 case 1: sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 4, 200); break; 
 case 2: sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 2, 120); break; 
 case 3: sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 1, 160); break; 
 }
 }
 else if(FW0g0I8UnGM == 12) 
 {
 if(oz_QvoZLx5er3bQVj397 == 1)
 sq_SetMyShake(aBFABU674jeiouBYnNB6wJY, 1, 80); 
 }
 }
 break;
 case 247: 
 local NjLOds5fHVMN6yXlgQmdsNh = aBFABU674jeiouBYnNB6wJY.getVar("subType").get_vector(0); 
 if(NjLOds5fHVMN6yXlgQmdsNh == 3) 
 {
 local jxmMcK6xCBledMK = aBFABU674jeiouBYnNB6wJY.getVar().get_vector(0) - 1; 
 if(jxmMcK6xCBledMK <= 0)jxmMcK6xCBledMK = 1; 
 local Avdb4Z9lrii7xo8Q = sq_GetCurrentAnimation(aBFABU674jeiouBYnNB6wJY); 
 local hUWPkXSpEnC = sq_GetAnimationFrameIndex(Avdb4Z9lrii7xo8Q); 
 local dokAp1p1Vaja7 = Avdb4Z9lrii7xo8Q.getDelaySum(hUWPkXSpEnC, hUWPkXSpEnC); 
 aBFABU674jeiouBYnNB6wJY.setTimeEvent(5, dokAp1p1Vaja7 / jxmMcK6xCBledMK, jxmMcK6xCBledMK, false); 
 }
 break;
 }
 return true;
} 
 

 
 
function onTimeEvent_po_qq506807329new_gunner_24371(a82NevFEuPor0m1x8C9QVy, xuwbIpbWIr9CcsezEOjxQ, fyImpPAPrVBgUI0M6oP8E0J)
{
 if(!a82NevFEuPor0m1x8C9QVy) return false;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local W8VlnZvS9c1BJ8_HLNM = a82NevFEuPor0m1x8C9QVy.getVar("skill").get_vector(0);
 switch(W8VlnZvS9c1BJ8_HLNM)
 {
 case 234: 
 if(xuwbIpbWIr9CcsezEOjxQ == 0)
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 case 237: 
 if(xuwbIpbWIr9CcsezEOjxQ == 0)
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 case 240: 
 if(xuwbIpbWIr9CcsezEOjxQ == 0)
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 case 242: 
 switch(xuwbIpbWIr9CcsezEOjxQ)
 {
 case 0:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 case 2:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
//  case 243: 
//  switch(xuwbIpbWIr9CcsezEOjxQ)
//  {
//  case 0:
//  local M6UvlRW7Dliyg = a82NevFEuPor0m1x8C9QVy.getVar().get_vector(1); 
//  if(M6UvlRW7Dliyg > 0) 
//  {
//  if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
//  {
//  sq_BinaryStartWrite();
//  sq_BinaryWriteDword(243); 
//  sq_BinaryWriteDword(2); 
//  sq_BinaryWriteWord(sq_getRandom(17, 20)); 
//  sq_BinaryWriteDword(a82NevFEuPor0m1x8C9QVy.getVar().get_vector(0)); 
//  sq_BinaryWriteDword(a82NevFEuPor0m1x8C9QVy.getXPos()); 
//  sq_BinaryWriteDword(a82NevFEuPor0m1x8C9QVy.getYPos()); 
//  sq_BinaryWriteWord(a82NevFEuPor0m1x8C9QVy.getVar().getInt(0)); 
//  sq_SendCreatePassiveObjectPacketPos(a82NevFEuPor0m1x8C9QVy, 24371, 0, a82NevFEuPor0m1x8C9QVy.getVar().get_vector(3), a82NevFEuPor0m1x8C9QVy.getVar().get_vector(4), 1000); 
//  }
//  a82NevFEuPor0m1x8C9QVy.getVar().set_vector(1, M6UvlRW7Dliyg - 1); 
//  }
//  else if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
//  sq_SendDestroyPacketPassiveObject(a82NevFEuPor0m1x8C9QVy); 
//  break;
//  case 1:
//  case 2:
//  local ewGiwshwyq = null; 
//  if(xuwbIpbWIr9CcsezEOjxQ == 1) 
//  ewGiwshwyq = sq_CreateDrawOnlyObject(a82NevFEuPor0m1x8C9QVy, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose/dangersmoke.ani", ENUM_DRAWLAYER_NORMAL, true);
//  else if(xuwbIpbWIr9CcsezEOjxQ == 2) 
//  sq_AddDrawOnlyAniFromParent(a82NevFEuPor0m1x8C9QVy, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose/missilesmoke" + (sq_getRandom(1, 3)).tostring() + ".ani", 0, -1, 0);
//  local r8MpCiT0EUjlh0Cog_Or = (a82NevFEuPor0m1x8C9QVy.getVar().get_vector(5)).tofloat(); 
//  sq_SetCustomRotate(ewGiwshwyq, sq_ToRadian(r8MpCiT0EUjlh0Cog_Or)); 
//  break;
//  }
//  break;
 case 244: 
 switch(xuwbIpbWIr9CcsezEOjxQ)
 {
 case 0:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject()) 
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 break;
 }
 break;
 case 245: 
 switch(xuwbIpbWIr9CcsezEOjxQ)
 {
 case 0:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(13, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 case 2:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 sq_flashScreen(a82NevFEuPor0m1x8C9QVy, a82NevFEuPor0m1x8C9QVy.getVar().getInt(0) + 200, 50, 300, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER); 
 break;
 case 3:
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 246: 
 switch(xuwbIpbWIr9CcsezEOjxQ)
 {
 case 0: 
 local EG5H1QFYHGLcKfxRGLwTt = sq_GetCNRDObjectToCollisionObject(a82NevFEuPor0m1x8C9QVy.getParent()); 
 if(EG5H1QFYHGLcKfxRGLwTt && EG5H1QFYHGLcKfxRGLwTt.getVar("state").get_vector(0) < 16) 
 {
 local zRPgii20wbNXbsZcZILdF = EG5H1QFYHGLcKfxRGLwTt.getVar("atkcount").get_vector(0); 
 local RNmRkYQ8bQbSkz5RovEGEab = EG5H1QFYHGLcKfxRGLwTt.getVar("atkcount").get_vector(1); 
 if(RNmRkYQ8bQbSkz5RovEGEab < zRPgii20wbNXbsZcZILdF) 
 {
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 EG5H1QFYHGLcKfxRGLwTt.getVar("atkcount").set_vector(1, RNmRkYQ8bQbSkz5RovEGEab + 1);
 }
 }
 else if(a82NevFEuPor0m1x8C9QVy.isMyControlObject()) 
 sq_SendDestroyPacketPassiveObject(a82NevFEuPor0m1x8C9QVy); 
 break;
 case 1:
 sq_AddDrawOnlyAniFromParent(a82NevFEuPor0m1x8C9QVy, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missilesmoke_00.ani", 0, -1, 0);
 break;
 }
 break;
 case 247: 
 switch(xuwbIpbWIr9CcsezEOjxQ)
 {
 case 0: 
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 sq_flashScreen(a82NevFEuPor0m1x8C9QVy, 0, 80, 600, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 break;
 case 1: 
 sq_SetMyShake(a82NevFEuPor0m1x8C9QVy, 2, 1000); 
 break;
 case 2: 
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 sq_flashScreen(a82NevFEuPor0m1x8C9QVy, 0, 0, 160, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
 break;
 case 3: 
 if(a82NevFEuPor0m1x8C9QVy.isMyControlObject())
 a82NevFEuPor0m1x8C9QVy.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 4: 
 sq_SetMyShake(a82NevFEuPor0m1x8C9QVy, 1, 100); 
 break;
 case 5: 
 a82NevFEuPor0m1x8C9QVy.resetHitObjectList(); 
 break;
 }
 break;
 }
} 
 

 
function getCustomHitEffectFileName_po_qq506807329new_gunner_24371(Mwsgvh3CFY5lqSk, L8npeEtUWo)
{
 if(!Mwsgvh3CFY5lqSk) return "";
 local HB8Ij7RUPYC2 = Mwsgvh3CFY5lqSk.getVar("skill").get_vector(0);
 switch(HB8Ij7RUPYC2)
 {
 case 237: 
 local eU9JuaIVwk16vl9 = Mwsgvh3CFY5lqSk.getVar("subType").get_vector(0); 
 if(eU9JuaIVwk16vl9 == 2) 
 return "character/gunner/effect/animation/hiteffect/updefault.ani"; 
 return "";
 case 236: 
 case 239: 
 case 240: 
 return "character/gunner/effect/animation/hiteffect/updefault.ani"; 
 default: 
 return "";
 }
} 

 
function onChangeSkillEffect_po_qq506807329new_gunner_24371(Mwsgvh3CFY5lqSk, L8npeEtUWo, HB8Ij7RUPYC2)
{
 if(!Mwsgvh3CFY5lqSk) return;
 switch(L8npeEtUWo)
 {
 case 244: 
 local eU9JuaIVwk16vl9 = sq_GetObject(Mwsgvh3CFY5lqSk, HB8Ij7RUPYC2.readDword(), HB8Ij7RUPYC2.readDword()); 
 Mwsgvh3CFY5lqSk.getVar().push_obj_vector(eU9JuaIVwk16vl9); 
 sq_SetCurrentDirection(Mwsgvh3CFY5lqSk, HB8Ij7RUPYC2.readWord()); 
 Mwsgvh3CFY5lqSk.getVar().setBool(0, false); 
 
 sq_AddDrawOnlyAniFromParent(Mwsgvh3CFY5lqSk, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/staydust01.ani", 0, -1, 0);
 break;
 }
} 

 
function destroy_po_qq506807329new_gunner_24371(OdSEcQ5ZIkQlxNkFDQAk)
{
 if(!OdSEcQ5ZIkQlxNkFDQAk) return;
 local kJtX36eJ2XK = OdSEcQ5ZIkQlxNkFDQAk.getVar("skill").get_vector(0);
 switch(kJtX36eJ2XK)
 {
 case 247: 
 local sfMmY7TxHNudDBxoo = OdSEcQ5ZIkQlxNkFDQAk.getVar("subType").get_vector(0); 
 if(sfMmY7TxHNudDBxoo == 1)
 {
 local DDYQsbvPkzZ3T = ["aniobj", "aniobj1", "aniobj2"];
 for(local DViWzr6l6NofmZ77EZ = 0; DViWzr6l6NofmZ77EZ < DDYQsbvPkzZ3T.len(); DViWzr6l6NofmZ77EZ++)
 {
 local Jq5LR2k2BIqEDpPRH = OdSEcQ5ZIkQlxNkFDQAk.getVar(DDYQsbvPkzZ3T[DViWzr6l6NofmZ77EZ]); 
 for(local CJ48oUOiMMTWaLMbKgR4 = 0; CJ48oUOiMMTWaLMbKgR4 < 999; CJ48oUOiMMTWaLMbKgR4++)
 {
 local R1wqDVdb3JyolO4lYZh = Jq5LR2k2BIqEDpPRH.get_obj_vector(CJ48oUOiMMTWaLMbKgR4); 
 if(R1wqDVdb3JyolO4lYZh)
 R1wqDVdb3JyolO4lYZh.setValid(false); 
 else
 break;
 }
 }
 }
 break;
 default:
 break;
 }
} 



