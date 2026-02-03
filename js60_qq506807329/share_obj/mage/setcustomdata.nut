
function setCustomData_po_qq506807329new_mage_24372(jvusrLB1je11Y0fqnencPniz, _z7tLSN5JmD8e)
{
 if(!jvusrLB1je11Y0fqnencPniz) return;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local gQleGd6wkXndXoU = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("skill").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("skill").push_vector(gQleGd6wkXndXoU);
 switch(gQleGd6wkXndXoU) 
 {
 case 242: 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 0), _z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, _z7tLSN5JmD8e.readDword(), 1, false); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 245: 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 1); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/avatar/avatarfinish_star_b.ani"); 
 U1sKiVidx68H2tUc.setSpeedRate(_z7tLSN5JmD8e.readFloat()); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_obj_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("aniobj").clear_obj_vector(); 
 break;
 case 247: 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 2); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/quasarexplosion/qcexpa_exp_00.ani"); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 break;
 case 249: 
 sq_ChangeDrawLayer(jvusrLB1je11Y0fqnencPniz, ENUM_DRAWLAYER_BOTTOM); 
 local A7H_l1V8cHTYEjSY7Ac = _z7tLSN5JmD8e.readDword(); 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_groundcircle.ani"); 
 local lOTLMBaY_nSDZRea07 = A7H_l1V8cHTYEjSY7Ac.tofloat() / 100.0; 
 U1sKiVidx68H2tUc.setImageRateFromOriginal(lOTLMBaY_nSDZRea07, lOTLMBaY_nSDZRea07); 
 U1sKiVidx68H2tUc.setAutoLayerWorkAnimationAddSizeRate(lOTLMBaY_nSDZRea07); 
 sq_SetAttackBoundingBoxSizeRate(U1sKiVidx68H2tUc, lOTLMBaY_nSDZRea07, lOTLMBaY_nSDZRea07, lOTLMBaY_nSDZRea07); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 3); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 4), _z7tLSN5JmD8e.readDword()); 
 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, _z7tLSN5JmD8e.readDword(), 0, false); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(A7H_l1V8cHTYEjSY7Ac); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 
 local w7PvwZJRdOv = sq_CreateDrawOnlyObject(jvusrLB1je11Y0fqnencPniz, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_aurorabehind_aurora1.ani", ENUM_DRAWLAYER_NORMAL, true);
 local UaBEEIBOHiAGd = w7PvwZJRdOv.getCurrentAnimation(); 
 UaBEEIBOHiAGd.addLayerAnimation(1, sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_aurora.ani"), true);
 UaBEEIBOHiAGd.setImageRateFromOriginal(lOTLMBaY_nSDZRea07, lOTLMBaY_nSDZRea07); 
 UaBEEIBOHiAGd.setAutoLayerWorkAnimationAddSizeRate(lOTLMBaY_nSDZRea07); 
 
 local sr_wPmW0oGTHlJk56 = sq_CreateDrawOnlyObject(jvusrLB1je11Y0fqnencPniz, "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_aurorafront_sky1.ani", ENUM_DRAWLAYER_NORMAL, true);
 sq_setCurrentAxisPos(sr_wPmW0oGTHlJk56, 1, jvusrLB1je11Y0fqnencPniz.getYPos() - 1); 
 local T15FKbwxnGuSgC = (330.0 * lOTLMBaY_nSDZRea07).tointeger(); 
 sq_setCurrentAxisPos(sr_wPmW0oGTHlJk56, 2, T15FKbwxnGuSgC); 
 local AUETwMNTE28B = sr_wPmW0oGTHlJk56.getCurrentAnimation(); 
 AUETwMNTE28B.setImageRateFromOriginal(lOTLMBaY_nSDZRea07, lOTLMBaY_nSDZRea07); 
 AUETwMNTE28B.setAutoLayerWorkAnimationAddSizeRate(lOTLMBaY_nSDZRea07); 
 jvusrLB1je11Y0fqnencPniz.getVar("aniobj").clear_obj_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("aniobj").push_obj_vector(w7PvwZJRdOv); 
 jvusrLB1je11Y0fqnencPniz.getVar("aniobj").push_obj_vector(sr_wPmW0oGTHlJk56); 
 break;
 case 250: 
 sq_ChangeDrawLayer(jvusrLB1je11Y0fqnencPniz, ENUM_DRAWLAYER_BOTTOM); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 5); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_obj_vector(); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 251: 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 6); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 252: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1:
 local f8zBkiy3RNCUYXRMmutB = sq_GetCNRDObjectToActiveObject(sq_GetObject(jvusrLB1je11Y0fqnencPniz, _z7tLSN5JmD8e.readDword(), _z7tLSN5JmD8e.readDword())); 
 if(f8zBkiy3RNCUYXRMmutB && !f8zBkiy3RNCUYXRMmutB.isDead())
 {
 jvusrLB1je11Y0fqnencPniz.setCurrentPos(f8zBkiy3RNCUYXRMmutB.getXPos(), f8zBkiy3RNCUYXRMmutB.getYPos(), f8zBkiy3RNCUYXRMmutB.getZPos() + sq_GetObjectHeight(f8zBkiy3RNCUYXRMmutB) + 120); 
 sq_moveWithParent(f8zBkiy3RNCUYXRMmutB, jvusrLB1je11Y0fqnencPniz); 
 }
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 local wLzXQyAWYnRu0atD = jvusrLB1je11Y0fqnencPniz.getVar(); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readWord()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2:
 jvusrLB1je11Y0fqnencPniz.setDirection(_z7tLSN5JmD8e.readWord()); 
 local yuaC4JgWQpmSgQRvy = _z7tLSN5JmD8e.readWord(); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 7); 
 FyG6rhHGnk4BG.setElement(yuaC4JgWQpmSgQRvy); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 local a49NTnB25p_BqJu = _z7tLSN5JmD8e.readFloat(); 
 jvusrLB1je11Y0fqnencPniz.sq_SetMoveParticle("particle/thegate_move.ptl", 0.0, a49NTnB25p_BqJu); 
 local qAS5NDzytHl6h6wVAwmpjYZO = [
 "fire/fire_crystal.ani",
 "ice/ice_crystal.ani",
 "dark/dark_crystal.ani",
 "light/light_crystal.ani"];
 local U1sKiVidx68H2tUc = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/", qAS5NDzytHl6h6wVAwmpjYZO[yuaC4JgWQpmSgQRvy]); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local YCAH5KRM84r_iNbs = [
 "thegatefiretail.ptl",
 "thegateicetail.ptl",
 "thegatedarktail.ptl",
 "thegatelighttail.ptl"];
 
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/mage/particle/" + YCAH5KRM84r_iNbs[yuaC4JgWQpmSgQRvy], jvusrLB1je11Y0fqnencPniz, 0, 0, 0, true, 80, 0, 15);
 jvusrLB1je11Y0fqnencPniz.getVar().setBool(0, false); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(yuaC4JgWQpmSgQRvy); 
 break;
 }
 break;
 case 55:
 local CQiDlE1ooNLkXEvq = _z7tLSN5JmD8e.readDword();
 switch(CQiDlE1ooNLkXEvq)
 {
 case 0:
 local CQ1oLLDb8fm7HfYbkL = _z7tLSN5JmD8e.readDword();
 local CQUqQ8WMQyMBCIY = _z7tLSN5JmD8e.readDword();
 local CQHlLYlDGVyHJncmy = _z7tLSN5JmD8e.readDword();
 local CQj9qi3tcx8sSC = _z7tLSN5JmD8e.readDword();
 local CQEN3JFdsrsOsqew = _z7tLSN5JmD8e.readDword();
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector();
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQUqQ8WMQyMBCIY);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQHlLYlDGVyHJncmy);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQj9qi3tcx8sSC);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQEN3JFdsrsOsqew);
 local CQ3Mp5vVgXjuF9wiV = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 29);
 sq_SetCurrentAttackBonusRate(CQ3Mp5vVgXjuF9wiV, CQ1oLLDb8fm7HfYbkL);
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, CQ3Mp5vVgXjuF9wiV);
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 58:
 local CQiDlE1ooNLkXEvq = _z7tLSN5JmD8e.readDword();
 switch(CQiDlE1ooNLkXEvq)
 {
 case 0:
 local CQ1oLLDb8fm7HfYbkL = _z7tLSN5JmD8e.readDword();
 local CQTebFp7UKC9POqudl = _z7tLSN5JmD8e.readDword();
 local CQj9qi3tcx8sSC = _z7tLSN5JmD8e.readDword();
 local CQ6fbldw7p4KyVmoQ = _z7tLSN5JmD8e.readDword();
 local CQEN3JFdsrsOsqew = _z7tLSN5JmD8e.readDword();
 local CQXJySwLBgfuufna = _z7tLSN5JmD8e.readDword();
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector();
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ1oLLDb8fm7HfYbkL);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQTebFp7UKC9POqudl);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQj9qi3tcx8sSC);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ6fbldw7p4KyVmoQ);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQEN3JFdsrsOsqew);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQXJySwLBgfuufna);
 local CQ3Mp5vVgXjuF9wiV = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 27);
 sq_SetCurrentAttackBonusRate(CQ3Mp5vVgXjuF9wiV, CQ1oLLDb8fm7HfYbkL);
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, CQ3Mp5vVgXjuF9wiV);
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 27:
 local CQiDlE1ooNLkXEvq = _z7tLSN5JmD8e.readDword();
 switch(CQiDlE1ooNLkXEvq)
 {
 case 0:
 local CQ1oLLDb8fm7HfYbkL = _z7tLSN5JmD8e.readDword();
 local CQTebFp7UKC9POqudl = _z7tLSN5JmD8e.readDword();
 local CQD2wBki3VNKWBWIz5 = _z7tLSN5JmD8e.readFloat();
 local CQRLZgHgbxWPqaW = _z7tLSN5JmD8e.readFloat();
 local CQiOwmuMXr7uvRrAq = sq_GetDistancePos(jvusrLB1je11Y0fqnencPniz.getXPos(), jvusrLB1je11Y0fqnencPniz.getDirection(), 500);
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector();
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ1oLLDb8fm7HfYbkL);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQTebFp7UKC9POqudl);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQiOwmuMXr7uvRrAq);
 jvusrLB1je11Y0fqnencPniz.getVar().setFloat(0,CQD2wBki3VNKWBWIz5);
 jvusrLB1je11Y0fqnencPniz.getVar().setFloat(1,CQRLZgHgbxWPqaW);
 local CQ3Mp5vVgXjuF9wiV = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 25);
 sq_SetCurrentAttackBonusRate(CQ3Mp5vVgXjuF9wiV, CQ1oLLDb8fm7HfYbkL);
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, CQ3Mp5vVgXjuF9wiV);
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 59:
 local CQiDlE1ooNLkXEvq = _z7tLSN5JmD8e.readDword();
 switch(CQiDlE1ooNLkXEvq)
 {
 case 0:
 local CQHnjdKd8aDczCwPH6 = _z7tLSN5JmD8e.readDword();
 local CQEN3JFdsrsOsqew = _z7tLSN5JmD8e.readDword();
 local CQE5UpRWNjX4xNQDN = _z7tLSN5JmD8e.readDword();
 local CQ4XHLVxxpQXjs = _z7tLSN5JmD8e.readDword();
 local CQQAU8IXa12SdgmH = _z7tLSN5JmD8e.readDword();
 local CQLuMYqIRgupkPmVYT = _z7tLSN5JmD8e.readDword();
 local CQ6fbldw7p4KyVmoQ = _z7tLSN5JmD8e.readDword();
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector();
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQEN3JFdsrsOsqew);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQE5UpRWNjX4xNQDN);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQHnjdKd8aDczCwPH6);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ4XHLVxxpQXjs);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQQAU8IXa12SdgmH);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQLuMYqIRgupkPmVYT);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ6fbldw7p4KyVmoQ);
 local CQ3Mp5vVgXjuF9wiV = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 23);
 sq_SetCurrentAttackBonusRate(CQ3Mp5vVgXjuF9wiV, CQHnjdKd8aDczCwPH6);
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, CQ3Mp5vVgXjuF9wiV);
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 local CQHnjdKd8aDczCwPH6 = _z7tLSN5JmD8e.readDword();
 local CQ4XHLVxxpQXjs = _z7tLSN5JmD8e.readDword();
 local CQQAU8IXa12SdgmH = _z7tLSN5JmD8e.readDword();
 local CQLuMYqIRgupkPmVYT = _z7tLSN5JmD8e.readDword();
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector();
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQHnjdKd8aDczCwPH6);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQ4XHLVxxpQXjs);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQQAU8IXa12SdgmH);
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(CQLuMYqIRgupkPmVYT);
 local CQ3Mp5vVgXjuF9wiV = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 23);
 sq_SetCurrentAttackBonusRate(CQ3Mp5vVgXjuF9wiV, CQHnjdKd8aDczCwPH6);
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, CQ3Mp5vVgXjuF9wiV);
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(20, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 2:
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(21, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 253: 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/sestoelemento/start_main.ani"); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 8); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 9), _z7tLSN5JmD8e.readDword()); 
 local TaukI9R2Ny9t1kFjf6 = _z7tLSN5JmD8e.readDword() - 1; 
 if(TaukI9R2Ny9t1kFjf6 < 1)TaukI9R2Ny9t1kFjf6 = 1;
 local oQo9xY_CO9Q2bZNdAd_CGNA = U1sKiVidx68H2tUc.getDelaySum(0, 1); 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, oQo9xY_CO9Q2bZNdAd_CGNA / TaukI9R2Ny9t1kFjf6, 0, false); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.sq_PlaySound("SESTOELEMENTO");
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 {
 local twcCx1lpWOUNiwFFOyCXfrE = sq_flashScreen(jvusrLB1je11Y0fqnencPniz, 300, 99990, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 jvusrLB1je11Y0fqnencPniz.getVar("flashobj").clear_obj_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("flashobj").push_obj_vector(twcCx1lpWOUNiwFFOyCXfrE); 
 }
 break;
 case 131: 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 local e424fe5eJg3o94h = _z7tLSN5JmD8e.readDword(); 
 local SikJe04mmren2LbZm9Lh = _z7tLSN5JmD8e.readDword(); 
 local xVgEz8X7xRRJye6DGq30xc9M = _z7tLSN5JmD8e.readDword(); 
 local oMLwA0r0Ops3rPZwk = _z7tLSN5JmD8e.readDword(); 
 local YmPGYj7DMHg = _z7tLSN5JmD8e.readDword(); 
 local CDh5p91BSEjHnZSPQ = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 10); 
 local pJ2jmjGdpk3N2gEe = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 11); 
 sq_SetCurrentAttackBonusRate(CDh5p91BSEjHnZSPQ, e424fe5eJg3o94h); 
 sq_SetCurrentAttackBonusRate(pJ2jmjGdpk3N2gEe, SikJe04mmren2LbZm9Lh); 
 sq_SetChangeStatusIntoAttackInfo(CDh5p91BSEjHnZSPQ, 0, ACTIVESTATUS_LIGHTNING, xVgEz8X7xRRJye6DGq30xc9M, 100, YmPGYj7DMHg, oMLwA0r0Ops3rPZwk); 
 sq_SetChangeStatusIntoAttackInfo(pJ2jmjGdpk3N2gEe, 0, ACTIVESTATUS_LIGHTNING, xVgEz8X7xRRJye6DGq30xc9M, 100, YmPGYj7DMHg, oMLwA0r0Ops3rPZwk); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 133: 
 local TT7hP9caM9CuFUhw = _z7tLSN5JmD8e.readDword(); 
 local ImlzrMiNKQZGQ2rsl = _z7tLSN5JmD8e.readDword(); 
 local FyG6rhHGnk4BG = null; 
 if(TT7hP9caM9CuFUhw == 1) 
 {
 FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 13); 
 sq_SetChangeStatusIntoAttackInfo(FyG6rhHGnk4BG, 0, ACTIVESTATUS_LIGHTNING, _z7tLSN5JmD8e.readDword(), 100, _z7tLSN5JmD8e.readDword(), _z7tLSN5JmD8e.readDword()); 
 }
 else 
 {
 FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 12); 
 sq_SetChangeStatusIntoAttackInfo(FyG6rhHGnk4BG, 0, ACTIVESTATUS_BLIND, _z7tLSN5JmD8e.readDword(), _z7tLSN5JmD8e.readDword(), _z7tLSN5JmD8e.readDword(), 50, _z7tLSN5JmD8e.readDword()); 
 }
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, ImlzrMiNKQZGQ2rsl); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(TT7hP9caM9CuFUhw); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 134: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1: 
 local DxwXXgTIgLaHt14 = _z7tLSN5JmD8e.readDword(); 
 local qAS5NDzytHl6h6wVAwmpjYZO = ["Fire_Dodge.ani", "Ice_Dodge.ani", "Dark_Dodge.ani", "Light_Dodge.ani"];
 local U1sKiVidx68H2tUc = sq_CreateAnimation("passiveobject/script_sqr_nut_qq506807329/mage/animation/uroboros/explosion_", qAS5NDzytHl6h6wVAwmpjYZO[DxwXXgTIgLaHt14]); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 14); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 FyG6rhHGnk4BG.setElement(DxwXXgTIgLaHt14); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 jvusrLB1je11Y0fqnencPniz.sq_PlaySound("R_UROBOROS_SPARK_EXP"); 
 break;
 case 2: 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/uroboros/explosion_dodge.ani"); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 15); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/mage/particle/uroborossub.ptl", jvusrLB1je11Y0fqnencPniz, 0, 0, 20, false, 5, 0, 1); 
 break;
 }
 break;
 case 132: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1: 
 local acCSZm1BAYHtKVX8E7 = sq_GetCNRDObjectToCollisionObject(jvusrLB1je11Y0fqnencPniz.getTopCharacter()); 
 if(acCSZm1BAYHtKVX8E7)
 {
 acCSZm1BAYHtKVX8E7.getVar().clear_obj_vector(); 
 acCSZm1BAYHtKVX8E7.getVar().push_obj_vector(jvusrLB1je11Y0fqnencPniz); 
 }
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 17); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 18), _z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 local wLzXQyAWYnRu0atD = jvusrLB1je11Y0fqnencPniz.getVar(); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 break;
 case 2: 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 16); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 break;
 }
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 135: 
 sq_ChangeDrawLayer(jvusrLB1je11Y0fqnencPniz, ENUM_DRAWLAYER_BOTTOM); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 19); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 local wLzXQyAWYnRu0atD = jvusrLB1je11Y0fqnencPniz.getVar(); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 wLzXQyAWYnRu0atD.push_vector(_z7tLSN5JmD8e.readDword()); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 136: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1: 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, 1000, 1, false); 
 break;
 case 2: 
 local U1sKiVidx68H2tUc = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/kruta/ragefinisheff_01.ani"); 
 jvusrLB1je11Y0fqnencPniz.setCurrentAnimation(U1sKiVidx68H2tUc); 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 20); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 sq_CreateDrawOnlyObject(jvusrLB1je11Y0fqnencPniz, "monster/character/mage/kruta/animation/ragefinishfloor_f01.ani", ENUM_DRAWLAYER_BOTTOM, true); 
 break;
 }
 break;
 case 139: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1: 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(jvusrLB1je11Y0fqnencPniz.getXPos()); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2: 
 jvusrLB1je11Y0fqnencPniz.setDirection(_z7tLSN5JmD8e.readWord()); 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, 1000, 1, false); 
 break;
 case 3: 
 local FyG6rhHGnk4BG = sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 21); 
 sq_SetCurrentAttackBonusRate(FyG6rhHGnk4BG, _z7tLSN5JmD8e.readDword()); 
 sq_SetCurrentAttackInfo(jvusrLB1je11Y0fqnencPniz, FyG6rhHGnk4BG); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(jvusrLB1je11Y0fqnencPniz, 22), _z7tLSN5JmD8e.readDword()); 
 jvusrLB1je11Y0fqnencPniz.getVar().clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar().push_vector(_z7tLSN5JmD8e.readDword()); 
 if(jvusrLB1je11Y0fqnencPniz.isMyControlObject())
 jvusrLB1je11Y0fqnencPniz.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 }
 break;
 case 138: 
 local EbQMIGouyewABJKx = _z7tLSN5JmD8e.readDword(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").clear_vector(); 
 jvusrLB1je11Y0fqnencPniz.getVar("subType").push_vector(EbQMIGouyewABJKx);
 switch(EbQMIGouyewABJKx)
 {
 case 1: 
 jvusrLB1je11Y0fqnencPniz.setTimeEvent(0, 1000, 1, false); 
 break;
 }
 break;
 default: 
 break;
 }
} 
 
