
function checkExecutableSkill_BuckShot(CQJdJEHHZE)
{
	if (!CQJdJEHHZE) return false;
	local  CQnAdgShZoqiTu = CQJdJEHHZE.sq_GetSkillLoad(SKILL_EVOLVE);
	if(!CQnAdgShZoqiTu) return false;
	local CQB8ZZh1WzQM = CQnAdgShZoqiTu.getRemainLoadNumber();
	local CQv9z8FFLs2KQb = sq_GetSkillLevel(CQJdJEHHZE, SKILL_BUCKSHOT);
	local CQDNLvtbn5i = CQJdJEHHZE.sq_GetLevelData(SKILL_BUCKSHOT, 0, CQv9z8FFLs2KQb);	
	local CQRHQozfATdyz = CQJdJEHHZE.sq_GetLevelData(SKILL_BUCKSHOT, 1, CQv9z8FFLs2KQb);	
	local CQua4J4B6EOmn8 = CQJdJEHHZE.sq_GetIntData(SKILL_BUCKSHOT, 3);				
	local CQMeE6Gyo2T = CQJdJEHHZE.sq_GetIntData(SKILL_BUCKSHOT, 13);				
	if(CQB8ZZh1WzQM < CQDNLvtbn5i*CQua4J4B6EOmn8)
	{
		CQJdJEHHZE.startCantUseSkillWarning();
		if(CQJdJEHHZE.isMessage())
			sq_AddMessage(414);
		return false;
	}
	
	ATSWORDMANBUCKSHOTDAMAGE = {["BuckShotBoss"] = [], ["BuckShotNamed"] = [], ["BuckShotMobs"] = []};	
	local CQncjcucBUH9j = sq_GetIntData(CQJdJEHHZE, SKILL_BUCKSHOT, 1);	
	local CQGfGyd8zo = CQJdJEHHZE.getObjectManager();
	if(!CQGfGyd8zo) return false;
		
	for(local CQh1hGXPHMBK = 0; CQh1hGXPHMBK < CQGfGyd8zo.getCollisionObjectNumber(); CQh1hGXPHMBK++)
	{
		local CQqJG3aedvr = CQGfGyd8zo.getCollisionObject(CQh1hGXPHMBK);
		local CQKsnlUleS5uT = sq_GetDistanceObject(CQJdJEHHZE, CQqJG3aedvr, false);	
		if(CQqJG3aedvr && CQqJG3aedvr.isObjectType(OBJECTTYPE_ACTIVE))
		{
			CQqJG3aedvr = sq_GetCNRDObjectToActiveObject(CQqJG3aedvr);
			if(!CQqJG3aedvr) continue;
			if(CQqJG3aedvr.getTeam() != CQJdJEHHZE.getTeam() && CQKsnlUleS5uT <= CQncjcucBUH9j && CQqJG3aedvr.isInDamagableState(CQJdJEHHZE) && isInFrontObject(CQJdJEHHZE, CQqJG3aedvr))
			{
				if(sq_IsBoss(CQqJG3aedvr))
					ATSWORDMANBUCKSHOTDAMAGE["BuckShotBoss"].push(CQqJG3aedvr);
				else if(sq_IsNamed(CQqJG3aedvr))
					ATSWORDMANBUCKSHOTDAMAGE["BuckShotNamed"].push(CQqJG3aedvr);
				else
					ATSWORDMANBUCKSHOTDAMAGE["BuckShotMobs"].push(CQqJG3aedvr);
			}
		}
	}
	ATSWORDMANBUCKSHOTDAMAGER = [];
	foreach(varname in ["BuckShotBoss", "BuckShotNamed", "BuckShotMobs"])
	{
		local CQTrMWfZ2B = ATSWORDMANBUCKSHOTDAMAGE[varname];
		foreach(damager in CQTrMWfZ2B)
		{
			if(damager)
				ATSWORDMANBUCKSHOTDAMAGER.push(damager);
		}
	}
	
	local CQsYySCavcgl = ATSWORDMANBUCKSHOTDAMAGE["BuckShotBoss"].len() + ATSWORDMANBUCKSHOTDAMAGE["BuckShotNamed"].len() + ATSWORDMANBUCKSHOTDAMAGE["BuckShotMobs"].len();
	if(CQsYySCavcgl < 1)
	{
		CQJdJEHHZE.startCantUseSkillWarning();
		if(CQJdJEHHZE.isMessage())
			sq_AddMessage(414);
		return false;
	}
	
	local CQ6Rd1eqZOSdhR = CQJdJEHHZE.sq_IsUseSkill(SKILL_BUCKSHOT);
	if (CQ6Rd1eqZOSdhR)
	{
		local CQe2Akk4j7x = (CQsYySCavcgl*CQMeE6Gyo2T*CQua4J4B6EOmn8 <= CQB8ZZh1WzQM ? CQsYySCavcgl*CQMeE6Gyo2T:CQB8ZZh1WzQM/CQua4J4B6EOmn8);
		if(CQe2Akk4j7x > CQRHQozfATdyz) CQe2Akk4j7x = CQRHQozfATdyz;
		local CQXKcw1JuzZ34 = CQe2Akk4j7x*CQua4J4B6EOmn8;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQJdJEHHZE, "character/atswordman/2_darktempler/doomsday/ap_doomsday.nut"))
		{
			local CQxIAPDm7s = CNSquirrelAppendage.sq_GetAppendage(CQJdJEHHZE, "character/atswordman/2_darktempler/doomsday/ap_doomsday.nut");
			if(CQxIAPDm7s && !CQxIAPDm7s.getVar().getBool(0))
				CQXKcw1JuzZ34 = 0;
		}
		CQnAdgShZoqiTu.decreaseLoadCount(CQXKcw1JuzZ34);	
		
		CQJdJEHHZE.sq_StartWrite();
		CQJdJEHHZE.sq_WriteDword(SKILL_BUCKSHOT);															
		CQJdJEHHZE.sq_WriteDword(0);																		
		CQJdJEHHZE.sq_WriteDword(CQJdJEHHZE.sq_GetBonusRateWithPassive(SKILL_BUCKSHOT, STATE_BUCKSHOT, 2,1.0));	
		CQJdJEHHZE.sq_WriteDword(sq_GetIntData(CQJdJEHHZE, SKILL_BUCKSHOT, 1));									
		CQJdJEHHZE.sq_WriteDword(CQua4J4B6EOmn8);																
		CQJdJEHHZE.sq_WriteDword(CQDNLvtbn5i);																	
		CQJdJEHHZE.sq_WriteDword(CQRHQozfATdyz);																	
		CQJdJEHHZE.sq_WriteDword(CQMeE6Gyo2T);																
		CQJdJEHHZE.sq_WriteDword(CQe2Akk4j7x);																
		CQJdJEHHZE.sq_SendCreatePassiveObjectPacket(24381, 0, -50, 0, 60);								
		return true;
	}
	return false;
}

