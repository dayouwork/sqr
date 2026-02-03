function isActiveStatusSetHp_Font_All(obj)
{
    foreach (val in FONT_ACTIVESTATUS)
    {
        if (sq_IsValidActiveStatus(obj, val))
            return true;
    }
    return false;
}


function getFontType_Font_All(obj)
{
    if (DamsetNum < 0 || DamsetNum > 34)
        return 0;

    return DamsetNum;
}


function procAppend_Font_All(obj)
{
    local YGYPpRqQGE9pag2 = sq_getMyCharacter();
    if (!isSameObject(obj, YGYPpRqQGE9pag2))
        return;
    local d76eiGd5SF9xW_zLEtcD = obj.getVar("font_time").get_timer_vector(0);
    if (!d76eiGd5SF9xW_zLEtcD)
    {
        local iTf4yh6l02s9JPSUe7GlQNv = ::Font_Setting;

        obj.getVar("font_time").clear_vector();
        obj.getVar("font_time").push_vector(sq_GetMapIndex(sq_GetGlobaludpModuleStage()));
        obj.getVar("font_time").clear_timer_vector();
        obj.getVar("font_time").push_timer_vector();
        d76eiGd5SF9xW_zLEtcD = obj.getVar("font_time").get_timer_vector(0);
        d76eiGd5SF9xW_zLEtcD.setParameter(sq_getRandom(iTf4yh6l02s9JPSUe7GlQNv.appendageSetDelayMin, iTf4yh6l02s9JPSUe7GlQNv.appendageSetDelayMax), -1);
        d76eiGd5SF9xW_zLEtcD.resetInstant(0);

        T_FONT_VAR_TABLE = {};
        return;
    }
    local A_H8oI6ZuJ6zP71gy = sq_GetObjectTime(obj);
    if (!d76eiGd5SF9xW_zLEtcD.isOnEvent(A_H8oI6ZuJ6zP71gy))
        return;
    local iTf4yh6l02s9JPSUe7GlQNv = ::Font_Setting;

    if (obj.getVar("font_time").get_vector(0) != sq_GetMapIndex(sq_GetGlobaludpModuleStage()))
    {
        obj.getVar("font_time").clear_vector();
        obj.getVar("font_time").push_vector(sq_GetMapIndex(sq_GetGlobaludpModuleStage()));

        T_FONT_VAR_TABLE = {};
    }

    local opBzZ0EiN55jeBrDYstbh7iN = obj.getObjectManager();
    if (!opBzZ0EiN55jeBrDYstbh7iN)
        return;

    for (local BvCsHPDGozkF = 0; BvCsHPDGozkF < opBzZ0EiN55jeBrDYstbh7iN.getCollisionObjectNumber(); BvCsHPDGozkF++)
    {
        local bAYlta1i8fNdy31 = opBzZ0EiN55jeBrDYstbh7iN.getCollisionObject(BvCsHPDGozkF);
        if (bAYlta1i8fNdy31 && bAYlta1i8fNdy31.isObjectType(OBJECTTYPE_ACTIVE))
        {

            if (!CNSquirrelAppendage.sq_IsAppendAppendage(bAYlta1i8fNdy31, iTf4yh6l02s9JPSUe7GlQNv.appendagePath))
            {
                local R21NiNcOB8 = CNSquirrelAppendage.sq_AppendAppendage(bAYlta1i8fNdy31, obj, -1, false, iTf4yh6l02s9JPSUe7GlQNv.appendagePath, true);
            }
        }
    }
}



