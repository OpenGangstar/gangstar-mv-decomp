// NONMATCHING: Vehicle::_updateNPCEngine 0x34c548, see VehicleUpdateNPCEngine.md.
// Function body for src/game/vehicles/Vehicle.cpp (unit tu-vehicle), which holds all types it uses.

// Engine sound of a car that the player does not drive. The two loops cross-fade with the speed,
// and the pitch follows an eight second cycle.
void Vehicle::_updateNPCEngine(const Vector3& position, int elapsed)
{
    SoundManager* sound = SoundManager::getInstance();
    if (engineSound == -1 || engineSound2 == -1 || !driver || driver == Player::s_player
        || (Player::s_player && (Player::s_player->stateFlags & 0x400) && Player::s_player->getVehicle())) {
        engineCycleTime = 0;
        if (engineHandle != -1) {
            sound->stop(engineSound, engineHandle, 500.0f);
            engineHandle = -1;
        }
        if (engineHandle2 != -1) {
            sound->stop(engineSound2, engineHandle2, 500.0f);
            engineHandle2 = -1;
        }
        return;
    }

    const float volume = sound->getSfxVolume();
    engineCycleTime -= elapsed;
    if (engineCycleTime <= 0)
        engineCycleTime = 8000;
    const float cycle = engineCycleTime;
    bool settling = false;
    if (cycle / 8000.0f > 0.2)
        settling = true;
    const float currentSpeed = speed;
    const float blend = currentSpeed / 3.0f;
    const bool moving = blend > 0.0f;

    float swing;
    float amount = 0.0f;
    if (moving) {
        if (currentSpeed > 3.0f) {
            const float range = maxSpeed2a0 * 0.35f - 3.0f;
            amount = max_(currentSpeed - 3.0f, range) / range + 0.3f;
        } else {
            amount = currentSpeed * 0.3f / 3.0f;
        }
    }

    // sin(1600 / 3500 * PI / 2): the two halves of the cycle meet at this value.
    const float turn = 0.6579396724700928f;
    if (settling) {
        const float progress = (cycle - 1600.0f) / 6400.0f;
        swing = (1.0f - progress) * (1.0f - turn) + turn;
    } else {
        swing = sinf((1600.0f - cycle) / 3500.0f * 1.5707963705062866f);
    }
    const float pitchScale = swing * amount + 0.7f;

    if (engineHandle == -1 && engineHandle2 == -1)
        engineFadeTime = 2000;
    else
        engineFadeTime = clamp(engineFadeTime - elapsed, 0, 2000);
    const float fade = engineFadeTime / 2000.0f;
    const float gain = 1.0f - fade;

    if (blend >= 1.0f) {
        if (engineHandle != -1) {
            sound->stop(engineSound, engineHandle, 0.0f);
            engineHandle = -1;
        }
        if (engineHandle2 == -1) {
            if (gPhonePerf.farHighRes)
                engineHandle2 = sound->play3D(engineSound2, position, true, false, 0);
        } else {
            sound->setSourcePos(engineSound2, engineHandle2, position);
        }
        sound->setPitch(engineSound2, engineHandle2, pitchScale);
        sound->setVolume(engineSound2, engineHandle2, volume * gain);
        sound->setVelocity(engineSound2, engineHandle2, velocity);
    } else if (moving) {
        if (engineHandle2 != -1)
            sound->setSourcePos(engineSound2, engineHandle2, position);
        else if (gPhonePerf.farHighRes)
            engineHandle2 = sound->play3D(engineSound2, position, true, false, 0);
        if (engineHandle == -1) {
            if (gPhonePerf.farHighRes)
                engineHandle = sound->play3D(engineSound, position, true, false, 0);
        } else {
            sound->setSourcePos(engineSound, engineHandle, position);
        }
        sound->setVolume(engineSound, engineHandle, volume * ((1.0f - blend) * gain));
        sound->setVelocity(engineSound, engineHandle, velocity);
        sound->setVolume(engineSound2, engineHandle2, volume * (blend * gain));
        sound->setVelocity(engineSound2, engineHandle2, velocity);
        sound->setPitch(engineSound2, engineHandle2, pitchScale);
    } else {
        if (engineHandle2 != -1) {
            sound->stop(engineSound2, engineHandle2, 0.0f);
            engineHandle2 = -1;
        }
        if (engineHandle != -1)
            sound->setSourcePos(engineSound, engineHandle, position);
        else if (gPhonePerf.farHighRes)
            engineHandle = sound->play3D(engineSound, position, true, false, 0);
        sound->setVolume(engineSound, engineHandle, volume * gain);
        sound->setVelocity(engineSound, engineHandle, velocity);
    }
}

