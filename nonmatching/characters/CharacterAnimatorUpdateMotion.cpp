// Nonmatching candidate for CharacterAnimator::updateMotion (0x334c20). Compile it inside
// src/game/characters/CharacterAnimator.cpp, which has the class view and vector3d,
// with this view of ISceneNode instead of the forward declaration there:
//
//     // Partial view: only the two position slots are established.
//     class ISceneNode {
//     public:
//         virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
//         virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
//         virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
//         virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
//         virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
//         virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
//         virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
//         virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
//         virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
//         virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
//         virtual const core::vector3d<float>& getPosition() const;     // +0xa0
//         virtual void setPosition(const core::vector3d<float>& value); // +0xa4
//     };

// Takes the motion since the stored position from the motion node, stores its position,
// then zeroes the locked axes of the node.
void CharacterAnimator::updateMotion(bool extract, bool store, int lockedAxes)
{
    glitch::core::vector3d<float> position = motionNode->getPosition();
    if (extract) {
        glitch::core::vector3d<float> delta = position - lastPosition;
        delta.Z = 0.0f;
        motion = delta;
    }
    if (store)
        lastPosition = position;
    switch (lockedAxes) {
    case 7:
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    case 6:
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    case 5:
        position.X = 0.0f;
        position.Z = 0.0f;
        break;
    case 4:
        position.X = 0.0f;
        position.Y = 0.0f;
        break;
    case 3:
        position.Z = 0.0f;
        break;
    case 2:
        position.Y = 0.0f;
        break;
    case 1:
        position.X = 0.0f;
        break;
    }
    motionNode->setPosition(position);
}
