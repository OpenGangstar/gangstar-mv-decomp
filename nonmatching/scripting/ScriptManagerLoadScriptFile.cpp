// ScriptManager::loadScriptFile (0x30a2d8, 528 bytes): nonmatching.
// Excerpt: compile it inside src/game/scripting/ScriptManager.cpp (unit
// tu-script-manager), whose class view declares everything it uses. See the .md file.

bool ScriptManager::loadScriptFile(const char* filename, Script::eType type)
{
    IStreamBase* stream = FileSystemBase::s_fileSystemBase->open(filename);
    if (!stream)
        return false;
    ReadField(stream, scriptCapacity[type]);
    if (scriptCapacity[type] > 0) {
        scripts[type] = (Script**)CustomAlloc(scriptCapacity[type] * sizeof(Script*), scriptManagerFile, 463, 2);
        memset(scripts[type], 0, scriptCapacity[type] * sizeof(Script*));
        bool valid = true;
        for (int i = 0; i < scriptCapacity[type] && valid; ++i) {
            int commandCount;
            ReadField(stream, commandCount);
            Script* script = new (scriptManagerFile, 473, 1) Script(commandCount, type);
            for (int j = 0; j < commandCount; ++j) {
                // Each command starts with its type, which the command reads again itself.
                unsigned long long position = stream->tell();
                int id = -1;
                ReadField(stream, id);
                stream->seek(position);
                if (static_cast<unsigned int>(id) < COMMAND_CREATOR_COUNT && creators[id]) {
                    IScriptCommand* command = creators[id](script);
                    command->read(stream);
                    script->addCommand(command);
                } else {
                    valid = false;
                    break;
                }
            }
            addScript(script, type);
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
    return scriptCapacity[type] == scriptCount[type];
}
