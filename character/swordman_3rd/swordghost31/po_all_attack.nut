State_0 <- 100
State_1 <- 101
State_2 <- 102
State_3 <- 103
State_4 <- 104
State_5 <- 105

function setCustomData_po_all_attack(obj, receiveData)
{
	if(!obj)
		return;


	local id = receiveData.readDword();
	local time = receiveData.readWord();		//
	local ATTK = receiveData.readWord();		//
	local chr = obj.getTopCharacter();

	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);


	//local IntData0 = sq_GetIntData(obj, SKILL_DF_02, 0, level);
	//local LevelData0 = sq_GetLevelData(obj, SKILL_DF_02, 0, level);



	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if (id == 0)
	{
		print(" Dunqi:" + id);
		local ani = obj.getCustomAnimation(0);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_31);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_31, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 1)
	{
		print(" jvjian:" + id);
		local ani = obj.getCustomAnimation(1);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 1);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_31);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_31, 1, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 2)
	{

		sq_SetPause(obj, PAUSETYPE_OBJECT, time);		//?��
		print(" taidao:" + time);

		local ani = obj.getCustomAnimation(2);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 2);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_31);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_31, 2, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 3)
	{
		print(" duanjian:" + id);
		local ani = obj.getCustomAnimation(3);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 3);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_31);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_31, 3, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 4)
	{
		print(" guangjian:" + id);
		local ani = obj.getCustomAnimation(4);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 4);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_31);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_31, 4, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 5)
	{
		print(" id:" + id);
		obj.setTimeEvent(0, 100, 12,true);

		local ani = obj.getCustomAnimation(5);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 5);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_32);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_32, 1, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
			local level = sq_GetSkillLevel(pChrOBJ, 28);
			local size = pChrOBJ.sq_GetIntData(28, 6);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);

	}
	if (id == 6)
	{
		print(" id:" + id);
		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);
	}
	if (id == 7)
	{
		print("ATT01:");
		local ani = obj.getCustomAnimation(7);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 7);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_33);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_33, 0, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 8)
	{
		print("ATT02:");
		local ani = obj.getCustomAnimation(8);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 8);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_33);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_33, 4, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 9)
	{
		print("ATT03:");
		local ani = obj.getCustomAnimation(9);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 9);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_33);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_33, 1, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 10)
	{
		print("ATT04:");
		local ani = obj.getCustomAnimation(10);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 10);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_33);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_33, 2, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 11)
	{
		print("ATT05:");
		local ani = obj.getCustomAnimation(11);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 11);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_33);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_33, 3, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 12)
	{
		print("1222:");
		local ani = obj.getCustomAnimation(12);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 12);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_34);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_34, 2, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 13)
	{
		print("1333:");
		local ani = obj.getCustomAnimation(13);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 13);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_34);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_34, 4, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 14)
	{
		print("1444:");
		local ani = obj.getCustomAnimation(14);
		obj.setCurrentAnimation(ani);


		local attackInfo = sq_GetCustomAttackInfo(obj, 14);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_34);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_34, 3, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 15)
	{
		local ani = obj.getCustomAnimation(15);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 15);
		local atk = sq_GetCurrentAttackInfo(obj);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_35);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_35, 0, level);
		print("SwordShockWave" + LevelData0);
		sq_SetCurrentAttackPower(atk, LevelData0 * 10);
	}
	if (id == 16)
	{
		local ani = obj.getCustomAnimation(16);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 16);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_35);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_35, 1, level);
		print("SwordThunder" + LevelData0);
		sq_SetCurrentAttackPower(atk, LevelData0 * 10);
	}
	if (id == 17)
	{
		local ani = obj.getCustomAnimation(17);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 17);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_35);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_35, 2, level);
		print("LightningThunder" + LevelData0);
		sq_SetCurrentAttackPower(atk, LevelData0 * 10);
	}
	if (id == 18)
	{
		local ani = obj.getCustomAnimation(18);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 18);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_35);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_35, 3, level);
		print("LightningExplosion" + LevelData0);
		sq_SetCurrentAttackPower(atk, LevelData0 * 10);

	}
	if (id == 19)
	{
		local ani = obj.getCustomAnimation(19);
		obj.setCurrentAnimation(ani);
		local size = 100;
		locakonhit(obj, "passiveobject/new_skill/3rd/animation/explosionofpath/endbottom_05.ani", 0, 0, 0, 0, size, 0, 2, 1.0, 0);
		local sizeRate = 80;

		local imageRate = sizeRate.tofloat() / 100.0;
		local currentAni = obj.getCurrentAnimation();
		currentAni.Proc();

		currentAni.setImageRateFromOriginal(imageRate, imageRate);
		sq_SetAttackBoundingBoxSizeRate(currentAni, imageRate, imageRate, imageRate);


		local attackInfo = sq_GetCustomAttackInfo(obj, 19);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_36);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_36, 0, level);
		print("LightningExplosion" + LevelData0);
		sq_SetCurrentAttackBonusRate(atk, LevelData0 * 10);

	}
	if (id == 20)
	{
		local ani = obj.getCustomAnimation(20);
		obj.setCurrentAnimation(ani);

		local sizeRate = 80;

		local imageRate = sizeRate.tofloat() / 100.0;
		local currentAni = obj.getCurrentAnimation();
		currentAni.Proc();

		currentAni.setImageRateFromOriginal(imageRate, imageRate);
		sq_SetAttackBoundingBoxSizeRate(currentAni, imageRate, imageRate, imageRate);


		local attackInfo = sq_GetCustomAttackInfo(obj, 20);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_36);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_36, 1, level);
		print("bummy" + LevelData0);
		sq_SetCurrentAttackBonusRate(atk, LevelData0 * 10);

	}

	if (id == 21)
	{
		local ani = obj.getCustomAnimation(21);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 21);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local power = sq_GetPowerWithPassive(chr, SKILL_SWORD_GHOST_37, STATE_SWORD_GHOST_37, 2, -1,1.0);
		print("xmo_caidi" + power);
		sq_SetCurrentAttackPower(atk, power);

	}
	if (id == 22)
	{
		local ani = obj.getCustomAnimation(22);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 22);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local atk = sq_GetCurrentAttackInfo(obj);
		local power = sq_GetPowerWithPassive(chr, SKILL_SWORD_GHOST_37, STATE_SWORD_GHOST_37, 3, -1,1.0);
		print("xmo_xxxxxi" + power);
		sq_SetCurrentAttackPower(atk, power);

	}
	if (id == 23)
	{
		local ani = obj.getCustomAnimation(23);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 23);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_38);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_38, 0, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);


	}
	if (id == 24)
	{
		local ani = obj.getCustomAnimation(24);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 24);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_38);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_38, 0, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 25)
	{
		local ani = obj.getCustomAnimation(25);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 23);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_38);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_38, 1, level);

		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 26)
	{
		local ani = obj.getCustomAnimation(ATTK);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 0, level);
		print("Z1");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 27)
	{
		local ani = obj.getCustomAnimation(27);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 30);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 1, level);
		print("LX1");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 28)
	{
		local ani = obj.getCustomAnimation(28);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 31);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 3, level);
		print("LX2");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 29)
	{
		local ani = obj.getCustomAnimation(26);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 4, level);
		print("Z3");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 30)
	{
		local ani = obj.getCustomAnimation(26);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 28);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 5, level);
		print("ZG1");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 31)
	{
		local ani = obj.getCustomAnimation(26);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 29);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 6, level);
		print("ZG2");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 32)
	{
		local ani = obj.getCustomAnimation(26);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_39);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_39, 2, level);
		print("Z2");
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 33)
	{
		local ani = obj.getCustomAnimation(29);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 1, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);



	}
	if (id == 34)
	{
		local ani = obj.getCustomAnimation(30);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 3, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);

	}
	if (id == 35)
	{
		local ani = obj.getCustomAnimation(31);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 36)
	{
		local ani = obj.getCustomAnimation(32);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 37)
	{
		local ani = obj.getCustomAnimation(33);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 38)
	{
		local ani = obj.getCustomAnimation(34);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
	if (id == 39)
	{
		local ani = obj.getCustomAnimation(35);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 26);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_40);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_40, 0, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
	}
		local pIntVec = sq_GetGlobalIntVector();
		
		sq_IntVectorClear(pIntVec);
		sq_IntVectorPush(pIntVec, 0);
		
		obj.addSetStatePacket(State_0, pIntVec, STATE_PRIORITY_AUTO, false, "");


}


