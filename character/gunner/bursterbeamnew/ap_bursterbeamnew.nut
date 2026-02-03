
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_gunner_bursterbeamnew")//ù¬ÔÑ
}

//ù¬ÔÑìéòÁÛ¡áêÍóğ¤ßÒ÷¾
function proc_appendage_gunner_bursterbeamnew(appendage)
{
	if(!appendage)return;

	local parentObj = appendage.getParent();//ÔğÓğîØìÑ
	local sourceObj = appendage.getSource();//ÔğÓğê¹ÓßßÚ

	if(!parentObj || !sourceObj || !appendage.isValid()) {
		appendage.setValid(false);
		return;
	}

	sourceObj=sq_GetCNRDObjectToSQRCharacter(sourceObj);//ï®üµ

	if(sourceObj.sq_GetState()!=STATE_GUNNER_BURSTERBEAMNEW || sourceObj.getSkillSubState()>=3)
		appendage.setValid(false);//áÑ?ap
}
