getroottable()["Font_Setting"] <-
{
  
 appendagePath = "functions/damage_font/appendage/ap_all_font.nut",
  
 appendageSetDelayMin = 150,
 appendageSetDelayMax = 250,
  
 appendageActivestatusDelay = 100,
  
 maxScreenLimit = 50,
  
 criticalRate = 100,
  
 addHeight = -20,
  
 targetHeightRate = 0.7,
  
 alpha = 255,
  
 activestatusMaxLimit = 100,
  
 maxLimit = 9999999,
  
 skillIndex = 254,
  
 fontTypeStaticIndex = 21,
  
 additionMinsStaticStartIndex = 1,
 additionMinsStaticEndIndex = 20,
  
 additionFontSizeRate = 0.60,

 fontMoveMaxTime = 880,

 fontMoveNormalFrame1SumTime = 200,
 fontMoveNormalFrame2SumTime = 800,

 fontMoveCriticalFrame1SumTime = 100,
 fontMoveCriticalFrame2SumTime = 200,
 fontMoveCriticalFrame3SumTime = 800,
};


sq_RunScript("functions/damage_font/function.nut"); 

sq_RunScript("functions/damage_font/info.nut"); 

 maxFont <- 0;//������������(���������)
 skinhousemainset <- 0;//����������������(UI��̪���)
 DamsetPageNum <- 0;//����������������(UI��̪���)
 SkinXPos <- 205;//������������X����
 SkinYPos <- 88;//������������Y����
 DamsetNum <- 0;//������������(UI��̪���)
 AlphaControlButtonXpos <- 421; //������٥������X���(UI��̪�������)
 AlphaControlButtonYpos <- 443; //������٥������Y���
 HeightControlButtonXpos <- 421; //������٥������X���(UI��̪�������)
 HeightControlButtonYpos <- 473; //������٥������Y���
 InFontSkin <- false;//�����������������(UI��̪���)