function checkCommandEnable_BuckShot(CQPtxBWhq41S)
{
	if (!CQPtxBWhq41S) return false;
	return true;
}


function ChangQingATSwordmanFun1BuckShot(CQ9yXgl1FqyoMf, CQtneqKixE8)
{
	local CQBj6soba2Ic1 = CQtneqKixE8.readDword();
	if(CQBj6soba2Ic1 == 0)
	{
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());	
		
		CQ9yXgl1FqyoMf.setTimeEvent(0, 80, 1000, true);
	}
	else if(CQBj6soba2Ic1 == 1)
	{
		local CQv5aCvffn = sq_GetCustomAttackInfo(CQ9yXgl1FqyoMf, 99);
		sq_SetCurrentAttackBonusRate(CQv5aCvffn, CQtneqKixE8.readDword());
		sq_SetCurrentAttackInfo(CQ9yXgl1FqyoMf, CQv5aCvffn);
		
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());		
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());		
		CQ9yXgl1FqyoMf.getVar().push_vector(CQtneqKixE8.readDword());		
		CQ9yXgl1FqyoMf.getVar("angle").setFloat(0, CQtneqKixE8.readFloat());	
		
		if(CQ9yXgl1FqyoMf.isMyControlObject())
			CQ9yXgl1FqyoMf.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}


