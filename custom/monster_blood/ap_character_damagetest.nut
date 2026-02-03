function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_character_damagetest")
	appendage.sq_AddFunctionName("proc", "proc_appendage_character_damagetest")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_character_damagetest")
}

function onStart_appendage_character_damagetest(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	obj.getVar("damagetest").clear_ct_vector();
	obj.getVar("damagetest").push_ct_vector();
	local time = obj.getVar("damagetest").get_ct_vector(0);
	time.Start(10000,0);
}

function proc_appendage_character_damagetest(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj) {
		obj.getVar("damagetestnew").setBool(0,false);
		appendage.setValid(false);
		return;
	}
	local AllSpeed = 0;
	local AllCriticalHit = 0;
	if(DAMAGE_TEST[4] == 1)
	{
		AllSpeed = 1000;
	}
	if(DAMAGE_TEST[5] == 1)
	{
		AllCriticalHit = 100;
	}
	local change_appendage = appendage.sq_getChangeStatus("character_damagetest");
	if(!change_appendage)
	{
		change_appendage = appendage.sq_AddChangeStatus("character_damagetest", obj, obj, 0, 
		CHANGE_STATUS_TYPE_ATTACK_SPEED, false, AllSpeed);
	}
	if(change_appendage)
	{
		change_appendage.clearParameter();
		change_appendage.addParameter(15, false, AllCriticalHit.tofloat());//--ڪ����?��
		change_appendage.addParameter(16, false, AllCriticalHit.tofloat());//--ت����?��
		change_appendage.addParameter(10, false, AllSpeed.tofloat());//--��?����
		change_appendage.addParameter(11, false, AllSpeed.tofloat());//--�?����
		change_appendage.addParameter(12, false, AllSpeed.tofloat());//--?ۯ����
	}
}


function onEnd_appendage_character_damagetest(appendage)
{
	if(!appendage) {
		appendage.setValid(false);
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj) {
		appendage.setValid(false);
		return;
	}
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	obj.getVar("damagetestnew").setBool(0,false);
}

