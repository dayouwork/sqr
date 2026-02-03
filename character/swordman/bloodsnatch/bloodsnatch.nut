function checkExecutableSkill_swordman_bloodsnatch(JgRF6xrczVZCRONSATROm7I)
{
 if(!JgRF6xrczVZCRONSATROm7I) return false; 
 local GkO4EwJdu3lpxRX = JgRF6xrczVZCRONSATROm7I.sq_IsUseSkill(233); 
 if(GkO4EwJdu3lpxRX) 
 {
 
 JgRF6xrczVZCRONSATROm7I.sq_IntVectClear();
 JgRF6xrczVZCRONSATROm7I.sq_IntVectPush(4); 
 JgRF6xrczVZCRONSATROm7I.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true); 
 return true; 
 }
 return false; 
}

function checkCommandEnable_swordman_bloodsnatch(QQ205TyxfOfCV)
{
 if(!QQ205TyxfOfCV) return false; 
 local NxY5HJxJiV3eEcc53FYT9mf = QQ205TyxfOfCV.sq_GetState(); 
 if(NxY5HJxJiV3eEcc53FYT9mf == STATE_STAND) 
 return true; 
 if(NxY5HJxJiV3eEcc53FYT9mf == STATE_ATTACK) 
 {
 return QQ205TyxfOfCV.sq_IsCommandEnable(233); 
 }
 return true; 
}

function onSetState_swordman_bloodsnatch(QQ205TyxfOfCV, NxY5HJxJiV3eEcc53FYT9mf, _0cjTxtGNqzA0Mq, FUo7NZ2A_iYQupSg6i)
{
 if(!QQ205TyxfOfCV) return; 
 local Ja4wGIuyl1A = QQ205TyxfOfCV.sq_GetVectorData(_0cjTxtGNqzA0Mq, 0); 
 QQ205TyxfOfCV.setSkillSubState(Ja4wGIuyl1A); 
 QQ205TyxfOfCV.sq_StopMove(); 
 QQ205TyxfOfCV.sq_ZStop(); 
 QQ205TyxfOfCV.getVar().setBool(1, false); 
 switch(Ja4wGIuyl1A)
 {
 case 0:
 QQ205TyxfOfCV.getVar("45skill").setBool(0, false);
 QQ205TyxfOfCV.getVar().setBool(0, false); 
 QQ205TyxfOfCV.sq_SetCurrentAnimation(135); 
 break;
 case 1:
 QQ205TyxfOfCV.sq_SetCurrentAnimation(136); 
 
 sq_AddDrawOnlyAniFromParent(QQ205TyxfOfCV, "character/swordman/effect/animation/bloodsnatch/bloodsnatchdash_dust.ani", 0, -1, 0);
 
 QQ205TyxfOfCV.getVar().clear_vector();
 QQ205TyxfOfCV.getVar().push_vector(220); 
 QQ205TyxfOfCV.getVar().push_vector(QQ205TyxfOfCV.getXPos()); 
 QQ205TyxfOfCV.getVar().push_vector(30); 
 break;
 case 2:
 QQ205TyxfOfCV.sq_SetCurrentAnimation(137); 
 QQ205TyxfOfCV.sq_SetCurrentAttackInfo(90); 
 QQ205TyxfOfCV.sq_SetCurrentAttackBonusRate(QQ205TyxfOfCV.sq_GetBonusRateWithPassive(233, 233, 0, 1.0)); 
 
 QQ205TyxfOfCV.getVar().clear_vector();
 QQ205TyxfOfCV.getVar().push_vector(220); 
 QQ205TyxfOfCV.getVar().push_vector(QQ205TyxfOfCV.getXPos()); 
 QQ205TyxfOfCV.getVar().push_vector(70); 
 break;
 case 3:
 QQ205TyxfOfCV.sq_SetCurrentAnimation(138); 
 QQ205TyxfOfCV.sq_SetCurrentAttackInfo(90); 
 QQ205TyxfOfCV.sq_SetCurrentAttackBonusRate(QQ205TyxfOfCV.sq_GetBonusRateWithPassive(233, 233, 0, 1.0)); 
 break;
 case 4:
 QQ205TyxfOfCV.sq_SetCurrentAnimation(139); 
 QQ205TyxfOfCV.getVar().clear_vector();
 local rE7Xziuh6MS = QQ205TyxfOfCV.getVar(); 
 rE7Xziuh6MS.push_vector(QQ205TyxfOfCV.getXPos()); 
 rE7Xziuh6MS.push_vector(QQ205TyxfOfCV.getZPos()); 
 rE7Xziuh6MS.push_vector(100 / 2); 
 rE7Xziuh6MS.push_vector(120); 
 rE7Xziuh6MS.push_vector(0); 
 rE7Xziuh6MS.push_vector(90); 
 break;
 case 5:
 QQ205TyxfOfCV.sq_SetCurrentAnimation(140); 
 local rE7Xziuh6MS = QQ205TyxfOfCV.getVar(); 
 rE7Xziuh6MS.set_vector(0, QQ205TyxfOfCV.getXPos()); 
 rE7Xziuh6MS.set_vector(4, 90); 
 rE7Xziuh6MS.set_vector(5, 180); 
 break;
 }
 switch(Ja4wGIuyl1A)
 {
 case 1:
 case 2:
 QQ205TyxfOfCV.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0); 
 break;
 }
}

