// Nonmatching fragment for src/game/ui/menus/MenuWidget.cpp (tu-menu-widget); see the note of the
// same name. Add the declarations to the classes named in the comments, then the function.

void Widgets::MapLegend::OnEvent(RenderFX::Event& event)
{
    MenuWidget::OnEvent(event);
    switch (event.type) {
    case 6:
        if (strcmp(event.characterName, "btnLegend") == 0) {
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
            expanded = !expanded;
            renderFX->GotoFrame(character, expanded ? frameOpen : frameClose, false);
            renderFX->GotoFrame(legendButtonPath, expanded ? frameOpen : frameClose, false);
            renderFX->GotoFrame("widgetMapLegend.arrow", expanded ? frameUp : frameDown, false);
            event.consumed = true;
        }
        break;
    }
}
