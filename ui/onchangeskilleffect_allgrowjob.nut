function onChangeSkillEffect_AllGrowJob(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	switch(skillIndex)
	{
		case 255:
			local type = reciveData.readDword();
			switch(type)
			{
				case -506807329:
					onChangeSkillEffect_Font_All(obj, reciveData);
					break;
			}
			return;
	}
}

//-------------------------------------------------------------------


function onChangeSkillEffect_DemonicLancer(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}

function onChangeSkillEffect_Swordman(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_Fighter(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_Fighter_illusionbomb(obj, skillIndex, reciveData);//����
	onChangeSkillEffect_Fighter111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_ATFighter(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_ATFighter111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_Gunner(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_ATGunner(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_ATGunner111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_Priest(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_Priest111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_Mage(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_Mage111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_ATMage(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_ATMage1(obj, skillIndex, reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}


function onChangeSkillEffect_Thief(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_Thief111(obj,skillIndex,reciveData);//���
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}

function onChangeSkillEffect_DemonicSwordman(obj, skillIndex, reciveData)
{
	if(!obj)
		return;
	onChangeSkillEffect_AllGrowJob(obj,skillIndex,reciveData);
}