function onChangeSkillEffect_Font_All(obj, eoqgIZmfNUdO4ErKWN)
{
    local hhr4zaqgVbiP2Ce = sq_getMyCharacter();

    local _FSGjzlzqA2ctTB8J9W = eoqgIZmfNUdO4ErKWN.readDword();
    local KrI3vxTJUNpF = eoqgIZmfNUdO4ErKWN.readDword();
    local _r3KwMJBSXAoU9oW9ZXp0FD = eoqgIZmfNUdO4ErKWN.readDword();
    local AiBHRFejyRy = eoqgIZmfNUdO4ErKWN.readDword();
    local CiYqDy4pNDKadyb5 = sq_GetCNRDObjectToActiveObject(sq_GetObject(obj, _r3KwMJBSXAoU9oW9ZXp0FD, AiBHRFejyRy));
    if (!CiYqDy4pNDKadyb5)
    {
        return;
    }
    local mLekMqC10aMOa32X = eoqgIZmfNUdO4ErKWN.readBool();
    local ALrPnDOz8CjEzfy70SS2_C = eoqgIZmfNUdO4ErKWN.readDword();
    local F9SC6ERPGjx = eoqgIZmfNUdO4ErKWN.readDword();
    local PLUB6xMJyxjnNPQpoo = ::Font_Setting;

    local XDSzQFKEKceEeMHQyaHTn05 = _r3KwMJBSXAoU9oW9ZXp0FD + AiBHRFejyRy;
    local fPrBg1akvnEDXh69yZ8s3L = [];

    local T88sMxTaLIXrK = getFontType_Font_All(hhr4zaqgVbiP2Ce);
    local VrHwD5Td3UKtYgYZAF;
    switch (_FSGjzlzqA2ctTB8J9W)
    {
    case 0:
    {
        local QRHyIsBLtS40wym = eoqgIZmfNUdO4ErKWN.readDword();
        local PpqoFQr5lcSJyYN = eoqgIZmfNUdO4ErKWN.readDword();
        local yKdB5N8JHrjWMUY_53_QQcQC = sq_GetObject(obj, QRHyIsBLtS40wym, PpqoFQr5lcSJyYN);
        local DGwW7RmD7CaXRyOq = eoqgIZmfNUdO4ErKWN.readDword();
        local mm9R6FJDSeUhfQ = eoqgIZmfNUdO4ErKWN.readDword();

        if (hhr4zaqgVbiP2Ce.getTeam() == mm9R6FJDSeUhfQ &&
            (KrI3vxTJUNpF < 0 || (PLUB6xMJyxjnNPQpoo.maxLimit != 0 && KrI3vxTJUNpF > PLUB6xMJyxjnNPQpoo.maxLimit)))
        {

            ALrPnDOz8CjEzfy70SS2_C += T_FONT_TABLE.rawget(T88sMxTaLIXrK).rawget(3);
            local vbfqNyOWLHKDa;

            if (mLekMqC10aMOa32X == false)
            {
                VrHwD5Td3UKtYgYZAF = 6;
                vbfqNyOWLHKDa = sq_CreateAnimation(T_FONT_TABLE.rawget(T88sMxTaLIXrK)[0], T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + ".ani");
            }
            else
            {
                VrHwD5Td3UKtYgYZAF = 7;
                vbfqNyOWLHKDa = sq_CreateAnimation(T_FONT_TABLE.rawget(T88sMxTaLIXrK)[0], T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + ".ani");
            }
            local nGohu11FFR1 =
                [
                    vbfqNyOWLHKDa,
                    T88sMxTaLIXrK,
                    VrHwD5Td3UKtYgYZAF,
                    ALrPnDOz8CjEzfy70SS2_C,
                    F9SC6ERPGjx,
                ];
            fPrBg1akvnEDXh69yZ8s3L.push(nGohu11FFR1);
        }
        else
        {
            if (KrI3vxTJUNpF < 0)
                KrI3vxTJUNpF = 2147483647;

            if (isSameObject(CiYqDy4pNDKadyb5, hhr4zaqgVbiP2Ce))
            {
                VrHwD5Td3UKtYgYZAF = 5;
            }
            else if (
                KrI3vxTJUNpF < 0 || !yKdB5N8JHrjWMUY_53_QQcQC || (CiYqDy4pNDKadyb5.isObjectType(OBJECTTYPE_CHARACTER) && DGwW7RmD7CaXRyOq == hhr4zaqgVbiP2Ce.getTeam()))
            {
                VrHwD5Td3UKtYgYZAF = 4;
            }
            else if (
                (yKdB5N8JHrjWMUY_53_QQcQC && yKdB5N8JHrjWMUY_53_QQcQC.isMyControlObject()))
            {
                VrHwD5Td3UKtYgYZAF = !mLekMqC10aMOa32X ? 0 : 1;
                local KfkXfSp4z6Zbr5S = null;
                if (yKdB5N8JHrjWMUY_53_QQcQC.isObjectType(OBJECTTYPE_CHARACTER))
                {
                    local hGu0cUogf07myRAA9EjsqNl5 = sq_GetCNRDObjectToSQRCharacter(yKdB5N8JHrjWMUY_53_QQcQC);
                    if (hGu0cUogf07myRAA9EjsqNl5 && !sq_IsAiCharacter(hGu0cUogf07myRAA9EjsqNl5))
                        KfkXfSp4z6Zbr5S = hGu0cUogf07myRAA9EjsqNl5;
                }
                else if (yKdB5N8JHrjWMUY_53_QQcQC.isObjectType(OBJECTTYPE_PASSIVE))
                {
                    local fEdVSwqy2c_d0K94 = sq_GetCNRDObjectToCollisionObject(yKdB5N8JHrjWMUY_53_QQcQC);
                    local WfTAHKd8fW = fEdVSwqy2c_d0K94.getCollisionObjectIndex();
                    local bGasqmy3VlEHBae8Af9S = hhr4zaqgVbiP2Ce.getObjectManager();
                    for (local f7l5lOkD0FgQc = 0; f7l5lOkD0FgQc < bGasqmy3VlEHBae8Af9S.getCollisionObjectNumber(); f7l5lOkD0FgQc++)
                    {
                        local dwYekE68WXnOjEOEStKhqI = false;
                        local fOKGiVYtykcMN5wO9q7vnbA = bGasqmy3VlEHBae8Af9S.getCollisionObject(f7l5lOkD0FgQc);
                        if (fOKGiVYtykcMN5wO9q7vnbA.isObjectType(OBJECTTYPE_CHARACTER))
                        {
                            local hGu0cUogf07myRAA9EjsqNl5 = sq_GetCNRDObjectToSQRCharacter(fOKGiVYtykcMN5wO9q7vnbA);
                            if (hGu0cUogf07myRAA9EjsqNl5 && !sq_IsAiCharacter(hGu0cUogf07myRAA9EjsqNl5))
                            {
                                local aVUpiVTSbQvIy2qaPNQMrn = hGu0cUogf07myRAA9EjsqNl5.getMyPassiveObjectCount(WfTAHKd8fW);
                                for (local f7l5lOkD0FgQc = 0; f7l5lOkD0FgQc < aVUpiVTSbQvIy2qaPNQMrn; f7l5lOkD0FgQc++)
                                {
                                    local nT2KWdMIb0JWYpWGV4r6KZ = hGu0cUogf07myRAA9EjsqNl5.getMyPassiveObject(WfTAHKd8fW, f7l5lOkD0FgQc);
                                    if (nT2KWdMIb0JWYpWGV4r6KZ && isSameObject(fEdVSwqy2c_d0K94, nT2KWdMIb0JWYpWGV4r6KZ))
                                    {
                                        KfkXfSp4z6Zbr5S = hGu0cUogf07myRAA9EjsqNl5;
                                        dwYekE68WXnOjEOEStKhqI = true;
                                        break;
                                    }
                                }
                            }
                        }
                        if (dwYekE68WXnOjEOEStKhqI)
                            break;
                    }
                }
                if (KfkXfSp4z6Zbr5S)
                {
                    local lC7QlxxtGXIqkzcu = [];
                    for (local f7l5lOkD0FgQc = PLUB6xMJyxjnNPQpoo.additionMinsStaticStartIndex; f7l5lOkD0FgQc <= PLUB6xMJyxjnNPQpoo.additionMinsStaticEndIndex; f7l5lOkD0FgQc++)
                    {
                        local hNr0myIBzDve2F2IN8 = KfkXfSp4z6Zbr5S.sq_GetIntData(PLUB6xMJyxjnNPQpoo.skillIndex, f7l5lOkD0FgQc);
                        if (hNr0myIBzDve2F2IN8 != 0)
                            lC7QlxxtGXIqkzcu.push(hNr0myIBzDve2F2IN8);
                    }

                    local kkG9jKSoHqKp = lC7QlxxtGXIqkzcu.len();
                    if (kkG9jKSoHqKp > 0)
                    {

                        lC7QlxxtGXIqkzcu.sort(function(a, b) {
                            return b - a;
                        });
                        local rBBJIUEeDmFi = ALrPnDOz8CjEzfy70SS2_C;
                        local J6ax2p8756xG = 0;

                        for (local f7l5lOkD0FgQc = 0; f7l5lOkD0FgQc < kkG9jKSoHqKp; f7l5lOkD0FgQc++)
                        {
                            local ONs7nw3MJl = (KrI3vxTJUNpF * (lC7QlxxtGXIqkzcu[f7l5lOkD0FgQc] / 100.0)).tointeger();
                            local CvGyXFwHGU = ONs7nw3MJl.tostring();
                            local mo21W9btxV = [];
                            local iqMbY4op9ugq6DAPY = T_FONT_TABLE.rawget(T88sMxTaLIXrK);
                            foreach (val in CvGyXFwHGU)
                            {
                                local L2ldTx34bQZ = val.tochar();
                                mo21W9btxV.push("font" + T88sMxTaLIXrK + J6ax2p8756xG + T_FONT_NUM_PATH_TABLE[J6ax2p8756xG] + L2ldTx34bQZ);
                                mo21W9btxV.push(iqMbY4op9ugq6DAPY.rawget(0) + T_FONT_NUM_PATH_TABLE[J6ax2p8756xG] + L2ldTx34bQZ + ".ani");
                            }
                            local nGohu11FFR1 =
                                [
                                    mo21W9btxV,
                                    T88sMxTaLIXrK,
                                    J6ax2p8756xG,
                                    (rBBJIUEeDmFi + f7l5lOkD0FgQc * 3 + CvGyXFwHGU.len() * T_FONT_TABLE.rawget(T88sMxTaLIXrK).rawget(1) * PLUB6xMJyxjnNPQpoo.additionFontSizeRate * 0.6).tointeger(),
                                    F9SC6ERPGjx + 8 + f7l5lOkD0FgQc * 11,
                                    sq_GetObjectTime(hhr4zaqgVbiP2Ce),
                                    true,
                                ];
                            fPrBg1akvnEDXh69yZ8s3L.insert(0, nGohu11FFR1);
                        }
                    }
                }
            }

            else
                VrHwD5Td3UKtYgYZAF = 4;
            local CvGyXFwHGU = KrI3vxTJUNpF.tostring();
            ALrPnDOz8CjEzfy70SS2_C += CvGyXFwHGU.len() * T_FONT_TABLE.rawget(T88sMxTaLIXrK).rawget(1) / 2;
            local mo21W9btxV = [];
            local iqMbY4op9ugq6DAPY = T_FONT_TABLE.rawget(T88sMxTaLIXrK);
            foreach (val in CvGyXFwHGU)
            {
                local L2ldTx34bQZ = val.tochar();
                mo21W9btxV.push("font" + T88sMxTaLIXrK + VrHwD5Td3UKtYgYZAF + T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + L2ldTx34bQZ);
                mo21W9btxV.push(iqMbY4op9ugq6DAPY.rawget(0) + T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + L2ldTx34bQZ + ".ani");
            }
            local nGohu11FFR1 =
                [
                    mo21W9btxV,
                    T88sMxTaLIXrK,
                    VrHwD5Td3UKtYgYZAF,
                    ALrPnDOz8CjEzfy70SS2_C,
                    F9SC6ERPGjx,
                    sq_GetObjectTime(hhr4zaqgVbiP2Ce),
                    false,
                ];
            fPrBg1akvnEDXh69yZ8s3L.push(nGohu11FFR1);
        }
    }
    break;
    case 1:
    {
        local JIZNkVc2ohFwYxTd7pH9DXWq = eoqgIZmfNUdO4ErKWN.readBool();

        if (JIZNkVc2ohFwYxTd7pH9DXWq == true)
        {
            VrHwD5Td3UKtYgYZAF = (mLekMqC10aMOa32X == false) ? 2 : 3;
        }

        else
            VrHwD5Td3UKtYgYZAF = 4;
        local CvGyXFwHGU = KrI3vxTJUNpF.tostring();
        ALrPnDOz8CjEzfy70SS2_C += CvGyXFwHGU.len() / 2 * T_FONT_TABLE.rawget(T88sMxTaLIXrK).rawget(1);
        local mo21W9btxV = [];
        local iqMbY4op9ugq6DAPY = T_FONT_TABLE.rawget(T88sMxTaLIXrK);
        foreach (val in CvGyXFwHGU)
        {
            local L2ldTx34bQZ = val.tochar();
            mo21W9btxV.push("font" + T88sMxTaLIXrK + VrHwD5Td3UKtYgYZAF + T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + L2ldTx34bQZ);
            mo21W9btxV.push(iqMbY4op9ugq6DAPY.rawget(0) + T_FONT_NUM_PATH_TABLE[VrHwD5Td3UKtYgYZAF] + L2ldTx34bQZ + ".ani");
        }
        local nGohu11FFR1 =
            [
                mo21W9btxV,
                T88sMxTaLIXrK,
                VrHwD5Td3UKtYgYZAF,
                ALrPnDOz8CjEzfy70SS2_C,
                F9SC6ERPGjx,
                sq_GetObjectTime(hhr4zaqgVbiP2Ce),
                false,
            ];
        fPrBg1akvnEDXh69yZ8s3L.push(nGohu11FFR1);
    }
    break;
    }
    if (!T_FONT_VAR_TABLE.rawin(XDSzQFKEKceEeMHQyaHTn05))
    {
        T_FONT_VAR_TABLE.rawset(XDSzQFKEKceEeMHQyaHTn05,
                                            fPrBg1akvnEDXh69yZ8s3L);
    }
    else
    {
        local CqTSlJNS5UifVPZPg = T_FONT_VAR_TABLE.rawget(XDSzQFKEKceEeMHQyaHTn05);
        for (local f7l5lOkD0FgQc = 0; f7l5lOkD0FgQc < CqTSlJNS5UifVPZPg.len(); f7l5lOkD0FgQc++)
        {
            CqTSlJNS5UifVPZPg[f7l5lOkD0FgQc][4] += PLUB6xMJyxjnNPQpoo.addHeight;
        }
        for (local f7l5lOkD0FgQc = fPrBg1akvnEDXh69yZ8s3L.len() - 1; f7l5lOkD0FgQc >= 0; f7l5lOkD0FgQc--)
        {
            CqTSlJNS5UifVPZPg.insert(0, fPrBg1akvnEDXh69yZ8s3L[f7l5lOkD0FgQc]);
        }
    }
}