function onProcCon_swordman_bloodsnatch(obj)
{
	if(!obj) return;
	local SubState = obj.getSkillSubState();
	obj.setSkillCommandEnable(233,true);
	local b_useskill = obj.sq_IsEnterSkill(233);
	if(obj.getVar("45skill").getBool(0) == false)
	{
		obj.getVar("45skill").setBool(0, true);
	}
}

function onEndState_swordman_bloodsnatch(obj, new_state)
{
	if(!obj) return;
	local SubState = obj.getSkillSubState();
	if((SubState == 3 || SubState == 2) && obj.getVar().getBool(0) == false)
	{
		obj.getVar("45skill").setBool(0, false);
	}
}

function onAttack_swordman_bloodsnatch(hk4t9OHoOs4thGpyGd041, SbiEAzskkIJ3wcjjU5maB, IFISUee8SBDvO, NnMsBuCfgsEGJfUVvI)
{
 if(!hk4t9OHoOs4thGpyGd041) return;
 local bXcCMG9yoVZoYDLz87rfIs = hk4t9OHoOs4thGpyGd041.getSkillSubState(); 
 switch(bXcCMG9yoVZoYDLz87rfIs)
 {
 case 1:
 case 2:
 case 3:
 if(NnMsBuCfgsEGJfUVvI || !SbiEAzskkIJ3wcjjU5maB.isObjectType(OBJECTTYPE_ACTIVE)) return;
 if(hk4t9OHoOs4thGpyGd041.getVar().getBool(0) == false)
 hk4t9OHoOs4thGpyGd041.getVar().setBool(0, true);
 
 if(sq_IsGrabable(hk4t9OHoOs4thGpyGd041, SbiEAzskkIJ3wcjjU5maB)
 && sq_IsHoldable(hk4t9OHoOs4thGpyGd041, SbiEAzskkIJ3wcjjU5maB)
 && !sq_IsFixture(SbiEAzskkIJ3wcjjU5maB))
 {
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(SbiEAzskkIJ3wcjjU5maB, "character/swordman/bloodsnatch/ap_bloodsnatch.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(SbiEAzskkIJ3wcjjU5maB, "character/swordman/bloodsnatch/ap_bloodsnatch.nut");
 local cd8ZfHzHk4OiT = CNSquirrelAppendage.sq_AppendAppendage(SbiEAzskkIJ3wcjjU5maB, hk4t9OHoOs4thGpyGd041, 233, true, "character/swordman/bloodsnatch/ap_bloodsnatch.nut", true);
 sq_HoldAndDelayDie(SbiEAzskkIJ3wcjjU5maB, hk4t9OHoOs4thGpyGd041, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, cd8ZfHzHk4OiT);
 }
 if(bXcCMG9yoVZoYDLz87rfIs == 1) return;
 
 local I_nG0Ekc3N2MCnGo = sq_CreateAnimation("", "character/swordman/effect/animation/bloodsnatch/bloodsnatchshot1.ani"); 
 I_nG0Ekc3N2MCnGo.addLayerAnimation(1, sq_CreateAnimation("", "character/swordman/effect/animation/bloodsnatch/bloodsnatchshot2.ani"), true); 
 local u5Y5mJCDkJ7lrB = sq_CreatePooledObject(I_nG0Ekc3N2MCnGo, true); 
 sq_SetCurrentDirection(u5Y5mJCDkJ7lrB, hk4t9OHoOs4thGpyGd041.getDirection()); 
 u5Y5mJCDkJ7lrB.setCurrentPos(SbiEAzskkIJ3wcjjU5maB.getXPos(),
 SbiEAzskkIJ3wcjjU5maB.getYPos() + 1,
 SbiEAzskkIJ3wcjjU5maB.getZPos() + sq_GetCenterZPos(IFISUee8SBDvO)); 
 u5Y5mJCDkJ7lrB = sq_SetEnumDrawLayer(u5Y5mJCDkJ7lrB, ENUM_DRAWLAYER_NORMAL); 
 sq_AddObject(hk4t9OHoOs4thGpyGd041, u5Y5mJCDkJ7lrB, OBJECTTYPE_DRAWONLY, false); 
 break;
 }
}
function onKeyFrameFlag_swordman_bloodsnatch(obj, flagIndex)
{
    if(!obj) return false;

    local SubState = obj.getSkillSubState();
    switch(SubState)
    {
        case 5:
            if(flagIndex == 1)
            {
                if(obj.sq_IsMyControlObject())
                {
			obj.sq_StartWrite();
			obj.sq_WriteDword(203);
			obj.sq_SendCreatePassiveObjectPacket(24398, 0, 100, 0, 0);

                    sq_SetMyShake(obj, 5, 400);
                    sq_flashScreen(obj, 0, 60, 0, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
                    if(obj.getVar("45skill").getBool(0) == true)
                    {
                        obj.sq_IntVectClear();
                        obj.sq_IntVectPush(1);
                        obj.sq_AddSetStatePacket(45,  STATE_PRIORITY_USER, true);
                    }
                }

                local currentAni = sq_CreateAnimation("", "character/swordman/effect/animation/bloodsnatch/bloodsnatchboomb_00.ani");
                currentAni.addLayerAnimation(1, sq_CreateAnimation("", "character/swordman/effect/animation/bloodsnatch/bloodsnatchboomb_01.ani"), true);
                currentAni.addLayerAnimation(1, sq_CreateAnimation("", "character/swordman/effect/animation/bloodsnatch/bloodsnatchboomb_02.ani"), true);

                local pooledObj = sq_CreatePooledObject(currentAni, true);
                sq_SetCurrentDirection(pooledObj, obj.getDirection());//
                pooledObj.setCurrentPos(sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 100),
                                        obj.getYPos(),
                                        obj.getZPos());//

                pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);//
                sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);//
		local size = sq_GetIntData(obj, 233, 0);
		local sizeRate = size.tofloat() / 100.0;
		currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
		currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
            }
            break;
    }

    return true;
}

