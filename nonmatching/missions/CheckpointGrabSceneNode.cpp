// Nonmatching candidate for Checkpoint::grabSceneNode (0x31dd9c); compile with the
// class views in src/game/missions/Checkpoint.cpp.

glitch::scene::ISceneNode* Checkpoint::grabSceneNode(int id, void*** parameters)
{
    glitch::scene::ISceneNode* node = Transformation::grabSceneNode(id, parameters);
    const glitch::scene::AnimatorList& animators = node->getAnimators();
    if (animators.getSize() != 0) {
        (*animators.begin())->setAnimationClip(0);
        (*animators.begin())->getTimelineCtrl()->setLoop(true);
    }
    return node;
}