function ChangQingATSwordmanFun2BuckShot(CQDXkf8SroG3, CQRAJnLtKMvXVB, CQiukEpcbvV)
{
	switch(CQRAJnLtKMvXVB)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQDXkf8SroG3, 197);
	
		local CQ1UJZgCPAeoD = sq_GetObject(CQDXkf8SroG3, CQDXkf8SroG3.getVar().get_vector(0), CQDXkf8SroG3.getVar().get_vector(1));
		CQ1UJZgCPAeoD = sq_GetCNRDObjectToCollisionObject(CQ1UJZgCPAeoD);
		if(!CQ1UJZgCPAeoD){
			if(CQDXkf8SroG3.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQDXkf8SroG3);
			return;
		}
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getXPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getYPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getZPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getXPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getYPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getZPos() + (CQ1UJZgCPAeoD.getCurrentAnimation() ? sq_GetObjectHeight(CQ1UJZgCPAeoD)/2:20));
		break;
	case 11:
		sq_SetVelocity(CQDXkf8SroG3, 0, 0.0);
		sq_SetVelocity(CQDXkf8SroG3, 1, 0.0);
		setCurrentAnimationFromCutomIndex(CQDXkf8SroG3, 197);
		sq_Rewind(CQDXkf8SroG3.getCurrentAnimation());
		CQDXkf8SroG3.setTimeEvent(1, 1, 999, false);
		local CQ1UJZgCPAeoD = sq_GetObject(CQDXkf8SroG3, CQDXkf8SroG3.getVar().get_vector(0), CQDXkf8SroG3.getVar().get_vector(1));
		CQ1UJZgCPAeoD = sq_GetCNRDObjectToCollisionObject(CQ1UJZgCPAeoD);
		if(!CQ1UJZgCPAeoD){
			if(CQDXkf8SroG3.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQDXkf8SroG3);
			return;
		}
		CQDXkf8SroG3.getVar("pos").clear_vector();
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getXPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getYPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQDXkf8SroG3.getZPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getXPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getYPos());
		CQDXkf8SroG3.getVar("pos").push_vector(CQ1UJZgCPAeoD.getZPos() + (CQ1UJZgCPAeoD.getCurrentAnimation() ? sq_GetObjectHeight(CQ1UJZgCPAeoD)/2:20));
		break;
	case 12:	
		sq_SetVelocity(CQDXkf8SroG3, 0, 0.0);
		sq_SetVelocity(CQDXkf8SroG3, 1, 0.0);
		CQDXkf8SroG3.stopTimeEvent(1);
		setCurrentAnimationFromCutomIndex(CQDXkf8SroG3, 200);
		
		local CQ1UJZgCPAeoD = sq_GetObject(CQDXkf8SroG3, CQDXkf8SroG3.getVar().get_vector(0), CQDXkf8SroG3.getVar().get_vector(1));
		CQ1UJZgCPAeoD = sq_GetCNRDObjectToCollisionObject(CQ1UJZgCPAeoD);
		if(!CQ1UJZgCPAeoD){
			if(CQDXkf8SroG3.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQDXkf8SroG3);
			return;
		}
		if(CQ1UJZgCPAeoD.isInDamagableState(CQDXkf8SroG3))
			sq_SendHitObjectPacket(CQDXkf8SroG3, CQ1UJZgCPAeoD, 0, 0, CQ1UJZgCPAeoD.getCurrentAnimation() ? sq_GetObjectHeight(CQ1UJZgCPAeoD)/2:20);
		break;
	}
}



function ChangQingATSwordmanFun4BuckShot(CQPWU7HKO, CQQjUxSIRCN, CQNef2TZA)
{
	switch(CQQjUxSIRCN)
	{
	case 0:
		if(!CQPWU7HKO.isMyControlObject()) break;
		local CQWTeihT = CQPWU7HKO.getVar().get_vector(6);		
		
		local CQ6E4la5noX = CQPWU7HKO.getTopCharacter();
		CQ6E4la5noX = sq_GetCNRDObjectToCharacter(CQ6E4la5noX);
		local CQeeprja = CQPWU7HKO.getObjectManager();
		if(!CQeeprja || !CQ6E4la5noX) break;
		local CQZchSMq5v = sq_GetIntData(CQ6E4la5noX, SKILL_BUCKSHOT, 1);
		for(local CQzfG1Ajiui = 0; CQzfG1Ajiui < CQeeprja.getCollisionObjectNumber(); CQzfG1Ajiui++)
		{
			local CQO1njeH = CQeeprja.getCollisionObject(CQzfG1Ajiui);
			local CQ8JMwToQc = sq_GetDistanceObject(CQ6E4la5noX, CQO1njeH, false);	
			if(CQO1njeH && CQO1njeH.isObjectType(OBJECTTYPE_ACTIVE))
			{
				CQO1njeH = sq_GetCNRDObjectToActiveObject(CQO1njeH);
				if(!CQO1njeH) continue;
				if(CQO1njeH.getTeam() != CQ6E4la5noX.getTeam() && CQ8JMwToQc <= CQZchSMq5v && CQO1njeH.isInDamagableState(CQ6E4la5noX) && isInFrontObject(CQ6E4la5noX, CQO1njeH))
				{
					
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(CQzfG1Ajiui);
					sq_BinaryWriteDword(CQNef2TZA);
					sq_BinaryWriteDword(sq_GetGroup(CQO1njeH));
					sq_BinaryWriteDword(sq_GetUniqueId(CQO1njeH));
					sq_BinaryWriteBool(CQNef2TZA == 1);
					sq_SendChangeSkillEffectPacket(CQPWU7HKO, SKILL_BUCKSHOT);
				}
			}
		}
		break;
	case 1:
		
		break;
	}
	return false;
}


