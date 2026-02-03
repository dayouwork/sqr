function onAttack_po_mage_obj(obj, damager, boundingBox, isStuck)
{
	if (!obj) return 0;
	local id = obj.getVar("id").get_vector(0);
	local Chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());

	if (id == 50)//ü³Øþâëß¯
	{
		if(!sq_IsFixture(damager)) {
			CreateVanishingillusion_Hit(obj, damager, 100, 0, 0, 0);
		}
	}



}
// setCustomData
function setCustomData_po_mage_obj(obj, receiveData)
{
	if(!obj)
		return;

	local id = receiveData.readDword();
	local hit = receiveData.readDword();
	local chr = obj.getTopCharacter();
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	obj.getVar("hit").clear_vector();
	obj.getVar("hit").push_vector(hit);
	local id = obj.getVar("id").get_vector(0);
	local hitr = obj.getVar("hit").get_vector(0);
	if (id == 50)//ü³Øþâëß¯
	{
		local attackBonusRate = receiveData.readDword();
		//local ani = sq_CreateAnimation("" , "passiveobject/2nd_skill/thief/animation/distribution/distribution_attackc_movehit.ani");
		local ani = sq_CreateAnimation("" , "character/thief/effect/animation/vanishingillusion/hitend/hitendslash_00.ani");
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
	}

	if (id == 1)
	{
		local level = sq_GetSkillLevel(chr, SKILL_thunderrage);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_thunderrage, 0, level);


		local ani = obj.getCustomAnimation(0);
		local delay = ani.getDelaySum(false);
		local attackInfo = sq_GetCurrentAttackInfo(obj);
		obj.setTimeEvent(500,delay / hitr,hitr,true);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
	}
	if (id == 2)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_cosmiccalamity);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_cosmiccalamity, 0, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 3)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(999,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_cosmiccalamity);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_cosmiccalamity, 1, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 4)
	{

		local ani = obj.getCustomAnimation(2);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_highestecheverra);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_highestecheverra, 1, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);
	}
	if (id == 5)
	{

		local ani = obj.getCustomAnimation(4);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_highestecheverra);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_highestecheverra, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 6)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_dellalionofpredation);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 2, level);//ï¿??ï¿??ï¿??ß¿ï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 7)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_dellalionofpredation);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 0, level);//ï¿??ï¿??ï¿??Ô¦ï¿??Ìªï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 8)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_dellalionofpredation);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 1, level);//??ï¿??Ìªï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 9)
	{

		local ani = obj.getCustomAnimation(4);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_layofprimitive);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_layofprimitive, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 10)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_exticion);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 0, level);//ï¿??Ìªï¿??Ìªï¿??X4
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 11)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_exticion);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 1, level);//Þ«ï¿??ï¿??Ìªï¿??X5
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 12)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_exticion);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 4, level);//Õªï¿??ï¿??ï¿?
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 13)
	{

		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_exticion);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 2, level);//ï¿??ï¿??ï¿??ï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

	}
	if (id == 14)
	{
		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local level = sq_GetSkillLevel(chr, SKILL_exticion);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 3, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
	}
	if (id == 15)
	{
		/* 
		local ani = obj.getCustomAnimation(5);
		ani.setFrameDelay(1,6000,true);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		print("delay = " + delay)
		 */
		local attackInfo = sq_GetCustomAttackInfo(obj, 2);
		local level = sq_GetSkillLevel(chr, SKILL_jackohalloween);
		local attackBonusRate = sq_GetLevelData(chr, SKILL_jackohalloween, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);
		
		obj.setMapFollowParent(chr);//
		obj.setMapFollowType(0);
		
		local objX = obj.getXPos();
		local objY = obj.getYPos();
		local ChrX = chr.getXPos();
		local ChrY = chr.getYPos();
		obj.getVar("ChrPos").clear_vector();
		obj.getVar("ChrPos").push_vector(ChrX);
		obj.getVar("ChrPos").push_vector(ChrY);
		obj.getVar("ChrPos").push_vector(chr.getDirection());
		obj.getVar("Time").clear_vector();
		obj.getVar("Time").push_vector(0);	//å½?????
		
		if(obj.isMyControlObject())
			obj.addSetStatePacket(9, null, STATE_PRIORITY_AUTO, false, "");
	}

	if (id == 16)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 0, level);//ï¿??ß¿ï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}

	if (id == 17)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 2, level);//ï¿??Õªß¿ï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}

	if (id == 18)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 3, level);//ï¿??Õªß¿ï¿??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}

	if (id == 19)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 5);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 0, level);//ï¿??×£5ï¿???ï¿?
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 20)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 1, level);//ï¿??5ï¿???ï¿?
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 21)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 22)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 3, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 23)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 24)
	{

		local ani = obj.getCustomAnimation(9);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 6);
		local level = sq_GetSkillLevel(chr, SKILL_skythunderstep);
		local attackPower = sq_GetLevelData(chr, SKILL_skythunderstep, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}

	if (id == 25)
	{

		local ani = obj.getCustomAnimation(10);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 7);
		local level = sq_GetSkillLevel(chr, SKILL_chainawakeningskill);
		local attackPower = sq_GetLevelData(chr, SKILL_chainawakeningskill, 0, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 26)
	{

		local ani = obj.getCustomAnimation(11);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 8);
		local level = sq_GetSkillLevel(chr, SKILL_chainawakeningskill);
		local attackPower = sq_GetLevelData(chr, SKILL_chainawakeningskill, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}


	if (id == 27)
	{

		local ani = obj.getCustomAnimation(12);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 9);
		local level = sq_GetSkillLevel(chr, SKILL_lightningshift);
		local attackPower = sq_GetLevelData(chr, SKILL_lightningshift, 8, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 28)
	{

		local ani = obj.getCustomAnimation(12);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 9);
		local level = sq_GetSkillLevel(chr, SKILL_lightningshift);
		local attackPower = sq_GetLevelData(chr, SKILL_lightningshift, 15, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}

	if (id == 29)
	{

		local ani = obj.getCustomAnimation(13);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
		local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 15, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??

	}
	if (id == 30)
	{

		local ani = obj.getCustomAnimation(14);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 11);
		local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
		local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 0, level);//
		local POISONjilv = sq_GetLevelData(chr, SKILL_snakechaos, 2, level);//
		local POISONtime = sq_GetLevelData(chr, SKILL_snakechaos, 1, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);


	}

	if (id == 31)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(chr, "character/fighter_3rd/snakechaos/ap_snakechaos.nut"))
		{
			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 4, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_snakechaos, 2, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_snakechaos, 1, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_snakechaos, 11, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);

			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);
		}
		else
		{
			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 4, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		}
	}

	if (id == 32)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(chr, "character/fighter_3rd/snakechaos/ap_snakechaos.nut"))
		{

			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 4, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_snakechaos, 2, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_snakechaos, 1, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_snakechaos, 12, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);
		}
		else
		{
			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 5, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		}
	}
	if (id == 33)
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(chr, "character/fighter_3rd/snakechaos/ap_snakechaos.nut"))
		{

			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local delay = ani.getDelaySum(false);
			obj.setTimeEvent(1000,delay / hitr,hitr,true);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 4, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_snakechaos, 2, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_snakechaos, 1, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_snakechaos, 13, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);

			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);

		}
		else
		{
			local ani = obj.getCustomAnimation(15);
			obj.setCurrentAnimation(ani);
			local delay = ani.getDelaySum(false);
			obj.setTimeEvent(1000,delay / hitr,hitr,true);
			local attackInfo = sq_GetCustomAttackInfo(obj, 12);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 7, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		}

	}
	if (id == 34)
	{

		if(CNSquirrelAppendage.sq_IsAppendAppendage(chr, "character/fighter_3rd/snakechaos/ap_snakechaos.nut"))
		{
			local ani = obj.getCustomAnimation(14);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 11);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 4, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_snakechaos, 2, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_snakechaos, 1, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_snakechaos, 14, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);

		}
		else
		{
			local ani = obj.getCustomAnimation(15);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 12);
			local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
			local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 10, level);//
			local pAttack = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		}

	}

	if (id == 35)
	{

		if(CNSquirrelAppendage.sq_IsAppendAppendage(chr, "character/fighter_3rd/snakechaos/ap_snakechaos.nut"))
		{
			local ani = obj.getCustomAnimation(17);
			obj.setCurrentAnimation(ani);
			local delay = ani.getDelaySum(false);
			obj.setTimeEvent(1000,delay / hitr,hitr,true);
			local attackInfo = sq_GetCustomAttackInfo(obj, 14);
			local level = sq_GetSkillLevel(chr, SKILL_painkiller);
			local attackPower = sq_GetLevelData(chr, SKILL_painkiller, 2, level);
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_painkiller, 6, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_painkiller, 7, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_painkiller, 16, level);//
			local BURNattackPower = sq_GetLevelData(chr, SKILL_painkiller, 8, level);//
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);
		}
		else
		{
			local ani = obj.getCustomAnimation(17);
			obj.setCurrentAnimation(ani);
			local delay = ani.getDelaySum(false);
			obj.setTimeEvent(1000,delay / hitr,hitr,true);
			local attackInfo = sq_GetCustomAttackInfo(obj, 14);
			local level = sq_GetSkillLevel(chr, SKILL_painkiller);
			local attackPower = sq_GetLevelData(chr, SKILL_painkiller, 2, level);
			local pAttack = sq_GetCurrentAttackInfo(obj);
			local POISONjilv = sq_GetLevelData(chr, SKILL_painkiller, 6, level);//
			local POISONtime = sq_GetLevelData(chr, SKILL_painkiller, 7, level);//
			local POISONattackPower = sq_GetLevelData(chr, SKILL_painkiller, 5, level);//
			local BURNattackPower = sq_GetLevelData(chr, SKILL_painkiller, 8, level);//
			sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_POISON,POISONjilv.tointeger(),10000,POISONtime,POISONattackPower, 0);
			sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_BURN,POISONjilv.tointeger(),10000,POISONtime,BURNattackPower, 0);
		}

	}


	if (id == 36)
	{

		local ani = obj.getCustomAnimation(13);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
		local attackPower = sq_GetLevelData(chr, SKILL_painkiller, 1, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		local POISONjilv = sq_GetLevelData(chr, SKILL_painkiller, 6, level);//
		local POISONtime = sq_GetLevelData(chr, SKILL_painkiller, 7, level);//
		local BLEEDINGackPower = sq_GetLevelData(chr, SKILL_painkiller, 11, level);//
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//ï¿??ï¿??ï¿??
		sq_SetChangeStatusIntoAttackInfoWithEtc(pAttack, 0, ACTIVESTATUS_BLEEDING,POISONjilv.tointeger(),10000,POISONtime,BLEEDINGackPower, 0);


	}

	if (id == 37)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 0, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿



	}
	if (id == 38)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 1, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}

	if (id == 39)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
	if (id == 40)
	{


		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 3, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
	if (id == 41)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
	if (id == 42)
	{

		local ani = obj.getCustomAnimation(19);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
	if (id == 43)
	{

		local ani = obj.getCustomAnimation(20);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}

	if (id == 44)
	{

		local ani = obj.getCustomAnimation(21);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
	if (id == 45)
	{

		local ani = obj.getCustomAnimation(22);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 5, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//Í³ß¿

	}
}


function onTimeEvent_po_mage_obj(obj, timeEventIndex, timeEventCount)
{
	if(timeEventIndex==500)
	{
		obj.resetHitObjectList();
	}

	if(timeEventIndex==999)
	{

		obj.resetHitObjectList();

	}

	if(timeEventIndex==1000)
	{
		obj.resetHitObjectList();
	}
	
	if(timeEventIndex==10)
	{
		local chr = obj.getTopCharacter();
		
		local Xpos = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 280);
		local path = "character/mage/effect/animation/jackohalloween/jackohalloweenlavafloorbottom_lavafloor.ani";
		CreateAniRate(obj,path,2,Xpos,obj.getYPos(),0,false,false);
		local path1 = "character/mage/effect/animation/jackohalloween/jackohalloweenlavafloortop_circle.ani";
		CreateAniRate(obj,path1,1,Xpos,obj.getYPos(),0,false,false);
	}
	else if(timeEventIndex==11)
	{
		obj.stopTimeEvent(10);
		obj.stopTimeEvent(12);
		obj.stopTimeEvent(1000);
		if(obj.isMyControlObject())
			obj.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(timeEventIndex==12)
	{
		local chr = obj.getTopCharacter();
		
		local objX = obj.getXPos();
		local objY = obj.getYPos();
		local ChrX = chr.getXPos();
		local ChrY = chr.getYPos();
		if(objX != ChrX || objY != ChrY)
		{
			obj.getVar("Time").setBool(0,true);
			obj.getVar("Time").set_vector(0,sq_GetObjectTime(obj));
			obj.getVar("ChrPos").clear_vector();
			obj.getVar("ChrPos").push_vector(ChrX);
			obj.getVar("ChrPos").push_vector(ChrY);
			obj.getVar("ChrPos").push_vector(chr.getDirection());
			obj.getVar("ChrPos").push_vector(objX);
			obj.getVar("ChrPos").push_vector(objY);
		}
		
	}
}

function procAppend_po_mage_obj(obj)
{
	if(!obj) return;
	local id = obj.getVar("id").get_vector(0);
	if(id == 15 && obj.getState() == 10)
	{
		local chr = obj.getTopCharacter();
		if(obj.getVar("Time").getBool(0))
		{
			local ChangeTime = obj.getVar("Time").get_vector(0);
			local pMoveTime = sq_GetObjectTime(obj) - ChangeTime;
			local CelX = sq_GetUniformVelocity(obj.getVar("ChrPos").get_vector(3) , chr.getXPos(), pMoveTime,2000);
			local CelY = sq_GetUniformVelocity(obj.getVar("ChrPos").get_vector(4) , chr.getYPos(), pMoveTime,2000);
			sq_setCurrentAxisPos(obj, 0, CelX);
			sq_setCurrentAxisPos(obj, 1, CelY);
			if(obj.getDirection() != chr.getDirection())
				obj.setDirection(chr.getDirection());
		}
	}
	
	return;
}

function onEndCurrentAni_po_mage_obj(obj)
{
	if(!obj)
		return;
	local state = obj.getState();
	local id = obj.getVar("id").get_vector(0);
	if(id == 15)
	{
		switch(state)
		{
		case 9://
		case 11://
			if(obj.isMyControlObject())
				obj.addSetStatePacket(state + 1, null, STATE_PRIORITY_AUTO, false, "");
			break;
		case 12://
			if(obj.isMyControlObject())
				sq_SendDestroyPacketPassiveObject(obj);
			break;
		}
		
	}
	else
	{
		if(obj.isMyControlObject())
		{
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}

}



function setState_po_mage_obj(obj, state, datas)
{
	if(!obj) return;

	local id = obj.getVar("id").get_vector(0);
	local hitr = obj.getVar("hit").get_vector(0);
	switch(id)
	{
	case 15://
		switch(state)
		{
		case 9://
			local path1 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenstart_12.ani";
			local Ani = sq_CreateAnimation("",path1);
			obj.setCurrentAnimation(Ani);
			break;
		case 10://Loop
			local path1 = "passiveobject/character/mage1/animation/jackohalloween/magma/jackohalloweenlava_loop.ani";	//???loop
			local Ani = sq_CreateAnimation("",path1);
			local dodge = sq_CreateAnimation("passiveobject/character/mage1/animation/jackohalloween/","jackohalloweenlavaspitloop_00.ani");
			dodge.setLoop(true);
			Ani.addLayerAnimation(1, dodge, true);
			obj.setCurrentAnimation(Ani);
			obj.setTimeEvent(10,200,0,true);
			obj.setTimeEvent(1000,150,0,true);//rest
			obj.setTimeEvent(12,950,0,true);//rest
			obj.setTimeEvent(11,150*hitr + 200,1,false);//stop
			//obj.sq_PlaySound("JACKOHALLOWEEN_FIRE_LOOP");
			obj.playSound("JACKOHALLOWEEN_FIRE_LOOP", 1001, 0, 0,0);
			break;
		case 11://
			obj.stopSound(1001);
			local path1 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenlavaspitend_jackohollween.ani";
			local Ani = sq_CreateAnimation("",path1);
			obj.setCurrentAnimation(Ani);
			break;
		case 12://
			local path1 = "passiveobject/character/mage1/animation/jackohalloween/magma/jackohalloweenlava_end2.ani";
			local Ani = sq_CreateAnimation("",path1);
			obj.setCurrentAnimation(Ani);
			break;
		}
		break;
	}
	return;
}