function Skinhouse_Ui(obj)
{
	local fontSetting = ::Font_Setting;
	maxFont = sq_GetIntData(obj, fontSetting.skillIndex, fontSetting.fontTypeStaticIndex);
	//����ESC����μ��
	if (sq_IsKeyDown(OPTION_HOTKEY_MENU_SYSTEM__CLOSE_ALL_WINDOW, ENUM_SUBKEY_TYPE_ALL))
	{
		skinhousemainset = 0;
	}

	if (sq_GetPopupWindowMainCotrol(64))
	{
		local SkinWarehouseSwitch = AniOperation(obj);//���������ͷ��μ
		SkinWarehouseSwitch.DrawAniNow("SkinWarehouseSwitch", "ui/hud/animation/hud_font.ani", 724, 250, 28, 28);

		if (SkinWarehouseSwitch.isInRect())
		{
			SkinWarehouseSwitch.SetAni("SkinWarehouseSwitchClick", "ui/hud/animation/hud_font_click.ani");
			SkinWarehouseSwitch.DrawAni();
		}

		if (SkinWarehouseSwitch.isActive())
		{
			if (skinhousemainset == 0)
			{
				skinhousemainset = 1;
			}
			else
			{
				skinhousemainset = 0;
			}
		}

		if (skinhousemainset == 1)//ͣ��������
		{

			//�ͣ�����
			local SkinWarehouseSwitch = AniOperation(obj);
			if (InFontSkin)
			{
				SkinWarehouseSwitch.DrawAniFrame("FontWarehouse", "common/font/fontskin.ani", SkinXPos, SkinYPos, 260, 400, 1);
			}
			else
			{
				SkinWarehouseSwitch.DrawAniFrame("FontWarehouse", "common/font/fontskin.ani", SkinXPos, SkinYPos, 260, 400, 0);
			}

			if (SkinWarehouseSwitch.isActive())
			{
				InFontSkin = true;
			}

			if (IMouse.IsLBDown())
			{
				if (IMouse.GetXPos() < SkinXPos || IMouse.GetXPos() > SkinXPos + 260 || IMouse.GetYPos() < SkinYPos || IMouse.GetYPos() > SkinYPos + 400)
				{
					InFontSkin = false;
				}
			}

			DamSetDraw(obj);
			if (DamsetNum > maxFont)//��������������������������������
			{
				DamsetNum = maxFont;//����������������������������
			}

			local leftButton = AniOperation(obj);//�?����?
			leftButton.DrawAniFrame("LeftButtonAni", "common/font/fontskin.ani", SkinXPos + 100, SkinYPos + 340, 13, 14, 3);

			if (leftButton.isActive())
			{
				if (DamsetPageNum > 0)
				{
					DamsetPageNum -= 1;
				}
				else
				{
					DamsetPageNum = 0;
				}
			}

			local rightButton = AniOperation(obj);//��?����?
			rightButton.DrawAniFrame("RightButtonAni", "common/font/fontskin.ani", SkinXPos + 160, SkinYPos + 340, 13, 14, 4);

			if (rightButton.isActive())
			{
				if (DamsetPageNum < 5)//����ʦ�� �������������� ��������6������ 34������ �� 6 = 5.67  ����?5������ا���5������ʦ��?���� ��ө��������5 ����������6
				{
					DamsetPageNum += 1;
				}
				else
				{
					DamsetPageNum = 6;
				}
			}

			local alphaControlButton = AniOperation(obj);//���������٥�������?
			alphaControlButton.DrawAniFrame("AlphaControlButtonAni", "common/font/fontskin.ani", AlphaControlButtonXpos, AlphaControlButtonYpos, 10, 14, 8);

			local heightControlButton = AniOperation(obj);//���������٥�������?
			heightControlButton.DrawAniFrame("AlphaControlButtonAni", "common/font/fontskin.ani", HeightControlButtonXpos, HeightControlButtonYpos, 10, 14, 8);

			if (IMouse.IsLBDown() && IMouse.GetXPos() > SkinXPos + 76 && IMouse.GetXPos() < SkinXPos + 217 && IMouse.GetYPos() > AlphaControlButtonYpos && IMouse.GetYPos() < AlphaControlButtonYpos + 14)//�����������
			{
				AlphaControlButtonXpos = IMouse.GetXPos();//������?X����������X���
				local alphaRate = AlphaControlButtonXpos - SkinXPos - 76;
				fontSetting.alpha = ((alphaRate.tofloat() / 140.0) * 255).tointeger();
			}

			if (IMouse.IsLBDown() && IMouse.GetXPos() > SkinXPos + 76 && IMouse.GetXPos() < SkinXPos + 217 && IMouse.GetYPos() > HeightControlButtonYpos && IMouse.GetYPos() < HeightControlButtonYpos + 14)//�����������
			{
				HeightControlButtonXpos = IMouse.GetXPos();//������?X����������X���
				local heightRate = HeightControlButtonXpos - SkinXPos - 76;
				fontSetting.targetHeightRate = heightRate.tofloat() / 140.0;
			}
		}
	}
}
function DamSetDraw(obj)//߿��������������
{

	local fontSetting = ::Font_Setting;
	for (local i = 0; i < 6; i++)//���߿����������
	{
		local xpos = SkinXPos + 20;
		local ypos = SkinYPos + 44 + (i * 52);//��������Y���

		local fontIndex = i + (DamsetPageNum * 6);



		local fontIcon = AniOperation(obj);
		fontIcon.SetAniALPHA(fontSetting.alpha);//����������٥��
		fontIcon.DrawAniFrame("FontIcon", "common/damage/new_num/damsetnumicon.ani", xpos, ypos, 28, 28, fontIndex);

		local aniObject = obj.getVar().GetAnimationMap("FontShow", "common/font/fontshow.ani");
		sq_DrawSpecificFrame(aniObject, xpos + 50, ypos, false, fontIndex, false, 1.0);

		

		if (fontIcon.isActive())//��������������������Ӥ̪
		{
			if (fontIndex <= maxFont)//������������������ ������� ��������
			{
				DamsetNum = fontIndex;//������������
			}
			else
			{
				DamsetNum = maxFont;//������������
			}
		}

		if (DamsetNum == fontIndex)
		{
			local setFont = AniOperation(obj);//������������ani
			setFont.DrawAniFrame("SetFont", "common/font/fontskin.ani", xpos, ypos, 20, 20, 2);
		}

		if (fontIndex > maxFont)
		{
			local isLocking = AniOperation(obj);//������������ani
			isLocking.DrawAniFrame("IsLocking", "common/font/fontskin.ani", xpos, ypos, 20, 20, 7);
		}

	}
}





