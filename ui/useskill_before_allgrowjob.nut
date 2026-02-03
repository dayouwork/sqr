
function isEnableDrawCutscene(obj,skillIndex)
{
	local skill = sq_GetSkill(obj, skillIndex);
	return skill && !skill.isInCoolTime() && obj.getMp() >= skill.getSpendMp(obj, -1);
}

function useSkill_before_Swordman(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 18 || skillIndex == 38 || skillIndex == 40 || skillIndex == 47)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawSwordmanBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_Fighter(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 37 || skillIndex == 38 || skillIndex == 50 || skillIndex == 30)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawFightBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_ATFighter(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 36 || skillIndex == 43 || skillIndex == 50 || skillIndex == 37)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawATFighterBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_Gunner(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 46 || skillIndex == 60 || skillIndex == 62 || skillIndex == 252 || skillIndex == 54)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawGunnerBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_ATGunner(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 46 || skillIndex == 60 || skillIndex == 62 || skillIndex == 70)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawATGunnerBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_Mage(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 29 || skillIndex == 81 || skillIndex == 220 || skillIndex == 97)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawMageBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_ATMage(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 28 || skillIndex == 31)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawATMageBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_Priest(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 35 || skillIndex == 45 || skillIndex == 47 || skillIndex == 48 || skillIndex == 131)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawPriestBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_Thief(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 10 || skillIndex == 50)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawThiefBuffUI(obj,skillIndex);
	}
	return true;
}

function useSkill_before_DemonicSwordman(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;

	if(!sq_IsMyCharacter(obj) || sq_isPVPMode()) return true;

	if(skillIndex == 222)
	{
		if(isEnableDrawCutscene(obj,skillIndex))
			drawDemonicSwordmanBuffUI(obj,skillIndex);
	}
	return true;
}