function ChangQingATSwordmanFun8BuckShot(CQrBV3HmYEtru, CQCFWlugL2, CQcG7WYGhnaj)
{
	if(CQCFWlugL2 != SKILL_BUCKSHOT) return;
	local CQAEISCiyFj6rR = CQcG7WYGhnaj.readDword();
	local CQdwl1sb6MF = CQcG7WYGhnaj.readDword();
	local CQyxLjmNmvYGt = sq_GetObject(CQrBV3HmYEtru, CQcG7WYGhnaj.readDword(), CQcG7WYGhnaj.readDword());
	CQyxLjmNmvYGt = sq_GetCNRDObjectToCollisionObject(CQyxLjmNmvYGt);
	if(!CQyxLjmNmvYGt) return;
	
	local CQNdTaRSBA = [ [15, 20], [-15, -20], [10, 15], [-10, -15], [5, 10], [-5, -10], [0, 5], [0, -5] ];
	local CQbMKXVtz9Qr = CQNdTaRSBA[CQdwl1sb6MF%CQNdTaRSBA.len()];
	local CQFHq9I9Ec3bwN = sq_getRandom(CQbMKXVtz9Qr[0], CQbMKXVtz9Qr[1]); 
	local CQga3bTCfOi = sq_AddDrawOnlyAniFromParent(CQrBV3HmYEtru, "passiveobject/changqing_751675335_new/atswordman/animation/atbuckshot/buckshot_bulletshooter.ani", 0, 0, 0);
	CQga3bTCfOi.setCustomRotate(true, sq_ToRadian(180.0+CQFHq9I9Ec3bwN.tofloat()));
	if(CQrBV3HmYEtru.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_BUCKSHOT);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(CQrBV3HmYEtru.getVar().get_vector(0));	
		sq_BinaryWriteDword(sq_GetGroup(CQyxLjmNmvYGt));			
		sq_BinaryWriteDword(sq_GetUniqueId(CQyxLjmNmvYGt));		
		sq_BinaryWriteDword(CQdwl1sb6MF);							
		sq_BinaryWriteFloat(CQFHq9I9Ec3bwN.tofloat());				
		sq_SendCreatePassiveObjectPacket(CQrBV3HmYEtru, 24381, 0, 0, 0, 0, CQrBV3HmYEtru.getDirection());
		
		CQrBV3HmYEtru.getVar().set_vector(6, CQrBV3HmYEtru.getVar().get_vector(6) - 1);
		if(CQrBV3HmYEtru.getVar().get_vector(6) <= 0)
			sq_SendDestroyPacketPassiveObject(CQrBV3HmYEtru);
	}
	
	if(!CQcG7WYGhnaj.readBool()) return;
	sq_AddDrawOnlyAniFromParent(CQyxLjmNmvYGt, "passiveobject/changqing_751675335_new/atswordman/animation/atbuckshot/buckshottarget_eff_b.ani", 0, 0, CQyxLjmNmvYGt.getCurrentAnimation() ? sq_GetObjectHeight(CQyxLjmNmvYGt)/2:20);
	
}



function ChangQingATSwordmanFun3BuckShot(CQoepp2We6d6x)
{
	if(CQoepp2We6d6x.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQoepp2We6d6x);
}


