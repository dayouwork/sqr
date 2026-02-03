//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ?????1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?{???????A???|?i?H???{?C

function checkExecutableSkill_gunner_seventhflow(ebYLTkFLACk2xUbR_Z97) {
    if (!ebYLTkFLACk2xUbR_Z97) return false;
    local r_iyJcY7Xd = ebYLTkFLACk2xUbR_Z97.sq_IsUseSkill(240);
    if (r_iyJcY7Xd) {
        ebYLTkFLACk2xUbR_Z97.sq_IntVectClear();
        ebYLTkFLACk2xUbR_Z97.sq_IntVectPush(0);
        ebYLTkFLACk2xUbR_Z97.sq_AddSetStatePacket(240, STATE_PRIORITY_USER, true);
        return true;
    }
    return false;
}

function checkCommandEnable_gunner_seventhflow(FP45REHJTI) {
    if (!FP45REHJTI) return false;
    local eGZbdCpsy_DQJbQj40GQOq2 = FP45REHJTI.sq_GetState();
    if (eGZbdCpsy_DQJbQj40GQOq2 == STATE_STAND)
        return true;
    if (eGZbdCpsy_DQJbQj40GQOq2 == STATE_ATTACK) {
        return FP45REHJTI.sq_IsCommandEnable(240);
    }
    return true;
}

function onSetState_gunner_seventhflow(FP45REHJTI, eGZbdCpsy_DQJbQj40GQOq2, DK5CZRTIkjTKtjU4vxN3N, dn2wAJK8rLD8) {
    if (!FP45REHJTI) return;
    local WJhlEs49jZAwYaP3rrMSQ = FP45REHJTI.sq_GetVectorData(DK5CZRTIkjTKtjU4vxN3N, 0);
    FP45REHJTI.setSkillSubState(WJhlEs49jZAwYaP3rrMSQ);
    local ELIZGKoeD46R9y71sPX = FP45REHJTI.sq_GetVectorData(DK5CZRTIkjTKtjU4vxN3N, 1);
    if (ELIZGKoeD46R9y71sPX != -1) FP45REHJTI.setDirection(ELIZGKoeD46R9y71sPX);
    local KUo05c740T = FP45REHJTI.sq_GetVectorData(DK5CZRTIkjTKtjU4vxN3N, 2);
    FP45REHJTI.getVar("state").clear_vector();
    FP45REHJTI.getVar("state").push_vector(KUo05c740T);

    if (KUo05c740T == -1)
        FP45REHJTI.sq_StopMove();
    FP45REHJTI.getVar("move").clear_vector();
    FP45REHJTI.getVar("move").push_vector(FP45REHJTI.getXPos());
    FP45REHJTI.getVar("move").push_vector(FP45REHJTI.getYPos());
    switch (WJhlEs49jZAwYaP3rrMSQ) {
        case 0:
            FP45REHJTI.sq_SetCurrentAnimation(149);
            local zrXobDAnrKr6U51wxBeLu = sq_GetSkillLevel(FP45REHJTI, 240);
            FP45REHJTI.getVar().clear_vector();
            FP45REHJTI.getVar().push_vector(100);
            FP45REHJTI.getVar().push_vector(sq_GetLevelData(FP45REHJTI, 240, 2, zrXobDAnrKr6U51wxBeLu));
            FP45REHJTI.getVar().push_vector(sq_GetLevelData(FP45REHJTI, 240, 3, zrXobDAnrKr6U51wxBeLu));
            break;
        case 1:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(136);
                    FP45REHJTI.getVar("move").push_vector(100);
                    FP45REHJTI.getVar("move").push_vector(-100);

                    sq_CreateParticle("character/gunner/effect/animation/seventhflow/dust_particle/dust.ptl", FP45REHJTI, 0, 0, 0, true, 250, 0, 25);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(137);
                    break;
            }
            break;
        case 2:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(138);
                    FP45REHJTI.getVar("move").push_vector(100);
                    FP45REHJTI.getVar("move").push_vector(200);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(139);
                    break;
            }
            break;
        case 3:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(140);
                    FP45REHJTI.getVar("move").push_vector(100);
                    FP45REHJTI.getVar("move").push_vector(-200);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(141);
                    break;
            }
            break;
        case 4:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(142);
                    FP45REHJTI.getVar("move").push_vector(100);
                    FP45REHJTI.getVar("move").push_vector(150);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(143);
                    break;
            }
            break;
        case 5:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(144);
                    FP45REHJTI.getVar("move").push_vector(100);
                    FP45REHJTI.getVar("move").push_vector(-150);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(145);
                    break;
            }
            break;
        case 6:
            switch (KUo05c740T) {
                case 0:
                    FP45REHJTI.sq_SetCurrentAnimation(146);
                    FP45REHJTI.getVar("move").push_vector(25);
                    FP45REHJTI.getVar("move").push_vector(20);
                    break;
                case 1:
                    FP45REHJTI.sq_SetCurrentAnimation(147);
                    FP45REHJTI.getVar("move").push_vector(75);
                    FP45REHJTI.getVar("move").push_vector(55);
                    if (FP45REHJTI.sq_IsMyControlObject())
                        sq_flashScreen(FP45REHJTI, 0, FP45REHJTI.sq_GetDelaySum(), 200, 120, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                    break;
            }
            break;
        case 7:
            FP45REHJTI.sq_SetCurrentAnimation(148);

            sq_RemoveParticle("character/gunner/effect/animation/seventhflow/dust_particle/dust.ptl", FP45REHJTI);
            break;
    }

    local yttdysi = FP45REHJTI.getVar().get_vector(0);
    if (yttdysi < 100) yttdysi = 100;
    local rate = yttdysi * 0.01;
    FP45REHJTI.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, rate, rate);
}

