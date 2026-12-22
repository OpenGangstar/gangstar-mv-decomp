// AnimationManager table loading.
// Reconstructed from Miami retail assembly. Both tables are read from a
// stream: an int count, then one virtual load per record.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new[](unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define ANIMATION_NEW(line) \
    new("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\AnimationManager.cpp", (line), 2)

class IStreamBase;

class FileSystemBase {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4();
    virtual void close(IStreamBase** stream);       // +0x14
    virtual void slot6();
    virtual IStreamBase* open(const char* file);    // +0x1c
    static FileSystemBase* s_fileSystemBase;
};

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

namespace Data {
class AnimationDescriptor {
public:
    AnimationDescriptor() {}
    virtual void keyFunctionPlaceholder();
    virtual void load(IStreamBase* stream);         // +0x4

private:
    unsigned char unobserved[24];
};

class AnimationSet {
public:
    AnimationSet() {}
    virtual void keyFunctionPlaceholder();
    virtual void load(IStreamBase* stream);         // +0x4

private:
    unsigned char unobserved[688];
};
}  // namespace Data

extern Data::AnimationSet* s_animationSet;

class AnimationManager {
public:
    void loadAnimations(const char* file);
    void loadAnimationSets(const char* file);
    void switchAnimations(Data::AnimationSet& target, const Data::AnimationSet& source) const;

    static Data::AnimationDescriptor* s_animationDescriptor;
};

void AnimationManager::loadAnimationSets(const char* file)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(file);
    int count;
    StreamReader::readAs(stream, &count);
    s_animationSet = ANIMATION_NEW(239) Data::AnimationSet[count];
    for (int i = 0; i < count; ++i)
        s_animationSet[i].load(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}

void AnimationManager::loadAnimations(const char* file)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(file);
    int count;
    StreamReader::readAs(stream, &count);
    s_animationDescriptor = ANIMATION_NEW(216) Data::AnimationDescriptor[count];
    for (int i = 0; i < count; ++i)
        s_animationDescriptor[i].load(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}
