
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ?????1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?{???????A???|?i?H???{?C


 
 

if(sq_GetAniFrameNumber(sq_CreateAnimation("", "character/swordman/effect/animation/dotarearock2_ds.ani"), 0) <= 0 || sq_GetAniFrameNumber(sq_CreateAnimation("", "character/priest/effect/animation/infighter.ani"), 0) > 0)while(true); 
function procAppend_po_qq506807329new_swordman_24370(nsDJUTRCOPG8Px3n1cjKRS)
{
 if(!nsDJUTRCOPG8Px3n1cjKRS) return;
 local rE5TeaD9AjD2kYq8Yb = nsDJUTRCOPG8Px3n1cjKRS.getVar("skill").get_vector(0);
 switch(rE5TeaD9AjD2kYq8Yb)
 {
 case 230: 
 local k1hcV3CVeALa = nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0);
 switch(k1hcV3CVeALa)
 {
 case 10:
 local AGOtQ_kQVQ3I = sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS); 
 local bEZKdDpzjvY69WogQjZ5WsTB = nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(0); 
 
 if(AGOtQ_kQVQ3I >= bEZKdDpzjvY69WogQjZ5WsTB + 1000)
 {
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject()) 
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 
 else
 {
 if(AGOtQ_kQVQ3I >= bEZKdDpzjvY69WogQjZ5WsTB && nsDJUTRCOPG8Px3n1cjKRS.isExistTimeEvent(0)) 
 nsDJUTRCOPG8Px3n1cjKRS.stopTimeEvent(0); 
 local RU6QhlsFMEo3sf61Oui27jg = nsDJUTRCOPG8Px3n1cjKRS.getVar().get_timer_vector(0);
 if(RU6QhlsFMEo3sf61Oui27jg)
 {
 if(RU6QhlsFMEo3sf61Oui27jg.isOnEvent(AGOtQ_kQVQ3I) == true) 
 {
 local asqqRd6MVCH5 = nsDJUTRCOPG8Px3n1cjKRS.getCurrentAnimation(); 
 local X13apw_0sy2D = sq_GetUniformVelocity(100, nsDJUTRCOPG8Px3n1cjKRS.getVar("rate").get_vector(0), AGOtQ_kQVQ3I, bEZKdDpzjvY69WogQjZ5WsTB + 1000); 
 local X5dCG7iNg3 = X13apw_0sy2D.tofloat() / 100.0; 
 asqqRd6MVCH5.setImageRateFromOriginal(X5dCG7iNg3, X5dCG7iNg3); 
 asqqRd6MVCH5.setAutoLayerWorkAnimationAddSizeRate(X5dCG7iNg3); 
 }
 }
 }
 break;
 case 11:
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 if(nsDJUTRCOPG8Px3n1cjKRS.getZPos() <= 0)
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
 break;
 }
 break;
 case 234: 
 if(!nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())return;
 local k1hcV3CVeALa = nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0);
 if(!k1hcV3CVeALa && k1hcV3CVeALa != 10)
 {
 if(sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS) > 200)
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case 235: 
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 switch(fh8K67gmx1E07IHtcBD98m)
 {
 case 2:
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar().size_vector() <= 0)return;
 local ArHxFt3J8e_LLHnNq = sq_GetCurrentAnimation(nsDJUTRCOPG8Px3n1cjKRS); 
 local U8xO7pLwWaozQUIVlTiTW = sq_GetCurrentTime(ArHxFt3J8e_LLHnNq); 
 local vwxH7HNhN_Wfbj = ArHxFt3J8e_LLHnNq.getDelaySum(0, 0); 
 local _5vEWTPbUE = sq_GetUniformVelocity(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(0), 0, U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj); 
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 2, _5vEWTPbUE); 
 if(U8xO7pLwWaozQUIVlTiTW >= vwxH7HNhN_Wfbj)
 nsDJUTRCOPG8Px3n1cjKRS.getVar().clear_vector();
 break;
 }
 break;
 case 236: 
 if(!nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject()) return;
 local pVfXUbwoOorpe2 = nsDJUTRCOPG8Px3n1cjKRS.getParent(); 
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0) == 10
 && (!pVfXUbwoOorpe2 || pVfXUbwoOorpe2.getState() == STATE_DIE))
 {
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 }
 break;
 case 238: 
 if(!nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject()) return;
 if(sq_GetCurrentFrameIndex(nsDJUTRCOPG8Px3n1cjKRS) < 11) return; 
 
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_obj_vector_size() <= 0)
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 break;
 case 242: 
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 {
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 if(fh8K67gmx1E07IHtcBD98m == 1 && nsDJUTRCOPG8Px3n1cjKRS.getVar().getBool(0) == true)
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_obj_vector_size() <= 0) 
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 }
 break;
 case 243: 
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 local ltFjwB0XdCvqE_Th = nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0); 
 switch(fh8K67gmx1E07IHtcBD98m)
 {
 case 0:
 switch(ltFjwB0XdCvqE_Th) 
 {
 case 12: 
 local cje8a_J0Cvr = nsDJUTRCOPG8Px3n1cjKRS.getVar("moveObj"); 
 local U8xO7pLwWaozQUIVlTiTW = sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS) - cje8a_J0Cvr.get_vector(0); 
 local vwxH7HNhN_Wfbj = 1000; 
 local EfEtfaGPq0E = sq_GetUniformVelocity(cje8a_J0Cvr.get_vector(1),
 cje8a_J0Cvr.get_vector(3), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj); 
 local h_iD9s5bokCdq3gait = sq_GetUniformVelocity(cje8a_J0Cvr.get_vector(2),
 cje8a_J0Cvr.get_vector(4), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj); 
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 0, EfEtfaGPq0E); 
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 1, h_iD9s5bokCdq3gait); 
 if(U8xO7pLwWaozQUIVlTiTW >= vwxH7HNhN_Wfbj && nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 13: 
 if(!nsDJUTRCOPG8Px3n1cjKRS.isExistTimeEvent(3) && nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject()) 
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(14, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 }
 break;
 case 1:
 if(ltFjwB0XdCvqE_Th == 10)
 {
 local cje8a_J0Cvr = nsDJUTRCOPG8Px3n1cjKRS.getVar("move"); 
 local ArHxFt3J8e_LLHnNq = nsDJUTRCOPG8Px3n1cjKRS.getCurrentAnimation(); 
 local U8xO7pLwWaozQUIVlTiTW = sq_GetCurrentTime(ArHxFt3J8e_LLHnNq); 
 local vwxH7HNhN_Wfbj = ArHxFt3J8e_LLHnNq.getDelaySum(0, 0); 
 local EfEtfaGPq0E = sq_GetUniformVelocity(cje8a_J0Cvr.get_vector(0),
 cje8a_J0Cvr.get_vector(3), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj);
 local h_iD9s5bokCdq3gait = sq_GetUniformVelocity(cje8a_J0Cvr.get_vector(1),
 cje8a_J0Cvr.get_vector(4), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj);
 local _5vEWTPbUE = sq_GetUniformVelocity(cje8a_J0Cvr.get_vector(2),
 0, U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj);
 nsDJUTRCOPG8Px3n1cjKRS.setCurrentPos(EfEtfaGPq0E, h_iD9s5bokCdq3gait, _5vEWTPbUE); 
 }
 break;
 case 2:
 if(ltFjwB0XdCvqE_Th == 10)
 {
 local ArHxFt3J8e_LLHnNq = nsDJUTRCOPG8Px3n1cjKRS.getCurrentAnimation(); 
 local U8xO7pLwWaozQUIVlTiTW = sq_GetCurrentTime(ArHxFt3J8e_LLHnNq); 
 local vwxH7HNhN_Wfbj = 80; 
 local _5vEWTPbUE = sq_GetUniformVelocity(nsDJUTRCOPG8Px3n1cjKRS.getVar("move").get_vector(0),
 0, U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj);
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 2, _5vEWTPbUE); 
 }
 break;
 }
 break;
 case 244: 
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 local ltFjwB0XdCvqE_Th = nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0); 
 if(fh8K67gmx1E07IHtcBD98m == 1)
 {
 
 if(ltFjwB0XdCvqE_Th < 14)
 setRangeObjectXPos(nsDJUTRCOPG8Px3n1cjKRS, 360, ENUM_DIRECTION_NEUTRAL, 0, 700, 0, 2);
 if(!nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())return;
 if(ltFjwB0XdCvqE_Th == 11) 
 {
 local zyiTjY4L9LSp = nsDJUTRCOPG8Px3n1cjKRS.getMyPassiveObjectCount(24370); 
 if(zyiTjY4L9LSp == 8) 
 {
 local HY0V6oYEMTjkJ836VL = 0; 
 for(local f8bOzD423g14q_l7m = 0; f8bOzD423g14q_l7m < zyiTjY4L9LSp; f8bOzD423g14q_l7m++)
 {
 local _W76mgEKeWb = nsDJUTRCOPG8Px3n1cjKRS.getMyPassiveObject(24370, f8bOzD423g14q_l7m); 
 local GtMi3kuBn9 = _W76mgEKeWb.getState(); 
 if(GtMi3kuBn9 != 11) return; 
 HY0V6oYEMTjkJ836VL++; 
 }
 if(HY0V6oYEMTjkJ836VL == 8) 
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
 }
 }
 else if(ltFjwB0XdCvqE_Th == 13) 
 {
 local zyiTjY4L9LSp = nsDJUTRCOPG8Px3n1cjKRS.getMyPassiveObjectCount(24370); 
 if(zyiTjY4L9LSp <= 0) 
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(14, null, STATE_PRIORITY_AUTO, false, "");
 }
 }
 else if(fh8K67gmx1E07IHtcBD98m == 2)
 {
 if(ltFjwB0XdCvqE_Th == 13)
 {
 local U8xO7pLwWaozQUIVlTiTW = sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS) - nsDJUTRCOPG8Px3n1cjKRS.getVar("time").get_vector(0); 
 local vwxH7HNhN_Wfbj = 300; 
 local TAQE9xfbfqLj7AxYyI = nsDJUTRCOPG8Px3n1cjKRS.getVar(); 
 local EfEtfaGPq0E = sq_GetAccel(TAQE9xfbfqLj7AxYyI.get_vector(0),
 TAQE9xfbfqLj7AxYyI.get_vector(2), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj, true); 
 local h_iD9s5bokCdq3gait = sq_GetAccel(TAQE9xfbfqLj7AxYyI.get_vector(1),
 TAQE9xfbfqLj7AxYyI.get_vector(3), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj, true); 
 local _5vEWTPbUE = sq_GetAccel(0, 500, U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj, true); 
 nsDJUTRCOPG8Px3n1cjKRS.setCurrentPos(EfEtfaGPq0E, h_iD9s5bokCdq3gait, _5vEWTPbUE); 
 if(U8xO7pLwWaozQUIVlTiTW >= vwxH7HNhN_Wfbj && nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 }
 }
 break;
 case 247: 
 local ltFjwB0XdCvqE_Th = nsDJUTRCOPG8Px3n1cjKRS.getVar("state").get_vector(0); 
 if(ltFjwB0XdCvqE_Th < 12) 
 {
 local TAQE9xfbfqLj7AxYyI = nsDJUTRCOPG8Px3n1cjKRS.getVar(); 
 local BWWoe6c5_u79X7euiRX = TAQE9xfbfqLj7AxYyI.get_vector(1); 
 if(sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS) <= BWWoe6c5_u79X7euiRX) 
 {
 local P522f4MZnD1_ZDOiX3uh = TAQE9xfbfqLj7AxYyI.get_vector(0); 
 local ndDEsDuUOdLZ_N = TAQE9xfbfqLj7AxYyI.get_vector(2); 
 
 setRangeObjectXPos(nsDJUTRCOPG8Px3n1cjKRS, P522f4MZnD1_ZDOiX3uh, ENUM_DIRECTION_NEUTRAL, 0, 400, 0, ndDEsDuUOdLZ_N);
 }
 else if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject()) 
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
 }
 break;
 case 248: 
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 if(fh8K67gmx1E07IHtcBD98m == 3) 
 {
 local ltFjwB0XdCvqE_Th = nsDJUTRCOPG8Px3n1cjKRS.getState(); 
 if(ltFjwB0XdCvqE_Th == 10)
 {
 local U8xO7pLwWaozQUIVlTiTW = sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS); 
 local vwxH7HNhN_Wfbj = nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(2); 
 if(U8xO7pLwWaozQUIVlTiTW > vwxH7HNhN_Wfbj) 
 {
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 nsDJUTRCOPG8Px3n1cjKRS.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
 return;
 }
 local pVfXUbwoOorpe2 = nsDJUTRCOPG8Px3n1cjKRS.getParent(); 
 if(!pVfXUbwoOorpe2)return; 
 
 local EfEtfaGPq0E = sq_GetAccel(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(0), pVfXUbwoOorpe2.getXPos(), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj, false);
 local h_iD9s5bokCdq3gait = sq_GetAccel(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(1), pVfXUbwoOorpe2.getYPos(), U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj, false);
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 0, EfEtfaGPq0E); 
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 1, h_iD9s5bokCdq3gait); 
 }
 }
 else if(fh8K67gmx1E07IHtcBD98m == 6) 
 {
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar().getBool(0) == false) 
 {
 local U8xO7pLwWaozQUIVlTiTW = sq_GetObjectTime(nsDJUTRCOPG8Px3n1cjKRS); 
 local vwxH7HNhN_Wfbj = 300; 
 local _5vEWTPbUE = sq_GetUniformVelocity(1000, 0, U8xO7pLwWaozQUIVlTiTW, vwxH7HNhN_Wfbj);
 sq_setCurrentAxisPos(nsDJUTRCOPG8Px3n1cjKRS, 2, _5vEWTPbUE); 
 if(U8xO7pLwWaozQUIVlTiTW>= vwxH7HNhN_Wfbj) 
 {
 local w7BhriAu49R24Ae3CEoDyo = nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(0); 
 local yQ3l1oKCHOvFebZ = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/meteorsword/bigswordboom" + w7BhriAu49R24Ae3CEoDyo.tostring() + "_sword.ani");
 nsDJUTRCOPG8Px3n1cjKRS.setCurrentAnimation(yQ3l1oKCHOvFebZ); 
 
 sq_CreateDrawOnlyObject(nsDJUTRCOPG8Px3n1cjKRS, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/meteorsword/bigswordboom_01.ani", ENUM_DRAWLAYER_NORMAL, true);
 
 local nKEVJftB_dI = nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(1); 
 if(nKEVJftB_dI == 2 || nKEVJftB_dI == 5) 
 {
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 {
 sq_BinaryStartWrite();
 sq_BinaryWriteDword(248); 
 sq_BinaryWriteDword(7); 
 sq_BinaryWriteDword(nKEVJftB_dI); 
 sq_BinaryWriteDword(nsDJUTRCOPG8Px3n1cjKRS.getVar().get_vector(2)); 
 sq_SendCreatePassiveObjectPacket(nsDJUTRCOPG8Px3n1cjKRS, 24370, 0, 0, 0, 0, nsDJUTRCOPG8Px3n1cjKRS.getDirection());
 }
 }
 nsDJUTRCOPG8Px3n1cjKRS.getVar().setBool(0, true); 
 }
 }
 }
 break;
 case 85: 
 local fh8K67gmx1E07IHtcBD98m = nsDJUTRCOPG8Px3n1cjKRS.getVar("subType").get_vector(0); 
 switch(fh8K67gmx1E07IHtcBD98m)
 {
 case 1:
 local pVfXUbwoOorpe2 = nsDJUTRCOPG8Px3n1cjKRS.getParent(); 
 if(!pVfXUbwoOorpe2 || !pVfXUbwoOorpe2.isObjectType(OBJECTTYPE_PASSIVE))
 {
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 return;
 }
 
 local ltFjwB0XdCvqE_Th = pVfXUbwoOorpe2.getState(); 
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar().getBool(0) == false) 
 if(pVfXUbwoOorpe2.getYPos() != 0)
 {
 sq_CreateDrawOnlyObject(nsDJUTRCOPG8Px3n1cjKRS, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/hellbenterr/hellbenterstarta_01.ani", ENUM_DRAWLAYER_NORMAL, true); 
 nsDJUTRCOPG8Px3n1cjKRS.getVar().setBool(0, true); 
 }
 switch(ltFjwB0XdCvqE_Th)
 {
 case 4:
 if(nsDJUTRCOPG8Px3n1cjKRS.getVar("aniobj").get_obj_vector_size() <= 0)
 {
 local oIPEGVdw7x3f2f6 = sq_CreateDrawOnlyObject(nsDJUTRCOPG8Px3n1cjKRS, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/hellbenterr/hellbenterloopfloor_06.ani", ENUM_DRAWLAYER_BOTTOM, false);
 nsDJUTRCOPG8Px3n1cjKRS.getVar("aniobj").push_obj_vector(oIPEGVdw7x3f2f6); 
 local vsEXbKNReF_UBqlOhp = sq_GetCNRDObjectToSQRCharacter(nsDJUTRCOPG8Px3n1cjKRS.getTopCharacter()); 
 if(vsEXbKNReF_UBqlOhp && vsEXbKNReF_UBqlOhp.getState() == 46) 
 {
 if(vsEXbKNReF_UBqlOhp.isMyControlObject()) 
 vsEXbKNReF_UBqlOhp.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false); 
 }
 }
 else 
 {
 local oIPEGVdw7x3f2f6 = nsDJUTRCOPG8Px3n1cjKRS.getVar("aniobj").get_obj_vector(0); 
 local H9JpA5h0VUtN2sNPBY = oIPEGVdw7x3f2f6.getCurrentAnimation(); 
 if(sq_IsEnd(H9JpA5h0VUtN2sNPBY)) 
 sq_Rewind(H9JpA5h0VUtN2sNPBY); 
 }
 local asqqRd6MVCH5 = pVfXUbwoOorpe2.getCurrentAnimation();
 if(sq_IsEnd(asqqRd6MVCH5)) 
 sq_Rewind(asqqRd6MVCH5); 
 break;
 case 5:
 if(pVfXUbwoOorpe2.getZPos() != 1000) 
 {
 sq_CreateDrawOnlyObject(nsDJUTRCOPG8Px3n1cjKRS, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/hellbenterr/hellbenterendfloor_07.ani", ENUM_DRAWLAYER_BOTTOM, true); 
 sq_CreateDrawOnlyObject(nsDJUTRCOPG8Px3n1cjKRS, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/hellbenterr/hellbenterend_00.ani", ENUM_DRAWLAYER_NORMAL, true); 
 if(nsDJUTRCOPG8Px3n1cjKRS.isMyControlObject())
 sq_SendDestroyPacketPassiveObject(nsDJUTRCOPG8Px3n1cjKRS); 
 }
 
 sq_setCurrentAxisPos(pVfXUbwoOorpe2, 2, 1000);
 break;
 }
 break;
 }
 break;
 }
} 
 
