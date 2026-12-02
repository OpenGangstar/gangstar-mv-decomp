/* _ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60520
 * Address: 0x002c2341  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60520
 * Status: analysis listing
 */

002c2340 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  2c2340:	b510      	push	{r4, lr}
  2c2342:	688b      	ldr	r3, [r1, #8]
  2c2344:	2b02      	cmp	r3, #2
  2c2346:	d10a      	bne.n	2c235e <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1e>
  2c2348:	f7c2 fe28 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c234c:	f0ad fa16 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  2c2350:	2000      	movs	r0, #0
  2c2352:	f7d8 f8fd 	bl	29a550 <_ZN12GSInGameMenu12switchFadeinEb>
  2c2356:	f7c2 fe3f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2c235a:	f7c4 fbf9 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  2c235e:	bd10      	pop	{r4, pc}
