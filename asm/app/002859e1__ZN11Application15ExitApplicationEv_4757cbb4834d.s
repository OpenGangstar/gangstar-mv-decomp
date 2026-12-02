/* _ZN11Application15ExitApplicationEv
 * Application::ExitApplication()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58817
 * Address: 0x002859e1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58817
 * Status: analysis listing
 */

002859e0 <_ZN11Application15ExitApplicationEv>:
  2859e0:	b510      	push	{r4, lr}
  2859e2:	f7ff fadb 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2859e6:	2100      	movs	r1, #0
  2859e8:	f0ea f890 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  2859ec:	f0ed f8f4 	bl	372bd8 <appDestroy>
  2859f0:	bd10      	pop	{r4, pc}
