
function checkExecutableSkill_swordman_flashcut(x6ItyWf88wunbcUi1e1eR0bm)
{
 if(!x6ItyWf88wunbcUi1e1eR0bm) return false; 
 local fB2pZW9EZbwbO = x6ItyWf88wunbcUi1e1eR0bm.sq_IsUseSkill(236); 
 if(fB2pZW9EZbwbO) 
 {
 
 x6ItyWf88wunbcUi1e1eR0bm.sq_IntVectClear(); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_IntVectPush(0); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_AddSetStatePacket(236, STATE_PRIORITY_USER, true); 
 return true; 
 }
 return false; 
} 

 
function checkCommandEnable_swordman_flashcut(x6ItyWf88wunbcUi1e1eR0bm)
{
 if(!x6ItyWf88wunbcUi1e1eR0bm) return false; 
 
 local fB2pZW9EZbwbO = x6ItyWf88wunbcUi1e1eR0bm.sq_GetState(); 
 if(fB2pZW9EZbwbO == STATE_STAND) 
 return true; 
 if(fB2pZW9EZbwbO == STATE_ATTACK) 
 {
 return x6ItyWf88wunbcUi1e1eR0bm.sq_IsCommandEnable(236); 
 }
 return true; 
} 

 
function onSetState_swordman_flashcut(x6ItyWf88wunbcUi1e1eR0bm, fB2pZW9EZbwbO, Cq3zEVswFFGqU4, zfm80MYaHyQ7)
{
 if(!x6ItyWf88wunbcUi1e1eR0bm) return; 
 local OMxAoC81QnVTZ59uvPV5lv9 = x6ItyWf88wunbcUi1e1eR0bm.sq_GetVectorData(Cq3zEVswFFGqU4, 0); 
 x6ItyWf88wunbcUi1e1eR0bm.setSkillSubState(OMxAoC81QnVTZ59uvPV5lv9); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_StopMove(); 
 switch(OMxAoC81QnVTZ59uvPV5lv9)
 {
 case 0:
 x6ItyWf88wunbcUi1e1eR0bm.getVar("aniobj").clear_obj_vector(); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_SetCurrentAnimation(150); 
 if(x6ItyWf88wunbcUi1e1eR0bm.sq_IsMyControlObject())
 {
 
 local cPotKyr1GhbHo4ZSV8D = sq_flashScreen(x6ItyWf88wunbcUi1e1eR0bm, sq_GetCurrentAnimation(x6ItyWf88wunbcUi1e1eR0bm).getDelaySum(0, 5), 99990, 0, 130, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 x6ItyWf88wunbcUi1e1eR0bm.getVar("flashobj").clear_obj_vector(); 
 x6ItyWf88wunbcUi1e1eR0bm.getVar("flashobj").push_obj_vector(cPotKyr1GhbHo4ZSV8D); 
 }
 break;
 case 1:
 x6ItyWf88wunbcUi1e1eR0bm.sq_SetCurrentAnimation(151); 
 sq_SetMyShake(x6ItyWf88wunbcUi1e1eR0bm, 8, 150); 
 local Ix7Xc4pbY1z7HZamEXwsaX = x6ItyWf88wunbcUi1e1eR0bm.getXPos(); 
 local mnsMkKq9aAaMVWgADVIfFV = x6ItyWf88wunbcUi1e1eR0bm.getYPos(); 
 local _jAp82NlcPYTd96K = x6ItyWf88wunbcUi1e1eR0bm.getZPos(); 
 
 sq_AddDrawOnlyAniFromParent(x6ItyWf88wunbcUi1e1eR0bm, "character/swordman/effect/animation/flashcut/flashcutsmoke_eff_00.ani", 0, -1, 0);
 local mZ9gcXhMrqhhTn3b8dnI = sq_GetSkillLevel(x6ItyWf88wunbcUi1e1eR0bm, 236); 
 if(x6ItyWf88wunbcUi1e1eR0bm.sq_IsMyControlObject())
 {
 
 x6ItyWf88wunbcUi1e1eR0bm.sq_StartWrite();
 x6ItyWf88wunbcUi1e1eR0bm.sq_WriteDword(236); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_WriteDword(x6ItyWf88wunbcUi1e1eR0bm.sq_GetBonusRateWithPassive(236, 236, 1, 1.0)); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_WriteDword(x6ItyWf88wunbcUi1e1eR0bm.sq_GetBonusRateWithPassive(236, 236, 2, 1.0)); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_WriteDword(x6ItyWf88wunbcUi1e1eR0bm.sq_GetBonusRateWithPassive(236, 236, 4, 1.0)); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_WriteDword(sq_GetLevelData(x6ItyWf88wunbcUi1e1eR0bm, 236, 3, mZ9gcXhMrqhhTn3b8dnI)); 
 x6ItyWf88wunbcUi1e1eR0bm.sq_SendCreatePassiveObjectPacket(24370, 0, 0, 0, 0); 
 
 
 local w7diHyuN2QY41ZXG1x = sq_CreateDrawOnlyObject(x6ItyWf88wunbcUi1e1eR0bm, "character/swordman/effect/animation/flashcut/flashcutbg_01.ani", ENUM_DRAWLAYER_COVER, true); 
 sq_setCurrentAxisPos(w7diHyuN2QY41ZXG1x, 2, _jAp82NlcPYTd96K + 70); 
 
 local ksCZn3LwW7rGn98lS = sq_CreatePooledObject(sq_CreateAnimation("", "character/swordman/effect/animation/flashcut/flashcutbg_02.ani"), true); 
 ksCZn3LwW7rGn98lS = sq_SetEnumDrawLayer(ksCZn3LwW7rGn98lS, ENUM_DRAWLAYER_NORMAL); 
 ksCZn3LwW7rGn98lS.setCurrentPos(Ix7Xc4pbY1z7HZamEXwsaX, mnsMkKq9aAaMVWgADVIfFV - 1, _jAp82NlcPYTd96K + 70); 
 sq_AddObject(x6ItyWf88wunbcUi1e1eR0bm, ksCZn3LwW7rGn98lS, OBJECTTYPE_DRAWONLY, false); 
 x6ItyWf88wunbcUi1e1eR0bm.getVar("aniobj").push_obj_vector(w7diHyuN2QY41ZXG1x); 
 x6ItyWf88wunbcUi1e1eR0bm.getVar("aniobj").push_obj_vector(ksCZn3LwW7rGn98lS); 
 }
 x6ItyWf88wunbcUi1e1eR0bm.getVar().clear_vector(); 
 x6ItyWf88wunbcUi1e1eR0bm.getVar().push_vector(Ix7Xc4pbY1z7HZamEXwsaX); 
 x6ItyWf88wunbcUi1e1eR0bm.getVar().push_vector(sq_GetLevelData(x6ItyWf88wunbcUi1e1eR0bm, 236, 0, mZ9gcXhMrqhhTn3b8dnI)); 
 break;
 case 2:
 x6ItyWf88wunbcUi1e1eR0bm.sq_SetCurrentAnimation(152); 
 break;
 }
 x6ItyWf88wunbcUi1e1eR0bm.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
 SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0); 
} 

 
function onProc_swordman_flashcut(gEskhncFXTqq66f3fprmS)
{
 if(!gEskhncFXTqq66f3fprmS) return;
 local HrgaiQ8I8vQ7 = gEskhncFXTqq66f3fprmS.getSkillSubState(); 
 switch(HrgaiQ8I8vQ7)
 {
 case 1:
 if(gEskhncFXTqq66f3fprmS.getVar().size_vector() > 0)
 {
 local HI5mDKIoPELhh5LadNDM5J8 = gEskhncFXTqq66f3fprmS.getCurrentAnimation(); 
 local tiCTrcTW_w = sq_GetCurrentTime(HI5mDKIoPELhh5LadNDM5J8); 
 local zoAlO5X3WvVLcudFmF = HI5mDKIoPELhh5LadNDM5J8.getDelaySum(0, 1); 
 local KNm1xcV24tMi = sq_GetDistancePos(gEskhncFXTqq66f3fprmS.getVar().get_vector(0),
 gEskhncFXTqq66f3fprmS.getDirection(),
 sq_GetUniformVelocity(0, gEskhncFXTqq66f3fprmS.getVar().get_vector(1), tiCTrcTW_w, zoAlO5X3WvVLcudFmF)); 
 if(gEskhncFXTqq66f3fprmS.isMovablePos(KNm1xcV24tMi, gEskhncFXTqq66f3fprmS.getYPos()))
 sq_setCurrentAxisPos(gEskhncFXTqq66f3fprmS, 0, KNm1xcV24tMi); 
 else
 gEskhncFXTqq66f3fprmS.getVar().clear_vector(); 
 }
 break;
 }
} 

 
function onProcCon_swordman_flashcut(MGSYgObSGkT)
{
 if(!MGSYgObSGkT) return;
 local vpfFoAjUIXfD = MGSYgObSGkT.getVar("aniobj").get_obj_vector_size(); 
 if(vpfFoAjUIXfD > 0)
 {
 local tw00WdBMOE2WHY3oJ6qI = MGSYgObSGkT.getObjectManager(); 
 local ONePbMrMh4kM_p = tw00WdBMOE2WHY3oJ6qI.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL); 
 local WAr4OwPIawz5dgKGe = tw00WdBMOE2WHY3oJ6qI.getFieldYPos(sq_GetScreenYPos(MGSYgObSGkT), 0, ENUM_DRAWLAYER_NORMAL); 
 for(local zjrGo3fA_ov = 0; zjrGo3fA_ov < vpfFoAjUIXfD; zjrGo3fA_ov++)
 {
 local UJsvD5X508ViZb3XKQn = MGSYgObSGkT.getVar("aniobj").get_obj_vector(zjrGo3fA_ov); 
 if(!UJsvD5X508ViZb3XKQn)continue;
 sq_setCurrentAxisPos(UJsvD5X508ViZb3XKQn, 0, ONePbMrMh4kM_p); 
 sq_setCurrentAxisPos(UJsvD5X508ViZb3XKQn, 1, WAr4OwPIawz5dgKGe); 
 }
 }
} 

 
function onKeyFrameFlag_swordman_flashcut(zoNkck3EaxfztGA5W9tUfkW, kMx968pMdBuzH)
{
 if(!zoNkck3EaxfztGA5W9tUfkW) return false; 
 local pmljG4CjZkwzoZu = zoNkck3EaxfztGA5W9tUfkW.getSkillSubState(); 
 switch(pmljG4CjZkwzoZu)
 {
 case 0:
 if(kMx968pMdBuzH == 1) 
 sq_SetMyShake(zoNkck3EaxfztGA5W9tUfkW, 8, 100); 
 break;
 case 1:
 if(kMx968pMdBuzH == 1) 
 sq_SetMyShake(zoNkck3EaxfztGA5W9tUfkW, 15, 150); 
 break;
 case 2:
 if(kMx968pMdBuzH == 1) 
 {
 RemoveAllFlash(zoNkck3EaxfztGA5W9tUfkW); 
 if(zoNkck3EaxfztGA5W9tUfkW.sq_IsMyControlObject())
 sq_flashScreen(zoNkck3EaxfztGA5W9tUfkW, 0, 50, 300, 240, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 local RBUO6bNCvewg7oniieMYrBRb = onGetMyPassiveObject_My(zoNkck3EaxfztGA5W9tUfkW, 24370, 236, 0); 
 if(RBUO6bNCvewg7oniieMYrBRb && RBUO6bNCvewg7oniieMYrBRb.isMyControlObject()) 
 RBUO6bNCvewg7oniieMYrBRb.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 }
 return true;
} 

 
function onEndCurrentAni_swordman_flashcut(rzfYxE5WtuLzm0)
{
 if(!rzfYxE5WtuLzm0) return; 
 if(!rzfYxE5WtuLzm0.sq_IsMyControlObject()) return;
 local KvQjGo8eHEAgmM2vjSbV = rzfYxE5WtuLzm0.getSkillSubState(); 
 if(KvQjGo8eHEAgmM2vjSbV != 2)
 {
 rzfYxE5WtuLzm0.sq_IntVectClear();
 rzfYxE5WtuLzm0.sq_IntVectPush(KvQjGo8eHEAgmM2vjSbV + 1);
 rzfYxE5WtuLzm0.sq_AddSetStatePacket(236, STATE_PRIORITY_USER, true);
 }
 else
 rzfYxE5WtuLzm0.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
} 

 
function onEndState_swordman_flashcut(rzfYxE5WtuLzm0, KvQjGo8eHEAgmM2vjSbV)
{
 if(!rzfYxE5WtuLzm0) return; 
 if(KvQjGo8eHEAgmM2vjSbV != 236)
 RemoveAllFlash(rzfYxE5WtuLzm0); 
} 

 
function removeAllAp_swordman_flashcut(GYFZzD6Q83szZePnk0E)
{
 local sJFgCxp_LBAK97TMRLs8sPj = GYFZzD6Q83szZePnk0E.getVar(); 
 local ypgmjwP8FgkVLhMMz7OwacaS = sJFgCxp_LBAK97TMRLs8sPj.get_obj_vector_size(); 
 for(local FCmUxQcjKoW6SmItW3 = 0; FCmUxQcjKoW6SmItW3 < ypgmjwP8FgkVLhMMz7OwacaS; FCmUxQcjKoW6SmItW3++)
 {
 local AP7tXdUt1tRW_R0Yu9zpG = sJFgCxp_LBAK97TMRLs8sPj.get_obj_vector(FCmUxQcjKoW6SmItW3); 
 if(!AP7tXdUt1tRW_R0Yu9zpG) continue;
 if(CNSquirrelAppendage.sq_IsAppendAppendage(AP7tXdUt1tRW_R0Yu9zpG, "character/swordman/flashcut/ap_flashcut.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(AP7tXdUt1tRW_R0Yu9zpG, "character/swordman/flashcut/ap_flashcut.nut");
 }
} 


