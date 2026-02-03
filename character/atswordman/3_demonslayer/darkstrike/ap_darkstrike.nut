
function sq_AddFunctionName(CQnLcN6zHNSnR)
{
	CQnLcN6zHNSnR.sq_AddFunctionName("proc", "proc_appendage_DarkStrike")
	CQnLcN6zHNSnR.sq_AddFunctionName("onStart", "onStart_appendage_DarkStrike")
	CQnLcN6zHNSnR.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkStrike")
	CQnLcN6zHNSnR.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DarkStrike")
}

function onVaildTimeEnd_appendage_DarkStrike(CQGOCgaXfY)
{
	if(!CQGOCgaXfY) return;

	local CQ3teqUIstZzg7 = CQGOCgaXfY.getParent();
	local CQqb6IfQ2Vq = CQGOCgaXfY.getSource();

	if(!CQqb6IfQ2Vq || !CQ3teqUIstZzg7) {
		CQGOCgaXfY.setValid(false);
		return;
	}

}

function proc_appendage_DarkStrike(CQKheCC5vx123)
{
	if(!CQKheCC5vx123)	return;
	local CQT46fsKZI = CQKheCC5vx123.getParent();
	local CQsZsUmpjZ9P = CQKheCC5vx123.getSource();
	if(!CQsZsUmpjZ9P || !CQT46fsKZI) {
		CQKheCC5vx123.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkStrike(CQ6PkE2jSlIiNX)
{
	if(!CQ6PkE2jSlIiNX)	return;
	local CQeyJZD27ak = CQ6PkE2jSlIiNX.getParent();
	
	return;
}

function onEnd_appendage_DarkStrike(CQXnm8WGq3GzM)
{
	if(!CQXnm8WGq3GzM)	return;
	
	local CQxj2vlnNj = CQXnm8WGq3GzM.getParent();
	CQxj2vlnNj = sq_GetCNRDObjectToActiveObject(CQxj2vlnNj);
	if(!CQxj2vlnNj) return;
	
	if(!CQxj2vlnNj.isMovablePos(CQxj2vlnNj.getXPos(), CQxj2vlnNj.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQxj2vlnNj,200);
	return;
}
