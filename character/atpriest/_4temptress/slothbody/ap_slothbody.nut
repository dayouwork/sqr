
function sq_AddFunctionName(CQp8XYSzO)
{
	CQp8XYSzO.sq_AddFunctionName("drawAppend", "drawAppend_appendage_SlothBody")
	CQp8XYSzO.sq_AddFunctionName("proc", "proc_appendage_SlothBody")
	CQp8XYSzO.sq_AddFunctionName("onStart", "onStart_appendage_SlothBody")
	CQp8XYSzO.sq_AddFunctionName("onEnd", "onEnd_appendage_SlothBody")
	CQp8XYSzO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SlothBody")
}

function onVaildTimeEnd_appendage_SlothBody(CQ3BeiW54u2)
{
	if(!CQ3BeiW54u2) return;

	local CQqF5Hls = CQ3BeiW54u2.getParent();
	local CQKpa53QXf = CQ3BeiW54u2.getSource();

	if(!CQKpa53QXf || !CQqF5Hls) {
		CQ3BeiW54u2.setValid(false);
		return;
	}

}

function proc_appendage_SlothBody(CQTQkxojktOM)
{
	if(!CQTQkxojktOM)	return;
	local CQszJtvJi = CQTQkxojktOM.getParent();
	if(!CQszJtvJi)
	{
		CQTQkxojktOM.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SlothBody(CQ6djF8p8zH)
{
	if(!CQ6djF8p8zH)	return;
	local CQeMH3LU = CQ6djF8p8zH.getParent();
	appendage_onStart_SlothBody(CQ6djF8p8zH);
	return;
}

function onEnd_appendage_SlothBody(CQXHUTp1MZ)
{
	if(!CQXHUTp1MZ)	return;
	
	local CQxa1rbFcTrl = CQXHUTp1MZ.getParent();
	CQxa1rbFcTrl = sq_GetCNRDObjectToActiveObject(CQxa1rbFcTrl);
	if(!CQxa1rbFcTrl) return;
	
	
	return;
}

function drawAppend_appendage_SlothBody(CQPeiSBns, CQBcfMPf, CQvfSjwBtj, CQDRYQjyZoSO, CQR2SOMcn)
{
	if(!CQPeiSBns) return;
	local CQiKYBA8AgL = CQPeiSBns.getParent();
	if(!CQiKYBA8AgL)
	{
		CQPeiSBns.setValid(false);
		return;
	}
	
	return;
}