function onKeyFrameFlag_gunner_seventhflow(jj8bDPMzpNpT, PtZwKAA2Th3_hY2Ocscv) {
    if (!jj8bDPMzpNpT) return false;
    local KWCwi2Aja_eRpjKWkJRD6Y = jj8bDPMzpNpT.getSkillSubState();
    switch (KWCwi2Aja_eRpjKWkJRD6Y) {
        case 0:
            if (jj8bDPMzpNpT.sq_IsMyControlObject())
                if (PtZwKAA2Th3_hY2Ocscv == 1)
                    sq_flashScreen(jj8bDPMzpNpT, 0, 60, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
                else if (PtZwKAA2Th3_hY2Ocscv == 2)
                sq_flashScreen(jj8bDPMzpNpT, 0, 60, 180, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
            break;
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
            if (PtZwKAA2Th3_hY2Ocscv == 1)
                if (jj8bDPMzpNpT.sq_IsMyControlObject()) {
                    sq_SetMyShake(jj8bDPMzpNpT, 2, 80);
                    sq_flashScreen(jj8bDPMzpNpT, 0, 0, 80, 70, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

                    jj8bDPMzpNpT.sq_StartWrite();
                    jj8bDPMzpNpT.sq_WriteDword(240);
                    jj8bDPMzpNpT.sq_WriteDword(KWCwi2Aja_eRpjKWkJRD6Y);
                    jj8bDPMzpNpT.sq_WriteDword(jj8bDPMzpNpT.sq_GetBonusRateWithPassive(240, 240, 0, 1.0));
                    jj8bDPMzpNpT.sq_SendCreatePassiveObjectPacket(24371, 0, 0, 0, 0);
                }
            break;
        case 6:
            local tbf3BDGRG8 = 0.0;
            switch (PtZwKAA2Th3_hY2Ocscv) {
                case 1:
                    tbf3BDGRG8 = 2.6179799999999998;
                    break;
                case 2:
                    tbf3BDGRG8 = 2.094384;
                    break;
                case 3:
                    tbf3BDGRG8 = 1.5707879999999999;
                    break;
                case 4:
                    tbf3BDGRG8 = 1.047192;
                    break;
                case 5:
                    tbf3BDGRG8 = 0.8726599999999999;
                    break;
            }

            local ZTM0mI_RajKd5ye73cLAS8 = sq_AddDrawOnlyAniFromParent(jj8bDPMzpNpT, "character/gunner/effect/animation/seventhflow/6/6_shoot_2.ani", 0, 0, 120);
            sq_SetCustomRotate(ZTM0mI_RajKd5ye73cLAS8, tbf3BDGRG8);

            if (jj8bDPMzpNpT.sq_IsMyControlObject()) {
                sq_SetMyShake(jj8bDPMzpNpT, 5, 80);
                sq_flashScreen(jj8bDPMzpNpT, 0, 0, 30, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

                jj8bDPMzpNpT.sq_StartWrite();
                jj8bDPMzpNpT.sq_WriteDword(240);
                jj8bDPMzpNpT.sq_WriteDword(KWCwi2Aja_eRpjKWkJRD6Y);
                jj8bDPMzpNpT.sq_WriteDword(jj8bDPMzpNpT.sq_GetBonusRateWithPassive(240, 240, 0, 1.0));
                jj8bDPMzpNpT.sq_SendCreatePassiveObjectPacket(24371, 0, 0, 0, 0);
            }
            break;
        case 7:
            if (PtZwKAA2Th3_hY2Ocscv == 2)
                if (jj8bDPMzpNpT.sq_IsMyControlObject()) {
                    sq_flashScreen(jj8bDPMzpNpT, 0, 150, 200, 120, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

                    jj8bDPMzpNpT.sq_StartWrite();
                    jj8bDPMzpNpT.sq_WriteDword(240);
                    jj8bDPMzpNpT.sq_WriteDword(KWCwi2Aja_eRpjKWkJRD6Y);
                    jj8bDPMzpNpT.sq_WriteDword(jj8bDPMzpNpT.sq_GetBonusRateWithPassive(240, 240, 1, 1.0));
                    jj8bDPMzpNpT.sq_SendCreatePassiveObjectPacket(24371, 0, 0, 0, 0);
                }
            break;
    }
    return true;
}

function onProc_gunner_seventhflow(WSfvNc58qROiM4NVRb) {
    if (!WSfvNc58qROiM4NVRb) return;
    if (WSfvNc58qROiM4NVRb.getVar("move").size_vector() != 4) return;
    local Mu748LO4qTgYk4ccN9GxR = WSfvNc58qROiM4NVRb.getCurrentAnimation();
    local CsUGPix2FgZueogItTyjCcDB = sq_GetCurrentTime(Mu748LO4qTgYk4ccN9GxR);
    local azm0FJ260dFga9 = Mu748LO4qTgYk4ccN9GxR.getDelaySum(false);
    local Y7K0FqZr7uC9yr3g = WSfvNc58qROiM4NVRb.getVar("move");
    local SvvHC20nKqwVEoCcHH = sq_GetDistancePos(Y7K0FqZr7uC9yr3g.get_vector(0), WSfvNc58qROiM4NVRb.getDirection(),
        sq_GetUniformVelocity(0, Y7K0FqZr7uC9yr3g.get_vector(2), CsUGPix2FgZueogItTyjCcDB, azm0FJ260dFga9));
    local ODw7pylALUGZBMrUGRWI4 = Y7K0FqZr7uC9yr3g.get_vector(1) + sq_GetUniformVelocity(0, Y7K0FqZr7uC9yr3g.get_vector(3), CsUGPix2FgZueogItTyjCcDB, azm0FJ260dFga9);
    if (WSfvNc58qROiM4NVRb.isMovablePos(SvvHC20nKqwVEoCcHH, ODw7pylALUGZBMrUGRWI4)) {
        sq_setCurrentAxisPos(WSfvNc58qROiM4NVRb, 0, SvvHC20nKqwVEoCcHH);
        sq_setCurrentAxisPos(WSfvNc58qROiM4NVRb, 1, ODw7pylALUGZBMrUGRWI4);
    } else
        WSfvNc58qROiM4NVRb.getVar("move").clear_vector();
}

function onProcCon_gunner_seventhflow(UkMv2gRMWzCW6DpNKfS5K) {
    if (!UkMv2gRMWzCW6DpNKfS5K) return;
    sq_SetKeyxEnable(UkMv2gRMWzCW6DpNKfS5K, E_DASH_COMMANDS_1, true);
    sq_SetKeyxEnable(UkMv2gRMWzCW6DpNKfS5K, E_DASH_COMMANDS_2, true);

    if (sq_IsEnterCommand(UkMv2gRMWzCW6DpNKfS5K, E_DASH_COMMANDS_1) || sq_IsEnterCommand(UkMv2gRMWzCW6DpNKfS5K, E_DASH_COMMANDS_2)) {
        local CqGdoPWJJXKaKRi = UkMv2gRMWzCW6DpNKfS5K.getVar().get_vector(0);

        if (CqGdoPWJJXKaKRi < UkMv2gRMWzCW6DpNKfS5K.getVar().get_vector(2)) {
            sq_BinaryStartWrite();
            sq_BinaryWriteWord(1);
            sq_BinaryWriteDword(CqGdoPWJJXKaKRi + UkMv2gRMWzCW6DpNKfS5K.getVar().get_vector(1));
            sq_SendChangeSkillEffectPacket(UkMv2gRMWzCW6DpNKfS5K, 240);
        }
    }
}

function onChangeSkillEffect_gunner_seventhflow(UkMv2gRMWzCW6DpNKfS5K, CqGdoPWJJXKaKRi, tkQRK16uDc8) {
    if (!UkMv2gRMWzCW6DpNKfS5K) return;
    local ljQhZybHOI6CfDR = UkMv2gRMWzCW6DpNKfS5K.getVar("state").get_vector(0);
    if (ljQhZybHOI6CfDR == 0 && CqGdoPWJJXKaKRi == 240) {
        local FDVUIAipvt = tkQRK16uDc8.readWord();
        switch (FDVUIAipvt) {
            case 1:
                local X3bWFQrxjallW6zhh = tkQRK16uDc8.readDword();
                local rate = X3bWFQrxjallW6zhh * 0.01;
                UkMv2gRMWzCW6DpNKfS5K.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, rate, rate);
                UkMv2gRMWzCW6DpNKfS5K.getVar().set_vector(0, X3bWFQrxjallW6zhh);
                break;
        }
    }
}

function onEndCurrentAni_gunner_seventhflow(jEhA1mYNcuh) {
    if (!jEhA1mYNcuh) return;
    if (!jEhA1mYNcuh.sq_IsMyControlObject()) return;
    local vNpIDGBrF4xA67e9xP = jEhA1mYNcuh.getSkillSubState();
    switch (vNpIDGBrF4xA67e9xP) {
        case 0:
            jEhA1mYNcuh.sq_IntVectClear();
            jEhA1mYNcuh.sq_IntVectPush(1);
            jEhA1mYNcuh.sq_IntVectPush(onGetMoveDirection_gunner_seventhflow(jEhA1mYNcuh));
            jEhA1mYNcuh.sq_IntVectPush(0);
            jEhA1mYNcuh.sq_AddSetStatePacket(240, STATE_PRIORITY_USER, true);
            break;
        case 7:
            jEhA1mYNcuh.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
            break;
        default:
            local kuCbZwKwP1 = -1;
            local PleO14uym2JWpt7YTCdvl = -1;

            switch (jEhA1mYNcuh.getVar("state").get_vector(0)) {
                case 0:
                    kuCbZwKwP1 = 1;
                    break;
                case 1:
                    if (vNpIDGBrF4xA67e9xP != 6)
                        kuCbZwKwP1 = 0;
                    PleO14uym2JWpt7YTCdvl = onGetMoveDirection_gunner_seventhflow(jEhA1mYNcuh);
                    vNpIDGBrF4xA67e9xP += 1;
                    break;
            }
            jEhA1mYNcuh.sq_IntVectClear();
            jEhA1mYNcuh.sq_IntVectPush(vNpIDGBrF4xA67e9xP);
            jEhA1mYNcuh.sq_IntVectPush(PleO14uym2JWpt7YTCdvl);
            jEhA1mYNcuh.sq_IntVectPush(kuCbZwKwP1);
            jEhA1mYNcuh.sq_AddSetStatePacket(240, STATE_PRIORITY_USER, true);
            break;
    }
}

function onEndState_gunner_seventhflow(ci0A7lrFV6EXnY, D_TBsgpaD2DhOlwrG2A) {
    if (!ci0A7lrFV6EXnY) return;
    if (D_TBsgpaD2DhOlwrG2A != 240)
        sq_RemoveParticle("character/gunner/effect/animation/seventhflow/dust_particle/dust.ptl", ci0A7lrFV6EXnY);
}

function onGetMoveDirection_gunner_seventhflow(ci0A7lrFV6EXnY) {
    if (!ci0A7lrFV6EXnY) return;
    local D_TBsgpaD2DhOlwrG2A = ci0A7lrFV6EXnY.getDirection();
    if (sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL))
        D_TBsgpaD2DhOlwrG2A = ENUM_DIRECTION_LEFT;
    else if (sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
        D_TBsgpaD2DhOlwrG2A = ENUM_DIRECTION_RIGHT;
    return D_TBsgpaD2DhOlwrG2A;
}