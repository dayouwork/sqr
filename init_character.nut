
function sq_InitFrameIndices(obj)
{
	if (!obj)
		return -1;

	// ???
	if (sq_getJob(obj) == ENUM_CHARACTERJOB_AT_MAGE)
	{
		// ???? ? ?? ????? ??? ??? ??
		obj.sq_JumpUpStartFrame(1);
		obj.sq_JumpDownStartFrame(3);
		obj.sq_JumpLandStartFrame(9);
	
	
		// ??? ???? ? ?? ????? ??? ??? ??
		obj.sq_SetDownUpFrame(2);
		obj.sq_SetDownDownFrame(2);
		obj.sq_SetDownBounceUpFrame(2);
		obj.sq_SetDownBounceDownFrame(3);
		obj.sq_SetDownLieFrame(4);


		obj.sq_AddAttackCancelStartFrame(3);	// 1? ?? ???
		obj.sq_AddAttackCancelStartFrame(3);	// 2? ?? ???
		obj.sq_AddAttackCancelStartFrame(3);	// 3? ?? ???
		
		
		
		// ??? ?? ??? ?? ??
		obj.sq_SetSoundTagCreatureCommand("MW_CMDPET");
		obj.sq_SetSoundTagLackMp("MW_NOMANA");
		obj.sq_SetSoundTagCoolTime("R_MW_COOLTIME");
		obj.sq_SetSoundTagDie("MW_DIE");
		obj.sq_SetSoundTagBackStepStart("MW_BACK");
		obj.sq_SetSoundTagThrowItem("R_MW_THROW");
		
		
		// ??? ??? ??
		obj.setThrowObjectAnimationIndex(3);
		obj.setThrowObjectZDistance(65);
		obj.setThrowObjectXDistance(45);
		obj.setThrowObjectFrameIndex(1);
	}
	else if(sq_getJob(obj) == 6)
	{
		obj.setThrowObjectZDistance(85);
		obj.setThrowObjectXDistance(40);
		
		obj.sq_SetSoundTagCreatureCommand("PW_CMDPET");
		obj.sq_SetSoundTagLackMp("R_PW_NOMANA");
		obj.sq_SetSoundTagCoolTime("R_PW_COOLTIME");
		obj.sq_SetSoundTagDie("PW_DIE");
		obj.sq_SetSoundTagBackStepStart("PW_BACK");
		obj.sq_SetSoundTagThrowItem("R_PW_THROW");
	}
	else if (sq_getJob(obj) == ENUM_CHARACTERJOB_CREATOR_MAGE)
	{
		obj.sq_SetSoundTagCreatureCommand("SW_CMDPET");
		obj.sq_SetSoundTagLackMp("R_SW_NOMANA");
		obj.sq_SetSoundTagCoolTime("R_SW_COOLTIME");
		obj.sq_SetSoundTagDie("R_SW_DIE");
		obj.sq_SetSoundTagBackStepStart("R_SW_JUMP");
		obj.sq_SetSoundTagThrowItem("SW_THROW");
		
		obj.setThrowObjectAnimationIndex(3);
		obj.setThrowObjectZDistance(65);
		obj.setThrowObjectXDistance(45);
		obj.setThrowObjectFrameIndex(1);
	}

	return 0;
}




// ?????? ???? ?????
function create_CreatorMage(obj)
{
}

// ?? ???? ??? ??? ???? ???? ???.
function onSetCharacter(obj)
{
	print(" onSetCharacter:" + obj + " job:" + sq_getJob(obj));	
	sq_SetExSkillSlotVisible(true);
	sq_SetSkillSlotVisible(5, true);
	sq_SetSkillSlotEnable(5, true);
	local SKILLICON_START_X = 538;
	local SKILLICON_START_Y = 558;
	
	for (local i = 0; i < 6; i++)
		sq_SetSkillSlotPos(i, SKILLICON_START_X + (i*30), SKILLICON_START_Y);
		
	if(sq_getJob(obj) == 10)
		ENUM_VEGABOND_WEAPONINFO = {  };
	
}








