
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_mage_comminterrupt")
}

function proc_appendage_mage_comminterrupt(appendage)
{
	if(!appendage) return;
	mage_comminterrupt(appendage);
}

function EnableSoften(obj,skillindex,state)
{
	if(obj.sq_GetState() == state)				//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		return false;
	obj.setSkillCommandEnable(skillindex ,true);		//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ê¦ï¿½ï¿½ï¿½ï¿½Ä£ï¿?
		return true;
}

function SetSkillState(obj,skillindex,state,Arr)
{

	local iEnterSkill = obj.sq_IsEnterSkill(skillindex);
	if (iEnterSkill == -1)
		return false;
	if(obj.sq_GetState() == state)				//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		return false;
	if(obj.sq_IsUseSkill(skillindex))				//ï¿½ï¿½Ó¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Ê¦ï¿½Ä£ï¿½cd ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ì£©
	{
		obj.sq_IntVectClear();			//?ï¿½ï¿½ï¿½ï¿½á£¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		if(Arr.len() < 1)				//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		{
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);
			return true;
		}
		else
		{	
			foreach(sub in Arr)				//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½Arrï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½subï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
				obj.sq_IntVectPush(sub);		//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½sub 
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);	//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
			return true;
		}
	}

}

function mage_comminterrupt(appendage)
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


	switch (type)
	{

		case 1:
		EnableSoften(obj,111,46);//ï¿½ï¿½ï¿?ï¿½ï¿½
		SetSkillState(obj,111,46,[0,1]);
		EnableSoften(obj,249,249);//ï¿½ï¿½ï¿½ï¿½ï¿½Ø?
		SetSkillState(obj,249,249,[0,1]);
		EnableSoften(obj,250,250);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,250,250,[0,1,2,3]);
		EnableSoften(obj,251,251);//?ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,251,251,[0,1]);
		EnableSoften(obj,253,253);//ï¿½×¿ï¿½ï¿½ï¿½
		SetSkillState(obj,253,253,[0,1,2,3]);
		break;

		case 2:

		break;

		case 3:

		EnableSoften(obj,65,26);//ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,65,26,[0]);
		EnableSoften(obj,13,24);//ï¿½ï¿½?
		SetSkillState(obj,13,24,[13]);
		EnableSoften(obj,69,29);//ï¿½ï¿½×£ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,69,29,[0,1]);
		EnableSoften(obj,123,50);//ï¿½ï¿½Ú£ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,123,50,[]);
		EnableSoften(obj,10,28);//ï¿½ï¿½Ú£?ï¿½ï¿½
		SetSkillState(obj,10,28,[0,1,2]);
		EnableSoften(obj,127,52);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,127,52,[]);
		EnableSoften(obj,66,27);//×µï¿½ï¿½ï¿½ï¿½ï¿½Ì?
		SetSkillState(obj,66,27,[0,1,2]);
		EnableSoften(obj,68,25);//?ï¿½×µï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,68,25,[0,68]);
		EnableSoften(obj,247,247);//ï¿½ï¿½Ú£ï¿½ï¿½ï¿?
		SetSkillState(obj,247,247,[0]);
		EnableSoften(obj,117,24);//ï¿½ï¿½Ú£ï¿½ï¿½?
		SetSkillState(obj,117,24,[117,4]);
		EnableSoften(obj,244,244);//ï¿½ï¿½Ìªï¿½ï¿½?
		SetSkillState(obj,244,244,[]);
		EnableSoften(obj,242,242);//ï¿½ï¿½Ú£ï¿½ï¿½
		SetSkillState(obj,242,242,[0]);
		EnableSoften(obj,112,47);//×µï¿½ï¿½ï¿½ï¿½Ö§Ìª
		SetSkillState(obj,112,47,[0,1,2,3]);
		EnableSoften(obj,243,243);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,243,243,[0,1,2,3,4,5,6,7]);
		break;

		case 4:
		EnableSoften(obj,92,35);//ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,92,35,[]);
		EnableSoften(obj,95,36);//Ü¨ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,95,36,[1]);
		EnableSoften(obj,115,49);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿?
		SetSkillState(obj,115,49,[1]);
		EnableSoften(obj,133,133);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,133,133,[0]);
		EnableSoften(obj,98,37);//ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,98,37,[0,1,2]);
		EnableSoften(obj,114,48);//ï¿½ï¿½Ô¯ï¿½ï¿½ï¿½ï¿½ï¿½ï¿½
		SetSkillState(obj,114,48,[0,1,2,3]);
		break;

	default:
		break;
	}

	return;
}



