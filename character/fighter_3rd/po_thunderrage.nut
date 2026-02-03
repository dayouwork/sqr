
// setCustomData
function setCustomData_po_thunderrage(obj, receiveData)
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 2, level);//?????????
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 0, level);//????????????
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_dellalionofpredation, 1, level);//???????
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 0, level);//????????X4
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 1, level);//????????X5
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 4, level);//??????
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 2, level);//????????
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
		local attackBonusRate = sq_GetLevelData(chr, SKILL_exticion, 3, level);//????????15??
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

}

	if (id == 15)
	{

		local ani = obj.getCustomAnimation(5);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 2);
		local level = sq_GetSkillLevel(chr, SKILL_jackohalloween);
		local attackPower = sq_GetLevelData(chr, SKILL_jackohalloween, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 16)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 0, level);//?????
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 17)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 2, level);//??????
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 18)
	{

		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		local level = sq_GetSkillLevel(chr, SKILL_arsmagna);
		local attackPower = sq_GetLevelData(chr, SKILL_arsmagna, 3, level);//??????
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 19)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 5);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 0, level);//???5????
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 20)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		obj.setTimeEvent(1000,delay / hitr,hitr,true);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 1, level);//??5????
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 21)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 22)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 3, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 23)
	{

		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		local level = sq_GetSkillLevel(chr, SKILL_doublelightningdragon);
		local attackPower = sq_GetLevelData(chr, SKILL_doublelightningdragon, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 24)
	{

		local ani = obj.getCustomAnimation(9);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 6);
		local level = sq_GetSkillLevel(chr, SKILL_skythunderstep);
		local attackPower = sq_GetLevelData(chr, SKILL_skythunderstep, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}

	if (id == 25)
	{

		local ani = obj.getCustomAnimation(10);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 7);
		local level = sq_GetSkillLevel(chr, SKILL_chainawakeningskill);
		local attackPower = sq_GetLevelData(chr, SKILL_chainawakeningskill, 0, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}


	if (id == 27)
	{

		local ani = obj.getCustomAnimation(12);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 9);
		local level = sq_GetSkillLevel(chr, SKILL_lightningshift);
		local attackPower = sq_GetLevelData(chr, SKILL_lightningshift, 8, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}
	if (id == 28)
	{

		local ani = obj.getCustomAnimation(12);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 9);
		local level = sq_GetSkillLevel(chr, SKILL_lightningshift);
		local attackPower = sq_GetLevelData(chr, SKILL_lightningshift, 15, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

}

	if (id == 29)
	{

		local ani = obj.getCustomAnimation(13);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		local level = sq_GetSkillLevel(chr, SKILL_snakechaos);
		local attackPower = sq_GetLevelData(chr, SKILL_snakechaos, 15, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????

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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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

		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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

		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??????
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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??



}
	if (id == 38)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 1, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 39)
	{

		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 2, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}
	if (id == 40)
	{


		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_finaleofthequeen);
		local attackPower = sq_GetLevelData(chr, SKILL_finaleofthequeen, 3, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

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
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}
	if (id == 42)
	{

		local ani = obj.getCustomAnimation(19);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}
	if (id == 43)
	{

		local ani = obj.getCustomAnimation(20);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}

	if (id == 44)
	{

		local ani = obj.getCustomAnimation(21);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 4, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}
	if (id == 45)
	{

		local ani = obj.getCustomAnimation(22);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		local level = sq_GetSkillLevel(chr, SKILL_shiningwingsflap);
		local attackPower = sq_GetLevelData(chr, SKILL_shiningwingsflap, 5, level);//
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackPower);//??

}
}


function onTimeEvent_po_thunderrage(obj, timeEventIndex, timeEventCount)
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

}

function onEndCurrentAni_po_thunderrage(obj)
{
	if(!obj)
		return;
		
	if(obj.isMyControlObject())
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
}



