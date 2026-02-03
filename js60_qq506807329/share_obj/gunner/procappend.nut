




function procAppend_po_qq506807329new_gunner_24371(RI8EhIb3uEg8du4Sn)
{
 if(!RI8EhIb3uEg8du4Sn) return;
 local Fav5_eNhXTLWAgSg1okdv = RI8EhIb3uEg8du4Sn.getVar("skill").get_vector(0);
 switch(Fav5_eNhXTLWAgSg1okdv)
 {
 case 232: 
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 if(X5lV3rlzeIuell_xIBY0FZ != 12) 
 {
 local PL_gNtFperXk = RI8EhIb3uEg8du4Sn.getVar("move"); 
 if(PL_gNtFperXk.size_vector() <= 0) return;
 local I48ANkkqabBohnWx = RI8EhIb3uEg8du4Sn.getVar(); 
 local W3MXF34Hxtjg4_m0mKRF = false; 
 
 if(X5lV3rlzeIuell_xIBY0FZ == 11 && I48ANkkqabBohnWx.get_obj_vector_size() <= 0)
 W3MXF34Hxtjg4_m0mKRF = true;
 local edl1ss26mIwHcIJzbK14Cze = RI8EhIb3uEg8du4Sn.getYPos(); 
 local HybfoJOMIS = RI8EhIb3uEg8du4Sn.getDirection(); 
 local AbZlO1PCntmmpPb1M = sq_GetObjectTime(RI8EhIb3uEg8du4Sn) - PL_gNtFperXk.get_vector(1); 
 local D0Qqkt5HYHA_e8Ar8V = 150; 
 local cp3wnYFtItTSGOfNSXv = sq_GetDistancePos(PL_gNtFperXk.get_vector(0),
 HybfoJOMIS,
 sq_GetUniformVelocity(0, I48ANkkqabBohnWx.get_vector(1), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V)
 ); 
 local OdXdCwm2jJ5 = sq_GetDistancePos(cp3wnYFtItTSGOfNSXv, HybfoJOMIS, 55); 
 for(local YfWiUJ1cY0hW03ViHq = 0; YfWiUJ1cY0hW03ViHq < I48ANkkqabBohnWx.get_obj_vector_size(); YfWiUJ1cY0hW03ViHq++)
 {
 local kEK02jIif6SGK839k76iVL1k = sq_GetCNRDObjectToActiveObject(I48ANkkqabBohnWx.get_obj_vector(YfWiUJ1cY0hW03ViHq)); 
 
 if(kEK02jIif6SGK839k76iVL1k && !kEK02jIif6SGK839k76iVL1k.isDead())
 {
 
 if(kEK02jIif6SGK839k76iVL1k.isMovablePos(OdXdCwm2jJ5, edl1ss26mIwHcIJzbK14Cze))
 {
 sq_setCurrentAxisPos(kEK02jIif6SGK839k76iVL1k, 0, OdXdCwm2jJ5); 
 sq_setCurrentAxisPos(kEK02jIif6SGK839k76iVL1k, 1, edl1ss26mIwHcIJzbK14Cze); 
 }
 
 else if(W3MXF34Hxtjg4_m0mKRF == false)
 {
 W3MXF34Hxtjg4_m0mKRF = true;
 break;
 }
 }
 }
 if(W3MXF34Hxtjg4_m0mKRF == false && AbZlO1PCntmmpPb1M <= D0Qqkt5HYHA_e8Ar8V)
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, cp3wnYFtItTSGOfNSXv); 
 else if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 RI8EhIb3uEg8du4Sn.addSetStatePacket(12, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 233: 
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0); 
 switch(NpsKyiruKSMSfnL_nTg)
 {
 case 1:
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 switch(X5lV3rlzeIuell_xIBY0FZ)
 {
 case 10: 
 local th3QtofrRbkhKgC = RI8EhIb3uEg8du4Sn.isMyControlObject(); 
 if(th3QtofrRbkhKgC)
 {
 local W3MXF34Hxtjg4_m0mKRF = false; 
 local QWUyBLVIiNcfO3we4Y = sq_GetCNRDObjectToSQRCharacter(RI8EhIb3uEg8du4Sn.getVar().get_obj_vector(0)); 
 if(QWUyBLVIiNcfO3we4Y
 && QWUyBLVIiNcfO3we4Y.getState() == 233
 && QWUyBLVIiNcfO3we4Y.getSkillSubState() == 0)
 {
 local I48ANkkqabBohnWx = RI8EhIb3uEg8du4Sn.getVar(); 
 local vpb_D74lz4DzUR9Zp = sq_GetObjectTime(RI8EhIb3uEg8du4Sn); 
 local l0ekgz0BjnCIqJck4 = I48ANkkqabBohnWx.get_vector(0); 
 local p3h50tE_d0 = I48ANkkqabBohnWx.get_vector(1); 
 local IbqLovSa_V3MJIvnDXBMyn6O = 0; 
 local ru0MJh7_MF0SH = 0; 
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL)) 
 ru0MJh7_MF0SH -= p3h50tE_d0;
 else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL)) 
 ru0MJh7_MF0SH += p3h50tE_d0;
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)) 
 IbqLovSa_V3MJIvnDXBMyn6O -= p3h50tE_d0;
 else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL)) 
 IbqLovSa_V3MJIvnDXBMyn6O += p3h50tE_d0;
 if(IbqLovSa_V3MJIvnDXBMyn6O != 0)
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, RI8EhIb3uEg8du4Sn.getXPos() + IbqLovSa_V3MJIvnDXBMyn6O); 
 if(ru0MJh7_MF0SH != 0)
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 1, RI8EhIb3uEg8du4Sn.getYPos() + ru0MJh7_MF0SH); 
 if(vpb_D74lz4DzUR9Zp >= l0ekgz0BjnCIqJck4) 
 W3MXF34Hxtjg4_m0mKRF = true;
 }
 else
 W3MXF34Hxtjg4_m0mKRF = true;
 if(W3MXF34Hxtjg4_m0mKRF)
 {
 if(QWUyBLVIiNcfO3we4Y)
 {
 
 QWUyBLVIiNcfO3we4Y.sq_IntVectClear();
 QWUyBLVIiNcfO3we4Y.sq_IntVectPush(1); 
 QWUyBLVIiNcfO3we4Y.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true); 
 }
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA); 
 sq_IntVectorPush(jA74864QgxUJ5j2A5klEruA, RI8EhIb3uEg8du4Sn.getXPos()); 
 sq_IntVectorPush(jA74864QgxUJ5j2A5klEruA, RI8EhIb3uEg8du4Sn.getYPos()); 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, ""); 
 return;
 }
 }
 break;
 case 12:
 local obB_LCvGB1Rt7xN = RI8EhIb3uEg8du4Sn.getCurrentAnimation(); 
 local AbZlO1PCntmmpPb1M = sq_GetCurrentTime(obB_LCvGB1Rt7xN); 
 local D0Qqkt5HYHA_e8Ar8V = 200; 
 local IrBcPdQtsm = sq_GetUniformVelocity(900, 0, AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V);
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 2, IrBcPdQtsm); 
 if(AbZlO1PCntmmpPb1M >= D0Qqkt5HYHA_e8Ar8V) 
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 RI8EhIb3uEg8du4Sn.addSetStatePacket(13, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 13:
 case 14:
 local I48ANkkqabBohnWx = RI8EhIb3uEg8du4Sn.getVar(); 
 local PAPAgC36u1gqOrQi26jfB0OT = I48ANkkqabBohnWx.get_vector(9); 
 local MsZ_7K3NjX = I48ANkkqabBohnWx.get_vector(10); 
 setRangeObjectXPos(RI8EhIb3uEg8du4Sn, PAPAgC36u1gqOrQi26jfB0OT, ENUM_DIRECTION_NEUTRAL, 0, 300, 0, MsZ_7K3NjX); 
 break;
 }
 }
 break;
 case 234: 
 if(!RI8EhIb3uEg8du4Sn.isMyControlObject()) break;
 local UHMb1U7v1VnImd3_1 = RI8EhIb3uEg8du4Sn.getTopCharacter(); 
 if(RI8EhIb3uEg8du4Sn.getState() != 10) 
 if(!UHMb1U7v1VnImd3_1 || UHMb1U7v1VnImd3_1.getState() != 234 || RI8EhIb3uEg8du4Sn.sq_GetParentSkillSubState() > 1) 
 {
 RI8EhIb3uEg8du4Sn.addSetStatePacket(10, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 239: 
 local _Y24Ujmw69qaeip = RI8EhIb3uEg8du4Sn.getVar().get_vector(0); 
 if(_Y24Ujmw69qaeip == ENUM_DIRECTION_DOWN)
 if(RI8EhIb3uEg8du4Sn.getZPos() <= 0)
 {
 
 sq_CreateDrawOnlyObject(RI8EhIb3uEg8du4Sn, "character/gunner/effect/animation/hiteffect/collisionfloor.ani", ENUM_DRAWLAYER_NORMAL, true);
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(RI8EhIb3uEg8du4Sn); 
 }
 break;
 case 242: 
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 if(X5lV3rlzeIuell_xIBY0FZ == 13) 
 {
 local jT4L1Qkuln8nNJQMdIP = RI8EhIb3uEg8du4Sn.getVar().get_vector(3); 
 local xxOJL82PDLln0 = RI8EhIb3uEg8du4Sn.getVar().get_vector(4); 
 setRangeObjectXPos(RI8EhIb3uEg8du4Sn, jT4L1Qkuln8nNJQMdIP, ENUM_DIRECTION_NEUTRAL, 0, 100, xxOJL82PDLln0, 1); 
 }
 else if(X5lV3rlzeIuell_xIBY0FZ == 10) 
 if(RI8EhIb3uEg8du4Sn.getZPos() <= 0) 
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case 243:
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0);

 switch (NpsKyiruKSMSfnL_nTg) {
 case 1:
 case 2:
 case 3:
 case 4:
 switch (RI8EhIb3uEg8du4Sn.getState()) {
 case PASSIVEOBJ_SUB_STATE_0:

 local pAni = RI8EhIb3uEg8du4Sn.getCurrentAnimation();
 local currentT = sq_GetCurrentTime(pAni);
 local fireT = RI8EhIb3uEg8du4Sn.getVar().get_vector(2);
 sq_SetCurrentPos(RI8EhIb3uEg8du4Sn,
 sq_GetUniformVelocity(RI8EhIb3uEg8du4Sn.getVar("move").get_vector(0), RI8EhIb3uEg8du4Sn.getVar().get_vector(0), currentT, fireT),
 sq_GetUniformVelocity(RI8EhIb3uEg8du4Sn.getVar("move").get_vector(1), RI8EhIb3uEg8du4Sn.getVar().get_vector(1), currentT, fireT),
 sq_GetUniformVelocity(RI8EhIb3uEg8du4Sn.getVar("move").get_vector(2), 0, currentT, fireT));

 
 local t = RI8EhIb3uEg8du4Sn.getVar("move").get_timer_vector(0);
 if(t.isOnEvent(currentT) == true)
 {
 createPooledObjEff_qq506807329(RI8EhIb3uEg8du4Sn, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/missilesmoke" + sq_getRandom(1,3) + ".ani",RI8EhIb3uEg8du4Sn.getXPos(),RI8EhIb3uEg8du4Sn.getYPos()-1,RI8EhIb3uEg8du4Sn.getZPos() ,ENUM_DRAWLAYER_NORMAL ,RI8EhIb3uEg8du4Sn.getDirection());
 }

 
 t = RI8EhIb3uEg8du4Sn.getVar("move").get_timer_vector(1);
 if(t.isOnEvent(currentT) == true)
 {
 local pooledObj = createPooledObjEff_qq506807329(RI8EhIb3uEg8du4Sn, "passiveobject/script_sqr_nut_qq506807329/gunner/animation/dangerclose_old/dangersmoke.ani",RI8EhIb3uEg8du4Sn.getXPos(),RI8EhIb3uEg8du4Sn.getYPos(),RI8EhIb3uEg8du4Sn.getZPos() ,ENUM_DRAWLAYER_NORMAL ,RI8EhIb3uEg8du4Sn.getDirection());
 pooledObj.setCustomRotate(true, RI8EhIb3uEg8du4Sn.getVar("move").getFloat(0));
 }

 if(currentT > fireT && RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 RI8EhIb3uEg8du4Sn.addSetStatePacket(PASSIVEOBJ_SUB_STATE_1, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case PASSIVEOBJ_SUB_STATE_1:
 local pAni = RI8EhIb3uEg8du4Sn.getCurrentAnimation();
 if( sq_IsEnd(pAni)
 && RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 sq_SendDestroyPacketPassiveObject(RI8EhIb3uEg8du4Sn);
 }
 break;
 }
 break;
 case 5:
 switch (RI8EhIb3uEg8du4Sn.getState()) {
 case PASSIVEOBJ_SUB_STATE_0:
 local t = RI8EhIb3uEg8du4Sn.getVar("attack").get_timer_vector(0);
 if(t.isOnEvent(sq_GetObjectTime(RI8EhIb3uEg8du4Sn)) == true)
 {
 RI8EhIb3uEg8du4Sn.resetHitObjectList();
 return;
 }
 if(t.isEnd()
 && RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 RI8EhIb3uEg8du4Sn.addSetStatePacket(PASSIVEOBJ_SUB_STATE_1, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case PASSIVEOBJ_SUB_STATE_1:
 local pAni = RI8EhIb3uEg8du4Sn.getCurrentAnimation();
 if( sq_IsEnd(pAni)
 && RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 sq_SendDestroyPacketPassiveObject(RI8EhIb3uEg8du4Sn);
 }
 break;
 }
 break;
 }
 break;
 case 244: 
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0); 
 if(NpsKyiruKSMSfnL_nTg != 1) return; 
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 switch(X5lV3rlzeIuell_xIBY0FZ)
 {
 case 10: 
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 if(RI8EhIb3uEg8du4Sn.getZPos() <= 0) 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 break;
 case 11: 
 if(RI8EhIb3uEg8du4Sn.isExistTimeEvent(1)) return; 
 local Z3Ko1COJ93we = sq_GetCNRDObjectToActiveObject(RI8EhIb3uEg8du4Sn.getVar().get_obj_vector(0)); 
 
 if(Z3Ko1COJ93we && !Z3Ko1COJ93we.isDead())
 {
 if(RI8EhIb3uEg8du4Sn.getVar().getBool(0) == false) 
 {
 local xNR3PN1iDFQiip_zJtNL = RI8EhIb3uEg8du4Sn.getXPos(); 
 local edl1ss26mIwHcIJzbK14Cze = RI8EhIb3uEg8du4Sn.getYPos(); 
 local UtJm20f_DZJj7sqd1dBRa = Z3Ko1COJ93we.getXPos(); 
 local GaV7VK2yUhwSiWzfFsz = Z3Ko1COJ93we.getYPos(); 
 local LwKgATpz890 = sq_Abs(xNR3PN1iDFQiip_zJtNL - UtJm20f_DZJj7sqd1dBRa); 
 local vNxvRV5vBvektd3mZTQE9rGm = sq_Abs(edl1ss26mIwHcIJzbK14Cze - GaV7VK2yUhwSiWzfFsz); 
 if(LwKgATpz890 <= 10 && vNxvRV5vBvektd3mZTQE9rGm <= 10) 
 {
 RI8EhIb3uEg8du4Sn.getVar("move").clear_vector(); 
 RI8EhIb3uEg8du4Sn.getVar("move").push_vector(sq_GetObjectTime(RI8EhIb3uEg8du4Sn)); 
 RI8EhIb3uEg8du4Sn.sq_PlaySound("G_38ARG_GRAB"); 
 RI8EhIb3uEg8du4Sn.getVar().setBool(0, true); 
 return; 
 }
 else
 {
 
 if(LwKgATpz890 > 0)
 {
 local IbqLovSa_V3MJIvnDXBMyn6O = LwKgATpz890 / 10 + 1; 
 
 if(xNR3PN1iDFQiip_zJtNL > UtJm20f_DZJj7sqd1dBRa) IbqLovSa_V3MJIvnDXBMyn6O /= -1;
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, xNR3PN1iDFQiip_zJtNL + IbqLovSa_V3MJIvnDXBMyn6O); 
 }
 
 if(vNxvRV5vBvektd3mZTQE9rGm > 0)
 {
 local ru0MJh7_MF0SH = vNxvRV5vBvektd3mZTQE9rGm / 10 + 1; 
 
 if(edl1ss26mIwHcIJzbK14Cze > GaV7VK2yUhwSiWzfFsz) ru0MJh7_MF0SH /= -1;
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 1, edl1ss26mIwHcIJzbK14Cze + ru0MJh7_MF0SH); 
 }
 }
 }
 else 
 {
 local AbZlO1PCntmmpPb1M = sq_GetObjectTime(RI8EhIb3uEg8du4Sn) - RI8EhIb3uEg8du4Sn.getVar("move").get_vector(0); 
 local D0Qqkt5HYHA_e8Ar8V = 200; 
 local IrBcPdQtsm = sq_GetUniformVelocity(0, Z3Ko1COJ93we.getZPos() + sq_GetObjectHeight(Z3Ko1COJ93we) / 2, AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V); 
 RI8EhIb3uEg8du4Sn.setCurrentPos(Z3Ko1COJ93we.getXPos(), Z3Ko1COJ93we.getYPos() + 1, IrBcPdQtsm); 
 if(AbZlO1PCntmmpPb1M >= D0Qqkt5HYHA_e8Ar8V) 
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector(); 
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA); 
 sq_IntVectorPush(jA74864QgxUJ5j2A5klEruA, 1); 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(12, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 }
 }
 }
 else 
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 }
 break;
 }
 break;
 case 245: 
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0); 
 if(NpsKyiruKSMSfnL_nTg == 1)
 {
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 if(X5lV3rlzeIuell_xIBY0FZ == 10)
 {
 
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 if(RI8EhIb3uEg8du4Sn.getZPos() <= 0) 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, sq_GetGlobalIntVector(), STATE_PRIORITY_AUTO, false, "");
 }
 }
 break;
 case 246: 
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0); 
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 switch(NpsKyiruKSMSfnL_nTg)
 {
 case 1: 
 switch(X5lV3rlzeIuell_xIBY0FZ)
 {
 case 10: 
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local QWUyBLVIiNcfO3we4Y = sq_GetCNRDObjectToSQRCharacter(RI8EhIb3uEg8du4Sn.getTopCharacter()); 
 if(QWUyBLVIiNcfO3we4Y)
 {
 if(QWUyBLVIiNcfO3we4Y.getState() == 246)
 {
 local IbqLovSa_V3MJIvnDXBMyn6O = 0; 
 local ru0MJh7_MF0SH = 0; 
 local p3h50tE_d0 = 4; 
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL)) 
 ru0MJh7_MF0SH -= p3h50tE_d0;
 else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL)) 
 ru0MJh7_MF0SH += p3h50tE_d0;
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL)) 
 IbqLovSa_V3MJIvnDXBMyn6O -= p3h50tE_d0;
 else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL)) 
 IbqLovSa_V3MJIvnDXBMyn6O += p3h50tE_d0;
 if(IbqLovSa_V3MJIvnDXBMyn6O != 0) sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, RI8EhIb3uEg8du4Sn.getXPos() + IbqLovSa_V3MJIvnDXBMyn6O); 
 if(ru0MJh7_MF0SH != 0) sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 1, RI8EhIb3uEg8du4Sn.getYPos() + ru0MJh7_MF0SH); 
 }
 else
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 sq_IntVectorPush(jA74864QgxUJ5j2A5klEruA, RI8EhIb3uEg8du4Sn.getXPos()); 
 sq_IntVectorPush(jA74864QgxUJ5j2A5klEruA, RI8EhIb3uEg8du4Sn.getYPos()); 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 }
 else
 sq_SendDestroyPacketPassiveObject(RI8EhIb3uEg8du4Sn); 
 }
 break;
 case 14: 
 local tmO0ngvGYdjZj = RI8EhIb3uEg8du4Sn.getXPos(); 
 local G_gPbvNF6YJZhRRwEc = RI8EhIb3uEg8du4Sn.getYPos(); 
 local _5OFTJd2K0sZujCQTzvKyuol = RI8EhIb3uEg8du4Sn.getVar("move").get_vector(0); 
 local pUMXwzSVXk = RI8EhIb3uEg8du4Sn.getVar("move").get_vector(1); 
 local LwKgATpz890 = sq_Abs(tmO0ngvGYdjZj - _5OFTJd2K0sZujCQTzvKyuol); 
 local vNxvRV5vBvektd3mZTQE9rGm = sq_Abs(G_gPbvNF6YJZhRRwEc - pUMXwzSVXk); 
 if(LwKgATpz890 <= 10 && vNxvRV5vBvektd3mZTQE9rGm <= 10) 
 {
 
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(15, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 return; 
 }
 else
 {
 
 if(LwKgATpz890 > 0)
 {
 local IbqLovSa_V3MJIvnDXBMyn6O = LwKgATpz890 / 10 + 1; 
 
 if(tmO0ngvGYdjZj > _5OFTJd2K0sZujCQTzvKyuol) IbqLovSa_V3MJIvnDXBMyn6O /= -1;
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, tmO0ngvGYdjZj + IbqLovSa_V3MJIvnDXBMyn6O); 
 }
 
 if(vNxvRV5vBvektd3mZTQE9rGm > 0)
 {
 local ru0MJh7_MF0SH = vNxvRV5vBvektd3mZTQE9rGm / 10 + 1; 
 
 if(G_gPbvNF6YJZhRRwEc > pUMXwzSVXk) ru0MJh7_MF0SH /= -1;
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 1, G_gPbvNF6YJZhRRwEc + ru0MJh7_MF0SH); 
 }
 }
 break;
 }
 break;
 case 2: 
 switch(X5lV3rlzeIuell_xIBY0FZ)
 {
 case 10:
 local I48ANkkqabBohnWx = RI8EhIb3uEg8du4Sn.getVar(); 
 local AbZlO1PCntmmpPb1M = sq_GetObjectTime(RI8EhIb3uEg8du4Sn); 
 local D0Qqkt5HYHA_e8Ar8V = I48ANkkqabBohnWx.get_vector(5); 
 local e40fOXupdx = I48ANkkqabBohnWx.get_vector(0); 
 switch(e40fOXupdx)
 {
 case 1: 
 local Y5tEwEykwCZ = sq_GetAccel(0, 180, AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V, false);
 if(Y5tEwEykwCZ >= 90)
 {
 I48ANkkqabBohnWx.set_vector(4, RI8EhIb3uEg8du4Sn.getZPos());
 I48ANkkqabBohnWx.set_vector(0, AbZlO1PCntmmpPb1M);
 return;
 }
 local IrBcPdQtsm = I48ANkkqabBohnWx.get_vector(2) + I48ANkkqabBohnWx.get_vector(4) * sq_SinTable(Y5tEwEykwCZ);
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 2, IrBcPdQtsm.tointeger()); 
 sq_SetCustomRotate(RI8EhIb3uEg8du4Sn, sq_ToRadian(Y5tEwEykwCZ.tofloat()) / -1); 
 break;
 default: 
 local SssAH8tkLCs6 = AbZlO1PCntmmpPb1M - e40fOXupdx;
 local mWunbSEgfwav = D0Qqkt5HYHA_e8Ar8V - e40fOXupdx;
 local y6j4fgqSX5Dknfzby1Cls = I48ANkkqabBohnWx.get_vector(4) * sq_SinTable(sq_GetUniformVelocity(90, 180, SssAH8tkLCs6, mWunbSEgfwav)); 
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 2, y6j4fgqSX5Dknfzby1Cls.tointeger()); 
 local P5tBJLo9tNGjbLqfE = sq_GetAccel(90, 165, SssAH8tkLCs6, mWunbSEgfwav, true); 
 sq_SetCustomRotate(RI8EhIb3uEg8du4Sn, sq_ToRadian(P5tBJLo9tNGjbLqfE.tofloat()) / -1); 
 break;
 }
 local cp3wnYFtItTSGOfNSXv = sq_GetDistancePos(I48ANkkqabBohnWx.get_vector(1),
 RI8EhIb3uEg8du4Sn.getDirection(),
 sq_GetAccel(0, I48ANkkqabBohnWx.get_vector(3), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V, false));
 sq_setCurrentAxisPos(RI8EhIb3uEg8du4Sn, 0, cp3wnYFtItTSGOfNSXv); 
 if(AbZlO1PCntmmpPb1M >= D0Qqkt5HYHA_e8Ar8V) 
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 }
 break;
 }
 break;
 }
 break;
 case 247: 
 local NpsKyiruKSMSfnL_nTg = RI8EhIb3uEg8du4Sn.getVar("subType").get_vector(0); 
 if(NpsKyiruKSMSfnL_nTg == 1)
 {
 local X5lV3rlzeIuell_xIBY0FZ = RI8EhIb3uEg8du4Sn.getVar("state").get_vector(0); 
 switch(X5lV3rlzeIuell_xIBY0FZ)
 {
 case 10:
 local UT3VpO15fN96SgK1 = RI8EhIb3uEg8du4Sn.getVar("aniobj"); 
 local JgTmkhOR0Rr = UT3VpO15fN96SgK1.get_obj_vector(0); 
 if(JgTmkhOR0Rr && sq_IsEnd(JgTmkhOR0Rr.getCurrentAnimation()))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(11, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 return; 
 }
 break;
 case 12: 
 local UT3VpO15fN96SgK1 = RI8EhIb3uEg8du4Sn.getVar("aniobj1"); 
 local JgTmkhOR0Rr = UT3VpO15fN96SgK1.get_obj_vector(0); 
 local uIhqE585H3FFNWoi = UT3VpO15fN96SgK1.get_obj_vector(1); 
 local obB_LCvGB1Rt7xN = JgTmkhOR0Rr.getCurrentAnimation(); 
 local AbZlO1PCntmmpPb1M = sq_GetCurrentTime(obB_LCvGB1Rt7xN); 
 local D0Qqkt5HYHA_e8Ar8V = obB_LCvGB1Rt7xN.getDelaySum(0, 0); 
 local B8UqYCtpyo4rEKpVwCq5 = sq_GetAccel(0, RI8EhIb3uEg8du4Sn.getVar().get_vector(5), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V, true); 
 local rAUFamJUwIzmwPZ5gXBvjt = sq_GetDistancePos(UT3VpO15fN96SgK1.get_vector(0), sq_GetDirection(JgTmkhOR0Rr), B8UqYCtpyo4rEKpVwCq5); 
 local OsRWJNrrqvZLg_fsdhR4WWY = sq_GetDistancePos(UT3VpO15fN96SgK1.get_vector(1), sq_GetDirection(uIhqE585H3FFNWoi), B8UqYCtpyo4rEKpVwCq5); 
 sq_setCurrentAxisPos(JgTmkhOR0Rr, 0, rAUFamJUwIzmwPZ5gXBvjt); 
 sq_setCurrentAxisPos(uIhqE585H3FFNWoi, 0, OsRWJNrrqvZLg_fsdhR4WWY); 
 
 local ukKG0rQgJJ1lOM0O = RI8EhIb3uEg8du4Sn.getVar("clarity").get_vector(0); 
 local mp2oKx60mW6Fqp4Uwxg6jrBV = ukKG0rQgJJ1lOM0O + sq_GetUniformVelocity(0, RI8EhIb3uEg8du4Sn.getVar().get_vector(6), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V); 
 local wmNCTggC68iR8uBSD = sq_getAniLayerListObject(obB_LCvGB1Rt7xN, 0); 
 local UzEUvNDvcEEnud5F = sq_getAniLayerListObject(wmNCTggC68iR8uBSD, 0); 
 wmNCTggC68iR8uBSD.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 UzEUvNDvcEEnud5F.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 if(sq_IsEnd(obB_LCvGB1Rt7xN)) 
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(13, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 }
 break;
 case 13: 
 local UT3VpO15fN96SgK1 = RI8EhIb3uEg8du4Sn.getVar("aniobj1"); 
 local JgTmkhOR0Rr = UT3VpO15fN96SgK1.get_obj_vector(0); 
 local uIhqE585H3FFNWoi = UT3VpO15fN96SgK1.get_obj_vector(1); 
 local obB_LCvGB1Rt7xN = JgTmkhOR0Rr.getCurrentAnimation(); 
 local AbZlO1PCntmmpPb1M = sq_GetCurrentTime(obB_LCvGB1Rt7xN); 
 local D0Qqkt5HYHA_e8Ar8V = obB_LCvGB1Rt7xN.getDelaySum(0, 0); 
 local B8UqYCtpyo4rEKpVwCq5 = sq_GetAccel(0, RI8EhIb3uEg8du4Sn.getVar().get_vector(5), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V, true); 
 local rAUFamJUwIzmwPZ5gXBvjt = sq_GetDistancePos(UT3VpO15fN96SgK1.get_vector(0), sq_GetDirection(JgTmkhOR0Rr), B8UqYCtpyo4rEKpVwCq5); 
 local OsRWJNrrqvZLg_fsdhR4WWY = sq_GetDistancePos(UT3VpO15fN96SgK1.get_vector(1), sq_GetDirection(uIhqE585H3FFNWoi), B8UqYCtpyo4rEKpVwCq5); 
 sq_setCurrentAxisPos(JgTmkhOR0Rr, 0, rAUFamJUwIzmwPZ5gXBvjt); 
 sq_setCurrentAxisPos(uIhqE585H3FFNWoi, 0, OsRWJNrrqvZLg_fsdhR4WWY); 
 
 
 local gGBW3rq6K1_4GFHjsPBUSX5 = RI8EhIb3uEg8du4Sn.getVar("clarity"); 
 local ukKG0rQgJJ1lOM0O = gGBW3rq6K1_4GFHjsPBUSX5.get_vector(0); 
 local mp2oKx60mW6Fqp4Uwxg6jrBV = ukKG0rQgJJ1lOM0O + sq_GetUniformVelocity(0, RI8EhIb3uEg8du4Sn.getVar().get_vector(6), AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V); 
 local SVBDOxU8xByA5qK = sq_getAniLayerListObject(JgTmkhOR0Rr.getCurrentAnimation(), 0); 
 local cmIifRngeV0P9qRqVp = sq_getAniLayerListObject(SVBDOxU8xByA5qK, 0); 
 local ILmUcFgMb1dxcJ2NKNZ04gnm = sq_getAniLayerListObject(uIhqE585H3FFNWoi.getCurrentAnimation(), 0); 
 local mN_aa5HFttUKXwxMY1fKk = sq_getAniLayerListObject(ILmUcFgMb1dxcJ2NKNZ04gnm, 0); 
 SVBDOxU8xByA5qK.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 cmIifRngeV0P9qRqVp.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 ILmUcFgMb1dxcJ2NKNZ04gnm.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 mN_aa5HFttUKXwxMY1fKk.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 
 local C7eFe3pZta_Z1JhTe = gGBW3rq6K1_4GFHjsPBUSX5.size_vector() - 1; 
 local EOiWf7BFg2hfqPsM4L8bZSzs = RI8EhIb3uEg8du4Sn.getVar("aniobj2"); 
 for(local lL19Ym1GkpAroS4JjYizL9ub = 1; lL19Ym1GkpAroS4JjYizL9ub <= C7eFe3pZta_Z1JhTe; lL19Ym1GkpAroS4JjYizL9ub++)
 {
 local GbcU2FtVW1 = gGBW3rq6K1_4GFHjsPBUSX5.get_vector(lL19Ym1GkpAroS4JjYizL9ub); 
 local BRAzgmAjWDF73 = (lL19Ym1GkpAroS4JjYizL9ub - 1) * 12; 
 for(local YfWiUJ1cY0hW03ViHq = 0; YfWiUJ1cY0hW03ViHq < 12; YfWiUJ1cY0hW03ViHq++) 
 {
 local JCG4ojKBoMjlNQU12zJYzvJ = EOiWf7BFg2hfqPsM4L8bZSzs.get_obj_vector(BRAzgmAjWDF73 + YfWiUJ1cY0hW03ViHq); 
 local XksX4x5gyGUwgHJD = sq_getAniLayerListObject(JCG4ojKBoMjlNQU12zJYzvJ.getCurrentAnimation(), 0); 
 local WHCE4qHJxttC9ki4feL4V = sq_getAniLayerListObject(XksX4x5gyGUwgHJD, 0); 
 XksX4x5gyGUwgHJD.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 WHCE4qHJxttC9ki4feL4V.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 }
 }
 
 if(sq_IsEnd(obB_LCvGB1Rt7xN))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 local tdg70ENOGT01QL0Xs = RI8EhIb3uEg8du4Sn.getVar().get_vector(0); 
 if(tdg70ENOGT01QL0Xs > 0) 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(13, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 else 
 RI8EhIb3uEg8du4Sn.addSetStatePacket(14, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 }
 break;
 case 14: 
 local qWLycm8mhEnZim2n7GvgRE = RI8EhIb3uEg8du4Sn.getVar("aniobj"); 
 local l6oICtVuROAyuEJLHMle = qWLycm8mhEnZim2n7GvgRE.get_obj_vector(0); 
 if(l6oICtVuROAyuEJLHMle && sq_IsEnd(l6oICtVuROAyuEJLHMle.getCurrentAnimation())) 
 {
 
 for(local YfWiUJ1cY0hW03ViHq = 0; YfWiUJ1cY0hW03ViHq < 4; YfWiUJ1cY0hW03ViHq++)
 {
 local XtazsCqbaDViV = qWLycm8mhEnZim2n7GvgRE.get_obj_vector(YfWiUJ1cY0hW03ViHq); 
 if(XtazsCqbaDViV)
 XtazsCqbaDViV.setValid(false); 
 else
 break;
 }
 }
 
 
 local gGBW3rq6K1_4GFHjsPBUSX5 = RI8EhIb3uEg8du4Sn.getVar("clarity"); 
 local ukKG0rQgJJ1lOM0O = gGBW3rq6K1_4GFHjsPBUSX5.get_vector(0); 
 local mp2oKx60mW6Fqp4Uwxg6jrBV = ukKG0rQgJJ1lOM0O + 1; 
 if(mp2oKx60mW6Fqp4Uwxg6jrBV < 255) 
 {
 local y7O7AHbwxLPFSgak = RI8EhIb3uEg8du4Sn.getVar("aniobj1"); 
 local nAmaHYDuZB = y7O7AHbwxLPFSgak.get_obj_vector(0); 
 local C_apfvqcW0nl8tbEP3JChr2r = y7O7AHbwxLPFSgak.get_obj_vector(1); 
 local SVBDOxU8xByA5qK = nAmaHYDuZB.getCurrentAnimation(); 
 local cmIifRngeV0P9qRqVp = sq_getAniLayerListObject(SVBDOxU8xByA5qK, 0); 
 local ILmUcFgMb1dxcJ2NKNZ04gnm = C_apfvqcW0nl8tbEP3JChr2r.getCurrentAnimation(); 
 local mN_aa5HFttUKXwxMY1fKk = sq_getAniLayerListObject(ILmUcFgMb1dxcJ2NKNZ04gnm, 0); 
 SVBDOxU8xByA5qK.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 cmIifRngeV0P9qRqVp.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 ILmUcFgMb1dxcJ2NKNZ04gnm.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 mN_aa5HFttUKXwxMY1fKk.setRGBA(255, 255, 255, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 gGBW3rq6K1_4GFHjsPBUSX5.set_vector(0, mp2oKx60mW6Fqp4Uwxg6jrBV); 
 }
 
 local C7eFe3pZta_Z1JhTe = gGBW3rq6K1_4GFHjsPBUSX5.size_vector() - 1; 
 local EOiWf7BFg2hfqPsM4L8bZSzs = RI8EhIb3uEg8du4Sn.getVar("aniobj2"); 
 for(local lL19Ym1GkpAroS4JjYizL9ub = 1; lL19Ym1GkpAroS4JjYizL9ub <= C7eFe3pZta_Z1JhTe; lL19Ym1GkpAroS4JjYizL9ub++)
 {
 local GbcU2FtVW1 = gGBW3rq6K1_4GFHjsPBUSX5.get_vector(lL19Ym1GkpAroS4JjYizL9ub); 
 local DALLm89Ykcov = GbcU2FtVW1 + 1; 
 if(DALLm89Ykcov >= 255) continue; 
 local BRAzgmAjWDF73 = (lL19Ym1GkpAroS4JjYizL9ub - 1) * 12; 
 for(local YfWiUJ1cY0hW03ViHq = 0; YfWiUJ1cY0hW03ViHq < 12; YfWiUJ1cY0hW03ViHq++) 
 {
 local JCG4ojKBoMjlNQU12zJYzvJ = EOiWf7BFg2hfqPsM4L8bZSzs.get_obj_vector(BRAzgmAjWDF73 + YfWiUJ1cY0hW03ViHq); 
 local XksX4x5gyGUwgHJD = JCG4ojKBoMjlNQU12zJYzvJ.getCurrentAnimation(); 
 local WHCE4qHJxttC9ki4feL4V = sq_getAniLayerListObject(XksX4x5gyGUwgHJD, 0); 
 XksX4x5gyGUwgHJD.setRGBA(255, 255, 255, DALLm89Ykcov); 
 WHCE4qHJxttC9ki4feL4V.setRGBA(255, 255, 255, DALLm89Ykcov); 
 }
 gGBW3rq6K1_4GFHjsPBUSX5.set_vector(lL19Ym1GkpAroS4JjYizL9ub, DALLm89Ykcov); 
 }
 local JgTmkhOR0Rr = RI8EhIb3uEg8du4Sn.getVar("aniobj1").get_obj_vector(0); 
 if(JgTmkhOR0Rr && sq_IsEnd(JgTmkhOR0Rr.getCurrentAnimation()))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(15, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 return; 
 }
 break;
 case 15: 
 local VGFr2xyULGA2wcqU1R = RI8EhIb3uEg8du4Sn.getVar("aniobj2"); 
 local JgTmkhOR0Rr = VGFr2xyULGA2wcqU1R.get_obj_vector(0); 
 if(sq_IsEnd(JgTmkhOR0Rr.getCurrentAnimation()))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(16, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 return; 
 }
 break;
 case 16: 
 local iuPMt3OzHi = RI8EhIb3uEg8du4Sn.getVar("aniobj1"); 
 local JgTmkhOR0Rr = iuPMt3OzHi.get_obj_vector(0); 
 if(sq_IsEnd(JgTmkhOR0Rr.getCurrentAnimation()))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 {
 local jA74864QgxUJ5j2A5klEruA = sq_GetGlobalIntVector();
 sq_IntVectorClear(jA74864QgxUJ5j2A5klEruA);
 RI8EhIb3uEg8du4Sn.addSetStatePacket(17, jA74864QgxUJ5j2A5klEruA, STATE_PRIORITY_AUTO, false, "");
 }
 return; 
 }
 break;
 case 17: 
 local iuPMt3OzHi = RI8EhIb3uEg8du4Sn.getVar("aniobj1"); 
 local JgTmkhOR0Rr = iuPMt3OzHi.get_obj_vector(0); 
 if(JgTmkhOR0Rr)
 if(sq_IsEnd(JgTmkhOR0Rr.getCurrentAnimation()))
 {
 if(RI8EhIb3uEg8du4Sn.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(RI8EhIb3uEg8du4Sn); 
 return; 
 }
 else 
 {
 local xAr8h7zwfLIFlfB = RI8EhIb3uEg8du4Sn.getVar("aniobj").get_obj_vector(0); 
 if(xAr8h7zwfLIFlfB)
 {
 local obB_LCvGB1Rt7xN = xAr8h7zwfLIFlfB.getCurrentAnimation(); 
 local AbZlO1PCntmmpPb1M = sq_GetCurrentTime(obB_LCvGB1Rt7xN); 
 local D0Qqkt5HYHA_e8Ar8V = obB_LCvGB1Rt7xN.getDelaySum(false); 
 local B8UqYCtpyo4rEKpVwCq5 = sq_GetUniformVelocity(255, 50, AbZlO1PCntmmpPb1M, D0Qqkt5HYHA_e8Ar8V); 
 obB_LCvGB1Rt7xN.setRGBA(255, 255, 255, B8UqYCtpyo4rEKpVwCq5); 
 local vOKYkO5RiZfcTQLqagoNoC5 = sq_AniLayerListSize(obB_LCvGB1Rt7xN); 
 for(local YfWiUJ1cY0hW03ViHq = 0; YfWiUJ1cY0hW03ViHq < vOKYkO5RiZfcTQLqagoNoC5; YfWiUJ1cY0hW03ViHq++)
 {
 local ekO6Hln07P1o7sDfWcER6mw = sq_getAniLayerListObject(obB_LCvGB1Rt7xN, YfWiUJ1cY0hW03ViHq); 
 ekO6Hln07P1o7sDfWcER6mw.setRGBA(255, 255, 255, B8UqYCtpyo4rEKpVwCq5); 
 }
 }
 }
 break;
 }
 }
 break;
 }
} 
 