function onEndCurrentAni_swordman_bloodsnatch(mDprsxVNm1zJ)
{
 if(!mDprsxVNm1zJ) return; 
 if(!mDprsxVNm1zJ.sq_IsMyControlObject())return;
 local a1pt21ptydEqC9WiaSE = mDprsxVNm1zJ.getSkillSubState(); 
 switch(a1pt21ptydEqC9WiaSE)
 {
 case 0:
 local SZLY2ZIFFMBtZYG = mDprsxVNm1zJ.getDirection(); 
 mDprsxVNm1zJ.sq_IntVectClear();
 
 if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL) && SZLY2ZIFFMBtZYG == ENUM_DIRECTION_LEFT
 || sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL) && SZLY2ZIFFMBtZYG == ENUM_DIRECTION_RIGHT)
 mDprsxVNm1zJ.sq_IntVectPush(1);
 else 
 mDprsxVNm1zJ.sq_IntVectPush(3);
 mDprsxVNm1zJ.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true);
 break;
 case 2:
 case 3:
 if(mDprsxVNm1zJ.getVar().getBool(0) == false) 
 mDprsxVNm1zJ.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
 else 
 {
 mDprsxVNm1zJ.sq_IntVectClear();
 mDprsxVNm1zJ.sq_IntVectPush(4);
 mDprsxVNm1zJ.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true);
 }
 break;
 case 5:
 mDprsxVNm1zJ.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
 break;
 default:
 mDprsxVNm1zJ.sq_IntVectClear();
 mDprsxVNm1zJ.sq_IntVectPush(a1pt21ptydEqC9WiaSE + 1);
 mDprsxVNm1zJ.sq_AddSetStatePacket(233, STATE_PRIORITY_USER, true);
 break;
 }
}

