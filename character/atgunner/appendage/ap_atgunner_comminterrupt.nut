
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_atgunner_comminterrupt")
}


function sq_AddEffect(appendage)
{

}

function proc_appendage_atgunner_comminterrupt(appendage)
{
	if(!appendage) return;
	atgunner_comminterrupt(appendage);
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


function atgunner_comminterrupt(appendage)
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
		if(mystate == 3||mystate == 4||mystate == 5||mystate == 6||mystate == 9||mystate == 16) return;

	EnableSoften(obj,3,19);			//ï¿½ï¿½ï¿½ï¿½ti
	SetSkillState(obj,3,19,[3]);
	EnableSoften(obj,47,8);				//Ý©ï¿½ï¿½ï¿½ï¿½
	SetSkillState(obj,47,8,[1,47,0]);
	//EnableSoften(obj,6,22);				//ï¿½ï¿½ï¿½ï¿½ï¿?
	//SetSkillState(obj,6,22,[0,1,2]);
	EnableSoften(obj,4,20);				//ï¿?
	SetSkillState(obj,4,20,[4]);
	EnableSoften(obj,5,8);			//BBQ
	SetSkillState(obj,5,8,[1,5,0]);


	switch (type)
	{

		case 1://Ø¼ï¿½ï¿½
		EnableSoften(obj,5,8);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ìª
		 SetSkillState(obj,5,8,[1,5,0]);
		EnableSoften(obj,20,8);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ìª
		 SetSkillState(obj,20,8,[1,20,0]);
		EnableSoften(obj,9,24);			//Õ¯ï¿½ï¿½
		 SetSkillState(obj,9,24,[15,2,0,100]);
		EnableSoften(obj,72,37);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		 SetSkillState(obj,72,37,[0,0,1,2,3]);
		EnableSoften(obj,15,27);			//ï¿½ï¿½ï¿½ï¿½ï¿½Ì?
		 SetSkillState(obj,15,27,[15]);
		EnableSoften(obj,236,236);			//ï¿½ï¿½ï¿½ï¿½ï¿½Ì?
		 SetSkillState(obj,236,236,[0,1,2]);
		EnableSoften(obj,104,58);			//Ð¿ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		 SetSkillState(obj,104,58,[1,97,98,0,5]);
		EnableSoften(obj,238,238);			//ï¿½ï¿½?ï¿½ï¿½ï¿?
		 SetSkillState(obj,238,238,[0,1,2]);
		EnableSoften(obj,239,239);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,239,239,[0]);
		EnableSoften(obj,84,84);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,84,84,[0,1]);
		EnableSoften(obj,51,41);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,51,41,[0,1,2]);
		EnableSoften(obj,18,251);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,18,251,[0,2,4]);
		EnableSoften(obj,35,38);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,35,38,[]);
		EnableSoften(obj,101,56);			//ï¿½ï¿½ï¿½ï¿½ï¿?
		 SetSkillState(obj,101,56,[94,1,0,30]);
		break;

		case 2://ï¿½ï¿½ï¿½ï¿½
		EnableSoften(obj,39,26);			//leiï¿½ï¿½pao ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ Û¡ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½?30
		SetSkillState(obj,39,26,[39,0,1,600]);
		EnableSoften(obj,38,26);			//×´ï¿½ï¿½Û¡ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,38,26,[38,0,1]);
		EnableSoften(obj,40,26);			//ï¿½ï¿½ï¿½ï¿½Ðº? ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ Û¡ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½?30
		SetSkillState(obj,40,26,[40,0,0]);
		EnableSoften(obj,234,234);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½?
		SetSkillState(obj,234,234,[0,1]);
		EnableSoften(obj,233,233);			//FSC-7 ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,233,233,[0]);
		EnableSoften(obj,235,235);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,235,235,[0,1,2]);
		EnableSoften(obj,108,26);			//SW×´ï¿½ï¿½
		SetSkillState(obj,108,26,[108,0,1]);
		EnableSoften(obj,97,44);			//ï¿½ï¿½Í¯Ø£ï¿?
		SetSkillState(obj,97,44,[0,1]);
		EnableSoften(obj,71,36);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,71,36,[0,2,0]);
		EnableSoften(obj,115,115);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,115,115,[0,1,2]);
		EnableSoften(obj,232,232);			//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,232,232,[0,1,2]);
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