////////////////////////////////class AniOperation/////////////////////////////////////////////////////
class AniOperation
{
	obj = null;//����
	AniID = null;//��?Ψһ��?��
	AniPATH = null;//��??��·��
	AniIMouse = null;//���
	AniXPos = 0;//�L�Ƶ�X����
	AniYPos = 0;//�L�Ƶ�Y����
	AniWidth = 20;//����
	AniLength = 20;//�߶�
	AniALPHA = sq_ALPHA(255);//͸����
	AniRewind = false;//�Ƿ��Ԅ��ز�
	AniObject = null;//��?����

	constructor(parameterObj)
	{
		this.obj = parameterObj;
		this.AniIMouse = IMouse;
	}

	//?��ani
	function SetAni(aniID, aniPATH)
	{
		this.AniID = aniID;
		this.AniPATH = aniPATH;
		this.AniObject = this.obj.getVar().GetAnimationMap(this.AniID, this.AniPATH);//?ȡ��?����
	}

	//?��ani����
	function SetAniPos(aniXPos, aniYPos)
	{
		this.AniXPos = aniXPos;
		this.AniYPos = aniYPos;
	}

	//?��ani?������
	function SetAniRange(aniWidth, aniLength)
	{
		this.AniWidth = aniWidth;
		this.AniLength = aniLength;
	}

	//?��ani��
	function SetAniFrame(index)
	{
		this.AniObject.setCurrentFrameWithChildLayer(index);//?�Ä�?��
	}

	//�L��ani
	function DrawAni()
	{
		isDown();
		sq_AnimationProc(this.AniObject);//?���?
		sq_DrawCurrentFrameEffect_SIMPLE(this.AniObject, this.AniXPos, this.AniYPos, sq_RGB(255, 255, 255), this.AniALPHA, false);//������?
	}

	//����L��ani
	function DrawAniNow(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		DrawAni();
	}

