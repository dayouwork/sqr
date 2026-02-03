
function checkExecutableSkill_MagicSwordShoot(CQyJ62HZmxdCp)
{
	if (!CQyJ62HZmxdCp) return false;
	local CQFsakueBI = getIndexChangQingSword(CQyJ62HZmxdCp);
	if(CQFsakueBI == 4) return false;
	
	local CQgrkecTz5TEQO = CQyJ62HZmxdCp.sq_IsUseSkill(SKILL_MAGICSWORDSHOOT);
	if (CQgrkecTz5TEQO)
	{
		CQyJ62HZmxdCp.sq_IsEnterSkillLastKeyUnits(SKILL_MAGICSWORDSHOOT);
		CQyJ62HZmxdCp.sq_IntVectClear();
		CQyJ62HZmxdCp.sq_IntVectPush(0);
		CQyJ62HZmxdCp.sq_AddSetStatePacket(STATE_MAGICSWORDSHOOT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_MagicSwordShoot(CQoYJA64ElH)
{
	if (!CQoYJA64ElH) return false;
	local CQ2RmNJafanvw = getIndexChangQingSword(CQoYJA64ElH);
	if(CQ2RmNJafanvw == 4) return false;
	return true;
}

function onSetState_MagicSwordShoot(CQm2Jhomr3, CQJKUpRh2Urk, CQkI1LVHvp58UI, CQaWi8IiO1E)
{
	if(!CQm2Jhomr3) return;
	local CQ5vRYqgjbgHm = CQm2Jhomr3.sq_GetVectorData(CQkI1LVHvp58UI, 0);
	CQm2Jhomr3.setSkillSubState(CQ5vRYqgjbgHm);
	local CQwhSigMuS = sq_GetSkillLevel(CQm2Jhomr3, SKILL_MAGICSWORDSHOOT);
	local CQZ4YJBDCNxt = getIndexChangQingSword(CQm2Jhomr3);

	CQm2Jhomr3.sq_StopMove();
	switch(CQ5vRYqgjbgHm)
	{
	case 0:
		CQm2Jhomr3.sq_PlaySound("SW_SWORDSHOOT_01");
		CQm2Jhomr3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MAGICSWORDSHOT_START);
		ChangQingMagicSword(CQm2Jhomr3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_MAGICSWORDSHOT_START]);
		local CQzZV5WvqYLnvw = {
			[0] = [ "MagicSwordShot_Ready_fire_FastBlur02", "MagicSwordShot_Ready_fire_FastBlur01", "MagicSwordShot_Ready_fire_elemental01", "MagicSwordShot_Ready_fire_sword02", "MagicSwordShot_Ready_fire_sword01", "MagicSwordShot_Ready_fire_Splash01", "MagicSwordShot_Ready_fire_loop01" ],
			[1] = [ "MagicSwordShot_Ready_Frozen_FastBlur02", "MagicSwordShot_Ready_Frozen_FastBlur01", "MagicSwordShot_Ready_Frozen_elemental01", "MagicSwordShot_Ready_Frozen_sword02", "MagicSwordShot_Ready_Frozen_sword01", "MagicSwordShot_Ready_Frozen_Splash01", "MagicSwordShot_Ready_Frozen_loop01" ],
			[2] = [ "MagicSwordShot_Ready_Shadow_FastBlur02", "MagicSwordShot_Ready_Shadow_FastBlur01", "MagicSwordShot_Ready_Shadow_elemental01", "MagicSwordShot_Ready_Shadow_sword02", "MagicSwordShot_Ready_Shadow_sword01", "MagicSwordShot_Ready_Shadow_Splash01", "MagicSwordShot_Ready_Shadow_loop01" ],
			[3] = [ "MagicSwordShot_Ready_Light_FastBlur02", "MagicSwordShot_Ready_Light_FastBlur01", "MagicSwordShot_Ready_Light_elemental01", "MagicSwordShot_Ready_Light_sword02", "MagicSwordShot_Ready_Light_sword01", "MagicSwordShot_Ready_Light_Splash01", "MagicSwordShot_Ready_Light_loop01" ]
		};
		foreach(index, name in CQzZV5WvqYLnvw[CQZ4YJBDCNxt])
		{
			local CQOPYxldFPq = "effect/animation/atmagicswordshoot/" + ["fire","ice","dark","light"][CQZ4YJBDCNxt] + "/01_ready/" + name + ".ani";
			CQm2Jhomr3.sq_AddStateLayerAnimation(-1 + index*1000, CQm2Jhomr3.sq_CreateCNRDAnimation(CQOPYxldFPq), 0, 0);
		}
		break;
	case 1:
		CQm2Jhomr3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MAGICSWORDSHOT_LOOP);
		ChangQingMagicSword(CQm2Jhomr3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_MAGICSWORDSHOT_LOOP]);
		
		destroyObjectByVar(CQm2Jhomr3, "MagicSwordShootPool");
		local CQzZV5WvqYLnvw = {
			[0] = [ "magicswordshot_ready_loop_fire_back.ani", "magicswordshot_ready_loop_fire_front.ani" ],
			[1] = [ "magicswordshot_ready_loop_frozen_back.ani", "magicswordshot_ready_loop_frozen_front.ani" ],
			[2] = [ "magicswordshot_ready_loop_shadow_back.ani", "magicswordshot_ready_loop_shadow_front.ani" ],
			[3] = [ "magicswordshot_ready_loop_light_back.an", "magicswordshot_ready_loop_light_front.ani" ]
		};
		foreach(index, name in CQzZV5WvqYLnvw[CQZ4YJBDCNxt])
		{
			local CQOPYxldFPq = "character/swordman/effect/animation/atmagicswordshoot/" + ["fire","ice","dark","light"][CQZ4YJBDCNxt] + "/02_chargeloop/" + name;
			local CQVU73yx1I8J = sq_AddDrawOnlyAniFromParent(CQm2Jhomr3, CQOPYxldFPq, 0 , 0 + index,0);
			CQm2Jhomr3.getVar("MagicSwordShootPool").push_obj_vector(CQVU73yx1I8J);
		}
		break;
	case 2:
		CQm2Jhomr3.sq_PlaySound("SW_SWORDSHOOT_02");
		CQm2Jhomr3.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MAGICSWORDSHOT_SHOOT);
		ChangQingMagicSword(CQm2Jhomr3, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_MAGICSWORDSHOT_SHOOT]);
		local CQzZV5WvqYLnvw = [
			"Effect/Animation/ATMagicSwordShoot/Fire/03_Shoot/MagicSwordShot_Shoot_Fire.ani",
			"Effect/Animation/ATMagicSwordShoot/Ice/03_Shoot/MagicSwordShot_Shoot_Frozen.ani",
			"Effect/Animation/ATMagicSwordShoot/Dark/03_Shoot/MagicSwordShot_Shoot_Shadow.ani",
			"Effect/Animation/ATMagicSwordShoot/Light/03_Shoot/MagicSwordShot_Shoot_Light.ani"
		];
		CQm2Jhomr3.sq_AddStateLayerAnimation(1, CQm2Jhomr3.sq_CreateCNRDAnimation(CQzZV5WvqYLnvw[CQZ4YJBDCNxt]), 0, 0);
		
		CQm2Jhomr3.getVar("MagicSwordShootCount").setInt(0, 0);
		local CQS6lrZIKTk = CQm2Jhomr3.sq_GetSkillLoad(SKILL_MAGICSWORDSHOOT);	
		if(CQm2Jhomr3.isMyControlObject() && CQS6lrZIKTk)
		{
			local CQfCLSEwgaGUf = CQS6lrZIKTk.getRemainLoadNumber();
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(CQfCLSEwgaGUf);
			sq_SendChangeSkillEffectPacket(CQm2Jhomr3, SKILL_MAGICSWORDSHOOT);
			if(CQfCLSEwgaGUf > 0) 
				CQS6lrZIKTk.decreaseLoadCount(CQfCLSEwgaGUf);
		}
		break;
	}
	CQm2Jhomr3.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onChangeSkillEffect_MagicSwordShoot(CQuSqMnTP3, CQGiKjdK5UVz1P, CQhmqwXEUoe)
{
	if(!CQuSqMnTP3 || CQGiKjdK5UVz1P != SKILL_MAGICSWORDSHOOT) return;
	CQuSqMnTP3.getVar("MagicSwordShootCount").setInt(0, CQhmqwXEUoe.readDword());
}

