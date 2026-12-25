// Inactive body of GS3DStuff::drawShape.
// The class view it needs is in GS3DStuffOpenBodiesView.cpp.

// Outlines one collision shape above the player (or the player's vehicle) and
// draws its body's axes. Bodies without an owner have their own height range,
// except in collision group 999. For a circle the axis origin is never set.
void GS3DStuff::drawShape(b2Shape* shape, glitch::video::SColor color)
{
    typedef glitch::core::vector3d<float> vector3df;
    Application::GetInstance();
    b2Body* body = shape->m_body;
    float z = Player::s_player->getPosition().Z;
    if (Player::s_player->getVehicle())
        z = Player::s_player->getVehicle()->getPosition().Z + 200.0f;
    else
        z = z + 200.0f;

    b2Vec2 position;
    switch (shape->m_type) {
    case e_polygonShape: {
        const b2PolygonShape* polygon = reinterpret_cast<const b2PolygonShape*>(shape);
        const int count = polygon->m_vertexCount;
        position = body->GetPosition();
        b2Vec2 vertices[4];
        for (int i = 0; i < count; ++i) {
            const b2Vec2& local = polygon->m_vertices[i];
            float x = body->m_xf.R.col1.x * local.x + body->m_xf.R.col2.x * local.y;
            float y = body->m_xf.R.col1.y * local.x + body->m_xf.R.col2.y * local.y;
            y += position.y;
            x += position.x;
            x *= 100.0f;
            y *= 100.0f;
            vertices[i].x = x;
            vertices[i].y = y;
        }
        for (int i = 0; i < count; ++i) {
            if (i == count - 1)
                draw3DLineBuffered(vector3df(vertices[count - 1].x, vertices[count - 1].y, z),
                                   vector3df(vertices[0].x, vertices[0].y, z), color);
            else
                draw3DLineBuffered(vector3df(vertices[i].x, vertices[i].y, z),
                                   vector3df(vertices[i + 1].x, vertices[i + 1].y, z), color);
        }
        break;
    }
    case e_circleShape: {
        const b2CircleShape* circle = static_cast<const b2CircleShape*>(shape);
        const b2Vec2& local = circle->m_localPosition;
        float x = body->m_xf.R.col1.x * local.x + body->m_xf.R.col2.x * local.y;
        float y = body->m_xf.R.col1.y * local.x + body->m_xf.R.col2.y * local.y;
        x += body->m_xf.position.x;
        y += body->m_xf.position.y;
        const float radius = circle->m_radius * 100.0f;
        const vector3df center(x * 100.0f, y * 100.0f, z);
        drawCircle(center, radius, 36, color);
        break;
    }
    }

    const Box2DUserInfo* info = static_cast<const Box2DUserInfo*>(body->m_userData);
    if (info && !info->owner) {
        if (shape->m_filter.groupIndex == 999)
            return;
        const float x = position.x * 100.0f;
        const float y = position.y * 100.0f;
        draw3DLineBuffered(vector3df(x, y, info->value4),
                           vector3df((position.x + body->m_xf.R.col1.x) * 100.0f,
                                     (position.y + body->m_xf.R.col1.y) * 100.0f, info->value4),
                           glitch::video::SColor(255, 0, 0, 255));
        draw3DLineBuffered(vector3df(x, y, info->value4),
                           vector3df((position.x + body->m_xf.R.col2.x) * 100.0f,
                                     (position.y + body->m_xf.R.col2.y) * 100.0f, info->value4),
                           glitch::video::SColor(255, 0, 255, 0));
        draw3DLineBuffered(vector3df(x, y, info->value4), vector3df(x, y, info->value8),
                           glitch::video::SColor(255, 255, 0, 0));
    } else {
        const float x = position.x * 100.0f;
        const float y = position.y * 100.0f;
        draw3DLineBuffered(vector3df(x, y, z),
                           vector3df((position.x + body->m_xf.R.col1.x) * 100.0f,
                                     (position.y + body->m_xf.R.col1.y) * 100.0f, z),
                           glitch::video::SColor(255, 0, 0, 255));
        draw3DLineBuffered(vector3df(x, y, z),
                           vector3df((position.x + body->m_xf.R.col2.x) * 100.0f,
                                     (position.y + body->m_xf.R.col2.y) * 100.0f, z),
                           glitch::video::SColor(255, 0, 255, 0));
    }
}
