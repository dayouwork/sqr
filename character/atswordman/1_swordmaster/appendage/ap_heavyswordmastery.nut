
function sq_AddFunctionName(CQfGsHprlBvft)
{
	CQfGsHprlBvft.sq_AddFunctionName("proc", "proc_appendage_HeavySwordMastery")
	CQfGsHprlBvft.sq_AddFunctionName("onStart", "onStart_appendage_HeavySwordMastery")
	CQfGsHprlBvft.sq_AddFunctionName("onEnd", "onEnd_appendage_HeavySwordMastery")
	CQfGsHprlBvft.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HeavySwordMastery")
}

function onVaildTimeEnd_appendage_HeavySwordMastery(CQuE64b8pc)
{
	if(!CQuE64b8pc) return;

	local CQMwszBZNOeZ = CQuE64b8pc.getParent();
	local CQnxkWOseC4CwT = CQuE64b8pc.getSource();

	if(!CQnxkWOseC4CwT || !CQMwszBZNOeZ) {
		CQuE64b8pc.setValid(false);
		return;
	}

}

function proc_appendage_HeavySwordMastery(CQGdJDQlJzo)
{
	if(!CQGdJDQlJzo)	return;
	local CQhMm2h5RsfEx = CQGdJDQlJzo.getParent();
	local CQpH2kNJO5 = CQGdJDQlJzo.getSource();
	if(!CQpH2kNJO5 || !CQhMm2h5RsfEx) {
		CQGdJDQlJzo.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_HeavySwordMastery(CQ3aiePq4TzY)
{
	if(!CQ3aiePq4TzY)	return;
	local CQqe1AzjuEKhk4 = CQ3aiePq4TzY.getParent();
	
	return;
}

function onEnd_appendage_HeavySwordMastery(CQKciN51X2U)
{
	if(!CQKciN51X2U)	return;
	
	local CQTfRhHokUNCT = CQKciN51X2U.getParent();
	CQTfRhHokUNCT = sq_GetCNRDObjectToActiveObject(CQTfRhHokUNCT);
	if(!CQTfRhHokUNCT) return;
	
	if(!CQTfRhHokUNCT.isMovablePos(CQTfRhHokUNCT.getXPos(), CQTfRhHokUNCT.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQTfRhHokUNCT,200);
	return;
}
