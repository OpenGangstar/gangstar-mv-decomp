// Nonmatching candidates for four ASprite record loops. Compile them inside
// src/game/rendering/ASprite.cpp, which has the class view, and declare the members,
// strcmp and Application::GetInstance().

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

int ASprite::GetAnimIdx(const char* name)
{
    for (int i = 0; i < data->animationCount; ++i) {
        const ASpriteData::Anim* entry = reinterpret_cast<const ASpriteData::Anim*>(
            data->animations + reinterpret_cast<int>(data) + i * 12);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry->nameOffset) == 0)
            return i;
    }
    return -1;
}

int ASprite::GetFrameIdx(const char* name)
{
    for (int i = 0; i < data->frameCount; ++i) {
        const ASpriteData::Frame* entry = reinterpret_cast<const ASpriteData::Frame*>(
            data->frames + reinterpret_cast<int>(data) + i * 28);
        if (strcmp(name, reinterpret_cast<const char*>(data) + entry->nameOffset) == 0)
            return i;
    }
    return -1;
}
