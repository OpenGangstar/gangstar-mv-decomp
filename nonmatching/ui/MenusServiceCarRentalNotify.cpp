// Fragment for the tu-menu-state unit; MenusServiceCarRentalNotify.md lists the declarations it needs.

// Returns null for a missing widget. The null test is what keeps retail's second bounds check.
template<class T>
static inline T* widgetCast(MenuWidget* widget)
{
    if (!widget)
        return 0;
    return static_cast<T*>(widget);
}

bool Menus::ServiceCarRental::Notify(const MenuWidget* widget, int event)
{
    if (Services::Notify(widget, event))
        return true;

    MenuManager* manager = MenuManager::getInstance();
    Widgets::Arrows* arrows = widgetCast<Widgets::Arrows>(manager->getWidgetByIndex(18));
    Widgets::Shop* shop = widgetCast<Widgets::Shop>(manager->getWidgetByIndex(3));
    MenuWidget* cash = manager->getWidgetByIndex(16);
    if (widget == arrows) {
        if (event != 1 && event != 2)
            return false;
        shop->Reset();
        Player* player = Player::s_player;
        for (int i = 0; i < 4; ++i) {
            const int index = arrows->GetCurrentPage() * 4 + i;
            if (index >= MenuManager::s_CarRentalDataCount)
                break;
            const int price = static_cast<int>(MenuManager::s_CarRentalData[index]->price * scale);
            const char* name;
            const char* suffix;
            int flags;
            if (player->contextWord == 0 && (player->isRichAsCroesus() || price <= player->cash)) {
                flags = 7;
                name = MenuManager::s_CarRentalData[index]->frame;
                suffix = selectedFrameSuffix;
            } else {
                flags = 6;
                name = MenuManager::s_CarRentalData[index]->frame;
                suffix = emptyText;
            }
            char frame[32];
            sprintf(frame, partFormat, name, suffix);
            shop->SetItem(i, MenuManager::s_CarRentalData[index]->textId, price, frame, flags);
        }
        shop->UpdateLocalization();
        cash->UpdateLocalization();
        arrows->UpdateLocalization();
        return true;
    }
    if (widget != shop)
        return false;
    if (event == 1 && !MenuManager::s_swipeAction) {
        const int item = shop->GetSelectedItem();
        selectedVehicle = arrows->GetCurrentPage() * 4 + item;
        static_cast<Dialog*>(manager->getState(confirmName))->SetMessage(0x1029);
        manager->push(confirmName, false);
        return true;
    }
    return false;
}
