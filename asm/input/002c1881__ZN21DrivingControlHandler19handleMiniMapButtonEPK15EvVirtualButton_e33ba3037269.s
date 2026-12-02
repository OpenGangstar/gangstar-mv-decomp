/* _ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50092
 * Address: 0x002c1881  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50092
 * Status: analysis listing
 */

002c1880 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  2c1880:	b510      	push	{r4, lr}
  2c1882:	688b      	ldr	r3, [r1, #8]
  2c1884:	2b02      	cmp	r3, #2
  2c1886:	d10a      	bne.n	2c189e <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1e>
  2c1888:	f7c3 fb88 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c188c:	f0ad ff76 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  2c1890:	2000      	movs	r0, #0
  2c1892:	f7d8 fe5d 	bl	29a550 <_ZN12GSInGameMenu12switchFadeinEb>
  2c1896:	f7c3 fb9f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2c189a:	f7c5 f959 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  2c189e:	bd10      	pop	{r4, pc}
