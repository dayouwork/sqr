
 
function setState_po_qq506807329new_mage_24372(HdFWkRrJXv4X, vJ3_sNpubunvj58xqgH6Z, NTeT1ZKRLT4pT0UNQ4)
{
 if(!HdFWkRrJXv4X) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 HdFWkRrJXv4X.getVar("state").clear_vector(); 
 HdFWkRrJXv4X.getVar("state").push_vector(vJ3_sNpubunvj58xqgH6Z); 
 local Xu6t41b4dA7yHZJZhGIVjjXg = HdFWkRrJXv4X.getVar("skill").get_vector(0);
 switch(Xu6t41b4dA7yHZJZhGIVjjXg)
 {
 case 249: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 HdFWkRrJXv4X.removeAllTimeEvent(); 
 sq_ChangeDrawLayer(HdFWkRrJXv4X, ENUM_DRAWLAYER_NORMAL); 
 local b6k8GrHS70aKh7RxHxXShuj = (HdFWkRrJXv4X.getVar().get_vector(0)).tofloat() / 100.0; 
 
 local uuqX8mzfOaRV6VnvpxILc2 = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_groundcircle.ani", ENUM_DRAWLAYER_BOTTOM, true);
 local P3lEV_TcwUE0n3VRmnN95cOf = uuqX8mzfOaRV6VnvpxILc2.getCurrentAnimation(); 
 P3lEV_TcwUE0n3VRmnN95cOf.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.getVar("aniobj").push_obj_vector(uuqX8mzfOaRV6VnvpxILc2); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_auroraend_broken.ani"); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 sq_SetAttackBoundingBoxSizeRate(BgkCmma5ixJUBnf3HlyxV0l, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 4); 
 if(HdFWkRrJXv4X.isMyControlObject())
 sq_flashScreen(HdFWkRrJXv4X, 720, 0, 200, 51, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 break;
 }
 break;
 case 55:
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/thunderstrike/epthunderstrike_lightning01.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 
 local CQAYpAWK9bAidVc = 150//HdFWkRrJXv4X.getVar().get_vector(3)/2;
 local CQdRhMlEwDzQkEeBj = HdFWkRrJXv4X.getObjectManager();
 for(local CQy2GjLj1dLxff=0; CQy2GjLj1dLxff<CQdRhMlEwDzQkEeBj.getCollisionObjectNumber(); ++CQy2GjLj1dLxff)
 {
 local CQNKnQp2YWmf6IwM = CQdRhMlEwDzQkEeBj.getCollisionObject(CQy2GjLj1dLxff);
 local CQbIGObpsPM3RnQCp5 = sq_GetDistanceObject(HdFWkRrJXv4X, CQNKnQp2YWmf6IwM, false);
 if(CQNKnQp2YWmf6IwM && HdFWkRrJXv4X.isEnemy(CQNKnQp2YWmf6IwM) && CQbIGObpsPM3RnQCp5 <= CQAYpAWK9bAidVc && CQNKnQp2YWmf6IwM.isObjectType(OBJECTTYPE_ACTIVE))
 {
  local CQoWbV9ng8tZ7XQ3I = "character/mage/elementalpotential/ap_elementalpotential2.nut";
  local CQ2vNRZRte7A2m = CNSquirrelAppendage.sq_IsAppendAppendage(CQNKnQp2YWmf6IwM, CQoWbV9ng8tZ7XQ3I);
  if(!CQ2vNRZRte7A2m)
  {
  local CQmgymEFZLsF8Bm6 = CNSquirrelAppendage.sq_AppendAppendage(CQNKnQp2YWmf6IwM, HdFWkRrJXv4X, -1, false, CQoWbV9ng8tZ7XQ3I, true);
  if(CQmgymEFZLsF8Bm6)
  {
  CQmgymEFZLsF8Bm6.sq_SetValidTime(180);
  sq_MoveToAppendageForce(CQNKnQp2YWmf6IwM, HdFWkRrJXv4X, HdFWkRrJXv4X, 0, 0, CQNKnQp2YWmf6IwM.getZPos(), 110, true, CQmgymEFZLsF8Bm6,true);
  }
  }
 }
 }
 break;
 case 11:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/thunderstrike/epthunderstrike_hit01.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 break;
 }
 break;
 case 58:
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/nighthollow/elementalpotential/nighthollow2_start_dodge.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector();
 local CQwuxpkrNUw5ZVb8 = HdFWkRrJXv4X.getVar("aniobj");
 local CQZUXK18eG3VGQyjiK = "passiveobject/chang_qing_skill/mage/animation/nighthollow/elementalpotential/shockwave2_dodge.ani";
 local CQzkw7uXJRiFXdt = sq_CreateAnimation("",CQZUXK18eG3VGQyjiK);
 local CQO65YcsfbdEHsWlP = sq_CreatePooledObject(CQzkw7uXJRiFXdt,false);
 sq_SetCurrentDirection(CQO65YcsfbdEHsWlP, HdFWkRrJXv4X.getDirection());
 CQO65YcsfbdEHsWlP.setCurrentPos(HdFWkRrJXv4X.getXPos(),HdFWkRrJXv4X.getYPos(),0);
 CQO65YcsfbdEHsWlP = sq_SetEnumDrawLayer(CQO65YcsfbdEHsWlP, ENUM_DRAWLAYER_BOTTOM);
 sq_AddObject(HdFWkRrJXv4X, CQO65YcsfbdEHsWlP, OBJECTTYPE_DRAWONLY, false);
 CQwuxpkrNUw5ZVb8.push_obj_vector(CQO65YcsfbdEHsWlP);
 
 break;
 case 11:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/nighthollow/elementalpotential/nighthollow2_loop_dodge.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 
 local CQViJ5iJyWJhSmeT8L = HdFWkRrJXv4X.getVar().get_vector(3);
 local CQYmUzYqXPn6sBe = HdFWkRrJXv4X.getVar().get_vector(2)/CQViJ5iJyWJhSmeT8L;
 HdFWkRrJXv4X.setTimeEvent(0, CQViJ5iJyWJhSmeT8L, CQYmUzYqXPn6sBe, true);
 break;
 case 12:
 RemoveAllAni(HdFWkRrJXv4X);
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/nighthollow/elementalpotential/nighthollow2_exp_dodge.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 local CQuV12qo8L6apOQY = sq_GetCustomAttackInfo(HdFWkRrJXv4X, 28);
 sq_SetCurrentAttackBonusRate(CQuV12qo8L6apOQY, HdFWkRrJXv4X.getVar().get_vector(1));
 sq_SetCurrentAttackInfo(HdFWkRrJXv4X, CQuV12qo8L6apOQY);
 HdFWkRrJXv4X.setTimeEvent(1, 180, 1, false);
 break;
 }
 break;
 case 27:
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/halloweenbuster/ep_halloweenbusterb_meteor_base01.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 local CQpQSAODcJDnyq = HdFWkRrJXv4X.getVar().getFloat(0);

 CQcr4rD5FRRAjUYXCL.setImageRateFromOriginal(CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 CQcr4rD5FRRAjUYXCL.setAutoLayerWorkAnimationAddSizeRate(CQpQSAODcJDnyq);
 sq_SetAttackBoundingBoxSizeRate(CQcr4rD5FRRAjUYXCL, CQpQSAODcJDnyq, CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 break;
 case 11:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/halloweenbuster/ep_halloweenbuster_explosion_04.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 local CQpQSAODcJDnyq = HdFWkRrJXv4X.getVar().getFloat(1);
 CQcr4rD5FRRAjUYXCL.setImageRateFromOriginal(CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 CQcr4rD5FRRAjUYXCL.setAutoLayerWorkAnimationAddSizeRate(CQpQSAODcJDnyq);
 sq_SetAttackBoundingBoxSizeRate(CQcr4rD5FRRAjUYXCL, CQpQSAODcJDnyq, CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 local CQuV12qo8L6apOQY = sq_GetCustomAttackInfo(HdFWkRrJXv4X, 26);
 sq_SetCurrentAttackBonusRate(CQuV12qo8L6apOQY, HdFWkRrJXv4X.getVar().get_vector(1));
 sq_SetCurrentAttackInfo(HdFWkRrJXv4X, CQuV12qo8L6apOQY);
 if(HdFWkRrJXv4X.isMyControlObject())
 sq_SetMyShake(HdFWkRrJXv4X,10,300);
 break;
 }
 break;
 case 59:
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/icearea/field2floorappear.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 local CQpQSAODcJDnyq = 1.3;
 CQcr4rD5FRRAjUYXCL.setSpeedRate(300.0);
 CQcr4rD5FRRAjUYXCL.setImageRateFromOriginal(CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 CQcr4rD5FRRAjUYXCL.setAutoLayerWorkAnimationAddSizeRate(CQpQSAODcJDnyq);
 sq_ChangeDrawLayer(HdFWkRrJXv4X, ENUM_DRAWLAYER_BOTTOM);
 local CQYmUzYqXPn6sBe = HdFWkRrJXv4X.getVar().get_vector(1)*2+1;
 local CQViJ5iJyWJhSmeT8L = HdFWkRrJXv4X.getVar().get_vector(6);

 HdFWkRrJXv4X.setTimeEvent(0, CQViJ5iJyWJhSmeT8L/5, CQYmUzYqXPn6sBe, false);
 HdFWkRrJXv4X.setTimeEvent(1, CQViJ5iJyWJhSmeT8L*(CQYmUzYqXPn6sBe + 3)/5, 1, false);
 break;
 case 11:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/icearea/field2.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 CQcr4rD5FRRAjUYXCL.setLoop(true);
 local CQpQSAODcJDnyq = 1.3;
 CQcr4rD5FRRAjUYXCL.setImageRateFromOriginal(CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 CQcr4rD5FRRAjUYXCL.setAutoLayerWorkAnimationAddSizeRate(CQpQSAODcJDnyq);
 sq_SetAttackBoundingBoxSizeRate(CQcr4rD5FRRAjUYXCL, CQpQSAODcJDnyq, CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 local CQYmUzYqXPn6sBe = HdFWkRrJXv4X.getVar().get_vector(1)*2+1;
 local CQViJ5iJyWJhSmeT8L = HdFWkRrJXv4X.getVar().get_vector(6);
 HdFWkRrJXv4X.setTimeEvent(2, CQViJ5iJyWJhSmeT8L/5, CQYmUzYqXPn6sBe*5 + 3, true);
 break;
 case 12:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/icearea/field2disappear.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 local CQpQSAODcJDnyq = 1.3;
 CQcr4rD5FRRAjUYXCL.setImageRateFromOriginal(CQpQSAODcJDnyq, CQpQSAODcJDnyq);
 CQcr4rD5FRRAjUYXCL.setAutoLayerWorkAnimationAddSizeRate(CQpQSAODcJDnyq);
 break;
 case 20:
 local CQCsQT2wTGpZxZYN = "passiveobject/character/mage/animation/icefireexplosion.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 break;
 case 21:
 local CQCsQT2wTGpZxZYN = "passiveobject/chang_qing_skill/mage/animation/elementalpotential/icearea/icearea_att_3.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 break;
 case 22:
 local CQCsQT2wTGpZxZYN = "passiveobject/character/mage/animation/icefieldnormal2.ani";
 local CQcr4rD5FRRAjUYXCL = sq_CreateAnimation("",CQCsQT2wTGpZxZYN);
 HdFWkRrJXv4X.setCurrentAnimation(CQcr4rD5FRRAjUYXCL);
 break;
 }
 break;
 case 245: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 HdFWkRrJXv4X.setTimeEvent(0, 250, 1, false); 
 HdFWkRrJXv4X.setTimeEvent(1, 800, 1, false); 
 break;
 }
 break;
 case 242: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 
 local Z8abZCwd4P_EeWE = [1.2857142857142858, 0.8571428571428571, 1.4285714285714286, 0.8571428571428571, 1.0, 0.7142857142857143, 0.42857142857142855, 0.8571428571428571];
 local hCum5NE_Q5u = HdFWkRrJXv4X.getXPos(); 
 local nXNCC33jtD = HdFWkRrJXv4X.getYPos(); 
 local zpzWtnDKtJ8w0 = HdFWkRrJXv4X.getDirection(); 
 local CoXbsBGT8XwD5I9beZvPZ = [-62, -32, 30, 87, 99, 106, 148, 152];
 local UdglHt1rpONw1 = [55, -59, 16, -52, 46, -12, -45, 10];
 local oXXJhPqmjzz4OORyUoJRY = [10, 0, 8, 0, 0, 0, 0, 0];
 HdFWkRrJXv4X.getVar("move").clear_vector(); 
 local iZ8mRCQzHXYgfo_Ipw = HdFWkRrJXv4X.getVar("move"); 
 HdFWkRrJXv4X.getVar("moveStart").clear_vector(); 
 local eVV_SvaW32Y = HdFWkRrJXv4X.getVar("moveStart"); 
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < 8; x5ES0OJ6uMBTmhp++)
 {
 iZ8mRCQzHXYgfo_Ipw.push_vector([0, 180][sq_getRandomUnique(true, 0, 2)]); 
 iZ8mRCQzHXYgfo_Ipw.push_vector(sq_getRandomUnique(true, 2500, 6000)); 
 eVV_SvaW32Y.push_vector(50 + oXXJhPqmjzz4OORyUoJRY[x5ES0OJ6uMBTmhp]); 
 }
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector(); 
 local ku_MYnRErXg3oa = HdFWkRrJXv4X.getVar("aniobj"); 
 
 HdFWkRrJXv4X.getVar("aniobj2").clear_obj_vector(); 
 local b9mipSbM_x5J4Mija = HdFWkRrJXv4X.getVar("aniobj2"); 
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < 8; x5ES0OJ6uMBTmhp++)
 {
 local b6k8GrHS70aKh7RxHxXShuj = Z8abZCwd4P_EeWE[x5ES0OJ6uMBTmhp]; 
 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/chasercluster/chaserclusterstart_00.ani"); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 local uuqX8mzfOaRV6VnvpxILc2 = sq_CreatePooledObject(BgkCmma5ixJUBnf3HlyxV0l, false); 
 sq_SetCurrentDirection(uuqX8mzfOaRV6VnvpxILc2, zpzWtnDKtJ8w0); 
 uuqX8mzfOaRV6VnvpxILc2.setCurrentPos(sq_GetDistancePos(hCum5NE_Q5u, zpzWtnDKtJ8w0, CoXbsBGT8XwD5I9beZvPZ[x5ES0OJ6uMBTmhp]), nXNCC33jtD + UdglHt1rpONw1[x5ES0OJ6uMBTmhp], 50 + oXXJhPqmjzz4OORyUoJRY[x5ES0OJ6uMBTmhp]); 
 uuqX8mzfOaRV6VnvpxILc2 = sq_SetEnumDrawLayer(uuqX8mzfOaRV6VnvpxILc2, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(HdFWkRrJXv4X, uuqX8mzfOaRV6VnvpxILc2, OBJECTTYPE_DRAWONLY, false); 
 ku_MYnRErXg3oa.push_obj_vector(uuqX8mzfOaRV6VnvpxILc2); 
 
 local xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(uuqX8mzfOaRV6VnvpxILc2, "passiveobject/script_sqr_nut_qq506807329/mage/animation/chasercluster/chaserclusterfloor_00.ani", ENUM_DRAWLAYER_BOTTOM, false);
 sq_setCurrentAxisPos(xWTiBcLA737OqJGhsGiHB9w, 2, 0); 
 local LYZEesuSoB = xWTiBcLA737OqJGhsGiHB9w.getCurrentAnimation(); 
 LYZEesuSoB.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 LYZEesuSoB.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 b9mipSbM_x5J4Mija.push_obj_vector(xWTiBcLA737OqJGhsGiHB9w); 
 }
 break;
 case 11: 
 
 local Z8abZCwd4P_EeWE = [1.2857142857142858, 0.8571428571428571, 1.4285714285714286, 0.8571428571428571, 1.0, 0.7142857142857143, 0.42857142857142855, 0.8571428571428571];
 local xKaBthEkoRynDFfjrzgw = [0.43632999999999994, 0.0, -0.43632999999999994]; 
 local ku_MYnRErXg3oa = HdFWkRrJXv4X.getVar("aniobj"); 
 local RBV4H8iVDsfbLh = ku_MYnRErXg3oa.get_obj_vector_size(); 
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < RBV4H8iVDsfbLh; x5ES0OJ6uMBTmhp++)
 {
 local b6k8GrHS70aKh7RxHxXShuj = Z8abZCwd4P_EeWE[x5ES0OJ6uMBTmhp]; 
 local uuqX8mzfOaRV6VnvpxILc2 = ku_MYnRErXg3oa.get_obj_vector(x5ES0OJ6uMBTmhp); 
 if(uuqX8mzfOaRV6VnvpxILc2)
 {
 local gdB04WsJ5DzvXG = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/chasercluster/chaserclusterloop_00.ani"); 
 gdB04WsJ5DzvXG.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 gdB04WsJ5DzvXG.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 uuqX8mzfOaRV6VnvpxILc2.setCurrentAnimation(gdB04WsJ5DzvXG); 
 local zRqdGG4FzX1mEI4VY = sq_getRandomUnique(true, 0, xKaBthEkoRynDFfjrzgw.len()); 
 sq_SetCustomRotate(uuqX8mzfOaRV6VnvpxILc2, xKaBthEkoRynDFfjrzgw[zRqdGG4FzX1mEI4VY]); 
 }
 }
 HdFWkRrJXv4X.getVar("aniobj").clear_vector();
 HdFWkRrJXv4X.getVar("aniobj").push_vector(sq_GetObjectTime(HdFWkRrJXv4X)); 
 break;
 case 12: 
 HdFWkRrJXv4X.stopTimeEvent(0); 
 local b9mipSbM_x5J4Mija = HdFWkRrJXv4X.getVar("aniobj2"); 
 HdFWkRrJXv4X.getVar("aniobj").clear_vector(); 
 local ku_MYnRErXg3oa = HdFWkRrJXv4X.getVar("aniobj"); 
 local zGZXGrU_ZrK30B = [0, 1, 2, 3, 4, 5, 6, 7];
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < 8; x5ES0OJ6uMBTmhp++)
 {
 local iKw5YnyJFQryH398RNWs = sq_getRandomUnique(true, 0, zGZXGrU_ZrK30B.len()); 
 ku_MYnRErXg3oa.push_vector(zGZXGrU_ZrK30B[iKw5YnyJFQryH398RNWs]); 
 zGZXGrU_ZrK30B.remove(iKw5YnyJFQryH398RNWs); 
 local xWTiBcLA737OqJGhsGiHB9w = b9mipSbM_x5J4Mija.get_obj_vector(x5ES0OJ6uMBTmhp); 
 if(xWTiBcLA737OqJGhsGiHB9w)
 xWTiBcLA737OqJGhsGiHB9w.setValid(false); 
 }
 ku_MYnRErXg3oa.push_vector(0); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/chasercluster/chaserclustermainexplosion.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 0); 
 local b3O_U6a97zUpov_kcF6Wndaq = HdFWkRrJXv4X.getVar().get_vector(0) - 1; 
 HdFWkRrJXv4X.setTimeEvent(1, 450 / b3O_U6a97zUpov_kcF6Wndaq, b3O_U6a97zUpov_kcF6Wndaq, false); 
 HdFWkRrJXv4X.setTimeEvent(2, 40, 0, true); 
 sq_SetMyShake(HdFWkRrJXv4X, 3, 450); 
 break;
 }
 break;
 case 250: 
 local b6k8GrHS70aKh7RxHxXShuj = (HdFWkRrJXv4X.getVar().get_vector(0)).tofloat() / 100.0; 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalquake/magiccircle.ani"); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 11:
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalquake/quakebottom_crack.ani"); 
 
 BgkCmma5ixJUBnf3HlyxV0l.addLayerAnimation(1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalquake/quake_glowbeam.ani"), true); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 sq_SetAttackBoundingBoxSizeRate(BgkCmma5ixJUBnf3HlyxV0l, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 
 
 
 
 
 break;
 }
 break;
 case 251: 
 local b6k8GrHS70aKh7RxHxXShuj = (HdFWkRrJXv4X.getVar().get_vector(0)).tofloat() / 100.0; 
 if(vJ3_sNpubunvj58xqgH6Z < 14)
 {
 local D4oGpIYAVAXVj0ojN8_HXS = [
 "character/mage/effect/animation/crystalofovermind/groweffect/crystalofovermind_grow01_start.ani",
 "character/mage/effect/animation/crystalofovermind/groweffect/crystalofovermind_grow02_start.ani",
 "character/mage/effect/animation/crystalofovermind/groweffect/crystalofovermind_grow03_start.ani",
 "character/mage/effect/animation/crystalofovermind/groweffect/crystalofovermind_grow04_start.ani",
 "character/mage/effect/animation/crystalofovermind/groweffect/crystalofovermind_grow04_start_back.ani"]; 
 local PknBfGAfmXxGGoT = [
 "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/crystalofovermind_grow01_loop.ani",
 "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/crystalofovermind_grow02_loop.ani",
 "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/crystalofovermind_grow03_loop.ani",
 "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/crystalofovermind_grow04_loop.ani"]; 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", D4oGpIYAVAXVj0ojN8_HXS[vJ3_sNpubunvj58xqgH6Z - 10]); 
 if(vJ3_sNpubunvj58xqgH6Z != 13)
 BgkCmma5ixJUBnf3HlyxV0l.addLayerAnimation(-1, sq_CreateAnimation("", PknBfGAfmXxGGoT[vJ3_sNpubunvj58xqgH6Z - 10]), true); 
 else 
 BgkCmma5ixJUBnf3HlyxV0l.addLayerAnimation(-1, sq_CreateAnimation("", D4oGpIYAVAXVj0ojN8_HXS[vJ3_sNpubunvj58xqgH6Z - 10 + 1]), true); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 BgkCmma5ixJUBnf3HlyxV0l.setSpeedRate(100.0 * b6k8GrHS70aKh7RxHxXShuj); 
 }
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 local _kVNURdDAoBefa2Vrc7p = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/crystalofovermind/start/crystalofmind_side_back01_start.ani", ENUM_DRAWLAYER_NORMAL, false); 
 sq_setCurrentAxisPos(_kVNURdDAoBefa2Vrc7p, 1, HdFWkRrJXv4X.getYPos() - 1); 
 local xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/crystalofovermind/start/crystalofmind_side_front_start.ani", ENUM_DRAWLAYER_NORMAL, false); 
 local xZ10ywBOPs6Qf1q_9yErxUSm = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/crystalofovermind/start/crystalofovermind_background_01.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 local xfl1b48DQuQsEtx = _kVNURdDAoBefa2Vrc7p.getCurrentAnimation(); 
 local LYZEesuSoB = xWTiBcLA737OqJGhsGiHB9w.getCurrentAnimation(); 
 local piMHGDQTn17kzUvrhVuB = xZ10ywBOPs6Qf1q_9yErxUSm.getCurrentAnimation(); 
 xfl1b48DQuQsEtx.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 xfl1b48DQuQsEtx.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 LYZEesuSoB.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 LYZEesuSoB.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 piMHGDQTn17kzUvrhVuB.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 piMHGDQTn17kzUvrhVuB.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector(); 
 local gPng4blX_dUoaGBfqYaX = HdFWkRrJXv4X.getVar("aniobj"); 
 gPng4blX_dUoaGBfqYaX.push_obj_vector(_kVNURdDAoBefa2Vrc7p); 
 gPng4blX_dUoaGBfqYaX.push_obj_vector(xWTiBcLA737OqJGhsGiHB9w); 
 gPng4blX_dUoaGBfqYaX.push_obj_vector(xZ10ywBOPs6Qf1q_9yErxUSm); 
 HdFWkRrJXv4X.getVar("loop").setBool(0, false); 
 break;
 case 14:
 local gPng4blX_dUoaGBfqYaX = HdFWkRrJXv4X.getVar("aniobj"); 
 local _kVNURdDAoBefa2Vrc7p = gPng4blX_dUoaGBfqYaX.get_obj_vector(0); 
 local xWTiBcLA737OqJGhsGiHB9w = gPng4blX_dUoaGBfqYaX.get_obj_vector(1); 
 local xfl1b48DQuQsEtx = sq_CreateAnimation("", "character/mage/effect/animation/crystalofovermind/end/crystalofmind_side_back01_finish.ani"); 
 local LYZEesuSoB = sq_CreateAnimation("", "character/mage/effect/animation/crystalofovermind/end/crystalofmind_side_front_finish.ani"); 
 xfl1b48DQuQsEtx.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 xfl1b48DQuQsEtx.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 LYZEesuSoB.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 LYZEesuSoB.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 
 _kVNURdDAoBefa2Vrc7p.setCurrentAnimation(xfl1b48DQuQsEtx);
 xWTiBcLA737OqJGhsGiHB9w.setCurrentAnimation(LYZEesuSoB);
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/finish/front/crystalofovermind_finish_front_00.ani"); 
 BgkCmma5ixJUBnf3HlyxV0l.addLayerAnimation(-1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/finish/back/crystalofovermind_finish_back_00.ani"), true); 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 break;
 case 252: 
 local JuGAxplnuWArdxH = HdFWkRrJXv4X.getVar("subType").get_vector(0);
 switch(JuGAxplnuWArdxH)
 {
 case 1:
 local vYz6wLxlaFeSNgi = ""; 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:vYz6wLxlaFeSNgi = "start"; break;
 case 11:vYz6wLxlaFeSNgi = "loop"; break;
 case 12:vYz6wLxlaFeSNgi = "end"; break;
 }
 local D4oGpIYAVAXVj0ojN8_HXS = [
 "fire/" + vYz6wLxlaFeSNgi + "/fire_magic.ani",
 "ice/" + vYz6wLxlaFeSNgi + "/ice_magic.ani",
 "dark/" + vYz6wLxlaFeSNgi + "/dark_magic.ani",
 "light/" + vYz6wLxlaFeSNgi + "/light_magic.ani"];
 local k1sh90qBDshO6IWZpdRMM = HdFWkRrJXv4X.getVar().get_vector(0); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/", D4oGpIYAVAXVj0ojN8_HXS[k1sh90qBDshO6IWZpdRMM]); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 11:
 local OK10jccGaRjWAtjMEYegOuYH = HdFWkRrJXv4X.getVar().get_vector(1); 
 HdFWkRrJXv4X.setTimeEvent(0, OK10jccGaRjWAtjMEYegOuYH, 0, true); 
 break;
 case 12:
 HdFWkRrJXv4X.removeAllTimeEvent(); 
 break;
 }
 break;
 }
 break;
 case 253: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10:
 HdFWkRrJXv4X.removeAllTimeEvent(); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/sestoelemento/explosion_main.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 9); 
 break;
 }
 break;
 case 131: 
 local ypRicdFQlNXDtgwwQo = HdFWkRrJXv4X.getVar().get_vector(0); 
 local GdgKENy6b1khcW79s = ""; 
 switch(ypRicdFQlNXDtgwwQo)
 {
 case 3: GdgKENy6b1khcW79s = "Fail"; break; 
 case 4: GdgKENy6b1khcW79s = "Success"; break; 
 case 5: GdgKENy6b1khcW79s = "Great"; break; 
 }
 local _kVNURdDAoBefa2Vrc7p = null;
 local xWTiBcLA737OqJGhsGiHB9w = null;
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/start/" + GdgKENy6b1khcW79s + "_start_elecrabbit.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 _kVNURdDAoBefa2Vrc7p = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/start/" + GdgKENy6b1khcW79s + "_ground_03.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/start/" + GdgKENy6b1khcW79s + "_thunder_02.ani", ENUM_DRAWLAYER_NORMAL, true); 
 HdFWkRrJXv4X.sq_PlaySound("ELETRIC_RABBIT_SHOCK");
 break;
 case 11: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/loop/" + GdgKENy6b1khcW79s + "_loop_elecrabbit.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 _kVNURdDAoBefa2Vrc7p = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/loop/" + GdgKENy6b1khcW79s + "_ground_01.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/loop/" + GdgKENy6b1khcW79s + "_thunder_01.ani", ENUM_DRAWLAYER_NORMAL, true); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 10); 
 sq_SetMyShake(HdFWkRrJXv4X, 2, 160); 
 local b3O_U6a97zUpov_kcF6Wndaq = 4; 
 local pKp8mxKQ8mu0s9j5XYCM = BgkCmma5ixJUBnf3HlyxV0l.getDelaySum(false); 
 HdFWkRrJXv4X.setTimeEvent(0, pKp8mxKQ8mu0s9j5XYCM / (b3O_U6a97zUpov_kcF6Wndaq + 1), b3O_U6a97zUpov_kcF6Wndaq - 1, false); 
 break;
 case 12: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/end/" + GdgKENy6b1khcW79s + "_elecrabbit.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 _kVNURdDAoBefa2Vrc7p = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/end/" + GdgKENy6b1khcW79s + "_ground_02.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/end/" + GdgKENy6b1khcW79s + "_thunder_03.ani", ENUM_DRAWLAYER_NORMAL, true); 
 break;
 case 13: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/explosion/explosion_dodge.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 11); 
 sq_SetMyShake(HdFWkRrJXv4X, 4, 300); 
 HdFWkRrJXv4X.sq_PlaySound("ELETRIC_RABBIT_EXP");
 break;
 }
 if(_kVNURdDAoBefa2Vrc7p != null) 
 {
 RemoveAllAni(HdFWkRrJXv4X); 
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector(); 
 HdFWkRrJXv4X.getVar("aniobj").push_obj_vector(_kVNURdDAoBefa2Vrc7p); 
 HdFWkRrJXv4X.getVar("aniobj").push_obj_vector(xWTiBcLA737OqJGhsGiHB9w); 
 }
 break;
 case 133: 
 local oW7XUOSWDqXrqDFgl2mJo = HdFWkRrJXv4X.getVar().get_vector(0) - 1; 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 local D4oGpIYAVAXVj0ojN8_HXS = ["WhiteStart_Dw_Start.ani", "BlackStart_D_Start.ani", "BoseStart_Start.ani"];
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/lollipopcrush/", D4oGpIYAVAXVj0ojN8_HXS[oW7XUOSWDqXrqDFgl2mJo]); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 11: 
 local D4oGpIYAVAXVj0ojN8_HXS = ["WhiteLoop_Dw_Body.ani", "BlackLoop_Db_Body.ani", "BoseLoop_Body.ani"];
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/lollipopcrush/", D4oGpIYAVAXVj0ojN8_HXS[oW7XUOSWDqXrqDFgl2mJo]); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 HdFWkRrJXv4X.getVar("move").clear_vector(); 
 HdFWkRrJXv4X.getVar("move").push_vector(HdFWkRrJXv4X.getXPos()); 
 HdFWkRrJXv4X.getVar("move").push_vector(HdFWkRrJXv4X.getYPos()); 
 HdFWkRrJXv4X.getVar("move").push_vector(HdFWkRrJXv4X.getZPos()); 
 HdFWkRrJXv4X.getVar("move").push_vector(sq_GetVectorData(NTeT1ZKRLT4pT0UNQ4, 0)); 
 HdFWkRrJXv4X.getVar("move").push_vector(sq_GetVectorData(NTeT1ZKRLT4pT0UNQ4, 1)); 
 HdFWkRrJXv4X.getVar("move").push_vector(sq_GetVectorData(NTeT1ZKRLT4pT0UNQ4, 2)); 
 
 HdFWkRrJXv4X.getVar().clear_timer_vector();
 HdFWkRrJXv4X.getVar().push_timer_vector();
 local edArmNCZVQOT = HdFWkRrJXv4X.getVar().get_timer_vector(0);
 edArmNCZVQOT.setParameter(5, -1); 
 edArmNCZVQOT.resetInstant(0); 
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector(); 
 break;
 case 12: 
 RemoveAllAni(HdFWkRrJXv4X); 
 local D4oGpIYAVAXVj0ojN8_HXS = ["WhiteEnd_Dw_Boom.ani", "BlackEnd_Db_BoomBack.ani", "BoseEnd_Back.ani"];
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/lollipopcrush/", D4oGpIYAVAXVj0ojN8_HXS[oW7XUOSWDqXrqDFgl2mJo]); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 break;
 case 132: 
 local JuGAxplnuWArdxH = HdFWkRrJXv4X.getVar("subType").get_vector(0); 
 switch(JuGAxplnuWArdxH)
 {
 case 1: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/start/jackfrosticewaterstartback_03.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 local _kVNURdDAoBefa2Vrc7p = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/jackfrosticewater/start/jackfrosticewaterstartfloortwister_01.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 local xWTiBcLA737OqJGhsGiHB9w = sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/jackfrosticewater/start/jackfrosticewaterstartfloor_03.ani", ENUM_DRAWLAYER_BOTTOM, false); 
 HdFWkRrJXv4X.getVar("aniobj").clear_obj_vector(); 
 HdFWkRrJXv4X.getVar("aniobj").push_obj_vector(_kVNURdDAoBefa2Vrc7p); 
 HdFWkRrJXv4X.getVar("aniobj").push_obj_vector(xWTiBcLA737OqJGhsGiHB9w); 
 HdFWkRrJXv4X.setTimeEvent(0, HdFWkRrJXv4X.getVar().get_vector(1), 1, false); 
 
 HdFWkRrJXv4X.getVar().clear_timer_vector();
 HdFWkRrJXv4X.getVar().push_timer_vector();
 local edArmNCZVQOT = HdFWkRrJXv4X.getVar().get_timer_vector(0);
 edArmNCZVQOT.setParameter(HdFWkRrJXv4X.getVar().get_vector(2), -1);
 edArmNCZVQOT.resetInstant(0); 
 
 local hCum5NE_Q5u = HdFWkRrJXv4X.getXPos(); 
 local nXNCC33jtD = HdFWkRrJXv4X.getYPos(); 
 local REARVqFlcjaemrW8kv = HdFWkRrJXv4X.getZPos(); 
 local HCTAAZUvD4CSmL8 = 260; 
 local x42EwyDntzqLV3ed = 120; 
 local HPRVL_AuT1fWYDsjGe3hX = 80; 
 local E95viPGWOZn0 = HdFWkRrJXv4X.getObjectManager(); 
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < E95viPGWOZn0.getCollisionObjectNumber(); x5ES0OJ6uMBTmhp++)
 {
 local mJdO1l3pc2TM = E95viPGWOZn0.getCollisionObject(x5ES0OJ6uMBTmhp); 
 if(mJdO1l3pc2TM
 && mJdO1l3pc2TM.isObjectType(OBJECTTYPE_ACTIVE)
 && HdFWkRrJXv4X.isEnemy(mJdO1l3pc2TM)
 && mJdO1l3pc2TM.isInDamagableState(HdFWkRrJXv4X))
 {
 local CpUM7mUpS7VQ = sq_GetCNRDObjectToActiveObject(mJdO1l3pc2TM); 
 if(CpUM7mUpS7VQ && !CpUM7mUpS7VQ.isDead()) 
 {
 
 if(sq_Abs(CpUM7mUpS7VQ.getXPos() - hCum5NE_Q5u) <= HCTAAZUvD4CSmL8
 && sq_Abs(CpUM7mUpS7VQ.getYPos() - nXNCC33jtD) <= x42EwyDntzqLV3ed
 && sq_Abs(CpUM7mUpS7VQ.getZPos() - REARVqFlcjaemrW8kv) <= HPRVL_AuT1fWYDsjGe3hX)
 {
 if(sq_IsGrabable(HdFWkRrJXv4X, CpUM7mUpS7VQ) 
 && sq_IsHoldable(HdFWkRrJXv4X, CpUM7mUpS7VQ) 
 && !sq_IsFixture(CpUM7mUpS7VQ) 
 && !CNSquirrelAppendage.sq_IsAppendAppendage(CpUM7mUpS7VQ, "character/mage/jackfrosticewater/ap_jackfrosticewater.nut")) 
 {
 local lzLAQweN2TwfiXzCXCVOTnH = CNSquirrelAppendage.sq_AppendAppendage(CpUM7mUpS7VQ, HdFWkRrJXv4X, 132, true, "character/mage/jackfrosticewater/ap_jackfrosticewater.nut", true); 
 sq_HoldAndDelayDie(CpUM7mUpS7VQ, HdFWkRrJXv4X, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, lzLAQweN2TwfiXzCXCVOTnH); 
 sq_MoveToAppendage(CpUM7mUpS7VQ, HdFWkRrJXv4X, HdFWkRrJXv4X, 0, 1, 0, 300, true, lzLAQweN2TwfiXzCXCVOTnH); 
 }
 }
 }
 }
 }
 break;
 case 11: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/loop/jackfrosticewaterloopback_01.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 12: 
 HdFWkRrJXv4X.removeAllTimeEvent(); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/end/jackfrosticewaterendback_03.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 18); 
 local ku_MYnRErXg3oa = HdFWkRrJXv4X.getVar("aniobj"); 
 local RBV4H8iVDsfbLh = ku_MYnRErXg3oa.get_obj_vector_size(); 
 local D4oGpIYAVAXVj0ojN8_HXS = [
 "character/mage/effect/animation/jackfrosticewater/end/jackfrosticewaterendfloortwister_01.ani", 
 "character/mage/effect/animation/jackfrosticewater/end/jackfrosticewaterendfloor_01.ani", 
 "character/mage/effect/animation/jackfrosticewater/end/jackfrosticewaterendfront_10.ani"]; 
 for(local x5ES0OJ6uMBTmhp = 0; x5ES0OJ6uMBTmhp < RBV4H8iVDsfbLh; x5ES0OJ6uMBTmhp++)
 {
 local uuqX8mzfOaRV6VnvpxILc2 = ku_MYnRErXg3oa.get_obj_vector(x5ES0OJ6uMBTmhp); 
 if(uuqX8mzfOaRV6VnvpxILc2) 
 uuqX8mzfOaRV6VnvpxILc2.setCurrentAnimation(sq_CreateAnimation("", D4oGpIYAVAXVj0ojN8_HXS[x5ES0OJ6uMBTmhp])); 
 }
 break;
 }
 break;
 case 2: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/start/jackfrosticewaterstartparticle_08.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 11: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/loop/jackfrosticewaterloopparticle_01.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 12: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/jackfrosticewater/end/jackfrosticewaterendparticle_12.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 break;
 }
 break;
 case 135: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/moonshadow/moonshadow_start_ground_normal.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_CreateDrawOnlyObject(HdFWkRrJXv4X, "character/mage/effect/animation/moonshadow/moonshadow_start_falling_normal.ani", ENUM_DRAWLAYER_NORMAL, true); 
 break;
 case 11: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/moonshadow/moonshadow_loop_ground_normal.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 HdFWkRrJXv4X.setTimeEvent(0, HdFWkRrJXv4X.getVar().get_vector(1), 0, false); 
 break;
 case 12: 
 HdFWkRrJXv4X.stopTimeEvent(0); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/moonshadow/moonshadow_end_ground_normal.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 break;
 case 139: 
 local JuGAxplnuWArdxH = HdFWkRrJXv4X.getVar("subType").get_vector(0); 
 switch(JuGAxplnuWArdxH)
 {
 case 1: 
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 sq_ChangeDrawLayer(HdFWkRrJXv4X, ENUM_DRAWLAYER_BOTTOM); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/targeting_start.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 11: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/targeting_move.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 12: 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/targeting_end01.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 case 13: 
 sq_setCurrentAxisPos(HdFWkRrJXv4X, 2, 350); 
 sq_ChangeDrawLayer(HdFWkRrJXv4X, ENUM_DRAWLAYER_NORMAL); 
 local BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/startmoon_28.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 break;
 case 3: 
 local BgkCmma5ixJUBnf3HlyxV0l = null;
 switch(vJ3_sNpubunvj58xqgH6Z)
 {
 case 10: 
 BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/absorb/gluttonyhand_01.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 local hCum5NE_Q5u = HdFWkRrJXv4X.getXPos(); 
 local qa1VkdxmD7L = sq_GetDistancePos(hCum5NE_Q5u, HdFWkRrJXv4X.getDirection(), 150); 
 HdFWkRrJXv4X.getVar("move").clear_vector(); 
 HdFWkRrJXv4X.getVar("move").push_vector(hCum5NE_Q5u); 
 HdFWkRrJXv4X.getVar("move").push_vector(qa1VkdxmD7L); 
 HdFWkRrJXv4X.setTimeEvent(1, HdFWkRrJXv4X.getVar().get_vector(0), 0, false); 
 break;
 case 11: 
 HdFWkRrJXv4X.stopTimeEvent(1); 
 BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/absorb/gluttonyhandattack_07.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 sq_SetCurrentAttackInfoFromCustomIndex(HdFWkRrJXv4X, 22); 
 break;
 case 12: 
 BgkCmma5ixJUBnf3HlyxV0l = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/summonramos/absorb/gluttonysoulsuction_02.ani"); 
 HdFWkRrJXv4X.setCurrentAnimation(BgkCmma5ixJUBnf3HlyxV0l); 
 break;
 }
 
 if(BgkCmma5ixJUBnf3HlyxV0l)
 {
 local b6k8GrHS70aKh7RxHxXShuj = 0.8; 
 BgkCmma5ixJUBnf3HlyxV0l.setImageRateFromOriginal(b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 BgkCmma5ixJUBnf3HlyxV0l.setAutoLayerWorkAnimationAddSizeRate(b6k8GrHS70aKh7RxHxXShuj); 
 sq_SetAttackBoundingBoxSizeRate(BgkCmma5ixJUBnf3HlyxV0l, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj, b6k8GrHS70aKh7RxHxXShuj); 
 }
 break;
 }
 break;
 }
} 
 