function drawMainCustomUI_All_Font_All(obj)
{
    local Y41quMovRheprbm = obj.getObjectManager();
    if (!Y41quMovRheprbm)
        return;
    local rZZlIuIJ0nuz1c0 = sq_GetObjectTime(obj);
    local F8PKo7QIvtuwl0clh5hvA = obj.getVar("font");
    local AagwqPPJx8hlm4 = ::Font_Setting;

    local D3BpwBl_cf_3G3B5x0hlgl = Y41quMovRheprbm.getFieldXPos(0, ENUM_DRAWLAYER_NORMAL);
    local NLNIS8F0khR = Y41quMovRheprbm.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);

    foreach (key, fontInfoVar in T_FONT_VAR_TABLE)
    {
        if (fontInfoVar.len() == 0)
        {
            T_FONT_VAR_TABLE.rawdelete(key);
            continue;
        }
        for (local wzrmgtsZGwUVDn2Cl9Rh = fontInfoVar.len() - 1; wzrmgtsZGwUVDn2Cl9Rh >= 0; wzrmgtsZGwUVDn2Cl9Rh--)
        {
            local NMktyOLPfnTqf = fontInfoVar[wzrmgtsZGwUVDn2Cl9Rh];
            local Iik1t3QoFe2Cr5LnoFtj5xS = NMktyOLPfnTqf[2];
            local ibxqjR1DgRjR08g = NMktyOLPfnTqf[4] - NLNIS8F0khR;
            if (ibxqjR1DgRjR08g < AagwqPPJx8hlm4.maxScreenLimit)
            {
                fontInfoVar.remove(wzrmgtsZGwUVDn2Cl9Rh);
                continue;
            }
            local ATeywacDKHuKVBG = NMktyOLPfnTqf[3] - D3BpwBl_cf_3G3B5x0hlgl;
            local Q6ZIQhL9qibm = NMktyOLPfnTqf[1];

            if (Iik1t3QoFe2Cr5LnoFtj5xS > 5)
            {
                local dn9gLAkiv9G2OaEdwJlG = NMktyOLPfnTqf[0];
                if (sq_IsEnd(dn9gLAkiv9G2OaEdwJlG))
                {
                    fontInfoVar.remove(wzrmgtsZGwUVDn2Cl9Rh);
                    continue;
                }

                sq_AnimationProc(dn9gLAkiv9G2OaEdwJlG);
                sq_drawCurrentFrame(dn9gLAkiv9G2OaEdwJlG, ATeywacDKHuKVBG, ibxqjR1DgRjR08g, false);
                continue;
            }
            local uXuOFiD25CGC6W = rZZlIuIJ0nuz1c0 - NMktyOLPfnTqf[5];
            if (uXuOFiD25CGC6W > AagwqPPJx8hlm4.fontMoveMaxTime)
            {
                fontInfoVar.remove(wzrmgtsZGwUVDn2Cl9Rh);
                continue;
            }
            local ul3efL_N4YL4uF = NMktyOLPfnTqf[0];
            local b4Dg7TZI5lUtkt07EPayPDyj = T_FONT_TABLE.rawget(Q6ZIQhL9qibm);
            local iBe2Vrcy6zP9OcTt;
            local MAORmP4nydBnuUJaMMIIR = 1.0;
            local fq_aDiNXtI0V = false;
            local QPFQt8cUKmOJFXJPvBn8G = 255;

            switch (Iik1t3QoFe2Cr5LnoFtj5xS)
            {
            case 1:
                iBe2Vrcy6zP9OcTt = b4Dg7TZI5lUtkt07EPayPDyj.rawget(2);
                if (uXuOFiD25CGC6W < AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime)
                {
                    MAORmP4nydBnuUJaMMIIR = sq_GetUniformVelocity(40, 125, uXuOFiD25CGC6W, AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime) / 100.0;
                    fq_aDiNXtI0V = true;
                    ATeywacDKHuKVBG = sq_GetUniformVelocity(ATeywacDKHuKVBG + 20, ATeywacDKHuKVBG - 10, uXuOFiD25CGC6W, AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime);
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g + 20, ibxqjR1DgRjR08g - 5, uXuOFiD25CGC6W, AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime);
                }
                else if (uXuOFiD25CGC6W < AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime)
                {
                    MAORmP4nydBnuUJaMMIIR = sq_GetUniformVelocity(125, 100, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime, AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime) / 100.0;
                    ATeywacDKHuKVBG = sq_GetUniformVelocity(ATeywacDKHuKVBG - 10, ATeywacDKHuKVBG, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime, AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime);
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g - 5, ibxqjR1DgRjR08g, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime, AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime - AagwqPPJx8hlm4.fontMoveCriticalFrame1SumTime);
                }
                else if (uXuOFiD25CGC6W < AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime)
                {
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g, ibxqjR1DgRjR08g - 10, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime, AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime - AagwqPPJx8hlm4.fontMoveCriticalFrame2SumTime);
                }
                else
                {
                    QPFQt8cUKmOJFXJPvBn8G = sq_GetUniformVelocity(QPFQt8cUKmOJFXJPvBn8G, 0, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime, AagwqPPJx8hlm4.fontMoveMaxTime - AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime);
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g - 10, ibxqjR1DgRjR08g - 20, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime, AagwqPPJx8hlm4.fontMoveMaxTime - AagwqPPJx8hlm4.fontMoveCriticalFrame3SumTime);
                }
                break;
            default:
                iBe2Vrcy6zP9OcTt = b4Dg7TZI5lUtkt07EPayPDyj.rawget(1);
                if (uXuOFiD25CGC6W < AagwqPPJx8hlm4.fontMoveNormalFrame1SumTime)
                {
                    MAORmP4nydBnuUJaMMIIR = sq_GetUniformVelocity(133, 100, uXuOFiD25CGC6W, AagwqPPJx8hlm4.fontMoveNormalFrame1SumTime) / 100.0;
                    fq_aDiNXtI0V = true;
                }
                else if (uXuOFiD25CGC6W < AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime)
                {
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g, ibxqjR1DgRjR08g - 10, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveNormalFrame1SumTime, AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime - AagwqPPJx8hlm4.fontMoveNormalFrame1SumTime);
                }
                else
                {
                    QPFQt8cUKmOJFXJPvBn8G = sq_GetUniformVelocity(QPFQt8cUKmOJFXJPvBn8G, 0, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime, AagwqPPJx8hlm4.fontMoveMaxTime - AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime);
                    ibxqjR1DgRjR08g = sq_GetUniformVelocity(ibxqjR1DgRjR08g - 10, ibxqjR1DgRjR08g - 20, uXuOFiD25CGC6W - AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime, AagwqPPJx8hlm4.fontMoveMaxTime - AagwqPPJx8hlm4.fontMoveNormalFrame2SumTime);
                }
                break;
            }
            if (NMktyOLPfnTqf[6])
            {
                MAORmP4nydBnuUJaMMIIR *= AagwqPPJx8hlm4.additionFontSizeRate;
                iBe2Vrcy6zP9OcTt = (iBe2Vrcy6zP9OcTt * AagwqPPJx8hlm4.additionFontSizeRate).tointeger();
            }

            local ETtNFQs8ybaZsEehz = ul3efL_N4YL4uF.len();
            for (local ixgWicMg8wOSzGM0w9 = 0; ixgWicMg8wOSzGM0w9 < ETtNFQs8ybaZsEehz; ixgWicMg8wOSzGM0w9 += 2)
            {
                local dn9gLAkiv9G2OaEdwJlG = F8PKo7QIvtuwl0clh5hvA.GetAnimationMap(ul3efL_N4YL4uF[ixgWicMg8wOSzGM0w9], ul3efL_N4YL4uF[ixgWicMg8wOSzGM0w9 + 1]);
                dn9gLAkiv9G2OaEdwJlG.setImageRateFromOriginal(MAORmP4nydBnuUJaMMIIR, MAORmP4nydBnuUJaMMIIR);

                sq_DrawSpecificFrameEffect_SIMPLE(
                    dn9gLAkiv9G2OaEdwJlG,
                    ATeywacDKHuKVBG - ixgWicMg8wOSzGM0w9 / 2 * iBe2Vrcy6zP9OcTt,
                    ibxqjR1DgRjR08g,
                    0,
                    sq_RGB(255, 255, 255),
                    sq_ALPHA(AagwqPPJx8hlm4.alpha),//QPFQt8cUKmOJFXJPvBn8G
                    fq_aDiNXtI0V);
            }
        }
    }
}