function onProc_swordman_bloodsnatch(pBPkaYBBzGNKMh129l)
{
 if(!pBPkaYBBzGNKMh129l) return;
 local bqNNqlU41qyM3 = pBPkaYBBzGNKMh129l.getSkillSubState(); 
 switch(bqNNqlU41qyM3)
 {
 case 1:
 case 2:
 if(pBPkaYBBzGNKMh129l.getVar().getBool(1) == true) return;
 local hm6mDNMtBFgpaCf_usHTm = pBPkaYBBzGNKMh129l.getVar(); 
 local d_n_TWVFtJC3IJX = pBPkaYBBzGNKMh129l.getCurrentAnimation(); 
 local xcyrrqmL7SI1XX9h = sq_GetCurrentTime(d_n_TWVFtJC3IJX); 
 local Vs70Fafpqmnhu = d_n_TWVFtJC3IJX.getDelaySum(false); 
 local E5GNagdq3kILZ = hm6mDNMtBFgpaCf_usHTm.get_vector(0); 
 local CZsUcJDcGlEwLX2E0lKv9B6 = hm6mDNMtBFgpaCf_usHTm.get_vector(1); 
 
 local K1LAiIaCjzhorZCkl2odd9v = sq_GetDistancePos(CZsUcJDcGlEwLX2E0lKv9B6, pBPkaYBBzGNKMh129l.getDirection(),
 sq_GetUniformVelocity(0, (hm6mDNMtBFgpaCf_usHTm.get_vector(2) / 100.0 * E5GNagdq3kILZ).tointeger(), xcyrrqmL7SI1XX9h, Vs70Fafpqmnhu)
 );
 if(pBPkaYBBzGNKMh129l.isMovablePos(K1LAiIaCjzhorZCkl2odd9v, pBPkaYBBzGNKMh129l.getYPos())) 
 sq_setCurrentAxisPos(pBPkaYBBzGNKMh129l, 0, K1LAiIaCjzhorZCkl2odd9v); 
 else
 pBPkaYBBzGNKMh129l.getVar().setBool(1, true);
 break;
 case 4:
 case 5:
 local d_n_TWVFtJC3IJX = pBPkaYBBzGNKMh129l.getCurrentAnimation(); 
 local xcyrrqmL7SI1XX9h = -1;
 local Vs70Fafpqmnhu = -1;
 local prUg8Nf3iIWpYo1Kw_mjfJ = true; 
 switch(bqNNqlU41qyM3)
 {
 case 4:
 local JOU3yQ77BT = pBPkaYBBzGNKMh129l.sq_GetCurrentFrameIndex(d_n_TWVFtJC3IJX); 
 if(JOU3yQ77BT >= 3)
 {
 xcyrrqmL7SI1XX9h = sq_GetCurrentTime(d_n_TWVFtJC3IJX) - d_n_TWVFtJC3IJX.getDelaySum(0, 2); 
 Vs70Fafpqmnhu = d_n_TWVFtJC3IJX.getDelaySum(3, 5); 
 }
 else
 prUg8Nf3iIWpYo1Kw_mjfJ = false;
 break;
 case 5:
 xcyrrqmL7SI1XX9h = sq_GetCurrentTime(d_n_TWVFtJC3IJX); 
 Vs70Fafpqmnhu = d_n_TWVFtJC3IJX.getDelaySum(0, 3); 
 break;
 }
 if(prUg8Nf3iIWpYo1Kw_mjfJ == true)
 {
 local hm6mDNMtBFgpaCf_usHTm = pBPkaYBBzGNKMh129l.getVar(); 
 if(pBPkaYBBzGNKMh129l.getVar().getBool(1) == false)
 {
 local CZsUcJDcGlEwLX2E0lKv9B6 = hm6mDNMtBFgpaCf_usHTm.get_vector(0); 
 local uzqQYYhGcNXR7qQKUvBRXDE = hm6mDNMtBFgpaCf_usHTm.get_vector(2); 
 local K1LAiIaCjzhorZCkl2odd9v = sq_GetDistancePos(CZsUcJDcGlEwLX2E0lKv9B6, pBPkaYBBzGNKMh129l.getDirection(),
 sq_GetUniformVelocity(0, uzqQYYhGcNXR7qQKUvBRXDE, xcyrrqmL7SI1XX9h, Vs70Fafpqmnhu)
 );
 if(pBPkaYBBzGNKMh129l.isMovablePos(K1LAiIaCjzhorZCkl2odd9v, pBPkaYBBzGNKMh129l.getYPos())) 
 sq_setCurrentAxisPos(pBPkaYBBzGNKMh129l, 0, K1LAiIaCjzhorZCkl2odd9v); 
 else
 pBPkaYBBzGNKMh129l.getVar().setBool(1, true);
 }
 local yYdM0BHFJXxxdSJ1dKL = hm6mDNMtBFgpaCf_usHTm.get_vector(1); 
 local I0EY8VpOQ2y1ZZKNnFEsLyG = hm6mDNMtBFgpaCf_usHTm.get_vector(3); 
 local PZUJ5vDxBX_53OK5R7eGTlW = yYdM0BHFJXxxdSJ1dKL + I0EY8VpOQ2y1ZZKNnFEsLyG * sq_SinTable(sq_GetUniformVelocity(hm6mDNMtBFgpaCf_usHTm.get_vector(4), hm6mDNMtBFgpaCf_usHTm.get_vector(5), xcyrrqmL7SI1XX9h, Vs70Fafpqmnhu));
 sq_setCurrentAxisPos(pBPkaYBBzGNKMh129l, 2, PZUJ5vDxBX_53OK5R7eGTlW.tointeger()); 
 }
 break;
 }
} 