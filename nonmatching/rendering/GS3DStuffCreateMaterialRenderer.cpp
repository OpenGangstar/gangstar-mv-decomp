// Inactive body of GS3DStuff::CreateMaterialRenderer (attempt 4, the closest form).
// The class view it needs is in GS3DStuffOpenBodiesView.cpp.

// Builds (or finds) the material renderer of one custom material type: a
// fixed-function shader, a render state and one technique, with a texture
// parameter bound for the textured types.
unsigned int GS3DStuff::CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type)
{
    using namespace glitch;
    video::IVideoDriver* driver = Application::GetInstance()->device->driver;
    video::CMaterialRendererManager* manager = driver->materialRendererManager;
    unsigned short id = manager->getId(name);
    if (id != 0xffff)
        return id;

    video::detail::material::SRenderState materialState;
    video::SFixedGLShaderVertexState vertexState;
    if ((type >= 17 && type <= 20) || type == 25)
        vertexState.flags = 4;
    else if (type == 22)
        vertexState.flags = 4;
    else
        vertexState.flags = 20;
    if (type == 19)
        vertexState.flags |= 0x1000;

    video::SFixedGLShaderFragmentState fragmentState;
    fragmentState.flags = 0;
    if (type >= 19 && type <= 21) {
        fragmentState.flags = 9;
        fragmentState.setActiveUnitCount(1);
    }
    if (type == 25) {
        vertexState.setTexCoordCount(0);
        vertexState.setColorArray(true);
        fragmentState.setActiveUnitCount(1);
    } else if (type == 24) {
        vertexState.setTexCoordCount(1);
        vertexState.setColorArray(true);
        fragmentState.setActiveUnitCount(1);
    }

    boost::intrusive_ptr<video::IShader> shader = driver->shaderManager->createShader(
        core::randomString(14).c_str(), vertexState, fragmentState);

    video::detail::renderpass::SRenderState state;
    if (type == 17) {
        state.state4 &= ~0x800000u;
        state.state0 |= 0x80000000u;
        state.state0 = (state.state0 & ~0xffu) | 20;
    } else if (type == 18) {
        state.state4 = (state.state4 & ~0x60000u) | 0x20000;
        state.state4 = (state.state4 & ~0x180000u) | 0x80000;
    } else if (type == 19) {
        state.state4 &= ~0x800000u;
        state.state0 &= ~0x80000000u;
        state.state4 &= ~0x1000000u;
    } else if (type == 22) {
        state.state0 &= ~0xf000000u;
    } else if (type == 20) {
        state.state4 |= 0x200000u;
        state.state4 &= ~0x18000u;
    } else if (type == 25) {
        state.state4 |= 0x200000u;
        state.state4 &= ~0x18000u;
    }

    if (manager->beginMaterialRenderer(name, true)) {
        manager->beginTechnique(core::randomString(14).c_str(), true);
        manager->addRenderPass(shader, state, materialState);
        if (type == 19 || type == 20 || type == 25 || type == 24 || type == 21) {
            video::CMaterialRendererManager::STemporaryID parameter = manager->addParameter(
                textureParameterName, video::ESPT_TEXTURE, video::ESPVT_TEXTURE, 0xffffffffu, true);
            video::CMaterialRendererManager::STemporaryID technique = manager->endTechnique(true, 0);
            unsigned short shaderParameter =
                shader->getParameterID(video::ESPT_TEXTURE, video::ESS_VERTEX, 0);
            manager->bindParameter(parameter, technique, 0, shaderParameter, video::ESS_VERTEX);
        } else {
            manager->endTechnique(true, 0);
        }
        id = manager->endMaterialRenderer();
    } else {
        id = manager->getId(name);
    }
    return id;
}
