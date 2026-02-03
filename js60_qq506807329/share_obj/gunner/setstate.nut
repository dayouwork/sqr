


function setState_po_qq506807329new_gunner_24371(XazwqUHQqvFra, qr3dsOKNaBmBk6ekG8EAW, fBnZ9mp1MIcyUqVd_jdVM)
{
 if(!XazwqUHQqvFra) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 XazwqUHQqvFra.getVar("state").clear_vector(); 
 XazwqUHQqvFra.getVar("state").push_vector(qr3dsOKNaBmBk6ekG8EAW);
 local UttOgPOYWQ9uN6Glm = XazwqUHQqvFra.getVar("skill").get_vector(0);
 switch(UttOgPOYWQ9uN6Glm)
 {
 case 234: 
 if(qr3dsOKNaBmBk6ekG8EAW == 10)
 {
 if(XazwqUHQqvFra.isExistTimeEvent(0)) XazwqUHQqvFra.stopTimeEvent(0); 
 sq_moveWithParent(XazwqUHQqvFra, XazwqUHQqvFra); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/plasmaboost/plasmaboostlaserend_00.ani");
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 }
 break;
 case 232: 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/msc7/missile_01.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 XazwqUHQqvFra.getVar().clear_obj_vector(); 
 break;
 case 11: 
 XazwqUHQqvFra.sq_RemoveMoveParticle(); 
 XazwqUHQqvFra.getVar("move").clear_vector(); 
 XazwqUHQqvFra.getVar("move").push_vector(XazwqUHQqvFra.getXPos()); 
 XazwqUHQqvFra.getVar("move").push_vector(sq_GetObjectTime(XazwqUHQqvFra)); 
 break;
 case 12: 
 XazwqUHQqvFra.sq_RemoveMoveParticle(); 
 
 sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/msc7/explosion_bottom.ani", ENUM_DRAWLAYER_BOTTOM, true), 2, 0); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/msc7/explosion_08.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(0)).tofloat() / 100.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 sq_SetAttackBoundingBoxSizeRate(OpMLkek1vl8wgU, _YDb50GIZEa, _YDb50GIZEa, _YDb50GIZEa); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 1); 
 break;
 }
 break;
 case 233: 
 local c5emvEqGg3FIOE = XazwqUHQqvFra.getVar("subType").get_vector(0); 
 switch(c5emvEqGg3FIOE)
 {
 case 1:
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_BOTTOM); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "character/gunner/effect/animation/seismicwave/casting/gunnercursor-dodge_start.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 11: 
 XazwqUHQqvFra.setCurrentPos(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0), sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 1), 0); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "character/gunner/effect/animation/seismicwave/casting/gunnercursor-dodge_end.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 12: 
 sq_setCurrentAxisPos(XazwqUHQqvFra, 2, 1000); 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_NORMAL); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/drop/drop_seismicwave.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 2); 
 break;
 case 13: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/start/start_seismicwave.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 3); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 sq_SetMyShake(XazwqUHQqvFra, 4, 300); 
 sq_flashScreen(XazwqUHQqvFra, 0, 40, 200, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(233); 
 sq_BinaryWriteDword(3); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(3)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 break;
 case 14: 
 XazwqUHQqvFra.getVar().set_vector(4, XazwqUHQqvFra.getVar().get_vector(4) - 1); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/loop/loop_seismicwave.ani"); 
 OpMLkek1vl8wgU.setSpeedRate((XazwqUHQqvFra.getVar().get_vector(5)).tofloat()); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 sq_SetMyShake(XazwqUHQqvFra, 5, 180); 
 sq_flashScreen(XazwqUHQqvFra, 0, 0, 120, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM); 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(233); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(3)); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(6)); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(7)); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(8)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 break;
 case 15: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/seismicwave/end/end_exp_dodge.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 5); 
 sq_SetMyShake(XazwqUHQqvFra, 3, 300); 
 break;
 }
 break;
 }
 break;
 case 242: 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/grenadegravity_grenade_normal.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 11: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/grenadegravity_grenade_normal.ani"); 
 local JyzRs_ZaZ4Sd = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/grenadegravity_grenade_dodge.ani"); 
 OpMLkek1vl8wgU.addLayerAnimation(-1, JyzRs_ZaZ4Sd, true); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 XazwqUHQqvFra.setTimeEvent(0, 50, 1, false); 
 break;
 case 12: 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_BOTTOM); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/01_start/grenadegravity_start_background.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(2)).tofloat() / 100.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 
 CreateAniRate(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/01_start/grenadegravity_start_front.ani", ENUM_DRAWLAYER_NORMAL, XazwqUHQqvFra.getXPos(), XazwqUHQqvFra.getYPos(), XazwqUHQqvFra.getZPos(), _YDb50GIZEa, false);
 CreateAniRate(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/01_start/grenadegravity_start_background01.ani", ENUM_DRAWLAYER_NORMAL, XazwqUHQqvFra.getXPos(), XazwqUHQqvFra.getYPos(), XazwqUHQqvFra.getZPos(), _YDb50GIZEa, false);
 break;
 case 13: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/02_loop/grenadegravity_loop_background.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(2)).tofloat() / 100.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 sq_SetAttackBoundingBoxSizeRate(OpMLkek1vl8wgU, _YDb50GIZEa, _YDb50GIZEa, 1.0); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 15); 
 XazwqUHQqvFra.setTimeEvent(1, XazwqUHQqvFra.getVar().get_vector(1), 0, false); 
 XazwqUHQqvFra.setTimeEvent(2, XazwqUHQqvFra.getVar().get_vector(0), 1, false); 
 break;
 case 14: 
 XazwqUHQqvFra.removeAllTimeEvent(); 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_NORMAL); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/03_finish/grenadegravity_finish_front.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(2)).tofloat() / 100.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 sq_SetAttackBoundingBoxSizeRate(OpMLkek1vl8wgU, _YDb50GIZEa, _YDb50GIZEa, _YDb50GIZEa); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 16); 
 
 CreateAniRate(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/grenadegravity/03_finish/grenadegravity_finish_background.ani", ENUM_DRAWLAYER_BOTTOM, XazwqUHQqvFra.getXPos(), XazwqUHQqvFra.getYPos(), XazwqUHQqvFra.getZPos(), _YDb50GIZEa, false);
 break;
 }
 break;
  case 243:
 local c5emvEqGg3FIOE = XazwqUHQqvFra.getVar("subType").get_vector(0);

 switch (c5emvEqGg3FIOE) {
 case 1:
 case 2:
 case 3:
 case 4:
 switch (qr3dsOKNaBmBk6ekG8EAW) {
 case PASSIVEOBJ_SUB_STATE_0:
 if(XazwqUHQqvFra.isMyControlObject())
 sq_SetShake(XazwqUHQqvFra,3,200);

 local target = createPooledObjEff_qq506807329(XazwqUHQqvFra, "character/gunner/effect/animation/dangerclose_old/dangertarget.ani",XazwqUHQqvFra.getVar().get_vector(0),XazwqUHQqvFra.getVar().get_vector(1),0 ,ENUM_DRAWLAYER_BOTTOM ,XazwqUHQqvFra.getDirection());
 XazwqUHQqvFra.setCustomRotate(true, getTargetObjRadian(XazwqUHQqvFra,target,90.0));
 local ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangershell", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangershell.ani");
 XazwqUHQqvFra.setCurrentAnimation(ani);

 local attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 33);
 sq_SetCurrentAttackBonusRate(attackInfo, XazwqUHQqvFra.getVar().get_vector(3));
 sq_SetCurrentAttackInfo(XazwqUHQqvFra, attackInfo);

 XazwqUHQqvFra.getVar("move").setFloat(0,getTargetObjRadian(XazwqUHQqvFra,target,0.0));
 XazwqUHQqvFra.getVar("move").clear_vector();
 XazwqUHQqvFra.getVar("move").push_vector(XazwqUHQqvFra.getXPos());
 XazwqUHQqvFra.getVar("move").push_vector(XazwqUHQqvFra.getYPos());
 XazwqUHQqvFra.getVar("move").push_vector(XazwqUHQqvFra.getZPos());

 XazwqUHQqvFra.getVar("move").clear_timer_vector();
 XazwqUHQqvFra.getVar("move").push_timer_vector();
 local t = XazwqUHQqvFra.getVar("move").get_timer_vector(0);
 t.setParameter(40, -1);
 t.resetInstant(0);

 XazwqUHQqvFra.getVar("move").push_timer_vector();
 t = XazwqUHQqvFra.getVar("move").get_timer_vector(1);
 t.setParameter(120, -1);
 t.resetInstant(0);
 break;
 case PASSIVEOBJ_SUB_STATE_1:
 XazwqUHQqvFra.setCustomRotate(false, 0.0);
 local sizeRate = XazwqUHQqvFra.getVar().get_vector(7) / 100.0;
 local ani = null;
 local attackInfo = null;
 switch (c5emvEqGg3FIOE) {
 case 1:
 case 2:
 ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangerboom_01", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangerboom_01.ani");
 if(c5emvEqGg3FIOE == 1)
 attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 34);
 else
 attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 35);
 break;
 case 3:
 ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangerboomice_01", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangerboomice_01.ani");
 attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 36);
 sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, ACTIVESTATUS_FREEZE, XazwqUHQqvFra.getVar().get_vector(10), XazwqUHQqvFra.getVar().get_vector(12), XazwqUHQqvFra.getVar().get_vector(11), 0, 0);
 break;
 case 4:
 ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangerboomlight_01", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangerboomlight_01.ani");
 attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 37);
 sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, ACTIVESTATUS_LIGHTNING, XazwqUHQqvFra.getVar().get_vector(10), XazwqUHQqvFra.getVar().get_vector(12), XazwqUHQqvFra.getVar().get_vector(11), XazwqUHQqvFra.getVar().get_vector(13),0);
 break;
 }
 ani.setImageRateFromOriginal(sizeRate, sizeRate);
 ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
 sq_SetAttackBoundingBoxSizeRate(ani, sizeRate, sizeRate, sizeRate);
 XazwqUHQqvFra.setCurrentAnimation(ani);

 sq_SetCurrentAttackBonusRate(attackInfo, XazwqUHQqvFra.getVar().get_vector(9));
 sq_SetCurrentAttackInfo(XazwqUHQqvFra, attackInfo);

 if(XazwqUHQqvFra.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(243);
 sq_BinaryWriteDword(5);
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(4));
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(5));
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(6));
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(7));
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection());
 }
 break;
 }
 break;
 case 5:
 switch (qr3dsOKNaBmBk6ekG8EAW) {
 case PASSIVEOBJ_SUB_STATE_0:
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_BOTTOM);
 local sizeRate = XazwqUHQqvFra.getVar().get_vector(3) / 100.0;
 local ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangergroundnew_01", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangergroundnew_01.ani");
 ani.setImageRateFromOriginal(sizeRate, sizeRate);
 ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
 sq_SetAttackBoundingBoxSizeRate(ani, sizeRate, sizeRate, sizeRate);
 XazwqUHQqvFra.setCurrentAnimation(ani);

 local attackInfo = sq_GetCustomAttackInfo(XazwqUHQqvFra, 38);
 sq_SetCurrentAttackBonusRate(attackInfo, XazwqUHQqvFra.getVar().get_vector(0));
 sq_SetCurrentAttackInfo(XazwqUHQqvFra, attackInfo);

 XazwqUHQqvFra.getVar("attack").clear_timer_vector();
 XazwqUHQqvFra.getVar("attack").push_timer_vector();
 local t = XazwqUHQqvFra.getVar("attack").get_timer_vector(0);
 t.setParameter(XazwqUHQqvFra.getVar().get_vector(1), XazwqUHQqvFra.getVar().get_vector(2));
 t.resetInstant(0);
 break;
 case PASSIVEOBJ_SUB_STATE_1:
 local sizeRate = XazwqUHQqvFra.getVar().get_vector(3) / 100.0;
 local ani = XazwqUHQqvFra.getVar().GetAnimationMap("dangergroundend", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangergroundend.ani");
 ani.setImageRateFromOriginal(sizeRate, sizeRate);
 ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
 XazwqUHQqvFra.setCurrentAnimation(ani);

 break;
 }
 break;
 }
 break;
 case 244: 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 XazwqUHQqvFra.sq_PlaySound("G_38ARG_THROW"); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/g-38argthrow.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 XazwqUHQqvFra.setTimeEvent(0, XazwqUHQqvFra.getVar().get_vector(0), 1, false); 
 break;
 case 11: 
 XazwqUHQqvFra.sq_RemoveMoveParticle(); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/g-38argmove.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 XazwqUHQqvFra.getVar().clear_obj_vector(); 
 XazwqUHQqvFra.setTimeEvent(1, 200, 1, false); 
 XazwqUHQqvFra.getVar().setBool(1, false); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 
 local NtKWOx98KhFEfKmvMUdMt = null; 
 local RLcCLKt7zX513 = 0; 
 
 local cSYinkyYJfUk5OuJFamI = XazwqUHQqvFra.getObjectManager(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < cSYinkyYJfUk5OuJFamI.getCollisionObjectNumber(); _6GEpXPVXvsGK6t14kGM++)
 {
 local w7tkSbKT6Dzd2jTKUynbPBK = cSYinkyYJfUk5OuJFamI.getCollisionObject(_6GEpXPVXvsGK6t14kGM); 
 
 if(!w7tkSbKT6Dzd2jTKUynbPBK
 || !XazwqUHQqvFra.isEnemy(w7tkSbKT6Dzd2jTKUynbPBK)
 || !w7tkSbKT6Dzd2jTKUynbPBK.isObjectType(OBJECTTYPE_ACTIVE)
 || !w7tkSbKT6Dzd2jTKUynbPBK.isInDamagableState(XazwqUHQqvFra)
 || CNSquirrelAppendage.sq_IsAppendAppendage(w7tkSbKT6Dzd2jTKUynbPBK, "character/gunner/g38arg/ap_g38arg.nut")) continue;
 w7tkSbKT6Dzd2jTKUynbPBK = sq_GetCNRDObjectToActiveObject(w7tkSbKT6Dzd2jTKUynbPBK); 
 if(w7tkSbKT6Dzd2jTKUynbPBK.isDead() || w7tkSbKT6Dzd2jTKUynbPBK.getState == STATE_DIE) continue; 
 local IyE2GOZDOFNMmq = w7tkSbKT6Dzd2jTKUynbPBK.getHp(); 
 if(IyE2GOZDOFNMmq > RLcCLKt7zX513) 
 {
 RLcCLKt7zX513 = IyE2GOZDOFNMmq; 
 NtKWOx98KhFEfKmvMUdMt = w7tkSbKT6Dzd2jTKUynbPBK; 
 }
 }
 if(NtKWOx98KhFEfKmvMUdMt != null) 
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(sq_GetGroup(NtKWOx98KhFEfKmvMUdMt));
 sq_BinaryWriteDword(sq_GetUniqueId(NtKWOx98KhFEfKmvMUdMt));
 sq_BinaryWriteWord(
 (XazwqUHQqvFra.getXPos() > NtKWOx98KhFEfKmvMUdMt.getXPos()) ? ENUM_DIRECTION_LEFT : ENUM_DIRECTION_RIGHT 
 );
 sq_SendChangeSkillEffectPacket(XazwqUHQqvFra, 244); 
 }
 else 
 {
 XazwqUHQqvFra.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 XazwqUHQqvFra.flushSetStatePacket(); 
 return;
 }
 }
 break;
 case 12: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/g-38argnonattack.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 local JvCHJhZIYulUocIwYkq6lwk = sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0); 
 if(JvCHJhZIYulUocIwYkq6lwk != 1)return;
 local NtKWOx98KhFEfKmvMUdMt = sq_GetCNRDObjectToActiveObject(XazwqUHQqvFra.getVar().get_obj_vector(0)); 
 if(NtKWOx98KhFEfKmvMUdMt && !NtKWOx98KhFEfKmvMUdMt.isDead())
 {
 XazwqUHQqvFra.setCurrentPos(NtKWOx98KhFEfKmvMUdMt.getXPos(), NtKWOx98KhFEfKmvMUdMt.getYPos(), NtKWOx98KhFEfKmvMUdMt.getZPos() + sq_GetObjectHeight(NtKWOx98KhFEfKmvMUdMt) / 2); 
 sq_moveWithParent(NtKWOx98KhFEfKmvMUdMt, XazwqUHQqvFra); 
 
 local Q4GAC9lR40fw6wwjTmBT8UP = CNSquirrelAppendage.sq_GetAppendage(NtKWOx98KhFEfKmvMUdMt, "character/gunner/g38arg/ap_g38arg.nut");
 if(Q4GAC9lR40fw6wwjTmBT8UP)
 CNSquirrelAppendage.sq_RemoveAppendage(NtKWOx98KhFEfKmvMUdMt, "character/gunner/g38arg/ap_g38arg.nut"); 
 Q4GAC9lR40fw6wwjTmBT8UP = CNSquirrelAppendage.sq_AppendAppendage(NtKWOx98KhFEfKmvMUdMt, XazwqUHQqvFra, 244, true, "character/gunner/g38arg/ap_g38arg.nut", true); 
 if(Q4GAC9lR40fw6wwjTmBT8UP)
 {
 Q4GAC9lR40fw6wwjTmBT8UP.getVar().clear_vector(); 
 local MFtugCUbDhwkjZNQeAV = XazwqUHQqvFra.getVar(); 
 local AiiI0fXUMtDJseD8 = Q4GAC9lR40fw6wwjTmBT8UP.getVar(); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(1)); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(2)); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(3)); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(4)); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(5)); 
 AiiI0fXUMtDJseD8.push_vector(MFtugCUbDhwkjZNQeAV.get_vector(6)); 
 }
 }
 
 else if(XazwqUHQqvFra.isMyControlObject())
 {
 XazwqUHQqvFra.addSetStatePacket(14, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 XazwqUHQqvFra.flushSetStatePacket(); 
 return;
 }
 break;
 case 13: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/g-38argattack.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 OpMLkek1vl8wgU.setSpeedRate(150.0); 
 break;
 case 14: 
 XazwqUHQqvFra.sq_RemoveMoveParticle(); 
 sq_moveWithParent(XazwqUHQqvFra, XazwqUHQqvFra); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/g-38arg/explosion_08.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 22); 
 if(XazwqUHQqvFra.isMyControlObject())
 { 
 sq_flashScreen(XazwqUHQqvFra, 0, 80, 0, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_DARK, ENUM_DRAWLAYER_BOTTOM);
 sq_flashScreen(XazwqUHQqvFra, 0, 0, 300, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 }
 break;
 }
 break;
 case 245: 
 local c5emvEqGg3FIOE = XazwqUHQqvFra.getVar("subType").get_vector(0); 
 switch(c5emvEqGg3FIOE)
 {
 case 1:
 local OpMLkek1vl8wgU = null; 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/bomb_bomb.ani"); 
 
 XazwqUHQqvFra.sq_SetMoveParticle("particle/supernova.ptl", 0.0, 0.0);
 break;
 case 11: 
 XazwqUHQqvFra.sq_RemoveMoveParticle(); 
 OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/start/explosionstart_hemisphere01.ani"); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 23); 
 sq_SetMyShake(XazwqUHQqvFra, 2, 300); 
 break;
 case 12: 
 OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/loop/explosionloop_hemisphere01.ani"); 
 local oauX4YTSYFOkX = XazwqUHQqvFra.getVar().get_vector(1); 
 local p4KCLNRZBNPuu1N2ei3uEDWB = XazwqUHQqvFra.getVar().get_vector(2); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 24); 
 XazwqUHQqvFra.setTimeEvent(0, oauX4YTSYFOkX, 1, false); 
 XazwqUHQqvFra.setTimeEvent(1, XazwqUHQqvFra.getVar().get_vector(2), 0, false); 
 XazwqUHQqvFra.setTimeEvent(2, oauX4YTSYFOkX / 3 * 2, 1, false); 
 XazwqUHQqvFra.getVar().setInt(0, oauX4YTSYFOkX / 3); 
 break;
 case 13: 
 XazwqUHQqvFra.removeAllTimeEvent(); 
 OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/end/explosionend_hemisphere01.ani"); 
 sq_SetMyShake(XazwqUHQqvFra, 7, 200); 
 sq_SetMyShake(XazwqUHQqvFra, 8, 300); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(245); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(0)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 break;
 }
 if(qr3dsOKNaBmBk6ekG8EAW != 10) 
 {
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(0)).tofloat() / 350.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 sq_SetAttackBoundingBoxSizeRate(OpMLkek1vl8wgU, _YDb50GIZEa, _YDb50GIZEa, _YDb50GIZEa); 
 }
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 2:
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10:
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/supernova/floorend/floorend_floornormal.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(0)).tofloat() / 350.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 }
 break;
 }
 break;
 case 246: 
 local c5emvEqGg3FIOE = XazwqUHQqvFra.getVar("subType").get_vector(0); 
 switch(c5emvEqGg3FIOE)
 {
 case 1: 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_BOTTOM); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/targetloop_00.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 }
 break;
 case 11: 
 sq_ChangeDrawLayer(XazwqUHQqvFra, ENUM_DRAWLAYER_NORMAL); 
 sq_setCurrentAxisPos(XazwqUHQqvFra, 0, sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0)); 
 sq_setCurrentAxisPos(XazwqUHQqvFra, 1, sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 1)); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerready_body.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 
 sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/targetend_00.ani", ENUM_DRAWLAYER_BOTTOM, true);
 break;
 case 12: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerfire_body.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 local dTzpkoFTkMMG_fVWZ = sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0); 
 switch(dTzpkoFTkMMG_fVWZ)
 {
 case 1:
 
 local Qf97VLGgnsHOrcrbrvE6WeLg = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/targetarea.ani", ENUM_DRAWLAYER_BOTTOM, true);
 sq_setCurrentAxisPos(Qf97VLGgnsHOrcrbrvE6WeLg, 0, sq_GetDistancePos(XazwqUHQqvFra.getXPos(), XazwqUHQqvFra.getDirection(), 120)); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(246); 
 sq_BinaryWriteDword(3); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(0)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 120, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 break;
 case 2:
 local GdPGYIwFJo5f7PEc3P = sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 1); 
 local KADzWl9h_FfpcSmq = [19, 58, -27, -56]; 
 local tWXYTCfe8q5G0Wnzj = [148, 125, 149, 127]; 
 
 local K_Z8scie_z_QEmn6kl = [
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missilefireglow_a.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missilefireglow_b.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missilefireglow_c.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missilefireglow_d.ani"];
 
 local HqHgizo3EMwHK5qAqEBygf = [
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerfirea_00.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerfireb_00.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerfirec_00.ani"
 "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnerfired_00.ani"];
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < 4; _6GEpXPVXvsGK6t14kGM++) 
 {
 if(_6GEpXPVXvsGK6t14kGM == GdPGYIwFJo5f7PEc3P) continue; 
 local elYrHT9xlJgxxrljAXx3 = KADzWl9h_FfpcSmq[_6GEpXPVXvsGK6t14kGM]; 
 local Fbf50PtlSPm_ieBOt6u435U = tWXYTCfe8q5G0Wnzj[_6GEpXPVXvsGK6t14kGM]; 
 
 sq_AddDrawOnlyAniFromParent(XazwqUHQqvFra, K_Z8scie_z_QEmn6kl[_6GEpXPVXvsGK6t14kGM], 0, 0, 0);
 
 sq_AddDrawOnlyAniFromParent(XazwqUHQqvFra, HqHgizo3EMwHK5qAqEBygf[_6GEpXPVXvsGK6t14kGM], 0, -1, 0);
 if(XazwqUHQqvFra.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(246); 
 sq_BinaryWriteDword(2); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, elYrHT9xlJgxxrljAXx3, 0, Fbf50PtlSPm_ieBOt6u435U, XazwqUHQqvFra.getDirection()); 
 }
 }
 XazwqUHQqvFra.getVar().set_vector(1, XazwqUHQqvFra.getVar().get_vector(1) - 1); 
 break;
 }
 break;
 case 13: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnersuicideready_body.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 14: 
 XazwqUHQqvFra.getVar("move").clear_vector(); 
 local qvOcGrMKYJvUp = XazwqUHQqvFra.getVar("move"); 
 qvOcGrMKYJvUp.push_vector(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0)); 
 qvOcGrMKYJvUp.push_vector(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 1)); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/dimensionrunnersuicide_body.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 
 sq_AddDrawOnlyAniFromParent(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/suicidedust_00.ani", 0, -1, 0);
 break;
 case 15: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/suisideexplosiona_body.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 break;
 case 16: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/suisideexplosionb_04.ani"); 
 local _YDb50GIZEa = (XazwqUHQqvFra.getVar().get_vector(3)).tofloat() / 100.0; 
 OpMLkek1vl8wgU.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 OpMLkek1vl8wgU.setAutoLayerWorkAnimationAddSizeRate(_YDb50GIZEa); 
 sq_SetAttackBoundingBoxSizeRate(OpMLkek1vl8wgU, _YDb50GIZEa, _YDb50GIZEa, _YDb50GIZEa); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 sq_SetCurrentAttackInfoFromCustomIndex(XazwqUHQqvFra, 26); 
 
 local Qf97VLGgnsHOrcrbrvE6WeLg = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/suisideexplosionground_00.ani", ENUM_DRAWLAYER_BOTTOM, true);
 local EeGX3ttc7zc5cZ8sCq = Qf97VLGgnsHOrcrbrvE6WeLg.getCurrentAnimation(); 
 if(EeGX3ttc7zc5cZ8sCq)EeGX3ttc7zc5cZ8sCq.setImageRateFromOriginal(_YDb50GIZEa, _YDb50GIZEa); 
 
 sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/last/dimensionrunnerfinishhandeff_ground_normal.ani", ENUM_DRAWLAYER_BOTTOM, true);
 
 sq_AddDrawOnlyAniFromParent(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/last/dimensionrunnerfinishhand.ani", 0, -1, 0);
 sq_SetMyShake(XazwqUHQqvFra, 5, 320); 
 break;
 }
 break;
 case 2: 
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missile_01.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 XazwqUHQqvFra.getVar().clear_vector(); 
 local MFtugCUbDhwkjZNQeAV = XazwqUHQqvFra.getVar(); 
 MFtugCUbDhwkjZNQeAV.push_vector(1); 
 MFtugCUbDhwkjZNQeAV.push_vector(XazwqUHQqvFra.getXPos()); 
 MFtugCUbDhwkjZNQeAV.push_vector(XazwqUHQqvFra.getZPos()); 
 MFtugCUbDhwkjZNQeAV.push_vector(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 0)); 
 MFtugCUbDhwkjZNQeAV.push_vector(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 1)); 
 MFtugCUbDhwkjZNQeAV.push_vector(sq_GetVectorData(fBnZ9mp1MIcyUqVd_jdVM, 2)); 
 XazwqUHQqvFra.setTimeEvent(1, 70, 0, false); 
 break;
 case 11: 
 XazwqUHQqvFra.removeAllTimeEvent(); 
 sq_SetCustomRotate(XazwqUHQqvFra, 0.0); 
 local OpMLkek1vl8wgU = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missileexplosion_04.ani"); 
 XazwqUHQqvFra.setCurrentAnimation(OpMLkek1vl8wgU); 
 
 sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dimensionrunner/new/missileexplosionground_00.ani", ENUM_DRAWLAYER_BOTTOM, true);
 sq_SetMyShake(XazwqUHQqvFra, 3, 80); 
 local Z_2vJ5QpWEs = sq_GetCNRDObjectToCollisionObject(XazwqUHQqvFra.getParent()); 
 Z_2vJ5QpWEs.getVar("atkcount").set_vector(0, Z_2vJ5QpWEs.getVar("atkcount").get_vector(0) + 1); 
 break;
 }
 break;
 }
 break;
 case 247: 
 local c5emvEqGg3FIOE = XazwqUHQqvFra.getVar("subType").get_vector(0); 
 if(c5emvEqGg3FIOE == 1)
 {
 switch(qr3dsOKNaBmBk6ekG8EAW)
 {
 case 10: 
 local gvQrnERxjyuWVZ = XazwqUHQqvFra.getXPos(); 
 local JB87GryxOugjU4A6s = XazwqUHQqvFra.getYPos(); 
 local FyacfSMMKUyuc_oFoTKgp41 = XazwqUHQqvFra.getDirection(); 
 local XBqeNjU9XO = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/back/gatestart_dot4.ani", ENUM_DRAWLAYER_NORMAL, false); 
 local P9oQf9HdmylS = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/front/gatestart_dot2.ani", ENUM_DRAWLAYER_NORMAL, false); 
 XBqeNjU9XO.setCurrentPos(sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, -65), JB87GryxOugjU4A6s - 110, 0); 
 P9oQf9HdmylS.setCurrentPos(sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, -75), JB87GryxOugjU4A6s + 70, 0); 
 local uZD6yNQUroRjWF1 = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/back/gatestart_dot4.ani", ENUM_DRAWLAYER_NORMAL, false); 
 local q5dGHRT_3zycPlFj = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/front/gatestart_dot2.ani", ENUM_DRAWLAYER_NORMAL, false); 
 uZD6yNQUroRjWF1.setCurrentPos(sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, 845 + 65), JB87GryxOugjU4A6s - 110, 0); 
 q5dGHRT_3zycPlFj.setCurrentPos(sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, 845 + 75), JB87GryxOugjU4A6s + 70, 0); 
 sq_SetCurrentDirection(uZD6yNQUroRjWF1, sq_GetOppositeDirection(FyacfSMMKUyuc_oFoTKgp41)); 
 sq_SetCurrentDirection(q5dGHRT_3zycPlFj, sq_GetOppositeDirection(FyacfSMMKUyuc_oFoTKgp41)); 
 
 XazwqUHQqvFra.getVar("aniobj").clear_obj_vector(); 
 local H45TmXB8vlLY = XazwqUHQqvFra.getVar("aniobj"); 
 H45TmXB8vlLY.push_obj_vector(XBqeNjU9XO); 
 H45TmXB8vlLY.push_obj_vector(P9oQf9HdmylS); 
 H45TmXB8vlLY.push_obj_vector(uZD6yNQUroRjWF1); 
 H45TmXB8vlLY.push_obj_vector(q5dGHRT_3zycPlFj); 
 
 sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/laser_electric02.ani", ENUM_DRAWLAYER_COVER, true), 1, JB87GryxOugjU4A6s + 85); 
 if(XazwqUHQqvFra.isMyControlObject())
 {
 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(247); 
 sq_BinaryWriteDword(3); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(1)); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(2)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 XazwqUHQqvFra.setTimeEvent(0, 1040, 1, false); 
 XazwqUHQqvFra.setTimeEvent(1, 880, 1, false); 
 XazwqUHQqvFra.setTimeEvent(2, 1000, 1, false); 
 XazwqUHQqvFra.setTimeEvent(3, 1650, 1, false); 
 break;
 case 11: 
 local f9wMQni_Wi = [
 "character/gunner/effect/animation/hellmarch/gate/back/gateloop_dot4.ani", 
 "character/gunner/effect/animation/hellmarch/gate/front/gateloop_dot2.ani"]; 
 
 local H45TmXB8vlLY = XazwqUHQqvFra.getVar("aniobj"); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < 4; _6GEpXPVXvsGK6t14kGM++)
 {
 local Qf97VLGgnsHOrcrbrvE6WeLg = H45TmXB8vlLY.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(Qf97VLGgnsHOrcrbrvE6WeLg) 
 Qf97VLGgnsHOrcrbrvE6WeLg.setCurrentAnimation(sq_CreateAnimation("", f9wMQni_Wi[_6GEpXPVXvsGK6t14kGM % 2]));
 }
 
 local holk96Kg9LZL1W = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "character/gunner/effect/animation/hellmarch/gate/gateground_03.ani", ENUM_DRAWLAYER_BOTTOM, true);
 H45TmXB8vlLY.push_obj_vector(holk96Kg9LZL1W); 
 break;
 case 12: 
 
 local gvQrnERxjyuWVZ = XazwqUHQqvFra.getXPos(); 
 local FyacfSMMKUyuc_oFoTKgp41 = XazwqUHQqvFra.getDirection(); 
 local EDtwCkImG2mwgRn = sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, -100); 
 local rtw6IJIxn3LNoUVi3 = sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, 845 + 100); 
 local XBqeNjU9XO = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderred/leader_appear_leftfootmove1.ani", ENUM_DRAWLAYER_NORMAL, false); 
 local P9oQf9HdmylS = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_appear_leftfootmove1.ani", ENUM_DRAWLAYER_NORMAL, false); 
 
 (XBqeNjU9XO.getCurrentAnimation()).addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderred/leader_leftfootmove.ani"), true);
 (P9oQf9HdmylS.getCurrentAnimation()).addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_leftfootmove.ani"), true);
 sq_setCurrentAxisPos(XBqeNjU9XO, 0, EDtwCkImG2mwgRn); 
 sq_setCurrentAxisPos(P9oQf9HdmylS, 0, rtw6IJIxn3LNoUVi3); 
 sq_SetCurrentDirection(P9oQf9HdmylS, sq_GetOppositeDirection(FyacfSMMKUyuc_oFoTKgp41)); 
 XazwqUHQqvFra.getVar("aniobj1").clear_obj_vector(); 
 local CsssEsj8KfVULuI_MINZYx5 = XazwqUHQqvFra.getVar("aniobj1"); 
 CsssEsj8KfVULuI_MINZYx5.push_obj_vector(XBqeNjU9XO); 
 CsssEsj8KfVULuI_MINZYx5.push_obj_vector(P9oQf9HdmylS); 
 
 XazwqUHQqvFra.getVar("aniobj1").clear_vector(); 
 XazwqUHQqvFra.getVar("aniobj1").push_vector(EDtwCkImG2mwgRn); 
 XazwqUHQqvFra.getVar("aniobj1").push_vector(rtw6IJIxn3LNoUVi3); 
 
 XazwqUHQqvFra.getVar("clarity").clear_vector(); 
 XazwqUHQqvFra.getVar("clarity").push_vector(0); 
 
 XazwqUHQqvFra.getVar("direction").clear_vector(); 
 XazwqUHQqvFra.getVar("direction").push_vector(1); 
 XazwqUHQqvFra.getVar("direction").push_vector(1); 
 
 XazwqUHQqvFra.getVar("aniobj2").clear_obj_vector(); 
 XazwqUHQqvFra.setTimeEvent(4, 100, 1, false); 
 XazwqUHQqvFra.getVar().set_vector(0, XazwqUHQqvFra.getVar().get_vector(0) - 1); 
 break;
 case 13: 
 
 local gvQrnERxjyuWVZ = XazwqUHQqvFra.getXPos(); 
 local JB87GryxOugjU4A6s = XazwqUHQqvFra.getYPos(); 
 local FyacfSMMKUyuc_oFoTKgp41 = XazwqUHQqvFra.getDirection(); 
 local ItnYkrQwqF9yuJ6 = sq_GetOppositeDirection(FyacfSMMKUyuc_oFoTKgp41); 
 local Hqrx4fR73T6Uhmb3z = sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, -100 + 30 * 3); 
 local jiHKq3J4HaL_bv7_KSqZoiEj = sq_GetDistancePos(gvQrnERxjyuWVZ, FyacfSMMKUyuc_oFoTKgp41, 845 + 100 - 30 * 3); 
 local J6CFEu6DicJIV09Y0n = JB87GryxOugjU4A6s - 20 * 3; 
 local f46WmhOFZWI3Yf = XazwqUHQqvFra.getVar("aniobj1"); 
 local zNVir3Stu0ipX = f46WmhOFZWI3Yf.get_obj_vector(0); 
 local qroPpwbOvsgXxrwQlqpUR = f46WmhOFZWI3Yf.get_obj_vector(1); 
 local FPsyxJKQi5G2 = XazwqUHQqvFra.getVar("direction").get_vector(0); 
 local xhadePYlQXpQb2Um70t6Gzm = ""; 
 if(FPsyxJKQi5G2 == 1)
 {
 xhadePYlQXpQb2Um70t6Gzm = "right"; 
 XazwqUHQqvFra.getVar("direction").set_vector(0, 2); 
 }
 else if(FPsyxJKQi5G2 == 2)
 {
 xhadePYlQXpQb2Um70t6Gzm = "left"; 
 XazwqUHQqvFra.getVar("direction").set_vector(0, 1); 
 }
 local rIILB3o5lsFq7H6 = XazwqUHQqvFra.getVar("direction").get_vector(1); 
 if(rIILB3o5lsFq7H6 >= 5)rIILB3o5lsFq7H6 = 1; 
 local _SqH2UBFq1q5mV4CKNoc2Gvv = ""; 
 if(rIILB3o5lsFq7H6 == 1 || rIILB3o5lsFq7H6 == 4)
 _SqH2UBFq1q5mV4CKNoc2Gvv = "1"; 
 else if(rIILB3o5lsFq7H6 == 2 || rIILB3o5lsFq7H6 == 3)
 _SqH2UBFq1q5mV4CKNoc2Gvv = "2"; 
 XazwqUHQqvFra.getVar("direction").set_vector(1, rIILB3o5lsFq7H6 + 1); 
 if(zNVir3Stu0ipX)
 {
 zNVir3Stu0ipX.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/LeaderRed/leader_appear_" + xhadePYlQXpQb2Um70t6Gzm + "footmove" + _SqH2UBFq1q5mV4CKNoc2Gvv + ".ani")); 
 zNVir3Stu0ipX.getCurrentAnimation().addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderred/leader_" + xhadePYlQXpQb2Um70t6Gzm + "footmove.ani"), true); 
 }
 if(qroPpwbOvsgXxrwQlqpUR)
 {
 qroPpwbOvsgXxrwQlqpUR.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_appear_" + xhadePYlQXpQb2Um70t6Gzm + "footmove" + _SqH2UBFq1q5mV4CKNoc2Gvv + ".ani")); 
 qroPpwbOvsgXxrwQlqpUR.getCurrentAnimation().addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_" + xhadePYlQXpQb2Um70t6Gzm + "footmove.ani"), true); 
 }
 
 XazwqUHQqvFra.getVar("aniobj1").clear_vector(); 
 XazwqUHQqvFra.getVar("aniobj1").push_vector(zNVir3Stu0ipX.getXPos()); 
 XazwqUHQqvFra.getVar("aniobj1").push_vector(qroPpwbOvsgXxrwQlqpUR.getXPos()); 
 local s8euckoXo73pSsgAXIX = XazwqUHQqvFra.getVar("aniobj2"); 
 local sbvuZaqvWCeyTrHnSbUQLwu = s8euckoXo73pSsgAXIX.get_obj_vector_size(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < sbvuZaqvWCeyTrHnSbUQLwu; _6GEpXPVXvsGK6t14kGM++)
 {
 local EbK_d1a11uItiynEJD5 = s8euckoXo73pSsgAXIX.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(EbK_d1a11uItiynEJD5)
 {
 EbK_d1a11uItiynEJD5.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_appear_" + xhadePYlQXpQb2Um70t6Gzm + "footmove" + _SqH2UBFq1q5mV4CKNoc2Gvv + ".ani")); 
 
 (EbK_d1a11uItiynEJD5.getCurrentAnimation()).addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_" + xhadePYlQXpQb2Um70t6Gzm + "footmove.ani"), true);
 }
 }
 
 if(sbvuZaqvWCeyTrHnSbUQLwu < 6 * 2 * 3)
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < 7; _6GEpXPVXvsGK6t14kGM++)
 {
 if(_6GEpXPVXvsGK6t14kGM == 3) continue; 
 local XBqeNjU9XO = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_appear_" + xhadePYlQXpQb2Um70t6Gzm + "footmove" + _SqH2UBFq1q5mV4CKNoc2Gvv + ".ani", ENUM_DRAWLAYER_NORMAL, false); 
 local P9oQf9HdmylS = sq_CreateDrawOnlyObject(XazwqUHQqvFra, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_appear_" + xhadePYlQXpQb2Um70t6Gzm + "footmove" + _SqH2UBFq1q5mV4CKNoc2Gvv + ".ani", ENUM_DRAWLAYER_NORMAL, false); 
 
 XBqeNjU9XO.getCurrentAnimation().addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_" + xhadePYlQXpQb2Um70t6Gzm + "footmove.ani"), false);
 P9oQf9HdmylS.getCurrentAnimation().addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_" + xhadePYlQXpQb2Um70t6Gzm + "footmove.ani"), false);
 local M_ghkI_54QW = J6CFEu6DicJIV09Y0n + 20 * _6GEpXPVXvsGK6t14kGM; 
 XBqeNjU9XO.setCurrentPos(sq_GetDistancePos(Hqrx4fR73T6Uhmb3z, FyacfSMMKUyuc_oFoTKgp41, -30 * _6GEpXPVXvsGK6t14kGM), M_ghkI_54QW, 0); 
 P9oQf9HdmylS.setCurrentPos(sq_GetDistancePos(jiHKq3J4HaL_bv7_KSqZoiEj, FyacfSMMKUyuc_oFoTKgp41, 30 * _6GEpXPVXvsGK6t14kGM), M_ghkI_54QW, 0); 
 sq_SetCurrentDirection(P9oQf9HdmylS, ItnYkrQwqF9yuJ6); 
 sq_moveWithParent(zNVir3Stu0ipX, XBqeNjU9XO); 
 sq_moveWithParent(qroPpwbOvsgXxrwQlqpUR, P9oQf9HdmylS); 
 s8euckoXo73pSsgAXIX.push_obj_vector(XBqeNjU9XO); 
 s8euckoXo73pSsgAXIX.push_obj_vector(P9oQf9HdmylS); 
 }
 
 local vi33oGU7QWQyIr48IAruWgR = XazwqUHQqvFra.getVar("clarity"); 
 local GyoPB67Vh0A5AN3XFlcgj8 = vi33oGU7QWQyIr48IAruWgR.size_vector(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < GyoPB67Vh0A5AN3XFlcgj8; _6GEpXPVXvsGK6t14kGM++)
 {
 local mMhPIpx9XujRv464OGm3 = vi33oGU7QWQyIr48IAruWgR.get_vector(_6GEpXPVXvsGK6t14kGM); 
 vi33oGU7QWQyIr48IAruWgR.set_vector(_6GEpXPVXvsGK6t14kGM, mMhPIpx9XujRv464OGm3 + XazwqUHQqvFra.getVar().get_vector(6)); 
 }
 if(GyoPB67Vh0A5AN3XFlcgj8 < 4) 
 vi33oGU7QWQyIr48IAruWgR.push_vector(0); 
 XazwqUHQqvFra.setTimeEvent(4, 100, 1, false); 
 XazwqUHQqvFra.getVar().set_vector(0, XazwqUHQqvFra.getVar().get_vector(0) - 1); 
 break;
 case 14: 
 {
 local f9wMQni_Wi = [
 "character/gunner/effect/animation/hellmarch/gate/back/gateend_dot4.ani", 
 "character/gunner/effect/animation/hellmarch/gate/front/gateend_dot2.ani"]; 
 local ifGUvjK6DY4F = XazwqUHQqvFra.getVar("aniobj"); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < 4; _6GEpXPVXvsGK6t14kGM++)
 {
 local Qf97VLGgnsHOrcrbrvE6WeLg = ifGUvjK6DY4F.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(Qf97VLGgnsHOrcrbrvE6WeLg) 
 Qf97VLGgnsHOrcrbrvE6WeLg.setCurrentAnimation(sq_CreateAnimation("", f9wMQni_Wi[_6GEpXPVXvsGK6t14kGM % 2]));
 }
 }
 local f46WmhOFZWI3Yf = XazwqUHQqvFra.getVar("aniobj1"); 
 local zNVir3Stu0ipX = f46WmhOFZWI3Yf.get_obj_vector(0); 
 local qroPpwbOvsgXxrwQlqpUR = f46WmhOFZWI3Yf.get_obj_vector(1); 
 if(zNVir3Stu0ipX)
 zNVir3Stu0ipX.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderred/leader_sir.ani")); 
 if(qroPpwbOvsgXxrwQlqpUR)
 qroPpwbOvsgXxrwQlqpUR.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_sir.ani")); 
 local s8euckoXo73pSsgAXIX = XazwqUHQqvFra.getVar("aniobj2"); 
 local sbvuZaqvWCeyTrHnSbUQLwu = s8euckoXo73pSsgAXIX.get_obj_vector_size(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < sbvuZaqvWCeyTrHnSbUQLwu; _6GEpXPVXvsGK6t14kGM++)
 {
 local EbK_d1a11uItiynEJD5 = s8euckoXo73pSsgAXIX.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(EbK_d1a11uItiynEJD5)
 EbK_d1a11uItiynEJD5.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_sir.ani")); 
 }
 
 local vi33oGU7QWQyIr48IAruWgR = XazwqUHQqvFra.getVar("clarity"); 
 local GyoPB67Vh0A5AN3XFlcgj8 = vi33oGU7QWQyIr48IAruWgR.size_vector(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < GyoPB67Vh0A5AN3XFlcgj8; _6GEpXPVXvsGK6t14kGM++)
 {
 local mMhPIpx9XujRv464OGm3 = vi33oGU7QWQyIr48IAruWgR.get_vector(_6GEpXPVXvsGK6t14kGM); 
 vi33oGU7QWQyIr48IAruWgR.set_vector(_6GEpXPVXvsGK6t14kGM, mMhPIpx9XujRv464OGm3 + XazwqUHQqvFra.getVar().get_vector(6)); 
 }
 break;
 case 15: 
 local f46WmhOFZWI3Yf = XazwqUHQqvFra.getVar("aniobj1"); 
 local zNVir3Stu0ipX = f46WmhOFZWI3Yf.get_obj_vector(0); 
 local qroPpwbOvsgXxrwQlqpUR = f46WmhOFZWI3Yf.get_obj_vector(1); 
 if(zNVir3Stu0ipX)
 zNVir3Stu0ipX.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderred/leader_readytoexplosion.ani")); 
 if(qroPpwbOvsgXxrwQlqpUR)
 qroPpwbOvsgXxrwQlqpUR.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/leaderblue/leader_readytoexplosion.ani")); 
 local s8euckoXo73pSsgAXIX = XazwqUHQqvFra.getVar("aniobj2"); 
 local sbvuZaqvWCeyTrHnSbUQLwu = s8euckoXo73pSsgAXIX.get_obj_vector_size(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < sbvuZaqvWCeyTrHnSbUQLwu; _6GEpXPVXvsGK6t14kGM++)
 {
 local EbK_d1a11uItiynEJD5 = s8euckoXo73pSsgAXIX.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(EbK_d1a11uItiynEJD5)
 EbK_d1a11uItiynEJD5.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/soldier/soldier_readytoexplosion.ani")); 
 }
 break;
 case 16: 
 local s8euckoXo73pSsgAXIX = XazwqUHQqvFra.getVar("aniobj2"); 
 local sbvuZaqvWCeyTrHnSbUQLwu = s8euckoXo73pSsgAXIX.get_obj_vector_size(); 
 for(local _6GEpXPVXvsGK6t14kGM = 0; _6GEpXPVXvsGK6t14kGM < sbvuZaqvWCeyTrHnSbUQLwu; _6GEpXPVXvsGK6t14kGM++)
 {
 local EbK_d1a11uItiynEJD5 = s8euckoXo73pSsgAXIX.get_obj_vector(_6GEpXPVXvsGK6t14kGM); 
 if(EbK_d1a11uItiynEJD5)
 EbK_d1a11uItiynEJD5.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/bombnew/explosion_04.ani")); 
 }
 
 local f46WmhOFZWI3Yf = XazwqUHQqvFra.getVar("aniobj1"); 
 local zNVir3Stu0ipX = f46WmhOFZWI3Yf.get_obj_vector(0); 
 local qroPpwbOvsgXxrwQlqpUR = f46WmhOFZWI3Yf.get_obj_vector(1); 
 local xzmeRy8SfG7s = sq_GetDirection(zNVir3Stu0ipX); 
 local Na3bNrU1sZ_IgPMcrtqu = sq_GetDirection(qroPpwbOvsgXxrwQlqpUR); 
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", zNVir3Stu0ipX, sq_GetDistancePos(0, xzmeRy8SfG7s, -100), -60, 120, false, 100, 0, 2);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", qroPpwbOvsgXxrwQlqpUR, sq_GetDistancePos(0, Na3bNrU1sZ_IgPMcrtqu, -100), -60, 120, false, 100, 0, 2);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", zNVir3Stu0ipX, sq_GetDistancePos(0, xzmeRy8SfG7s, -180), 0, 120, false, 100, 0, 2);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", qroPpwbOvsgXxrwQlqpUR, sq_GetDistancePos(0, Na3bNrU1sZ_IgPMcrtqu, -180), 0, 120, false, 100, 0, 2);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", zNVir3Stu0ipX, sq_GetDistancePos(0, xzmeRy8SfG7s, -280), 60, 120, false, 100, 0, 2);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/gunner/particle/hellmarchexplosion.ptl", qroPpwbOvsgXxrwQlqpUR, sq_GetDistancePos(0, Na3bNrU1sZ_IgPMcrtqu, -280), 60, 120, false, 100, 0, 2);
 if(XazwqUHQqvFra.isMyControlObject())
 {
 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(247); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(3)); 
 sq_BinaryWriteDword(XazwqUHQqvFra.getVar().get_vector(4)); 
 sq_SendCreatePassiveObjectPacket(XazwqUHQqvFra, 24371, 0, 0, 0, 0, XazwqUHQqvFra.getDirection()); 
 }
 sq_SetMyShake(XazwqUHQqvFra, 5, 300); 
 break;
 case 17: 
 local f46WmhOFZWI3Yf = XazwqUHQqvFra.getVar("aniobj1"); 
 local zNVir3Stu0ipX = f46WmhOFZWI3Yf.get_obj_vector(0); 
 local qroPpwbOvsgXxrwQlqpUR = f46WmhOFZWI3Yf.get_obj_vector(1); 
 if(zNVir3Stu0ipX)
 zNVir3Stu0ipX.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/bombnew/explosion_04.ani")); 
 if(qroPpwbOvsgXxrwQlqpUR)
 qroPpwbOvsgXxrwQlqpUR.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/gunner/animation/hellmarch/bombnew/explosion_04.ani")); 
 sq_SetMyShake(XazwqUHQqvFra, 5, 300); 
 break;
 }
 }
 break;
 }
} 
 
