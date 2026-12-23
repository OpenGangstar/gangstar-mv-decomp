// Nonmatching candidates for two ASprite record loops. Compile them inside
// src/game/rendering/ASprite.cpp, which has the class view, and declare the members and
// Application::GetInstance().

int ASprite::GetAnimDuration(int animation)
{
    const ASpriteData::Anim* entry = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<int>(data) + data->animations + animation * 12);
    Application::GetInstance();
    int total = 0;
    for (int i = 0; i < entry->count; ++i)
        total += reinterpret_cast<const ASpriteData::AFrame*>(
            reinterpret_cast<int>(data) + data->animationFrames + (entry->firstFrame + i) * 9)->time;
    return total;
}

// Returns the frame shown at the given time, the last one when past the end.
int ASprite::GetAFrame(int animation, int time)
{
    const ASpriteData::Anim* entry = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<int>(data) + data->animations + animation * 12);
    Application::GetInstance();
    int total = 0;
    for (int i = 0; i < entry->count; ++i) {
        total += reinterpret_cast<const ASpriteData::AFrame*>(
            reinterpret_cast<int>(data) + data->animationFrames + (entry->firstFrame + i) * 9)->time;
        if (total > time)
            return i;
    }
    return entry->count - 1;
}
