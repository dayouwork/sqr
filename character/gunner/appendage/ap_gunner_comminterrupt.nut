
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_gunner_comminterrupt")
}


function sq_AddEffect(appendage)
{

}

function proc_appendage_gunner_comminterrupt(appendage)
{
	if(!appendage) return;
	gunner_comminterrupt(appendage);
}

function EnableSoften(obj,skillindex,state)
{
	if(obj.sq_GetState() == state)//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		return false;
	obj.setSkillCommandEnable(skillindex ,true);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ê¦ï¿½ï¿½ï¿½ï¿½Ä£ï¿?
		return true;
}

function SetSkillState(obj,skillindex,state,Arr)
{

	local iEnterSkill = obj.sq_IsEnterSkill(skillindex);
	if(iEnterSkill == -1)
	return false;
	if(obj.sq_GetState() == state)				//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		return false;
	if(obj.sq_IsUseSkill(skillindex))//ï¿½ï¿½Ó¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ê¦ï¿½Ä£ï¿½cd ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ì£©
	{
		obj.sq_IntVectClear();//?ï¿½ï¿½ï¿½ï¿½á£¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		if(Arr.len() < 1)//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		{
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);
			return true;
		}
		else
		{
			foreach(sub in Arr)//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Arrï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½subï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
			obj.sq_IntVectPush(sub);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½sub 
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
			return true;
		}
	}

}




function gunner_comminterrupt(appendage)
{

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj) 
	{
		appendage.setValid(false);
		return;
	}
	local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local type = sq_getGrowType(obj);

		local mystate = obj.sq_GetState();
		local isTower = sq_IsTowerDungeon();//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		if(isTower) return;//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		if(mystate == 3||mystate == 4||mystate == 5||mystate == 6||mystate == 16) return;



	EnableSoften(obj,3,19);				//ï¿½ï¿½ï¿½ï¿½?
	SetSkillState(obj,3,19,[0,3]);
	EnableSoften(obj,47,8);				//Ý©ï¿½ï¿½ï¿½ï¿½
	SetSkillState(obj,47,8,[0]);
	EnableSoften(obj,6,21);				//ï¿½ï¿½ï¿½ï¿½
	SetSkillState(obj,6,21,[0]);
	EnableSoften(obj,4,20);				//ï¿½ï¿½ï¿?
	SetSkillState(obj,4,20,[4]);
	EnableSoften(obj,14,20);			//BBQ
	SetSkillState(obj,14,20,[14]);

	switch (type)
	{
	
		case 1://Ø¼ï¿½ï¿½
		EnableSoften(obj,5,8);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ìª
		 SetSkillState(obj,5,8,[1,5,0]);
		EnableSoften(obj,20,8);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ìª
		 SetSkillState(obj,20,8,[1,20,0]);
		EnableSoften(obj,9,24);			//Õ¯ï¿½ï¿½
		 SetSkillState(obj,9,24,[15,1,0,100]);
		EnableSoften(obj,72,37);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		 SetSkillState(obj,72,37,[0,0]);
		EnableSoften(obj,72,37);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		 SetSkillState(obj,72,37,[0,0]);
		EnableSoften(obj,51,41);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,51,41,[0,1,4]);
		EnableSoften(obj,64,33);			//?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		 SetSkillState(obj,64,33,[0]);
		EnableSoften(obj,236,236);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,236,236,[0]);
		EnableSoften(obj,237,237);			//ï¿½ï¿½ß¯
		 SetSkillState(obj,237,237,[0]);
		EnableSoften(obj,238,238);			//ï¿½ï¿½ï¿½ï¿½ï¿½Ì?
		 SetSkillState(obj,238,238,[0]);
		EnableSoften(obj,239,239);			//ï¿½ï¿½ï¿½ï¿½ï¿½Ì?
		 SetSkillState(obj,239,239,[0]);
		EnableSoften(obj,240,240);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,240,240,[0]);
		EnableSoften(obj,35,38);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,35,38,[0]);
		break;

		case 2://ï¿½ï¿½ï¿½ï¿½
		EnableSoften(obj,39,26);			//?ï¿½ï¿½? ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ Û¡ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½?30
		SetSkillState(obj,39,26,[39,0,1,600]);
		EnableSoften(obj,38,26);			//×´ï¿½ï¿½Û¡ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,38,26,[38,0,1]);
		EnableSoften(obj,75,26);			//ï¿½ï¿½ï¿?
		SetSkillState(obj,75,26,[75,0,1]);
		EnableSoften(obj,40,26);			//ï¿½ï¿½ï¿½ï¿½Ðº? ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ Û¡ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½?30
		SetSkillState(obj,40,26,[40,0,0]);
		EnableSoften(obj,234,234);			//ï¿½ï¿½ï¿½ï¿½ï¿½Û¡ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,234,234,[0,1,2]);
		EnableSoften(obj,108,26);			//SWï¿½ï¿½ï¿?
		SetSkillState(obj,108,26,[108,0,1]);
		EnableSoften(obj,232,232);			//MSC-7
		SetSkillState(obj,232,232,[0,1]);
		EnableSoften(obj,235,235);			//?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,235,235,[0,1,2,3]);
		EnableSoften(obj,71,36);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,71,36,[0,2]);
		EnableSoften(obj,116,116);			//?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,116,116,[39,0,1,600]);
		break;

		case 3://Ñ¦ï¿½ï¿½ï¿½ï¿½
		break;

		case 4://ï¿½ï¿½ï¿½ï¿½ï¿½Ê?

		break;

	default:
		break;
	}



	return;

}









