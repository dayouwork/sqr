
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_demonicswordman_comminterrupt")
}


function sq_AddEffect(appendage)
{

}

function proc_appendage_demonicswordman_comminterrupt(appendage)
{
	if(!appendage) return;
	demonicswordman_comminterrupt(appendage);
}

function EnableSoften(obj,skillindex,state)
{
	if(obj.sq_GetState() == state)//���������������������?�������������������?
		return false;
	obj.setSkillCommandEnable(skillindex ,true);//��������������������ʦ����ģ�?
		return true;
}

function SetSkillState(obj,skillindex,state,Arr)
{

	local iEnterSkill = obj.sq_IsEnterSkill(skillindex);
	if(iEnterSkill == -1)
	return false;
	if(obj.sq_GetState() == state)				//���������������������?�������������������?
		return false;
	if(obj.sq_IsUseSkill(skillindex))//��Ө������������ʦ�ģ�cd ���������죩
	{
		obj.sq_IntVectClear();//?����ᣨ������?
		if(Arr.len() < 1)//�����������������?
		{
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);
			return true;
		}
		else
		{
			foreach(sub in Arr)//���������Arr�����������sub��������������
			obj.sq_IntVectPush(sub);//���������sub 
			obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);//������������
			return true;
		}
	}

}




function demonicswordman_comminterrupt(appendage)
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
		local isTower = sq_IsTowerDungeon();//��������������������
		if(isTower) return;//��������������������
		if(mystate == 3||mystate == 4||mystate == 5||mystate == 6||mystate == 16) return;



	EnableSoften(obj,46,8);				
	SetSkillState(obj,46,8,[2,46]);
	EnableSoften(obj,8,22);				
	SetSkillState(obj,8,22,[0,1]);
	EnableSoften(obj,77,42);				
	SetSkillState(obj,77,42,[0,1]);
	EnableSoften(obj,107,62);				
	SetSkillState(obj,107,62,[0]);
	EnableSoften(obj,68,37);				
	SetSkillState(obj,68,37,[0,1]);
	EnableSoften(obj,82,44);				
	SetSkillState(obj,82,44,[2]);



	switch (type)
	{

		case 0://ؼ��
	EnableSoften(obj,46,8);				
	SetSkillState(obj,46,8,[2,46]);
	EnableSoften(obj,8,22);				
	SetSkillState(obj,8,22,[0,1]);
	EnableSoften(obj,77,42);				
	SetSkillState(obj,77,42,[0,1]);
	EnableSoften(obj,107,62);				
	SetSkillState(obj,107,62,[0]);
	EnableSoften(obj,68,37);				
	SetSkillState(obj,68,37,[0,1]);
	EnableSoften(obj,82,44);				
	SetSkillState(obj,82,44,[2]);
	EnableSoften(obj,5,20);				
	SetSkillState(obj,5,20,[0]);
	EnableSoften(obj,108,63);				
	SetSkillState(obj,108,63,[0,2]);
	EnableSoften(obj,112,66);				
	SetSkillState(obj,112,66,[]);
	EnableSoften(obj,111,65);				
	SetSkillState(obj,111,65,[]);
	EnableSoften(obj,60,33);				
	SetSkillState(obj,60,33,[0,1,2]);
	EnableSoften(obj,64,35);				
	SetSkillState(obj,64,35,[35]);
	EnableSoften(obj,65,36);				
	SetSkillState(obj,65,36,[0,1,38]);
	EnableSoften(obj,79,43);				
	SetSkillState(obj,79,43,[0,1]);
	EnableSoften(obj,103,60);				
	SetSkillState(obj,103,60,[102,103]);
	EnableSoften(obj,81,45);				
	SetSkillState(obj,81,45,[0,1]);
	EnableSoften(obj,20,24);				
	SetSkillState(obj,20,24,[20]);
	EnableSoften(obj,50,27);				
	SetSkillState(obj,50,27,[0,2]);
	EnableSoften(obj,117,67);				
	SetSkillState(obj,117,67,[67]);
	EnableSoften(obj,2,38);				
	SetSkillState(obj,2,38,[38]);
	EnableSoften(obj,57,31);				
	SetSkillState(obj,57,31,[0,1]);
	EnableSoften(obj,72,39);				
	SetSkillState(obj,72,39,[0,1,4]);
	EnableSoften(obj,9,23);				
	SetSkillState(obj,9,23,[0,0]);
	EnableSoften(obj,73,40);				
	SetSkillState(obj,73,40,[0,1,40]);
		break;
	default:
		break;
	}



	return;

}









