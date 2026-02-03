
function procAppend_po_qq506807329new_mage_24372(ExMCZMIPXutFcHBWH)
{
 if(!ExMCZMIPXutFcHBWH) return;
 local iFkwFwXLH1WiUtqfHnJxDvtw = ExMCZMIPXutFcHBWH.getVar("skill").get_vector(0);
 switch(iFkwFwXLH1WiUtqfHnJxDvtw)
 {
 case 242: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 switch(RM1Aeik3vvl1sIF009)
 {
 case 10: 
 local iEW0E80hSseTnyTteZ8 = ExMCZMIPXutFcHBWH.getVar("aniobj").get_obj_vector(0); 
 if(iEW0E80hSseTnyTteZ8 && sq_IsEnd(iEW0E80hSseTnyTteZ8.getCurrentAnimation())) 
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 {
 
 local G9t9OPszK2zSsQ3VNMh = sq_GetGlobalIntVector();
 sq_IntVectorClear(G9t9OPszK2zSsQ3VNMh);
 ExMCZMIPXutFcHBWH.addSetStatePacket(11, G9t9OPszK2zSsQ3VNMh, STATE_PRIORITY_AUTO, false, ""); 
 }
 }
 break;
 case 11: 
 local aZUOaZXDOzQ8LnXMglo = ExMCZMIPXutFcHBWH.getVar("move"); 
 local HbmPLkoNeOitzbjZxvHJHmS = ExMCZMIPXutFcHBWH.getVar("moveStart"); 
 local nsXGI4ncUbHYaBJ = ExMCZMIPXutFcHBWH.getVar("aniobj"); 
 local YVQ_edUs71cLRz3rDwubnxi = nsXGI4ncUbHYaBJ.get_obj_vector_size(); 
 local oDnBOSmbUBt = sq_GetObjectTime(ExMCZMIPXutFcHBWH) - nsXGI4ncUbHYaBJ.get_vector(0); 
 for(local _Dw6UnUYQUZrzWX8Ips6TkH = 0; _Dw6UnUYQUZrzWX8Ips6TkH < YVQ_edUs71cLRz3rDwubnxi; _Dw6UnUYQUZrzWX8Ips6TkH++)
 {
 local iEW0E80hSseTnyTteZ8 = nsXGI4ncUbHYaBJ.get_obj_vector(_Dw6UnUYQUZrzWX8Ips6TkH); 
 if(iEW0E80hSseTnyTteZ8)
 {
 local UnxXsz7LjKdE8ymVDiBVpr = aZUOaZXDOzQ8LnXMglo.get_vector(_Dw6UnUYQUZrzWX8Ips6TkH * 2 + 1); 
 local mwMogZ8vlsp1Xdvzuvc = (aZUOaZXDOzQ8LnXMglo.get_vector(_Dw6UnUYQUZrzWX8Ips6TkH * 2) + 360 * oDnBOSmbUBt / UnxXsz7LjKdE8ymVDiBVpr) % 360; 
 local yJ46VY5tZC = HbmPLkoNeOitzbjZxvHJHmS.get_vector(_Dw6UnUYQUZrzWX8Ips6TkH) + 10 * sq_SinTable(mwMogZ8vlsp1Xdvzuvc); 
 sq_setCurrentAxisPos(iEW0E80hSseTnyTteZ8, 2, yJ46VY5tZC.tointeger()); 
 }
 }
 break;
 case 12: 
 if(ExMCZMIPXutFcHBWH.isExistTimeEvent(2))return; 
 local nsXGI4ncUbHYaBJ = ExMCZMIPXutFcHBWH.getVar("aniobj"); 
 local YVQ_edUs71cLRz3rDwubnxi = nsXGI4ncUbHYaBJ.get_obj_vector_size(); 
 for(local _Dw6UnUYQUZrzWX8Ips6TkH = 0; _Dw6UnUYQUZrzWX8Ips6TkH < YVQ_edUs71cLRz3rDwubnxi; _Dw6UnUYQUZrzWX8Ips6TkH++)
 {
 local iEW0E80hSseTnyTteZ8 = nsXGI4ncUbHYaBJ.get_obj_vector(_Dw6UnUYQUZrzWX8Ips6TkH); 
 if(iEW0E80hSseTnyTteZ8 && !sq_IsEnd(iEW0E80hSseTnyTteZ8.getCurrentAnimation())) 
 return;
 }
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 break;
 }
 break;
 case 27:
 local CQ5aEf8VFurgFTML = ExMCZMIPXutFcHBWH.getState();
 switch(CQ5aEf8VFurgFTML)
 {
 case 10:
 if(ExMCZMIPXutFcHBWH.getZPos() < 10)
 ExMCZMIPXutFcHBWH.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 local CQwehnLPxB64OFMG42 = sq_GetObjectTime(ExMCZMIPXutFcHBWH);
 local CQZcGEpradEXGxN = ExMCZMIPXutFcHBWH.getVar().get_vector(2); 
 local CQzfnLb71WgDP2BKg = sq_GetAccel(ExMCZMIPXutFcHBWH.getXPos(), CQZcGEpradEXGxN, CQwehnLPxB64OFMG42, 2000, false);
 local CQO1M89ZWCSpEt = sq_GetAccel(ExMCZMIPXutFcHBWH.getZPos(), 0, CQwehnLPxB64OFMG42, 2000, false);
 sq_setCurrentAxisPos(ExMCZMIPXutFcHBWH, 0, CQzfnLb71WgDP2BKg);
 sq_setCurrentAxisPos(ExMCZMIPXutFcHBWH, 2, CQO1M89ZWCSpEt);
 break;
 }
 break;
 case 249: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 switch(RM1Aeik3vvl1sIF009)
 {
 case 10: 
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local wgqYQYECiVPqclBZ = ExMCZMIPXutFcHBWH.getVar("aniobj"); 
 local YVQ_edUs71cLRz3rDwubnxi = wgqYQYECiVPqclBZ.get_obj_vector_size(); 
 if(YVQ_edUs71cLRz3rDwubnxi <= 0)return;
 local eMjHiQy0od8sl7GU62Wo23L = sq_GetUniformVelocity(200, 0, oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 for(local _Dw6UnUYQUZrzWX8Ips6TkH = 0; _Dw6UnUYQUZrzWX8Ips6TkH < YVQ_edUs71cLRz3rDwubnxi; _Dw6UnUYQUZrzWX8Ips6TkH++)
 {
 local iEW0E80hSseTnyTteZ8 = wgqYQYECiVPqclBZ.get_obj_vector(_Dw6UnUYQUZrzWX8Ips6TkH); 
 local Ac_nJ066jqPiu8qmULtXEvM = iEW0E80hSseTnyTteZ8.getCurrentAnimation(); 
 local c40B7m1yJZzIm = sq_AniLayerListSize(Ac_nJ066jqPiu8qmULtXEvM); 
 for(local GZHNwZTROXS = 0; GZHNwZTROXS < c40B7m1yJZzIm; GZHNwZTROXS++)
 {
 local othyuqcS9S_qMK8xkgY = sq_getAniLayerListObject(Ac_nJ066jqPiu8qmULtXEvM, GZHNwZTROXS); 
 othyuqcS9S_qMK8xkgY.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 Ac_nJ066jqPiu8qmULtXEvM.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 break;
 }
 break;
 case 250: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").getBool(0); 
 if(RM1Aeik3vvl1sIF009 == 10)
 {
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local eMjHiQy0od8sl7GU62Wo23L = sq_GetUniformVelocity(30, 255, oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 RNrEoFdf3mGy7ou.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 break;
 case 251: 
 if(ExMCZMIPXutFcHBWH.getVar("loop").getBool(0) == false) 
 {
 local Gf18RYIKlAXzxNxxDe8M = ExMCZMIPXutFcHBWH.getVar("aniobj"); 
 local gz1JgDErU7UF_KtMbLrIULHB = Gf18RYIKlAXzxNxxDe8M.get_obj_vector(0); 
 if(sq_IsEnd(gz1JgDErU7UF_KtMbLrIULHB.getCurrentAnimation())) 
 {
 local _3m6MPU1SxC_pyZ5TD = ExMCZMIPXutFcHBWH.getVar().get_vector(0); 
 local dUc7uvtaCouhT4yhO26 = _3m6MPU1SxC_pyZ5TD.tofloat() / 100.0; 
 local c0DtdpMtRsE26rPCxBoQ = Gf18RYIKlAXzxNxxDe8M.get_obj_vector(1); 
 local xSAx4uC3Jw2v5rtXuSBbM = Gf18RYIKlAXzxNxxDe8M.get_obj_vector(2); 
 local TItpkdsCDSvV0y1Si24w = sq_CreateAnimation("", "character/mage/effect/animation/crystalofovermind/loop/crystalofmind_side_back01.ani"); 
 local omv0_c0tws3SUq3uDJmOC = sq_CreateAnimation("", "character/mage/effect/animation/crystalofovermind/loop/crystalofmind_side_front_loop01.ani"); 
 local h_9eMZvxCzHCj7Pp = sq_CreateAnimation("", "character/mage/effect/animation/crystalofovermind/loop/crystalofovermind_background_01.ani"); 
 TItpkdsCDSvV0y1Si24w.setImageRateFromOriginal(dUc7uvtaCouhT4yhO26, dUc7uvtaCouhT4yhO26); 
 TItpkdsCDSvV0y1Si24w.setAutoLayerWorkAnimationAddSizeRate(dUc7uvtaCouhT4yhO26); 
 omv0_c0tws3SUq3uDJmOC.setImageRateFromOriginal(dUc7uvtaCouhT4yhO26, dUc7uvtaCouhT4yhO26); 
 omv0_c0tws3SUq3uDJmOC.setAutoLayerWorkAnimationAddSizeRate(dUc7uvtaCouhT4yhO26); 
 h_9eMZvxCzHCj7Pp.setImageRateFromOriginal(dUc7uvtaCouhT4yhO26, dUc7uvtaCouhT4yhO26); 
 h_9eMZvxCzHCj7Pp.setAutoLayerWorkAnimationAddSizeRate(dUc7uvtaCouhT4yhO26); 
 
 gz1JgDErU7UF_KtMbLrIULHB.setCurrentAnimation(TItpkdsCDSvV0y1Si24w);
 c0DtdpMtRsE26rPCxBoQ.setCurrentAnimation(omv0_c0tws3SUq3uDJmOC);
 xSAx4uC3Jw2v5rtXuSBbM.setCurrentAnimation(h_9eMZvxCzHCj7Pp);
 ExMCZMIPXutFcHBWH.getVar("loop").setBool(0, true); 
 }
 }
 else if(ExMCZMIPXutFcHBWH.getVar("state").get_vector(0) == 14) 
 {
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local eMjHiQy0od8sl7GU62Wo23L = sq_GetUniformVelocity(255, 0, oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 local xSAx4uC3Jw2v5rtXuSBbM = ExMCZMIPXutFcHBWH.getVar("aniobj").get_obj_vector(2); 
 local Ac_nJ066jqPiu8qmULtXEvM = xSAx4uC3Jw2v5rtXuSBbM.getCurrentAnimation(); 
 local c40B7m1yJZzIm = sq_AniLayerListSize(Ac_nJ066jqPiu8qmULtXEvM); 
 for(local GZHNwZTROXS = 0; GZHNwZTROXS < c40B7m1yJZzIm; GZHNwZTROXS++)
 {
 local othyuqcS9S_qMK8xkgY = sq_getAniLayerListObject(Ac_nJ066jqPiu8qmULtXEvM, GZHNwZTROXS); 
 othyuqcS9S_qMK8xkgY.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 Ac_nJ066jqPiu8qmULtXEvM.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 break;
 case 252: 
 local wgnY6ADt5AZ4wKly13A = ExMCZMIPXutFcHBWH.getVar("subType").get_vector(0);
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 switch(wgnY6ADt5AZ4wKly13A)
 {
 case 1:
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 {
 switch(RM1Aeik3vvl1sIF009)
 {
 case 10:
 case 11:
 local ASHtvLwI_nCSa1 = sq_GetCNRDObjectToActiveObject(sq_GetMoveParent(ExMCZMIPXutFcHBWH)); 
 if(!ASHtvLwI_nCSa1 || ASHtvLwI_nCSa1.isDead()) 
 {
 
 local G9t9OPszK2zSsQ3VNMh = sq_GetGlobalIntVector();
 sq_IntVectorClear(G9t9OPszK2zSsQ3VNMh);
 ExMCZMIPXutFcHBWH.addSetStatePacket(12, G9t9OPszK2zSsQ3VNMh, STATE_PRIORITY_AUTO, false, ""); 
 return;
 }
 break;
 }
 }
 switch(RM1Aeik3vvl1sIF009)
 {
 case 10: 
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local eMjHiQy0od8sl7GU62Wo23L = sq_GetUniformVelocity(0, 255, oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 local sfvZ30oCsClq0kiamp = sq_AniLayerListSize(RNrEoFdf3mGy7ou); 
 for(local GZHNwZTROXS = 0; GZHNwZTROXS < sfvZ30oCsClq0kiamp; GZHNwZTROXS++)
 {
 local cW1noqb7N041FYavfCv09Fap = sq_getAniLayerListObject(RNrEoFdf3mGy7ou, GZHNwZTROXS); 
 cW1noqb7N041FYavfCv09Fap.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 RNrEoFdf3mGy7ou.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 break;
 case 12: 
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local eMjHiQy0od8sl7GU62Wo23L = sq_GetUniformVelocity(255, 0, oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 local sfvZ30oCsClq0kiamp = sq_AniLayerListSize(RNrEoFdf3mGy7ou); 
 for(local GZHNwZTROXS = 0; GZHNwZTROXS < sfvZ30oCsClq0kiamp; GZHNwZTROXS++)
 {
 local cW1noqb7N041FYavfCv09Fap = sq_getAniLayerListObject(RNrEoFdf3mGy7ou, GZHNwZTROXS); 
 cW1noqb7N041FYavfCv09Fap.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 }
 RNrEoFdf3mGy7ou.setRGBA(255, 255, 255, eMjHiQy0od8sl7GU62Wo23L); 
 break;
 }
 break;
 case 2:
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 {
 if(ExMCZMIPXutFcHBWH.getZPos() <= 0)
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 }
 break;
 }
 break;
 case 253: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 if(RM1Aeik3vvl1sIF009 != 10) 
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 {
 local sla1ZPDRKVOqIv = ExMCZMIPXutFcHBWH.getParent(); 
 if(!sla1ZPDRKVOqIv)
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 }
 local Pti5dMJvLR5 = ExMCZMIPXutFcHBWH.getVar().get_vector(0); 
 setRangeObjectPosEx(ExMCZMIPXutFcHBWH, 420, 0, 150, ENUM_DIRECTION_NEUTRAL, 0, 800, 260, Pti5dMJvLR5); 
 }
 break;
 case 133: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 if(RM1Aeik3vvl1sIF009 == 11) 
 {
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = 150; 
 local aZUOaZXDOzQ8LnXMglo = ExMCZMIPXutFcHBWH.getVar("move"); 
 local anRuFNmiFRWHGDHa_WMvsei = sq_GetUniformVelocity(aZUOaZXDOzQ8LnXMglo.get_vector(0), aZUOaZXDOzQ8LnXMglo.get_vector(3), oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr);
 local cYhyAt7q0EY8x = sq_GetUniformVelocity(aZUOaZXDOzQ8LnXMglo.get_vector(1), aZUOaZXDOzQ8LnXMglo.get_vector(4), oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr);
 local yJ46VY5tZC = sq_GetUniformVelocity(aZUOaZXDOzQ8LnXMglo.get_vector(2), aZUOaZXDOzQ8LnXMglo.get_vector(5), oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr);
 ExMCZMIPXutFcHBWH.setCurrentPos(anRuFNmiFRWHGDHa_WMvsei, cYhyAt7q0EY8x, yJ46VY5tZC); 
 local P22qqm_ufL8np = ExMCZMIPXutFcHBWH.getVar().get_timer_vector(0);
 if(P22qqm_ufL8np)
 {
 if(P22qqm_ufL8np.isOnEvent(sq_GetObjectTime(ExMCZMIPXutFcHBWH)) == true)
 {
 local RvkHw7UJNr5JxQJBbN = ExMCZMIPXutFcHBWH.getVar().get_vector(0); 
 local w4e4_J2UZ7wyafp3VZ3 = (RvkHw7UJNr5JxQJBbN == 1)
 ? "particle_white.ani" 
 : "particle_black.ani"; 
 local iEW0E80hSseTnyTteZ8 = sq_AddDrawOnlyAniFromParent(ExMCZMIPXutFcHBWH, "passiveobject/script_sqr_nut_qq506807329/mage/animation/lollipopcrush/" + w4e4_J2UZ7wyafp3VZ3, 0, -1, 0);
 ExMCZMIPXutFcHBWH.getVar("aniobj").push_obj_vector(iEW0E80hSseTnyTteZ8); 
 }
 }
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 if(oDnBOSmbUBt >= UnxXsz7LjKdE8ymVDiBVpr) 
 {
 local G9t9OPszK2zSsQ3VNMh = sq_GetGlobalIntVector();
 sq_IntVectorClear(G9t9OPszK2zSsQ3VNMh);
 ExMCZMIPXutFcHBWH.addSetStatePacket(12, G9t9OPszK2zSsQ3VNMh, STATE_PRIORITY_AUTO, false, ""); 
 }
 }
 break;
 case 132: 
 local wgnY6ADt5AZ4wKly13A = ExMCZMIPXutFcHBWH.getVar("subType").get_vector(0); 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 switch(wgnY6ADt5AZ4wKly13A)
 {
 case 1: 
 switch(RM1Aeik3vvl1sIF009)
 {
 case 10:
 case 11:
 local gz1JgDErU7UF_KtMbLrIULHB = ExMCZMIPXutFcHBWH.getVar("aniobj").get_obj_vector(0); 
 if(gz1JgDErU7UF_KtMbLrIULHB && sq_IsEnd(gz1JgDErU7UF_KtMbLrIULHB.getCurrentAnimation())) 
 gz1JgDErU7UF_KtMbLrIULHB.setCurrentAnimation(sq_CreateAnimation("", "character/mage/effect/animation/jackfrosticewater/loop/jackfrosticewaterloopfloortwister_01.ani")); 
 local c0DtdpMtRsE26rPCxBoQ = ExMCZMIPXutFcHBWH.getVar("aniobj").get_obj_vector(1); 
 if(c0DtdpMtRsE26rPCxBoQ && sq_IsEnd(c0DtdpMtRsE26rPCxBoQ.getCurrentAnimation())) 
 c0DtdpMtRsE26rPCxBoQ.setCurrentAnimation(sq_CreateAnimation("", "character/mage/effect/animation/jackfrosticewater/loop/jackfrosticewaterloopfloor_01.ani")); 
 local xSAx4uC3Jw2v5rtXuSBbM = ExMCZMIPXutFcHBWH.getVar("aniobj").get_obj_vector(2); 
 if(xSAx4uC3Jw2v5rtXuSBbM && sq_IsEnd(xSAx4uC3Jw2v5rtXuSBbM.getCurrentAnimation())) 
 xSAx4uC3Jw2v5rtXuSBbM.setCurrentAnimation(sq_CreateAnimation("", "character/mage/effect/animation/jackfrosticewater/loop/jackfrosticewaterloopfront_06.ani")); 
 
 local P22qqm_ufL8np = ExMCZMIPXutFcHBWH.getVar().get_timer_vector(0);
 if(P22qqm_ufL8np)
 {
 if(P22qqm_ufL8np.isOnEvent(sq_GetObjectTime(ExMCZMIPXutFcHBWH)) == true) 
 {
 ExMCZMIPXutFcHBWH.resetHitObjectList(); 
 local iOs9IJVKa3laWqliLWnHm = ExMCZMIPXutFcHBWH.getMyPassiveObject(24372, 0); 
 if(iOs9IJVKa3laWqliLWnHm) iOs9IJVKa3laWqliLWnHm.resetHitObjectList(); 
 }
 }
 break;
 }
 break;
 }
 break;
 case 136: 
 local wgnY6ADt5AZ4wKly13A = ExMCZMIPXutFcHBWH.getVar("subType").get_vector(0); 
 switch(wgnY6ADt5AZ4wKly13A)
 {
 case 1: 
 local sla1ZPDRKVOqIv = ExMCZMIPXutFcHBWH.getParent(); 
 if(!sla1ZPDRKVOqIv)
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 return;
 }
 break;
 }
 break;
 case 139: 
 local wgnY6ADt5AZ4wKly13A = ExMCZMIPXutFcHBWH.getVar("subType").get_vector(0); 
 switch(wgnY6ADt5AZ4wKly13A)
 {
 case 1: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 switch(RM1Aeik3vvl1sIF009)
 {
 case 11: 
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = 250; 
 local anRuFNmiFRWHGDHa_WMvsei = sq_GetUniformVelocity(ExMCZMIPXutFcHBWH.getVar().get_vector(0),
 ExMCZMIPXutFcHBWH.getVar().get_vector(1), oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr);
 sq_setCurrentAxisPos(ExMCZMIPXutFcHBWH, 0, anRuFNmiFRWHGDHa_WMvsei); 
 if(oDnBOSmbUBt >= UnxXsz7LjKdE8ymVDiBVpr) 
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 {
 local G9t9OPszK2zSsQ3VNMh = sq_GetGlobalIntVector();
 sq_IntVectorClear(G9t9OPszK2zSsQ3VNMh);
 ExMCZMIPXutFcHBWH.addSetStatePacket(12, G9t9OPszK2zSsQ3VNMh, STATE_PRIORITY_AUTO, false, ""); 
 }
 }
 break;
 }
 break;
 case 2: 
 local sla1ZPDRKVOqIv = ExMCZMIPXutFcHBWH.getParent(); 
 if(!sla1ZPDRKVOqIv)
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 return;
 }
 break;
 case 3: 
 local RM1Aeik3vvl1sIF009 = ExMCZMIPXutFcHBWH.getVar("state").get_vector(0); 
 if(RM1Aeik3vvl1sIF009 == 10)
 {
 local RNrEoFdf3mGy7ou = ExMCZMIPXutFcHBWH.getCurrentAnimation(); 
 local oDnBOSmbUBt = sq_GetCurrentTime(RNrEoFdf3mGy7ou); 
 local UnxXsz7LjKdE8ymVDiBVpr = RNrEoFdf3mGy7ou.getDelaySum(false); 
 local anRuFNmiFRWHGDHa_WMvsei = sq_GetUniformVelocity(ExMCZMIPXutFcHBWH.getVar("move").get_vector(0),
 ExMCZMIPXutFcHBWH.getVar("move").get_vector(1), oDnBOSmbUBt, UnxXsz7LjKdE8ymVDiBVpr); 
 sq_setCurrentAxisPos(ExMCZMIPXutFcHBWH, 0, anRuFNmiFRWHGDHa_WMvsei); 
 }
 break;
 }
 break;
 case 138: 
 local wgnY6ADt5AZ4wKly13A = ExMCZMIPXutFcHBWH.getVar("subType").get_vector(0); 
 if(wgnY6ADt5AZ4wKly13A == 1)
 {
 local sla1ZPDRKVOqIv = ExMCZMIPXutFcHBWH.getParent(); 
 if(!sla1ZPDRKVOqIv)
 {
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 return;
 }
 }
 break;
 default: 
 
 if(ExMCZMIPXutFcHBWH.getVar("isProc").getBool(0) == true)return;
 ExMCZMIPXutFcHBWH.getVar("isProc").setBool(0, true); 
 local sla1ZPDRKVOqIv = ExMCZMIPXutFcHBWH.getParent(); 
 if(!sla1ZPDRKVOqIv.isObjectType(OBJECTTYPE_MONSTER))return; 
 local oVANh5U2_161 = ExMCZMIPXutFcHBWH.getTopCharacter(); 
 if(!oVANh5U2_161 || sq_getJob(oVANh5U2_161) != ENUM_CHARACTERJOB_MAGE) 
 {
 if(sla1ZPDRKVOqIv.isMyControlObject())
 sla1ZPDRKVOqIv.sendDestroyPacket(true); 
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 return;
 }
 local IckXouYUUwCx44 = ExMCZMIPXutFcHBWH.getZPos(); 
 switch(IckXouYUUwCx44)
 {
 case 10000 + 1111: 
 if(sla1ZPDRKVOqIv.getCollisionObjectIndex() == 50680731) 
 if(oVANh5U2_161.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_BinaryWriteDword(sq_GetGroup(sla1ZPDRKVOqIv)); 
 sq_BinaryWriteDword(sq_GetUniqueId(sla1ZPDRKVOqIv)); 
 sq_SendChangeSkillEffectPacket(oVANh5U2_161, 136); 
 }
 break;
 case 10000 + 1113: 
 if(sla1ZPDRKVOqIv.getCollisionObjectIndex() == 50680733) 
 if(oVANh5U2_161.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_BinaryWriteDword(sq_GetGroup(sla1ZPDRKVOqIv)); 
 sq_BinaryWriteDword(sq_GetUniqueId(sla1ZPDRKVOqIv)); 
 sq_SendChangeSkillEffectPacket(oVANh5U2_161, 138); 
 }
 break;
 case 10000 + 1112: 
 if(sla1ZPDRKVOqIv.getCollisionObjectIndex() == 50680732) 
 if(oVANh5U2_161.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1); 
 sq_BinaryWriteDword(sq_GetGroup(sla1ZPDRKVOqIv)); 
 sq_BinaryWriteDword(sq_GetUniqueId(sla1ZPDRKVOqIv)); 
 sq_SendChangeSkillEffectPacket(oVANh5U2_161, 139); 
 }
 break;
 }
 if(ExMCZMIPXutFcHBWH.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(ExMCZMIPXutFcHBWH); 
 break;
 }
} 
 