function ChangQingATSwordmanFun7BuckShot(CQ2YgKFzJz)
{
	if(!CQ2YgKFzJz) return;
	local CQmRF7t6vslG = CQ2YgKFzJz.getState();
	switch(CQmRF7t6vslG)
	{
	case 10:
		local CQr4z2nGavSK3N = sq_GetObject(CQ2YgKFzJz, CQ2YgKFzJz.getVar().get_vector(0), CQ2YgKFzJz.getVar().get_vector(1));
		CQr4z2nGavSK3N = sq_GetCNRDObjectToCollisionObject(CQr4z2nGavSK3N);
		if(!CQr4z2nGavSK3N){
			if(CQ2YgKFzJz.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQ2YgKFzJz);
			break;
		}
		local CQH2bczIO4JJk = CQ2YgKFzJz.getCurrentAnimation().getCurrentTime();
		local CQ4KFu4Q4mnO = 300;
		local CQQIbHpkuEByTf = (CQ2YgKFzJz.getVar().get_vector(2)%2 == 0 ? -1:1);		
		
		local CQLWB4bKC2r = 100 + CQ2YgKFzJz.getVar().get_vector(2)*20;	
		calculatePositionObject(CQ2YgKFzJz, CQLWB4bKC2r, CQH2bczIO4JJk, CQ4KFu4Q4mnO, CQQIbHpkuEByTf);
		sq_AddDrawOnlyAniFromParent(CQ2YgKFzJz, "passiveobject/changqing_751675335_new/atswordman/animation/atbuckshot/buckshot_laser_00.ani", 0, 0, 0).getCurrentAnimation().setLoop(false);
		
		if(CQH2bczIO4JJk > CQ4KFu4Q4mnO && CQ2YgKFzJz.isMyControlObject())
			CQ2YgKFzJz.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 11:
		local CQH2bczIO4JJk = CQ2YgKFzJz.getCurrentAnimation().getCurrentTime();
		local CQ4KFu4Q4mnO = 300;
		local CQQIbHpkuEByTf = (CQ2YgKFzJz.getVar().get_vector(2)%2 == 0 ? -1:1);		
		
		local CQr4z2nGavSK3N = sq_GetObject(CQ2YgKFzJz, CQ2YgKFzJz.getVar().get_vector(0), CQ2YgKFzJz.getVar().get_vector(1));
		CQr4z2nGavSK3N = sq_GetCNRDObjectToCollisionObject(CQr4z2nGavSK3N);
		if(!CQr4z2nGavSK3N){
			if(CQ2YgKFzJz.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQ2YgKFzJz);
			break;
		}
		sq_AddDrawOnlyAniFromParent(CQ2YgKFzJz, "passiveobject/changqing_751675335_new/atswordman/animation/atbuckshot/buckshot_laser_00.ani", 0, 0, 0).getCurrentAnimation().setLoop(false);
		
		sq_setCurrentAxisPos(CQ2YgKFzJz, 0, sq_GetUniformVelocity(CQ2YgKFzJz.getVar("pos").get_vector(0), CQ2YgKFzJz.getVar("pos").get_vector(3), CQH2bczIO4JJk, CQ4KFu4Q4mnO));
		sq_setCurrentAxisPos(CQ2YgKFzJz, 1, sq_GetUniformVelocity(CQ2YgKFzJz.getVar("pos").get_vector(1), CQ2YgKFzJz.getVar("pos").get_vector(4), CQH2bczIO4JJk, CQ4KFu4Q4mnO));
		sq_setCurrentAxisPos(CQ2YgKFzJz, 2, sq_GetUniformVelocity(CQ2YgKFzJz.getVar("pos").get_vector(2), CQ2YgKFzJz.getVar("pos").get_vector(5), CQH2bczIO4JJk, CQ4KFu4Q4mnO));
		
		CQ2YgKFzJz.getVar("pos").set_vector(3, CQr4z2nGavSK3N.getXPos());
		CQ2YgKFzJz.getVar("pos").set_vector(4, CQr4z2nGavSK3N.getYPos());
		if(CQH2bczIO4JJk > CQ4KFu4Q4mnO && CQ2YgKFzJz.isMyControlObject())
			CQ2YgKFzJz.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	
	if(sq_GetObjectTime(CQ2YgKFzJz) > 2000 && CQ2YgKFzJz.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ2YgKFzJz);
}

 