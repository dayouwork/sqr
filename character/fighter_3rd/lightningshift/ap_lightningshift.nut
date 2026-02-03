
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_lightningshift")//����
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_lightningshift")//ap̿����
}

function lightningshiftspectrumAppendage(appendage, obj, var)
{
	if (obj.getVar(var).getBool(0) == true)
	{
		local spectrumAppendage = appendage.sq_GetOcularSpectrum(var);
		if(!spectrumAppendage)
		{
			spectrumAppendage = appendage.sq_AddOcularSpectrum(var, obj, obj, 1000);
		}
		sq_SetParameterOcularSpectrum(spectrumAppendage, 800, 1000, true, sq_RGBA(255, 255, 255, 150), sq_RGBA(255, 255, 255, 0), 2, 2, 2);
		obj.getVar(var).setBool(0,false);
	}else if (obj.getVar(var).getBool(0) == false)
	{
		local spectrumAppendage = appendage.sq_GetOcularSpectrum(var);
		if(spectrumAppendage)
		{
			spectrumAppendage.endCreateSpectrum();
		}
	}
}

function proc_appendage_lightningshift(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	if (!obj)
	{
		appendage.setValid(false);
		return;
	}
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 0);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 1);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 2);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 3);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 4);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 5);
	lightningshiftspectrumAppendage(appendage, obj, "lightningshift" + 6);
}

function onEnd_appendage_lightningshift(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	if(appendage.sq_GetOcularSpectrum("lightningshift"))
	{
		spectrumAppendage.endCreateSpectrum();
	}
}