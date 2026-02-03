function drawNewDamageUI_AllGrowJob(obj)
{
	drawMainCustomUI_Quickitembar(obj);//����ձ����
	//Skinhouse_Ui(obj);//����
	//drawMainCustomUI_All_Font_All(obj);//����
	//overloadFiles(obj);
	//PrintScreenInfo(obj);
	if(!obj) return;
}

//-------------------------------------------------------------------


function drawMainCustomUI_DemonicLancer(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_ATPriest(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_ATSwordman(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	if(getroottable().rawin("CallBackDrawCustomUI_ATSwordman"))
		CallBackDrawCustomUI_ATSwordman(obj)
	return;
}

function drawMainCustomUI_Swordman(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_Fighter(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_ATFighter(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_Gunner(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}


function drawMainCustomUI_ATGunner(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}


function drawMainCustomUI_Mage(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_ATMage(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_Priest(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}


function drawMainCustomUI_Thief(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

function drawMainCustomUI_DemonicSwordman(obj)
{
	if(!obj) return;
	drawNewDamageUI_AllGrowJob(obj);
	return;
}

