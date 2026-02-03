function sq_AddFunctionName(CQHGraPM)
{
	CQHGraPM.sq_AddFunctionName("onStart", "onStart_appendage_BodyPressedSinTar")
	CQHGraPM.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BodyPressedSinTar")
	CQHGraPM.sq_AddFunctionName("onEnd", "onEnd_appendage_BodyPressedSinTar")
}

function onStart_appendage_BodyPressedSinTar(CQhE7Zwiwy)
{
	if(!CQhE7Zwiwy) return;
	local CQpwI94bHVM = CQhE7Zwiwy.getParent();
	local CQ3xlvGd = CQhE7Zwiwy.getSource();
	local CQ3xlvGd = sq_GetCNRDObjectToSQRCharacter(CQ3xlvGd);
	if(!CQpwI94bHVM || !CQ3xlvGd)
	{
		CQhE7Zwiwy.setValid(false);
		return;
	}
	local CQKMTKxt2XsV = sq_GetSkillLevel(CQ3xlvGd, SKILL_BODYPRESSEDSIN);
	local CQTHK659t = sq_GetLevelData(CQ3xlvGd, SKILL_BODYPRESSEDSIN, 1, CQKMTKxt2XsV);
	
	local CQsaqcHCZwF = CQhE7Zwiwy.sq_getChangeStatus("BodyPressedSinTar");
	if(!CQsaqcHCZwF)
	{
		CQsaqcHCZwF = CQhE7Zwiwy.sq_AddChangeStatus("BodyPressedSinTar",CQpwI94bHVM, CQ3xlvGd, 0, 33, false, CQTHK659t );
	}
	else if(CQsaqcHCZwF)
	{
		CQsaqcHCZwF.clearParameter();
		CQsaqcHCZwF.addParameter(33, false, CQTHK659t.tofloat());
	}
	
}

function onVaildTimeEnd_appendage_BodyPressedSinTar(CQ6e3unO)
{
	if(!CQ6e3unO) return;
	if(!CQ6e3unO.getParent())
	{
		CQ6e3unO.setValid(false);
		return;
	}
	
}
function onEnd_appendage_BodyPressedSinTar(CQecoGdzSk)
{
	if(!CQecoGdzSk) return;
	if(!CQecoGdzSk.getParent())
	{
		CQecoGdzSk.setValid(false);
		return;
	}
	
}
