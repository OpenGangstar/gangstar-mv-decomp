# ServiceMissions::Show (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN5Menus15ServiceMissions4ShowEv` | 0x359795 | 60 | [MenuServiceMissionsShow.cpp](MenuServiceMissionsShow.cpp), [MenuServiceMissionsShowVoid.cpp](MenuServiceMissionsShowVoid.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. The compiled object is 4 bytes larger than retail
("compiled size differs").

Cause: the widget fetched with the inline `index < widgetCount ? widgets[index] : 0`
lookup is used several times (SetListener, ResetCurrentPage, GetListener and as the
Notify argument). Retail initialises r4 to 0 before `cmp count,#18; ble` and keeps the
widget in r4 throughout. GCC allocates a second pseudo for the Notify argument (r5 copy
of r4), places the null path out of line (`movs r5,#0; movs r4,#0; b`) and moves `this`
to r6.

Resolved siblings: InfoAchievements::GotFocus and ServiceCorruption::GotFocus now match
in `src/game/ui/MenuWidgetLookupFocusVoid.cpp` (unit menu-widget-lookup-focus-void). They
use a `void*` lookup and WCH-style free-function declarations for the widget methods.

Attempts on Show: 4. The first three were typed forms: a static_cast local, a template
with a ternary, and a template with if-assign. The fourth was the void* free-function form
in MenuServiceMissionsShowVoid.cpp, with a `static_cast<const MenuWidget*>` at the
Notify call. All four produced the same shape.

Untried: a `MenuWidget*` local passed directly to the void* functions and to Notify, so
no cast appears at the virtual call.