function setState_po_all_attack(obj, state, datas)
{

	local passiveState = state;

	obj.getVar("state").set_vector(0, passiveState);

	local id = obj.getVar("id").get_vector(0);

	local chr = obj.getTopCharacter();

    if (state == State_0)
    {
			//print(" State_0" + state);
    }
    if (state == State_1)
    {
			print(" State_1" + state);
		 if(id == 5)
		{
		local ani = obj.getCustomAnimation(6);
		obj.setCurrentAnimation(ani);

		local attackInfo = sq_GetCustomAttackInfo(obj, 6);
		sq_SetCurrentAttackInfo(obj, attackInfo);

		local level = sq_GetSkillLevel(chr, SKILL_SWORD_GHOST_32);
		local LevelData0 = sq_GetLevelData(chr, SKILL_SWORD_GHOST_32, 2, level);
		local pAttack = sq_GetCurrentAttackInfo(obj);

		sq_SetCurrentAttackBonusRate(pAttack, LevelData0);
		}
	}
}

function onTimeEvent_po_all_attack(obj, timeEventIndex, timeEventCount)
{
	if(!obj)
		return false;

	if(timeEventIndex == 0)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 1)
	{
		local x = obj.getXPos();
		local y = obj.getYPos();
		local z = obj.getZPos();

		sq_BinaryStartWrite();
		sq_BinaryWriteDword(13);
		sq_SendCreatePassiveObjectPacketPos(obj, 24352, 0, x, y, z);

	}

}





function onEndCurrentAni_po_all_attack(obj)
{
	if(!obj)
		return;
	local id = obj.getVar("id").get_vector(0);




	if(obj.isMyControlObject())
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
}


function onKeyFrameFlag_po_all_attack(obj,flagIndex)
{	


	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local passiveState = state;

	if(obj.sq_isMyControlObject()) 
	{
		if (id == 5)
		{
			if(flagIndex == 0) 
			{
				obj.sq_setShake(obj,1,1320);
			}
			if(flagIndex == 1) 
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				obj.addSetStatePacket(State_1, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
			if(flagIndex == 2) 
			{
				obj.sq_setShake(obj,10,400);
				sq_flashScreen(obj, 40, 80, 520, 180, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			}
		}
		if (id == 14)
		{

			if(flagIndex == 0) 
			{
				sq_flashScreen(obj, 0, 0, 180, 178,
				 sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			}
			if(flagIndex == 1) 
			{
				obj.sq_setShake(obj,2,650);
			}
			if(flagIndex == 2) 
			{
				obj.setTimeEvent(1, 150, 5,true);
			}
			if(flagIndex == 3) 
			{
				obj.sq_setShake(obj,7,350);
			}
		}
		if (id == 25)
		{
			if(flagIndex == 1) 
			{
					obj.resetHitObjectList();
			}
		}
		if (id == 33)
		{
			if(flagIndex == 1) 
			{
					obj.resetHitObjectList();
			}

		}

	}
	return true;
}