	//����L��aniָ����
	function DrawAniFrame(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength, frame)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		SetAniFrame(frame);
		DrawAni();
	}

	//����L�Ƴ�?��?
	function DrawRoutineButton(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength, defaultFrame, downFrame)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		if (isInRect())//��������?�õķ�����
		{
			SetAniALPHA(55);
			SetAniRGB(0, 0, 255);
		}
		if (!isDown())//������?�а���
		{
			this.AniObject.setCurrentFrameWithChildLayer(defaultFrame);//?�Ä�?��
		}
		else if (isDown())//��t�����˰���
		{
			this.AniObject.setCurrentFrameWithChildLayer(downFrame);//?�Ä�?��
		}
		DrawAni();
	}

	//����L���Զ��x��?
	function DrawCustomButton(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength, r, g, b, focusALPHA, defaultFrame, downFrame)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		if (isInRect())//��������?�õķ�����
		{
			SetAniALPHA(focusALPHA);
			SetAniRGB(r, g, b);
		}
		if (!isDown())//������?�а���
		{
			this.AniObject.setCurrentFrameWithChildLayer(defaultFrame);//?�Ä�?��
		}
		else if (isDown())//��t�����˰���
		{
			this.AniObject.setCurrentFrameWithChildLayer(downFrame);//?�Ä�?��
		}
		DrawAni();
	}

	//����L���Զ��x����?�D����?
	function DrawCustomFocusButton(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength, focusFrame, defaultFrame, downFrame)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		if (isInRect())//��������?�õķ�����
		{
			this.AniObject.setCurrentFrameWithChildLayer(focusFrame);//?�Ä�?��
		}
		if (!isDown())//������?�а���
		{
			this.AniObject.setCurrentFrameWithChildLayer(defaultFrame);//?�Ä�?��
		}
		else if (isDown())//��t�����˰���
		{
			this.AniObject.setCurrentFrameWithChildLayer(downFrame);//?�Ä�?��
		}
		DrawAni();
	}

	//����L�Ƽ���ANI
	function DrawCustomClip(aniID, aniPATH, aniXPos, aniYPos, aniWidth, aniLength, xPos, yPos, exXPos, exYPos)
	{
		SetAni(aniID, aniPATH);
		SetAniPos(aniXPos, aniYPos);
		SetAniRange(aniWidth, aniLength);
		if (exYPos <= 1.0) exYPos = 1.0;
		setClip(xPos, yPos, exXPos, exYPos);
		sq_AnimationProc(this.AniObject);
		sq_drawCurrentFrame(this.AniObject, this.AniXPos, this.AniYPos, false);
		releaseClip();
	}

	//?�Ì���
	function SetAniSize(aniWidth, aniLength, aniNewWidth, aniNewLength)
	{
		this.AniObject.setImageRateFromOriginal(aniWidth / aniNewWidth, aniLength / aniNewLength);//?��ani ����?�߶���
	}

	//?��ani���
	function SetAniMouse(Mouse)
	{
		this.AniIMouse = Mouse;
	}

	//?��ani��?
	function SetAniButton(defaultFrame, clickFrame)
	{
		if (!isDown())//������?�а���
		{
			this.AniObject.setCurrentFrameWithChildLayer(defaultFrame);//?�Ä�?��?0
		}
		else if (isDown())//��t�����˰���
		{
			this.AniObject.setCurrentFrameWithChildLayer(clickFrame);//?�Ä�?��?1
		}
	}



	//?��ani͸����
	function SetAniALPHA(alpha)
	{
		this.AniALPHA = sq_ALPHA(alpha);
	}

	//?��ani�ز�
	function SetRewind(bools)
	{
		if (bools && sq_IsEnd(this.AniObject))
		{
			sq_Rewind(this.AniObject);
		}
	}

	//?��ani����
	function SetAniObject(ani)
	{
		this.AniObject = ani;
	}

	//?ȡani����
	function GetAniObject()
	{
		return this.AniObject;
	}

	//?��aniRGB
	function SetAniRGB(R, G, B)
	{
		local effectType = GRAPHICEFFECT_DODGE;//��?Ч��
		local pEffectType = this.AniObject.GetCurrentFrame().GetGraphicEffect();//�õ�ani��ǰ����Ч��
		if (pEffectType != effectType)//�����?Ч���ͮ�ǰ��?�õ�Ч����һ��
		{
			this.AniObject.setEffectLayer(true, effectType, false, sq_RGB(R, G, B), this.AniALPHA, true, true);//?�Ä�?Ч��
		}
	}

	//����Ƿ��Ƅӵ���?�Ⱥ���
	function isInRect()
	{
		if (this.AniWidth != null && this.AniLength != null)
		{
			local mouseX = this.AniIMouse.GetXPos();
			local mouseY = this.AniIMouse.GetYPos();
			if (sq_IsIntersectRect(mouseX, mouseY, 5, 5, this.AniXPos, this.AniYPos, this.AniWidth, this.AniLength))
			{
				return true;
			}
			return false;
		}
	}

	//���?�Ȱ�����˺���
	function isDown()
	{
		if (isInRect() && this.AniIMouse.IsLBDown())
		{
			this.obj.getVar(this.AniID).setBool(0, true);
			return true;
		}
		return false;
	}

	//�Ƿ��?����ˆΓ�����
	function isActive()
	{
		if (isInRect() && this.AniIMouse.IsLBUp() && this.obj.getVar(this.AniID).getBool(0))
		{
			this.obj.getVar(this.AniID).setBool(0, false);
			return true;
		}
		return false;
	}
}


