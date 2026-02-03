
function setCustomData_po_ChangQing_751675335_Demoniclancer(obj, receiveData)
{
	if(!obj) return;
	local SkillId = receiveData.readDword();
	obj.getVar("skill").clear_vector();
	obj.getVar("skill").push_vector(SkillId);
	
	return;
}

function setState_po_ChangQing_751675335_Demoniclancer(obj, state, datas)
{
	if(!obj) return;
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return;
}

function procAppend_po_ChangQing_751675335_Demoniclancer(obj)
{
	if(!obj) return;
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return;
}

function onEndCurrentAni_po_ChangQing_751675335_Demoniclancer(obj)
{
	if(!obj) return;
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return;
}

function onTimeEvent_po_ChangQing_751675335_Demoniclancer(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return false;
	local SkillId = obj.getVar("skill").get_vector(0);
	return false;
}

function onKeyFrameFlag_po_ChangQing_751675335_Demoniclancer(obj, flagIndex)
{
	if (!obj) return false;
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return false;
}

function onAttack_po_ChangQing_751675335_Demoniclancer(obj, damager, boundingBox, isStuck)
{
	if(!obj) return 0;
	local SkillId = obj.getVar("skill").get_vector(0);
		
	return 0;
}

function onChangeSkillEffect_po_ChangQing_751675335_Demoniclancer(obj, skillIndex, receiveData)
{
	if(!obj) return;
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return;
}

function destroy_po_ChangQing_751675335_Demoniclancer(obj)
{
	local SkillId = obj.getVar("skill").get_vector(0);
	
	return;
}









