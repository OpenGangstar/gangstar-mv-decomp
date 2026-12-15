// Reconstructed from Miami retail assembly (emitted from GS3DStuff.cpp).
// Composite file-stream operators chain the primitive template operators
// verified in FileStreamOperators.cpp, which are retail externals here.
// Box2DUserInfo and SCollisionVertexIndex are partial layouts inferred from
// the serialized offsets; field names are descriptive only.
// Flags: -fno-short-enums (Box2DUserInfo::kind is a word at +24).

struct WriteFileStream;
struct ReadFileStream;

template <typename T>
WriteFileStream& operator<<(WriteFileStream& stream, const T& value);
template <typename T>
ReadFileStream& operator>>(ReadFileStream& stream, T& value);

struct SCollisionVertexIndex {
    unsigned short indices[4]; // +0
    bool flag;                 // +8
};

enum Box2DUserKind {
    Box2DUserKindUnknown
};

struct Box2DUserInfo {
    unsigned int unknown0; // +0, not serialized
    float values[4];       // +4
    bool enabled;          // +20
    Box2DUserKind kind;    // +24, serialized as unsigned int
    float extra[2];        // +28
};

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const SCollisionVertexIndex& value)
{
    stream << value.indices[0] << value.indices[1] << value.indices[2] << value.indices[3]
           << value.flag;
    return stream;
}

template <>
ReadFileStream& operator>>(ReadFileStream& stream, SCollisionVertexIndex& value)
{
    stream >> value.indices[0] >> value.indices[1] >> value.indices[2] >> value.indices[3]
           >> value.flag;
    return stream;
}

template <>
WriteFileStream& operator<<(WriteFileStream& stream, const Box2DUserInfo& value)
{
    unsigned int kind = value.kind;
    stream << value.values[0] << value.values[1] << value.values[2] << value.values[3]
           << value.enabled << kind << value.extra[0] << value.extra[1];
    return stream;
}

template <>
ReadFileStream& operator>>(ReadFileStream& stream, Box2DUserInfo& value)
{
    unsigned int kind;
    stream >> value.values[0] >> value.values[1] >> value.values[2] >> value.values[3]
           >> value.enabled >> kind >> value.extra[0] >> value.extra[1];
    value.kind = static_cast<Box2DUserKind>(kind);
    return stream;
}