function onEndCurrentAni_MagicSwordShoot(CQpT3OakV1422)
{
	if(!CQpT3OakV1422) return;
	if(!CQpT3OakV1422.isMyControlObject()) return;
	local CQ37oBj3lb = CQpT3OakV1422.getSkillSubState();
	switch(CQ37oBj3lb)
	{
	case 2:
		CQpT3OakV1422.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQpT3OakV1422.sq_IntVectClear();
		CQpT3OakV1422.sq_IntVectPush(CQ37oBj3lb + 1);
		CQpT3OakV1422.sq_AddSetStatePacket(STATE_MAGICSWORDSHOOT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_MagicSwordShoot(CQqBgg1GGSfP, CQJFFmSUdNAiBI)
{
	if (!CQqBgg1GGSfP) return false;
	local CQkpbsrgeY = sq_GetSkillLevel(CQqBgg1GGSfP, SKILL_MAGICSWORDSHOOT);
	local CQaQNXTN2PKz = CQqBgg1GGSfP.getSkillSubState();
	local CQ5zvd2uY7UfZq = getIndexChangQingSword(CQqBgg1GGSfP);
	switch(CQaQNXTN2PKz)
	{
	case 0:
		if(!CQqBgg1GGSfP.isMyControlObject() || CQJFFmSUdNAiBI != 401) break;
		sq_flashScreen(CQqBgg1GGSfP,1, 1, 50, 76, sq_RGB(255, 69, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQqBgg1GGSfP, 2, 360);	
		break;
	case 1:
		if(!CQqBgg1GGSfP.isMyControlObject()) break;
		sq_SetMyShake(CQqBgg1GGSfP, 2, 240);
		break;
	case 2:
		destroyObjectByVar(CQqBgg1GGSfP, "MagicSwordShootPool");
		if(!CQqBgg1GGSfP.isMyControlObject()) break;
		sq_SetMyShake(CQqBgg1GGSfP, 4, 200);	
		
		local CQw9BnivIxM = CQqBgg1GGSfP.getVar("MagicSwordShootCount").getInt(0)*sq_GetIntData(CQqBgg1GGSfP, SKILL_MAGICSWORDSHOOT, 1)*0.01;
		local CQZNtpY9hItLP = CQqBgg1GGSfP.sq_GetBonusRateWithPassive(SKILL_MAGICSWORDSHOOT, STATE_MAGICSWORDSHOOT, 2, 1.0 + CQw9BnivIxM);
		local CQzM9L7Ay5 = CQqBgg1GGSfP.sq_GetBonusRateWithPassive(SKILL_MAGICSWORDSHOOT, STATE_MAGICSWORDSHOOT, 4, 1.0 + CQw9BnivIxM) + CQqBgg1GGSfP.sq_GetBonusRateWithPassive(SKILL_MAGICSWORDUP, -1, [5,1,0,10][CQ5zvd2uY7UfZq], 1.0 + CQw9BnivIxM);
		
		local CQOHP8KWXqai = sq_GetSkillLevel(CQqBgg1GGSfP, SKILL_MAGICSWORDUP);	
		CQqBgg1GGSfP.sq_StartWrite();
		CQqBgg1GGSfP.sq_WriteDword(SKILL_MAGICSWORDSHOOT);
		CQqBgg1GGSfP.sq_WriteDword(CQ5zvd2uY7UfZq);
		CQqBgg1GGSfP.sq_WriteDword(CQZNtpY9hItLP);	
		CQqBgg1GGSfP.sq_WriteDword(CQzM9L7Ay5);	
		CQqBgg1GGSfP.sq_WriteDword(CQqBgg1GGSfP.sq_GetIntData(SKILL_MAGICSWORDSHOOT, 4));					
		CQqBgg1GGSfP.sq_WriteDword(CQqBgg1GGSfP.sq_GetIntData(SKILL_MAGICSWORDSHOOT, 9));					
		CQqBgg1GGSfP.sq_WriteDword(CQqBgg1GGSfP.sq_GetIntData(SKILL_MAGICSWORDSHOOT, 7));					
		CQqBgg1GGSfP.sq_WriteDword([ACTIVESTATUS_BURN,ACTIVESTATUS_FREEZE,ACTIVESTATUS_BLIND,ACTIVESTATUS_LIGHTNING][CQ5zvd2uY7UfZq]);		
		CQqBgg1GGSfP.sq_WriteDword(sq_GetLevelData(CQqBgg1GGSfP, SKILL_MAGICSWORDUP, [6,2,12,15][CQ5zvd2uY7UfZq], CQOHP8KWXqai));					
		CQqBgg1GGSfP.sq_WriteDword(sq_GetLevelData(CQqBgg1GGSfP, SKILL_MAGICSWORDUP, [7,4,13,16][CQ5zvd2uY7UfZq], CQOHP8KWXqai));					
		CQqBgg1GGSfP.sq_WriteDword(sq_GetLevelData(CQqBgg1GGSfP, SKILL_MAGICSWORDUP, [8,4,13,17][CQ5zvd2uY7UfZq], CQOHP8KWXqai));					
		CQqBgg1GGSfP.sq_WriteDword(sq_GetLevelData(CQqBgg1GGSfP, SKILL_MAGICSWORDUP, [9,3,11,18][CQ5zvd2uY7UfZq], CQOHP8KWXqai));					
		CQqBgg1GGSfP.sq_WriteDword(CQqBgg1GGSfP.sq_GetIntData(SKILL_MAGICSWORDSHOOT, 6));					
		CQqBgg1GGSfP.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
			
		break;
	}
	return true;
}

function onEndState_MagicSwordShoot(CQ8azYozmahqak, CQWeZibXD3F)
{
	if(!CQ8azYozmahqak) return;
	if(CQWeZibXD3F != CQ8azYozmahqak.getState())
		destroyObjectByVar(CQ8azYozmahqak, "MagicSwordShootPool");
}

function onProcCon_MagicSwordShoot(CQVcwHBIzUYfs)
{
	if(!CQVcwHBIzUYfs) return;
	useDrawSwordSkillCount(CQVcwHBIzUYfs, CQVcwHBIzUYfs.getCurrentSkillIndex());	
	local CQYfZ5OzEo = CQVcwHBIzUYfs.getSkillSubState();
	
	if(CQYfZ5OzEo == 1)
	{
		local CQS1wxQ5M1Q5 = CQVcwHBIzUYfs.isDownSkillLastKey();
		local CQfK4thKrb3Coh = CQVcwHBIzUYfs.sq_GetStateTimer();
		local CQnIEFNQKSi = sq_GetIntData(CQVcwHBIzUYfs, SKILL_MAGICSWORDSHOOT, 9);
		if(!CQS1wxQ5M1Q5 || CQfK4thKrb3Coh >= CQnIEFNQKSi)
		{
			CQVcwHBIzUYfs.sq_IntVectClear();
			CQVcwHBIzUYfs.sq_IntVectPush(2);
			CQVcwHBIzUYfs.sq_AddSetStatePacket(STATE_MAGICSWORDSHOOT, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}



function ChangQingATSwordmanFun1MagicSwordShoot(CQGWj3PjRB, CQhvHTz2OYOe)
{
	local CQpgnr4p4PlYww = CQhvHTz2OYOe.readDword();
	CQGWj3PjRB.getVar().push_vector(CQpgnr4p4PlYww);		
	
	local CQ33GSGnu7J = sq_GetCustomAttackInfo(CQGWj3PjRB, [65,67,63,69][CQpgnr4p4PlYww]);
	sq_SetCurrentAttackBonusRate(CQ33GSGnu7J, CQhvHTz2OYOe.readDword());
	sq_SetCurrentAttackInfo(CQGWj3PjRB, CQ33GSGnu7J);
	CQ33GSGnu7J = sq_GetCustomAttackInfo(CQGWj3PjRB, [66,68,64,70][CQpgnr4p4PlYww]);
	sq_SetCurrentAttackBonusRate(CQ33GSGnu7J, CQhvHTz2OYOe.readDword());
	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	
	CQGWj3PjRB.getVar().push_vector(CQhvHTz2OYOe.readDword());	

	if(CQGWj3PjRB.isMyControlObject())
		CQGWj3PjRB.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2MagicSwordShoot(CQqLnMuRCzn5e, CQKOMjcFTI, CQTtuQ6uF5rD)
{
	local CQsbdOaY9q6EmQ = CQqLnMuRCzn5e.getVar().get_vector(0);
	switch(CQKOMjcFTI)
	{
	case 10:
		local CQ6hABUBwEE = CQqLnMuRCzn5e.getCustomAnimation([89,91,87,93][CQsbdOaY9q6EmQ]);
		local CQejcRfA13gYT = CQqLnMuRCzn5e.getVar().get_vector(3) / 100.0;
		CQ6hABUBwEE.setImageRateFromOriginal(CQejcRfA13gYT, CQejcRfA13gYT);
		CQ6hABUBwEE.setAutoLayerWorkAnimationAddSizeRate(CQejcRfA13gYT);
		sq_SetAttackBoundingBoxSizeRate(CQ6hABUBwEE, CQejcRfA13gYT, CQejcRfA13gYT, CQejcRfA13gYT);
		CQqLnMuRCzn5e.setCurrentAnimation(CQ6hABUBwEE);
		
		sq_SetVelocity(CQqLnMuRCzn5e, 0, CQqLnMuRCzn5e.getDirection() == 0 ? -800.0:800.0);
		
		CQqLnMuRCzn5e.setTimeEvent(0, CQqLnMuRCzn5e.getVar().get_vector(1), CQqLnMuRCzn5e.getVar().get_vector(2)/CQqLnMuRCzn5e.getVar().get_vector(1), false);
		CQqLnMuRCzn5e.setTimeEvent(1, CQqLnMuRCzn5e.getVar().get_vector(2), 1, false);
		break;
	case 11:
		CQqLnMuRCzn5e.stopTimeEvent(0);
		local CQ6hABUBwEE = CQqLnMuRCzn5e.getCustomAnimation([90,92,88,94][CQsbdOaY9q6EmQ]);
		local CQejcRfA13gYT = CQqLnMuRCzn5e.getVar().get_vector(3) / 100.0;
		CQ6hABUBwEE.setImageRateFromOriginal(CQejcRfA13gYT, CQejcRfA13gYT);
		CQ6hABUBwEE.setAutoLayerWorkAnimationAddSizeRate(CQejcRfA13gYT);
		sq_SetAttackBoundingBoxSizeRate(CQ6hABUBwEE, CQejcRfA13gYT, CQejcRfA13gYT, CQejcRfA13gYT);
		CQqLnMuRCzn5e.setCurrentAnimation(CQ6hABUBwEE);
		sq_SetVelocity(CQqLnMuRCzn5e, 0, 0.0);
		sq_SetCurrentAttackInfoFromCustomIndex(CQqLnMuRCzn5e, [66,68,64,70][CQsbdOaY9q6EmQ]);
		break;
	}
}


function ChangQingATSwordmanFun4MagicSwordShoot(CQPSXXmXgMZ7gk, CQ9ied2etbq, CQtm6nDl5S1Hh)
{
	switch(CQ9ied2etbq)
	{
	case 0:
		CQPSXXmXgMZ7gk.resetHitObjectList();
		sq_SetVelocity(CQPSXXmXgMZ7gk, 0, CQPSXXmXgMZ7gk.getDirection() == 0 ? -800.0:800.0);
		break;
	case 1:
		if(CQPSXXmXgMZ7gk.isMyControlObject())
			CQPSXXmXgMZ7gk.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3MagicSwordShoot(CQBTspW5U9)
{
	if(CQBTspW5U9.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQBTspW5U9);
}


function ChangQingATSwordmanFun6MagicSwordShoot(CQv7TLlaSc9t, CQDVJ73qlPIndj, CQRDmYFjp7k, CQUoJivJNz)
{
	local CQHqmH8oeIbN = CQv7TLlaSc9t.getState();
    switch(CQHqmH8oeIbN)
    {
    case 10:
		sq_SetVelocity(CQv7TLlaSc9t, 0, CQv7TLlaSc9t.getDirection() == 0 ? -55.0:55.0);
		if(!CQDVJ73qlPIndj.isObjectType(17) || CQv7TLlaSc9t.getVar().get_vector(9) == 0) return 0;
		if(!sq_IsFixture(CQDVJ73qlPIndj) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQDVJ73qlPIndj, "character/atswordman/1_swordmaster/magicswordshoot/ap_magicswordshoot.nut"))
			local CQjl15LnJ5VH1e = CNSquirrelAppendage.sq_AppendAppendage(CQDVJ73qlPIndj, CQv7TLlaSc9t, SKILL_MAGICSWORDSHOOT, false, "character/atswordman/1_swordmaster/magicswordshoot/ap_magicswordshoot.nut", true);				 
		break;
    }
	
	sq_sendSetActiveStatusPacket(CQDVJ73qlPIndj, CQv7TLlaSc9t, CQv7TLlaSc9t.getVar().get_vector(4), CQv7TLlaSc9t.getVar().get_vector(6).tofloat(),CQv7TLlaSc9t.getVar().get_vector(5), false, CQv7TLlaSc9t.getVar().get_vector(8), CQv7TLlaSc9t.getVar().get_vector(7));
	return 0;
}
