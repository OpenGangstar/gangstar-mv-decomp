// NONMATCHING. MenuManager::update, retail 0x355724: 1648 bytes, retail 1628.
// The seventh and last form tried, kept as a record. It replaces the function of the same
// name in src/game/ui/MenuManager.cpp, whose form 6 is closer (1628 bytes, 16 bytes differ).
// See MenuManagerBssBlock.md.

void MenuManager::update(StateMachine* machine)
{
    if (s_screenWidth != Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth()
        || s_screenHeight != Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight()) {
        if (Map::getGMapInstance()) {
            initMap();
            s_screenWidth = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth();
            s_screenHeight = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight();
        }
    }

    consumedCursorCount = 0;
    if (getDepth() > 0) {
        transitionTimer += machine->getTimeStamp();
        TouchScreenBase* touch = TouchScreenBase::s_touchScreenBase;
        for (int i = 0; i < touchCount; ++i)
            cursors[i].pressed = 0;

        long ids[MAX_TOUCHES];
        int count = touch->getTouchIDList(ids, MAX_TOUCHES);
        if (isCheatsUnlockAllowed() && !cheatsUnlocked && count != 0) {
            const float width = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getWidth();
            const float height = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort().getHeight();
            const float scaleX = width / 480.0f;
            const float scaleY = height / 320.0f;
            for (int i = 0; i < 2; ++i) {
                const TouchRegion zone = s_cheatActivationZonesReference[i];
                s_cheatActivationZones[i].left = zone.left * scaleX;
                s_cheatActivationZones[i].top = zone.top * scaleY;
                s_cheatActivationZones[i].right = zone.right * scaleX;
                s_cheatActivationZones[i].bottom = zone.bottom * scaleY;
            }
            if (touch->isRegionPressed(s_cheatActivationZones[s_cheatActivationSequence[s_currentSequenceId]])) {
                ++s_currentSequenceId;
                cheatsUnlocked = s_currentSequenceId == CHEAT_SEQUENCE_LENGTH;
                touch->clear();
                count = touch->getTouchIDList(ids, MAX_TOUCHES);
                if (cheatsUnlocked) {
                    Menus::OptionGameSettings* state =
                        static_cast<Menus::OptionGameSettings*>(getState(optionGameSettingsStateName));
                    if (getDepth() == state->GetDepth())
                        state->Refresh();
                    SoundManager::getInstance()->fireAndForget(SOUND_CHEATS_UNLOCKED, 0, false, 0);
                }
            } else {
                s_currentSequenceId = 0;
            }
        }

        if (count != 0) {
            unsigned int i = 0;
            do {
                int slot;
                for (slot = 0; slot < touchCount; ++slot) {
                    if (touchIds[slot] == -1 || touchIds[slot] == ids[i])
                        break;
                }
                if (slot < 4) {
                    if (touchIds[slot] == -1) {
                        ++touchCount;
                        touchIds[slot] = ids[i];
                    }
                    const TouchPoint* point = touch->getTouchPoint(touchIds[slot]);
                    cursors[slot].pressed = 1;
                    cursors[slot].x = point->x;
                    cursors[slot].y = point->y;
                    if (s_swipeLastPosition == -1) {
                        ++s_swipeCycles;
                        s_swipeLastPosition = point->x;
                        s_swipeLastPositionY = point->y;
                    } else {
                        ++s_swipeCycles;
                        s_swipeDistance += point->x - s_swipeLastPosition;
                        s_swipeDistanceY += point->y - s_swipeLastPositionY;
                        s_swipeLastPosition = point->x;
                        s_swipeLastPositionY = point->y;
                    }
                }
            } while (++i < static_cast<unsigned int>(count));
        }

        // Retail keeps both calls; their results are unused.
        Application::GetInstance();
        Application::GetInstance();
        if (count == 0) {
            if (s_swipeAction)
                s_swipeAction = false;
            if (s_swipeCycles > 0 && s_swipeCycles < 30
                && (s_swipeDistance < -40 || s_swipeDistance > 40)
                && (s_swipeDistanceY > -60 && s_swipeDistanceY < 60)) {
                Widgets::Arrows* arrows = static_cast<Widgets::Arrows*>(getWidgetByIndex(WIDGET_ARROWS));
                if (arrows->GetListener()) {
                    s_swipeAction = true;
                    if (s_swipeDistance > 0)
                        arrows->SetCurrentPage(true);
                    else
                        arrows->SetCurrentPage(false);
                    arrows->UpdateLocalization();
                    arrows->GetListener()->Notify(arrows, 1);
                }
            }
            resetSwipe();
        } else if (count != 1) {
            if (s_swipeAction)
                s_swipeAction = false;
            resetSwipe();
        }

        if (!s_waitForRelease) {
            for (int i = 0; i < touchCount; ++i) {
                menuFX->UpdateCursor(cursors[i], i);
                if (s_waitForRelease)
                    gTempCursorID = i;
            }
        } else {
            menuFX->UpdateCursor(cursors[gTempCursorID], gTempCursorID);
            if (s_canRelease) {
                s_waitForRelease = false;
                s_canRelease = false;
                gTempCursorID = -1;
            }
        }

        if (touchCount > 0) {
            int i = 0;
            do {
                if (cursors[i].pressed == 0) {
                    if (i < gTempCursorID)
                        --gTempCursorID;
                    cursors[i] = cursors[touchCount - 1];
                    touchIds[i] = touchIds[touchCount - 1];
                    touchIds[touchCount - 1] = -1;
                    --touchCount;
                    --i;
                }
            } while (++i < touchCount);
        }

        MenuWidget* tutorial = getWidgetByIndex(WIDGET_TUTORIAL);
        if (consumedCursorCount == 0 && tutorial->IsVisible()
            && static_cast<Widgets::Tutorial*>(tutorial)->IsCursorPressed())
            consumeCursor();
    }

    if (!transitionPending)
        transitionPending = updateWidgetVisibility();
    if (!transitionPending || transitionStep != 0 || chapter != 0)
        menuFX->Update(static_cast<int>(machine->getTimeStamp()), false);
}
