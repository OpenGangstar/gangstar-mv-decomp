// NONMATCHING: Vehicle::_handleDestruction 0x34f7b8, see VehicleHandleDestruction.md.
// Function body for src/game/vehicles/Vehicle.cpp (unit tu-vehicle), which holds all types it uses.


// Fire and smoke of a damaged vehicle, its explosion six seconds after its death, and the loss of
// a vehicle that sinks.
void Vehicle::_handleDestruction(int elapsed)
{
    bool underWater = false;
    for (int i = 0; i <= wheelCount; i++) {
        if (physics->material[i].type == PhysicAttributes::MATERIAL_TYPE_WATER
            && GetPosition().Z < physics->GetWaterHeight(GetPosition())) {
            underWater = true;
            break;
        }
    }

    if (!underWater) {
        bool destroyed = false;
        if (secondPooledNode)
            destroyed = isDead();
        if (destroyed) {
            field3a4 += elapsed;
            if (field3a4 > 5999) {
                field3a4 = 0;
                if (Lock::getInstance()->target == this)
                    Lock::getInstance()->setTarget(0);
                explode(true, true);
            }
            secondPooledNode->setVisible(true);
            glitch::scene::ITimelineController* timeline =
                secondPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
            if (!skidPlaying) {
                if (!explosionFlag) {
                    skidHandle = SoundManager::getInstance()->play3D(288, GetPosition(), true, true, 0);
                    if (skidHandle != -1)
                        skidPlaying = true;
                }
            } else {
                SoundManager::getInstance()->setSourcePos(288, skidHandle, GetPosition());
            }
            firstPooledNode->setVisible(true);
            timeline = firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
        } else if (firstPooledNode
            && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3
            && static_cast<float>(health) / static_cast<float>(maxHealth) > 0.0f) {
            firstPooledNode->setVisible(true);
            glitch::scene::ITimelineController* timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(static_cast<int>((timeline->startTime + timeline->endTime) * 0.5f));
                timeline->setSpeed(1.0f);
            }
        } else {
            glitch::scene::ITimelineController* timeline =
                firstPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            timeline = secondPooledNode->getAnimators().front()->getTimelineCtrl();
            if (timeline) {
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
            if (skidPlaying) {
                SoundManager::getInstance()->stop(288, skidHandle, 0.0f);
                skidHandle = -1;
                skidPlaying = false;
            }
        }

        if (!repairMaterialPending
            && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3) {
            boost::intrusive_ptr<glitch::video::CMaterial> material;
            if (repairMaterialNode)
                material = repairMaterialNode->getMaterial(0).get();
            else
                material = skinNode->getMaterial(0);
            GS3DStuff::ChangeMaterialTexture(material, damageTexture);
            repairMaterialPending = true;
        }
    } else if (Player::s_player->getVehicle() != this) {
        const float height = skinNode->getBoundingBox().MaxEdge.Z;
        const float bottom = GetPosition().Z;
        const bool sunk = velocity.X == 0.0f && velocity.Y == 0.0f && velocity.Z == 0.0f
            && bottom + height < 0.0f;
        if (sunk) {
            health = 0;
            explosionFinished = true;
            stopDriving();
            Stop();
            EventManager::s_eventManager->raise(EvVehicleDestroyed(this));
            stopSiren();
            explosionFlag = true;
            AchievementManager::s_achievementManager->recordDestroyedVehicle(*this);
        }
    }
}
