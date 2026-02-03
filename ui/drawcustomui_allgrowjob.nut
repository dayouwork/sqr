function drawCustomUI_AllGrowJob(obj)
{
	if(!obj) return;
	drawCustomUI_DamageTest(obj);//?????
	NewRankSystem(obj);//???????
	if(getroottable().rawin("ChangQing_TrainningRoom"))
		ChangQing_TrainningRoom(obj);
	gal_DrawMonsterToSetCustomUIEffect(obj);
	gal_DrawMonsterEnergyCustomUIEffect(obj);
	gal_DrawMonsterEnergyCustomUIEffectSecond(obj);
	gal_DrawMonsterRedEnergyCustomUIEffect(obj);
	gal_DrawMonsterEnergyBallCustomUIEffect(obj);
	setCharacterComboUiAppendage(obj);
	
	obj.sq_SetShake(obj, 0, 0);
}

//-------------------------------------------------------------------


function drawCustomUI_DemonicLancer(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}

function drawCustomUI_ATPriest(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}

function drawCustomUI_Swordman(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}

function drawCustomUI_Fighter(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}


function drawCustomUI_ATFighter(obj)
{
	if(!obj) return;
	drawCustomUI_SpiralInhale_by_ChangQing751675335(obj);//??????
	drawCustomUI_AllGrowJob(obj);
	return;
}


function drawCustomUI_Gunner(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}


function drawCustomUI_ATGunner(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}



function drawCustomUI_Mage(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}



function drawCustomUI_ATMage(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}


function drawCustomUI_Priest(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}


function drawCustomUI_Thief(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	hitEnd(obj);
	return;
}

function drawCustomUI_DemonicSwordman(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	return;
}

function drawCustomUI_ATSwordman(obj)
{
	if(!obj) return;
	drawCustomUI_AllGrowJob(obj);
	drawCustomSkillani_ATMoonLightSlash(obj);
	return;
}
