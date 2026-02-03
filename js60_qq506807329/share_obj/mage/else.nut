
 

 
function onAttack_po_qq506807329new_mage_24372(Vsf540t3dPqkYoupaX9HFH7k, s4YB0onJEXuDvTaLFi4gYbu, eASKWe6tVeKBm7sjRW3g0nG, LB_n33tOHFXin)
{
 if(!Vsf540t3dPqkYoupaX9HFH7k) return 0;
 local fhF2JpGfoUVTS3zLZcVc = Vsf540t3dPqkYoupaX9HFH7k.getVar("skill").get_vector(0);
 switch(fhF2JpGfoUVTS3zLZcVc)
 {
 case 245: 
 if(LB_n33tOHFXin 
 || !s4YB0onJEXuDvTaLFi4gYbu.isObjectType(OBJECTTYPE_ACTIVE) 
 || Vsf540t3dPqkYoupaX9HFH7k.getVar().is_obj_vector(s4YB0onJEXuDvTaLFi4gYbu)) 
 return; 
 local IrmwZM88Fr = Vsf540t3dPqkYoupaX9HFH7k.getCurrentAnimation(); 
 if(sq_IsEnd(IrmwZM88Fr)) return; 
 if(sq_IsHoldable(Vsf540t3dPqkYoupaX9HFH7k, s4YB0onJEXuDvTaLFi4gYbu)) 
 {
 if(CNSquirrelAppendage.sq_IsAppendAppendage(s4YB0onJEXuDvTaLFi4gYbu, "character/mage/avatar/ap_avatar_attack.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(s4YB0onJEXuDvTaLFi4gYbu, "character/mage/avatar/ap_avatar_attack.nut");
 local XCsYWMPcklT = CNSquirrelAppendage.sq_AppendAppendage(s4YB0onJEXuDvTaLFi4gYbu, Vsf540t3dPqkYoupaX9HFH7k, 245, true, "character/mage/avatar/ap_avatar_attack.nut", true);
 sq_HoldAndDelayDie(s4YB0onJEXuDvTaLFi4gYbu, Vsf540t3dPqkYoupaX9HFH7k, true, true, true, 400, 250, ENUM_DIRECTION_NEUTRAL, XCsYWMPcklT); 
 
 local UhoqtBChs3IEwt = sq_GetObjectHeight(s4YB0onJEXuDvTaLFi4gYbu) / 2; 
 local NsYyvlKDJPHuXDk4m_ZBDQ = sq_AddDrawOnlyAniFromParent(s4YB0onJEXuDvTaLFi4gYbu, "character/mage/effect/animation/avatar/avataratkfinishbot_eff_t.ani", 0, -1, UhoqtBChs3IEwt); 
 local VwZHPHtAzf7D9De8LSRllh = sq_AddDrawOnlyAniFromParent(s4YB0onJEXuDvTaLFi4gYbu, "character/mage/effect/animation/avatar/avataratkfinishtop_eff_j.ani", 0, 0, UhoqtBChs3IEwt); 
 
 sq_moveWithParent(s4YB0onJEXuDvTaLFi4gYbu, NsYyvlKDJPHuXDk4m_ZBDQ);
 sq_moveWithParent(s4YB0onJEXuDvTaLFi4gYbu, VwZHPHtAzf7D9De8LSRllh);
 Vsf540t3dPqkYoupaX9HFH7k.getVar().push_obj_vector(s4YB0onJEXuDvTaLFi4gYbu); 
 Vsf540t3dPqkYoupaX9HFH7k.getVar("aniobj").push_obj_vector(NsYyvlKDJPHuXDk4m_ZBDQ);
 Vsf540t3dPqkYoupaX9HFH7k.getVar("aniobj").push_obj_vector(VwZHPHtAzf7D9De8LSRllh);
 }
 break;
 case 250: 
 if(LB_n33tOHFXin 
 || !s4YB0onJEXuDvTaLFi4gYbu.isObjectType(OBJECTTYPE_ACTIVE) 
 || !sq_IsHoldable(Vsf540t3dPqkYoupaX9HFH7k, s4YB0onJEXuDvTaLFi4gYbu) 
 || CNSquirrelAppendage.sq_IsAppendAppendage(s4YB0onJEXuDvTaLFi4gYbu, "character/mage/elementalquake/ap_elementalquake.nut")) 
 return; 
 
 if(sq_GetCurrentFrameIndex(Vsf540t3dPqkYoupaX9HFH7k) < 17)
 {
 local XCsYWMPcklT = CNSquirrelAppendage.sq_AppendAppendage(s4YB0onJEXuDvTaLFi4gYbu, Vsf540t3dPqkYoupaX9HFH7k, 250, true, "character/mage/elementalquake/ap_elementalquake.nut", true); 
 sq_HoldAndDelayDie(s4YB0onJEXuDvTaLFi4gYbu, Vsf540t3dPqkYoupaX9HFH7k, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, XCsYWMPcklT); 
 Vsf540t3dPqkYoupaX9HFH7k.getVar().push_obj_vector(s4YB0onJEXuDvTaLFi4gYbu); 
 }
 break;
 case 55:
 local CQReWq4SiAfvdXbDbR = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(0);
 local CQuc8sGvV8PjkU = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(1);
 local CQMfOCydlel6fVYH = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(2);
 local CQn18fcCGZJV6EWSSn = sq_GetCurrentAttackInfo(Vsf540t3dPqkYoupaX9HFH7k);
 sq_SetChangeStatusIntoAttackInfoWithEtc(CQn18fcCGZJV6EWSSn, 0, ACTIVESTATUS_STUN, CQReWq4SiAfvdXbDbR.tointeger(), CQuc8sGvV8PjkU, CQMfOCydlel6fVYH, 0, 0);
 
 local CQG2In6Wd6UGRfr = "character/mage/elementalpotential/ap_elementalpotential3.nut";
 local CQhKlEaxeQNa7IeGX = 23;
 local CQpILLU61JWr2n = "elementalpotential3";
 DecaseElePotential(Vsf540t3dPqkYoupaX9HFH7k.getTopCharacter(),s4YB0onJEXuDvTaLFi4gYbu,CQG2In6Wd6UGRfr,CQhKlEaxeQNa7IeGX,CQpILLU61JWr2n);
 break;
 case 59:
 local CQReWq4SiAfvdXbDbR = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(4);
 local CQuc8sGvV8PjkU = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(3);
 local CQMfOCydlel6fVYH = Vsf540t3dPqkYoupaX9HFH7k.getVar().get_vector(5);
 local CQn18fcCGZJV6EWSSn = sq_GetCurrentAttackInfo(Vsf540t3dPqkYoupaX9HFH7k);
 sq_SetChangeStatusIntoAttackInfoWithEtc(CQn18fcCGZJV6EWSSn, 0, ACTIVESTATUS_FREEZE, CQReWq4SiAfvdXbDbR.tointeger(), CQuc8sGvV8PjkU, CQMfOCydlel6fVYH, 0, 0);
 
 local CQG2In6Wd6UGRfr = "character/mage/elementalpotential/ap_elementalpotential.nut";
 local CQhKlEaxeQNa7IeGX = 21;
 local CQpILLU61JWr2n = "elementalpotential";
 DecaseElePotential(Vsf540t3dPqkYoupaX9HFH7k.getTopCharacter(),s4YB0onJEXuDvTaLFi4gYbu,CQG2In6Wd6UGRfr,CQhKlEaxeQNa7IeGX,CQpILLU61JWr2n);
 break;
 case 27:
 local CQG2In6Wd6UGRfr = "character/mage/elementalpotential/ap_elementalpotential.nut";
 local CQhKlEaxeQNa7IeGX = 20;
 local CQpILLU61JWr2n = "elementalpotential";
 DecaseElePotential(Vsf540t3dPqkYoupaX9HFH7k.getTopCharacter(),s4YB0onJEXuDvTaLFi4gYbu,CQG2In6Wd6UGRfr,CQhKlEaxeQNa7IeGX,CQpILLU61JWr2n);
 break;
 case 58:
 local CQG2In6Wd6UGRfr = "character/mage/elementalpotential/ap_elementalpotential3.nut";
 local CQhKlEaxeQNa7IeGX = 22;
 local CQpILLU61JWr2n = "elementalpotential3";
 DecaseElePotential(Vsf540t3dPqkYoupaX9HFH7k.getTopCharacter(),s4YB0onJEXuDvTaLFi4gYbu,CQG2In6Wd6UGRfr,CQhKlEaxeQNa7IeGX,CQpILLU61JWr2n);
 break;
 case 252: 
 if(LB_n33tOHFXin) return;
 local H0oodK0e97dvxZwJJ67951g = Vsf540t3dPqkYoupaX9HFH7k.getVar("subType").get_vector(0);
 switch(H0oodK0e97dvxZwJJ67951g)
 {
 case 2:
 if(Vsf540t3dPqkYoupaX9HFH7k.getVar().getBool(0) == false) 
 {
 Vsf540t3dPqkYoupaX9HFH7k.getVar().setBool(0, true); 
 
 
 
 
 
 sq_SetMyShake(Vsf540t3dPqkYoupaX9HFH7k, 1, 30); 
 if(Vsf540t3dPqkYoupaX9HFH7k.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(Vsf540t3dPqkYoupaX9HFH7k); 
 }
 break;
 }
 break;
 case 131: 
 
 if(!s4YB0onJEXuDvTaLFi4gYbu || !s4YB0onJEXuDvTaLFi4gYbu.isObjectType(OBJECTTYPE_ACTIVE) || LB_n33tOHFXin) return;
 local w7vtRUKz3GrREIDDo5C = Vsf540t3dPqkYoupaX9HFH7k.getVar("state").get_vector(0);
 if(w7vtRUKz3GrREIDDo5C != 13) 
 {
 local ptWSlo6cLeGDW = (sq_GetObjectHeight(s4YB0onJEXuDvTaLFi4gYbu)).tofloat() / 150.0; 
 local IrmwZM88Fr = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/elecrabbit/hiteffect_dodge03.ani"); 
 IrmwZM88Fr.setImageRateFromOriginal(ptWSlo6cLeGDW, ptWSlo6cLeGDW); 
 IrmwZM88Fr.setAutoLayerWorkAnimationAddSizeRate(ptWSlo6cLeGDW); 
 local HbSFsmsWK0l1Vjbj = sq_CreatePooledObject(IrmwZM88Fr, true); 
 sq_SetCurrentDirection(HbSFsmsWK0l1Vjbj, Vsf540t3dPqkYoupaX9HFH7k.getDirection()); 
 HbSFsmsWK0l1Vjbj.setCurrentPos(s4YB0onJEXuDvTaLFi4gYbu.getXPos(), s4YB0onJEXuDvTaLFi4gYbu.getYPos(), s4YB0onJEXuDvTaLFi4gYbu.getZPos() + sq_GetCenterZPos(eASKWe6tVeKBm7sjRW3g0nG)); 
 HbSFsmsWK0l1Vjbj = sq_SetEnumDrawLayer(HbSFsmsWK0l1Vjbj, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(Vsf540t3dPqkYoupaX9HFH7k, HbSFsmsWK0l1Vjbj, OBJECTTYPE_DRAWONLY, false); 
 }
 break;
 }
} 
 
 


function onKeyFrameFlag_po_qq506807329new_mage_24372(adr4sUXmYyFf2gdh_h, pWbEnOwIdJsF)
{
 if(!adr4sUXmYyFf2gdh_h) return false;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local p4Vo9llOO_G6ioMsqKYsFrMY = adr4sUXmYyFf2gdh_h.getVar("skill").get_vector(0);
 switch(p4Vo9llOO_G6ioMsqKYsFrMY)
 {
 case 249: 
 if(pWbEnOwIdJsF == 1)
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 8, 200); 
 break;
 case 250: 
 switch(pWbEnOwIdJsF)
 {
 case 100: adr4sUXmYyFf2gdh_h.resetHitObjectList(); break; 
 case 1:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 6, 360);
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 0, 50, 150, 51, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 break;
 case 2:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 7, 360);
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 0, 50, 200, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 break;
 case 3:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 8, 500);
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 0, 300, 300, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 local Pf9_nPplJeNz3unNlzWAc = sq_GetCNRDObjectToSQRCharacter(adr4sUXmYyFf2gdh_h.getParent()); 
 if(Pf9_nPplJeNz3unNlzWAc
 && Pf9_nPplJeNz3unNlzWAc.getState() == 250
 && Pf9_nPplJeNz3unNlzWAc.getSkillSubState() == 2) 
 { 
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectClear();
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectPush(3); 
 Pf9_nPplJeNz3unNlzWAc.sq_AddSetStatePacket(250, STATE_PRIORITY_USER, true); 
 }
 }
 break;
 case 4:
 local cedw_Iz9N6ymz4 = sq_GetCurrentAttackInfo(adr4sUXmYyFf2gdh_h); 
 sq_SetCurrentAttackBonusRate(cedw_Iz9N6ymz4, adr4sUXmYyFf2gdh_h.getVar().get_vector(1)); 
 sq_SetCurrentAttackeDamageAct(cedw_Iz9N6ymz4, 2); 
 sq_SetCurrentAttacknBackForce(cedw_Iz9N6ymz4, 100); 
 sq_SetCurrentAttacknUpForce(cedw_Iz9N6ymz4, 400); 
 adr4sUXmYyFf2gdh_h.resetHitObjectList(); 
 local DqixYl61Z7Q7fs = adr4sUXmYyFf2gdh_h.getVar(); 
 for(local zBthMNRdAEMUtLrcFzYPo = 0; zBthMNRdAEMUtLrcFzYPo < DqixYl61Z7Q7fs.get_obj_vector_size(); zBthMNRdAEMUtLrcFzYPo++)
 {
 local dKHpwz3hQ5GrAp = DqixYl61Z7Q7fs.get_obj_vector(zBthMNRdAEMUtLrcFzYPo); 
 if(!dKHpwz3hQ5GrAp) continue; 
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(dKHpwz3hQ5GrAp, "character/mage/elementalquake/ap_elementalquake.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(dKHpwz3hQ5GrAp, "character/mage/elementalquake/ap_elementalquake.nut");
 }
 break;
 case 5:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 10, 800);
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 0, 60, 500, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 break;
 }
 break;
 case 251: 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 switch(r6s5GnZUDLqURF)
 {
 case 10:
 case 11:
 case 12:
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 adr4sUXmYyFf2gdh_h.addSetStatePacket(r6s5GnZUDLqURF + 1, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 13:
 if(pWbEnOwIdJsF == 1)
 {
 local DRk2IgQYDqpa2XL17Xq = (adr4sUXmYyFf2gdh_h.getVar().get_vector(0)).tofloat() / 100.0; 
 local zpRcFfq3k1GkEBdwFIEC = adr4sUXmYyFf2gdh_h.getCurrentAnimation();
 local bmVcrKDXK2Dl4ih0V = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/crystalofovermind/crystalofovermind_grow04_loop.ani");
 bmVcrKDXK2Dl4ih0V.setImageRateFromOriginal(DRk2IgQYDqpa2XL17Xq, DRk2IgQYDqpa2XL17Xq); 
 bmVcrKDXK2Dl4ih0V.setAutoLayerWorkAnimationAddSizeRate(DRk2IgQYDqpa2XL17Xq); 
 zpRcFfq3k1GkEBdwFIEC.addLayerAnimation(-1, bmVcrKDXK2Dl4ih0V, true); 
 }
 break;
 case 14:
 if(pWbEnOwIdJsF == 1)
 {
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 300, 0, 300, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 }
 else if(pWbEnOwIdJsF == 2)
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 8, 200);
 break;
 }
 break;
 case 253: 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 switch(r6s5GnZUDLqURF)
 {
 case 10:
 if(pWbEnOwIdJsF == 1)
 {
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 7, 320);
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 0, 120, 800, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_MIDDLEBACK);
 }
 RemoveAllFlash(adr4sUXmYyFf2gdh_h); 
 adr4sUXmYyFf2gdh_h.sq_PlaySound("SESTOELEMENTO_EXP");
 }
 break;
 default:
 if(pWbEnOwIdJsF == 1)
 {
 adr4sUXmYyFf2gdh_h.stopTimeEvent(0); 
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 local Pf9_nPplJeNz3unNlzWAc = sq_GetCNRDObjectToSQRCharacter(adr4sUXmYyFf2gdh_h.getParent()); 
 if(Pf9_nPplJeNz3unNlzWAc)
 {
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectClear();
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectPush(2); 
 Pf9_nPplJeNz3unNlzWAc.sq_AddSetStatePacket(253, STATE_PRIORITY_USER, true); 
 }
 }
 }
 break;
 }
 break;
 case 131: 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 if(r6s5GnZUDLqURF == 10 && pWbEnOwIdJsF == 1)
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 1, 80);
 break;
 case 133: 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 if(r6s5GnZUDLqURF == 12
 && adr4sUXmYyFf2gdh_h.getVar().get_vector(0) == 3
 && pWbEnOwIdJsF == 1) 
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 2, 80);
 break;
 case 134: 
 if(!adr4sUXmYyFf2gdh_h.isMyControlObject())return;
 local c0_nuPB8d4F9B_gbD = adr4sUXmYyFf2gdh_h.getVar("subType").get_vector(0); 
 if(c0_nuPB8d4F9B_gbD == 2) 
 if(pWbEnOwIdJsF == 1)
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 60, 60, 10, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 else if(pWbEnOwIdJsF == 2)
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 10, 20);
 break;
 case 132: 
 local c0_nuPB8d4F9B_gbD = adr4sUXmYyFf2gdh_h.getVar("subType").get_vector(0); 
 switch(c0_nuPB8d4F9B_gbD)
 {
 case 1: 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 switch(r6s5GnZUDLqURF)
 {
 case 10:
 switch(pWbEnOwIdJsF)
 {
 case 1:
 
 adr4sUXmYyFf2gdh_h.sq_PlaySound("JACKFROST_ICEWATER_ROLL_LOOP", 9007);
 
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 local Pf9_nPplJeNz3unNlzWAc = sq_GetCNRDObjectToSQRCharacter(adr4sUXmYyFf2gdh_h.getParent()); 
 if(Pf9_nPplJeNz3unNlzWAc)
 {
 
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectClear();
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectPush(1); 
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectPush(Pf9_nPplJeNz3unNlzWAc.getVar().get_vector(6)); 
 Pf9_nPplJeNz3unNlzWAc.sq_IntVectPush(Pf9_nPplJeNz3unNlzWAc.getVar().get_vector(7)); 
 Pf9_nPplJeNz3unNlzWAc.sq_AddSetStatePacket(132, STATE_PRIORITY_USER, true); 
 }
 }
 break;
 case 2:
 local oVYjRGrs1UsN = sq_CreateDrawOnlyObject(adr4sUXmYyFf2gdh_h, "character/mage/effect/animation/jackfrosticewater/start/jackfrosticewaterstartfront_14.ani", ENUM_DRAWLAYER_NORMAL, false); 
 sq_setCurrentAxisPos(oVYjRGrs1UsN, 1, adr4sUXmYyFf2gdh_h.getYPos() + 2); 
 adr4sUXmYyFf2gdh_h.getVar("aniobj").push_obj_vector(oVYjRGrs1UsN); 
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 3, 200);
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 1, 20, 30, 89, sq_RGB(135, 206, 250), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 }
 break;
 case 3:
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(132); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteDword(adr4sUXmYyFf2gdh_h.getVar().get_vector(0)); 
 sq_SendCreatePassiveObjectPacket(adr4sUXmYyFf2gdh_h, 24372, 0, 0, 0, 0, adr4sUXmYyFf2gdh_h.getDirection()); 
 }
 break;
 }
 break;
 case 12:
 if(adr4sUXmYyFf2gdh_h.isMyControlObject())
 switch(pWbEnOwIdJsF)
 {
 case 1:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 4, 260);
 break;
 case 2:
 sq_SetMyShake(adr4sUXmYyFf2gdh_h, 3, 220);
 sq_flashScreen(adr4sUXmYyFf2gdh_h, 1, 30, 50, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 break;
 }
 break;
 }
 break;
 }
 break;
 case 139: 
 local c0_nuPB8d4F9B_gbD = adr4sUXmYyFf2gdh_h.getVar("subType").get_vector(0); 
 local r6s5GnZUDLqURF = adr4sUXmYyFf2gdh_h.getVar("state").get_vector(0); 
 switch(c0_nuPB8d4F9B_gbD)
 {
 case 1: 
 if(r6s5GnZUDLqURF == 13 && pWbEnOwIdJsF == 1 && adr4sUXmYyFf2gdh_h.isMyControlObject())
 {
 local Pf9_nPplJeNz3unNlzWAc = sq_GetCNRDObjectToSQRCharacter(adr4sUXmYyFf2gdh_h.getParent()); 
 if(!Pf9_nPplJeNz3unNlzWAc)return;
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(139); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteWord(adr4sUXmYyFf2gdh_h.getDirection()); 
 sq_SendCreatePassiveObjectPacketPos(Pf9_nPplJeNz3unNlzWAc, 24372, 0, adr4sUXmYyFf2gdh_h.getXPos(), adr4sUXmYyFf2gdh_h.getYPos(), 1112); 
 }
 break;
 }
 break;
 }
 return true;
} 
 

 
function DecaseElePotential(CQzjgMrvpAscohe9TL,CQkxfhJrCPSQqa,CQjFJaz7uIePcOf,CQYctBR69GMqach,CQXOlEqZDIH2Vm)
{
 local CQxtLLga8ZbZK9YT = sq_GetSkillLevel(CQzjgMrvpAscohe9TL, 73);
 if(CQxtLLga8ZbZK9YT < 1)
 return;
 local CQPbQ8NqETBABaYbjD = CQkxfhJrCPSQqa.getVar(CQXOlEqZDIH2Vm).getInt(0);
 local CQ9h3YP4MEriLRc = sq_GetLevelData(CQzjgMrvpAscohe9TL,73, 0, CQxtLLga8ZbZK9YT)*(1 + CQPbQ8NqETBABaYbjD);
 local CQt4pizJc35QFZxmv = sq_GetLevelData(CQzjgMrvpAscohe9TL,73, 2, CQxtLLga8ZbZK9YT);
 if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQkxfhJrCPSQqa, CQjFJaz7uIePcOf))
 {
 local CQBZ3J4mKjpxZU = CNSquirrelAppendage.sq_AppendAppendage(CQkxfhJrCPSQqa, CQzjgMrvpAscohe9TL, -1, false, CQjFJaz7uIePcOf, true);
 CQBZ3J4mKjpxZU.getAppendageInfo().setValidTime(CQt4pizJc35QFZxmv);
 CQkxfhJrCPSQqa.getVar(CQXOlEqZDIH2Vm).setInt(0, 0);
 local CQvPp5GhgogfGVww = CNSquirrelAppendage.sq_GetAppendage(CQkxfhJrCPSQqa,CQjFJaz7uIePcOf);
 if(CQvPp5GhgogfGVww)
 {
 local CQDygxy1PMS3PEwUSD = CQvPp5GhgogfGVww.sq_getChangeStatus(CQXOlEqZDIH2Vm);
 if(!CQDygxy1PMS3PEwUSD)
 CQDygxy1PMS3PEwUSD = CQvPp5GhgogfGVww.sq_AddChangeStatus(CQXOlEqZDIH2Vm,CQkxfhJrCPSQqa, CQzjgMrvpAscohe9TL, 0, CQYctBR69GMqach, false, -CQ9h3YP4MEriLRc );
 else
 {
 CQDygxy1PMS3PEwUSD.clearParameter();
 CQDygxy1PMS3PEwUSD.addParameter(CQYctBR69GMqach, false, -CQ9h3YP4MEriLRc.tofloat());
 }
 }
 }
 else
 {
 CQkxfhJrCPSQqa.getVar(CQXOlEqZDIH2Vm).setInt(0, CQPbQ8NqETBABaYbjD + 1);
 local CQvPp5GhgogfGVww = CNSquirrelAppendage.sq_GetAppendage(CQkxfhJrCPSQqa,CQjFJaz7uIePcOf);
 if(CQvPp5GhgogfGVww)
 {
 local CQDygxy1PMS3PEwUSD = CQvPp5GhgogfGVww.sq_getChangeStatus(CQXOlEqZDIH2Vm);
 if(!CQDygxy1PMS3PEwUSD)
 CQDygxy1PMS3PEwUSD = CQvPp5GhgogfGVww.sq_AddChangeStatus(CQXOlEqZDIH2Vm,CQkxfhJrCPSQqa, CQzjgMrvpAscohe9TL, 0, CQYctBR69GMqach, false, -CQ9h3YP4MEriLRc );
 else
 {
 CQDygxy1PMS3PEwUSD.clearParameter();
 CQDygxy1PMS3PEwUSD.addParameter(CQYctBR69GMqach, false, -CQ9h3YP4MEriLRc.tofloat());
 }
 }
 }
}

 
function onTimeEvent_po_qq506807329new_mage_24372(fi_qGLszArltkQztCW, WKxbRFZvH3nK, LNlTj_xVEwXdbG9aaSnYMzU)
{
 if(!fi_qGLszArltkQztCW) return false;
 sq_IntVectorClear(sq_GetGlobalIntVector()); 
 local FfgCdvhesbgz8JGC7tCUQ = fi_qGLszArltkQztCW.getVar("skill").get_vector(0);
 switch(FfgCdvhesbgz8JGC7tCUQ)
 {
 case 245: 
 switch(WKxbRFZvH3nK)
 {
 case 0:
 local t_Awcp0rVfiU = sq_GetCurrentAttackInfo(fi_qGLszArltkQztCW); 
 sq_SetCurrentAttackBonusRate(t_Awcp0rVfiU, fi_qGLszArltkQztCW.getVar().get_vector(0)); 
 local eEQm5FO0_hUecBRbSm0wmog = fi_qGLszArltkQztCW.getVar(); 
 local p15w8E1wkBSo = eEQm5FO0_hUecBRbSm0wmog.get_obj_vector_size(); 
 for(local PHXZw6Q3M_dfUwGica = 0; PHXZw6Q3M_dfUwGica < p15w8E1wkBSo; PHXZw6Q3M_dfUwGica++)
 {
 local sgg4IvLggxSnes_5A7ofw = sq_GetCNRDObjectToActiveObject(eEQm5FO0_hUecBRbSm0wmog.get_obj_vector(PHXZw6Q3M_dfUwGica)); 
 if(sgg4IvLggxSnes_5A7ofw && !sgg4IvLggxSnes_5A7ofw.isDead()) 
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SendHitObjectPacket(fi_qGLszArltkQztCW, sgg4IvLggxSnes_5A7ofw, 0, 0, sq_GetObjectHeight(sgg4IvLggxSnes_5A7ofw) / 2); 
 }
 break;
 case 1:
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(fi_qGLszArltkQztCW); 
 break;
 }
 break;
 case 58:
 switch(WKxbRFZvH3nK)
 {
 case 0:
 fi_qGLszArltkQztCW.resetHitObjectList();
 
 local CQdT6nl9WDVGdDFy = fi_qGLszArltkQztCW.getVar().get_vector(4)/2;
 local CQy7sELPLdrakwFwRn = fi_qGLszArltkQztCW.getVar().get_vector(5);
 local CQNVTLprhW5rf1D = fi_qGLszArltkQztCW.getObjectManager();
 for(local CQbDK8bzPPpb6WSWc=0; CQbDK8bzPPpb6WSWc<CQNVTLprhW5rf1D.getCollisionObjectNumber(); ++CQbDK8bzPPpb6WSWc)
 {
 local CQFomY9Z58Rj1h = CQNVTLprhW5rf1D.getCollisionObject(CQbDK8bzPPpb6WSWc);
 local CQgq2iZsUeA67AAu = sq_GetDistanceObject(fi_qGLszArltkQztCW, CQFomY9Z58Rj1h, false);
 if(CQFomY9Z58Rj1h && fi_qGLszArltkQztCW.isEnemy(CQFomY9Z58Rj1h) && CQgq2iZsUeA67AAu <= CQdT6nl9WDVGdDFy && CQFomY9Z58Rj1h.isObjectType(OBJECTTYPE_ACTIVE))
 {
  local CQmloJElVLxB2TP = "character/mage/elementalpotential/ap_elementalpotential2.nut";
  local CQJ825h4l5LGVNPpD = CNSquirrelAppendage.sq_IsAppendAppendage(CQFomY9Z58Rj1h, CQmloJElVLxB2TP);
  if(!CQJ825h4l5LGVNPpD)
  {
  local CQkBixNJpQma3e = CNSquirrelAppendage.sq_AppendAppendage(CQFomY9Z58Rj1h, fi_qGLszArltkQztCW, -1, false, CQmloJElVLxB2TP, true);
  if(CQkBixNJpQma3e)
  {
  CQkBixNJpQma3e.sq_SetValidTime(1080);
  sq_MoveToAppendageForce(CQFomY9Z58Rj1h, fi_qGLszArltkQztCW, fi_qGLszArltkQztCW, 0, 1, CQFomY9Z58Rj1h.getZPos()-75, 1000, true, CQkBixNJpQma3e,true);
  }
  }
 }
 }
 local CQaGRyPqdJMWB2Os = fi_qGLszArltkQztCW.getVar().get_vector(3);
 local CQ5EDFwjehyyLtLofR = fi_qGLszArltkQztCW.getVar().get_vector(2)/CQaGRyPqdJMWB2Os;
 if(LNlTj_xVEwXdbG9aaSnYMzU == CQ5EDFwjehyyLtLofR)
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 1:
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SetMyShake(fi_qGLszArltkQztCW,8,180);
 break;
 }
 break;
 case 59:
 switch(WKxbRFZvH3nK)
 {
 case 0:
 local CQwwv3k12U8UNkK = [170,140,110,80,50,20,-10,-40,-70,-100,-130,-170];
 local CQZxBT1ovGslZDKaw = [42,35,27,20,12,5,-2,-10,-17,-25,-32,-42];
 local CQzdWrunORj9Gl = sq_getRandom(0, 11);
 local CQOM8ScfhyFMXMHO = sq_getRandom(0, 11);
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(59);
 sq_BinaryWriteDword(2);
 sq_SendCreatePassiveObjectPacketPos(fi_qGLszArltkQztCW,24372, 0,fi_qGLszArltkQztCW.getXPos() + CQwwv3k12U8UNkK[CQzdWrunORj9Gl], fi_qGLszArltkQztCW.getYPos() + CQZxBT1ovGslZDKaw[CQOM8ScfhyFMXMHO], 0);
 break;
 case 1:
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 2:
 fi_qGLszArltkQztCW.resetHitObjectList();
 break;
 }
 break;
 case 242: 
 switch(WKxbRFZvH3nK)
 {
 case 0: 
 if(fi_qGLszArltkQztCW.isMyControlObject())
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 1: 
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 break;
 case 2: 
 
 local ie1AHzkrCVE_49iAedaOen = [1.2857142857142858, 0.8571428571428571, 1.4285714285714286, 0.8571428571428571, 1.0, 0.7142857142857143, 0.42857142857142855, 0.8571428571428571];
 local bq2I649rNmjue = fi_qGLszArltkQztCW.getVar("aniobj"); 
 local NOhNqQJBeu = bq2I649rNmjue.get_vector(8); 
 if(NOhNqQJBeu > 7)
 {
 fi_qGLszArltkQztCW.stopTimeEvent(2); 
 return false;
 }
 local J_CB3xEQMQmDDa9DPYkTX4 = bq2I649rNmjue.get_vector(NOhNqQJBeu); 
 local dTCS2_gcNDLo4tiX5HUr = bq2I649rNmjue.get_obj_vector(J_CB3xEQMQmDDa9DPYkTX4); 
 local xVRR1G6oDRVAoUo8 = ie1AHzkrCVE_49iAedaOen[J_CB3xEQMQmDDa9DPYkTX4]; 
 local TWW5E0C24blSsJtKtKPi = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/mage/animation/chasercluster/chaserclusterend_00.ani"); 
 TWW5E0C24blSsJtKtKPi.setImageRateFromOriginal(xVRR1G6oDRVAoUo8, xVRR1G6oDRVAoUo8); 
 TWW5E0C24blSsJtKtKPi.setAutoLayerWorkAnimationAddSizeRate(xVRR1G6oDRVAoUo8); 
 dTCS2_gcNDLo4tiX5HUr.setCurrentAnimation(TWW5E0C24blSsJtKtKPi); 
 sq_SetCustomRotate(dTCS2_gcNDLo4tiX5HUr, 0.0); 
 bq2I649rNmjue.set_vector(8, NOhNqQJBeu + 1); 
 break;
 }
 break;
 case 249: 
 if(WKxbRFZvH3nK == 0)
 {
 local qwiew9BnDmN = fi_qGLszArltkQztCW.getVar().get_vector(1); 
 if(qwiew9BnDmN > 0)
 {
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 fi_qGLszArltkQztCW.getVar().set_vector(1, qwiew9BnDmN - 1); 
 }
 
 else
 {
 if(fi_qGLszArltkQztCW.isMyControlObject())
 fi_qGLszArltkQztCW.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 }
 break;
 case 252: 
 switch(WKxbRFZvH3nK)
 {
 case 0:
 local NOhNqQJBeu = fi_qGLszArltkQztCW.getVar().get_vector(2); 
 if(NOhNqQJBeu > 0)
 {
 if(fi_qGLszArltkQztCW.isMyControlObject())
 {
 local RhpZjLNcpMz0MW8tK4 = ENUM_DIRECTION_LEFT; 
 local Rn4XTUSdyYOAhXDIUacd3 = sq_getRandom(-50, 50); 
 local tTpwblemYrAFo2ccUrYcO = sq_ToDegree(
 sq_Atan2((fi_qGLszArltkQztCW.getZPos()).tofloat(), sq_Abs(Rn4XTUSdyYOAhXDIUacd3).tofloat())
 ); 
 if(Rn4XTUSdyYOAhXDIUacd3 < 0)
 RhpZjLNcpMz0MW8tK4 = ENUM_DIRECTION_RIGHT; 
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(252); 
 sq_BinaryWriteDword(2); 
 sq_BinaryWriteWord(RhpZjLNcpMz0MW8tK4); 
 sq_BinaryWriteWord(fi_qGLszArltkQztCW.getVar().get_vector(0)); 
 sq_BinaryWriteDword(fi_qGLszArltkQztCW.getVar().get_vector(3)); 
 sq_BinaryWriteFloat(tTpwblemYrAFo2ccUrYcO / -1.0); 
 sq_SendCreatePassiveObjectPacket(fi_qGLszArltkQztCW, 24372, 0, Rn4XTUSdyYOAhXDIUacd3, 0, 0, ENUM_DIRECTION_RIGHT); 
 }
 fi_qGLszArltkQztCW.getVar().set_vector(2, NOhNqQJBeu - 1); 
 }
 else if(fi_qGLszArltkQztCW.isMyControlObject())
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 }
 break;
 case 253: 
 if(WKxbRFZvH3nK == 0)
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 break;
 case 131: 
 if(WKxbRFZvH3nK == 0)
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 break;
 case 132: 
 switch(WKxbRFZvH3nK)
 {
 case 0:
 if(fi_qGLszArltkQztCW.isMyControlObject())
 {
 local Ut36eXlXdPPGzkWl8pqU_x = fi_qGLszArltkQztCW.getMyPassiveObject(24372, 0);
 if(Ut36eXlXdPPGzkWl8pqU_x) 
 Ut36eXlXdPPGzkWl8pqU_x.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 }
 break;
 case 135: 
 if(WKxbRFZvH3nK == 0)
 {
 local p15w8E1wkBSo = fi_qGLszArltkQztCW.getVar().get_vector(0); 
 if(LNlTj_xVEwXdbG9aaSnYMzU < p15w8E1wkBSo)
 {
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 
 local w47jyo6DL13cn = sq_CreateAnimation("", "character/mage/effect/animation/moonshadow/moonshadow_expl_normal.ani"); 
 local dTCS2_gcNDLo4tiX5HUr = sq_CreatePooledObject(w47jyo6DL13cn, true); 
 sq_SetCurrentDirection(dTCS2_gcNDLo4tiX5HUr, fi_qGLszArltkQztCW.getDirection()); 
 dTCS2_gcNDLo4tiX5HUr.setCurrentPos(fi_qGLszArltkQztCW.getXPos() + sq_getRandom(-130, 130), fi_qGLszArltkQztCW.getYPos() + sq_getRandom(-25, 25), fi_qGLszArltkQztCW.getZPos() + 70); 
 dTCS2_gcNDLo4tiX5HUr = sq_SetEnumDrawLayer(dTCS2_gcNDLo4tiX5HUr, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(fi_qGLszArltkQztCW, dTCS2_gcNDLo4tiX5HUr, OBJECTTYPE_DRAWONLY, false); 
 }
 else if(fi_qGLszArltkQztCW.isMyControlObject()) 
 fi_qGLszArltkQztCW.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 136: 
 if(WKxbRFZvH3nK == 0)
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(fi_qGLszArltkQztCW); 
 break;
 case 139: 
 if(WKxbRFZvH3nK == 0)
 {
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(fi_qGLszArltkQztCW); 
 }
 else if(WKxbRFZvH3nK == 1)
 fi_qGLszArltkQztCW.resetHitObjectList(); 
 break;
 case 138: 
 if(WKxbRFZvH3nK == 0)
 {
 if(fi_qGLszArltkQztCW.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(fi_qGLszArltkQztCW); 
 }
 break;
 }
} 
 

 
function getCustomHitEffectFileName_po_qq506807329new_mage_24372(DvOJ6VRAqVAzCMZ, EuSf3mRxjS5sQ3q49)
{
 if(!DvOJ6VRAqVAzCMZ) return "";
 local V7Tl9NgWd2 = DvOJ6VRAqVAzCMZ.getVar("skill").get_vector(0);
 switch(V7Tl9NgWd2)
 {
 case 249: 
 if(DvOJ6VRAqVAzCMZ.isExistTimeEvent(0)) 
 return "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_hit.ani";
 else 
 return "passiveobject/script_sqr_nut_qq506807329/mage/animation/elementalcurtain/elementalcurtain_finishhit.ani";
 case 252: 
 local jK84A3Y1Cs = DvOJ6VRAqVAzCMZ.getVar().get_vector(0); 
 switch(jK84A3Y1Cs)
 {
 case ENUM_ELEMENT_FIRE: return "passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/fire/fire_attackeffect.ani";
 case ENUM_ELEMENT_WATER: return "passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/ice/ice_attackeffect.ani";
 case ENUM_ELEMENT_DARK: return "passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/dark/dark_attackeffect.ani";
 case ENUM_ELEMENT_LIGHT: return "passiveobject/script_sqr_nut_qq506807329/mage/animation/thegate/light/light_attackeffect.ani";
 }
 return "";
 }
 return "";
} 

 

function destroy_po_qq506807329new_mage_24372(vI7356YP4PtzywZyzIBcN)
{
 if(!vI7356YP4PtzywZyzIBcN) return;
 local s2Ov_SzNgvnEW = vI7356YP4PtzywZyzIBcN.getVar("skill").get_vector(0);
 switch(s2Ov_SzNgvnEW)
 {
 case 242: 
 local EetyKSqz5S6IwWu = ["aniobj", "aniobj2"]; 
 for(local h7D9x5sQ6Xu7sO = 0; h7D9x5sQ6Xu7sO < EetyKSqz5S6IwWu.len(); h7D9x5sQ6Xu7sO++)
 {
 local IQvOizOYt5ANBjoQZU6tkJk = vI7356YP4PtzywZyzIBcN.getVar(EetyKSqz5S6IwWu[h7D9x5sQ6Xu7sO]); 
 local nKY9Bc38fJz7YZ0HQln4A7g = IQvOizOYt5ANBjoQZU6tkJk.get_obj_vector_size(); 
 for(local JafktxxG8Ryj = 0; JafktxxG8Ryj < nKY9Bc38fJz7YZ0HQln4A7g; JafktxxG8Ryj++)
 {
 local RPA1EQ6NwC_UiT_of9slc = IQvOizOYt5ANBjoQZU6tkJk.get_obj_vector(JafktxxG8Ryj);
 if(RPA1EQ6NwC_UiT_of9slc) RPA1EQ6NwC_UiT_of9slc.setValid(false); 
 }
 }
 break;
 case 245: 
 local IQvOizOYt5ANBjoQZU6tkJk = vI7356YP4PtzywZyzIBcN.getVar("aniobj"); 
 local nKY9Bc38fJz7YZ0HQln4A7g = IQvOizOYt5ANBjoQZU6tkJk.get_obj_vector_size(); 
 for(local JafktxxG8Ryj = 0; JafktxxG8Ryj < nKY9Bc38fJz7YZ0HQln4A7g; JafktxxG8Ryj++)
 {
 local RPA1EQ6NwC_UiT_of9slc = IQvOizOYt5ANBjoQZU6tkJk.get_obj_vector(JafktxxG8Ryj);
 if(RPA1EQ6NwC_UiT_of9slc) sq_moveWithParent(RPA1EQ6NwC_UiT_of9slc, RPA1EQ6NwC_UiT_of9slc); 
 }
 break;
 case 249: 
 case 251: 
 case 131: 
 case 133: 
 RemoveAllAni(vI7356YP4PtzywZyzIBcN); 
 break;
 case 253: 
 RemoveAllFlash(vI7356YP4PtzywZyzIBcN); 
 break;
 case 132: 
 RemoveAllAni(vI7356YP4PtzywZyzIBcN); 
 vI7356YP4PtzywZyzIBcN.stopSound(9007); 
 break;
 }
} 

 
function onChangeSkillEffect_po_qq506807329new_mage_24372(WdA3w_rmcnjFfZyiIbNRQc25, pepkhnMakB2UcJ2lxUG, jQPieyHWad0pYh0)
{
 if(!WdA3w_rmcnjFfZyiIbNRQc25) return;
} 
 

function ElePotential(CQYRGZodStocbboPXZ)
{
	local CQJPPMgEWgCqvwf21 = sq_GetSkillLevel(CQYRGZodStocbboPXZ, 33);
	local CQBvUeGJDEeIxN = sq_GetSkill(CQYRGZodStocbboPXZ, 33);
	if(CQJPPMgEWgCqvwf21 > 0 && !CQBvUeGJDEeIxN.isSealFunction())
		SetThunderStrike(CQYRGZodStocbboPXZ);
	return;
}

function SetThunderStrike(CQ6rtXJhMsEti3f)
{
	local CQev89iHxLgnIy = CQ6rtXJhMsEti3f.getMyPassiveObjectCount(23020);
	for(local CQXgObYoJTSko6dn=0; CQXgObYoJTSko6dn<CQev89iHxLgnIy; ++CQXgObYoJTSko6dn)
	{
		local CQx3zp8gREc8WF9xFw = CQ6rtXJhMsEti3f.getMyPassiveObject(23020,CQXgObYoJTSko6dn);
		if(CQx3zp8gREc8WF9xFw)
		{
			CQx3zp8gREc8WF9xFw.sendDestroyPacket(true);
			local CQPLZKLMW2ZNqxz = CQx3zp8gREc8WF9xFw.getXPos();
			local CQ9Oz7pD4hqHtJzv8 = CQx3zp8gREc8WF9xFw.getYPos();
			local CQttLcgvno1IQW = sq_GetLevelData(CQ6rtXJhMsEti3f,55, 4, sq_GetSkillLevel(CQ6rtXJhMsEti3f, 55))/10;
			local CQBbQuBdCMutb4TU = sq_GetLevelData(CQ6rtXJhMsEti3f,55, 5, sq_GetSkillLevel(CQ6rtXJhMsEti3f, 55));
			local CQvh4HOVTv9nwuTYxs = sq_GetLevelData(CQ6rtXJhMsEti3f,55, 6, sq_GetSkillLevel(CQ6rtXJhMsEti3f, 55));
			local CQD4E4QtoyITnlk = sq_GetLevelData(CQ6rtXJhMsEti3f,33, 3, sq_GetSkillLevel(CQ6rtXJhMsEti3f, 33));
			
			CQ6rtXJhMsEti3f.sq_StartWrite();
			CQ6rtXJhMsEti3f.sq_WriteDword(55);
			CQ6rtXJhMsEti3f.sq_WriteDword(0);
			CQ6rtXJhMsEti3f.sq_WriteDword(CQ6rtXJhMsEti3f.sq_GetBonusRateWithPassive(55, -1, 3, 1.0));
			CQ6rtXJhMsEti3f.sq_WriteDword(CQttLcgvno1IQW);
			CQ6rtXJhMsEti3f.sq_WriteDword(CQBbQuBdCMutb4TU);
			CQ6rtXJhMsEti3f.sq_WriteDword(CQvh4HOVTv9nwuTYxs);
			CQ6rtXJhMsEti3f.sq_WriteDword(CQD4E4QtoyITnlk);
			sq_SendCreatePassiveObjectPacketPos(CQ6rtXJhMsEti3f, 24372, 0, CQPLZKLMW2ZNqxz, CQ9Oz7pD4hqHtJzv8, 0);
			
			CQ6rtXJhMsEti3f.sq_StartWrite();
			CQ6rtXJhMsEti3f.sq_WriteDword(55);
			CQ6rtXJhMsEti3f.sq_WriteDword(1);
			sq_SendCreatePassiveObjectPacketPos(CQ6rtXJhMsEti3f, 24372, 0, CQPLZKLMW2ZNqxz, CQ9Oz7pD4hqHtJzv8, 0);
		}
	}
	return;
}

function CreateTempAniPooledObj(CQR5hzhx9Bk8xGjnp, CQiXGtN7wcHNUc, CQ1AnDtOHObJcKhq, CQjuG2xwcXVIkyhyJs, CQEUnT5Tszetv5ge6, CQ4TNeHLgs4Uli, CQQ7yAuEt4pqgzvt)
{
	local CQLVdNcmZkRzzHYazz = sq_CreateAnimation("",CQiXGtN7wcHNUc);
	local CQlDAhX3UEAdhYc = sq_CreatePooledObject(CQLVdNcmZkRzzHYazz,CQjuG2xwcXVIkyhyJs);
	if(CQQ7yAuEt4pqgzvt == -1)
	{
		sq_SetEnumDrawLayer(CQR5hzhx9Bk8xGjnp, ENUM_DRAWLAYER_BOTTOM);
		CQQ7yAuEt4pqgzvt = 0;
	}
	
	CQlDAhX3UEAdhYc.setCurrentPos(CQEUnT5Tszetv5ge6,CQ4TNeHLgs4Uli,CQQ7yAuEt4pqgzvt);
	if(CQ1AnDtOHObJcKhq)
		sq_moveWithParent(CQR5hzhx9Bk8xGjnp, CQlDAhX3UEAdhYc);
	sq_SetCurrentDirection(CQlDAhX3UEAdhYc, CQR5hzhx9Bk8xGjnp.getDirection());
	sq_AddObject(CQR5hzhx9Bk8xGjnp, CQlDAhX3UEAdhYc, OBJECTTYPE_DRAWONLY, false);
}


