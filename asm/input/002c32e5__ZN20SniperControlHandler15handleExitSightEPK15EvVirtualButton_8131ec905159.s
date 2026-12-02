/* _ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton
 * SniperControlHandler::handleExitSight(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54908
 * Address: 0x002c32e5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54908
 * Status: analysis listing
 */

002c32e4 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton>:
  2c32e4:	b510      	push	{r4, lr}
  2c32e6:	688b      	ldr	r3, [r1, #8]
  2c32e8:	2b02      	cmp	r3, #2
  2c32ea:	d107      	bne.n	2c32fc <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton+0x18>
  2c32ec:	f7bf f88c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c32f0:	4b03      	ldr	r3, [pc, #12]	(2c3300 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton+0x1c>)
  2c32f2:	2101      	movs	r1, #1
  2c32f4:	2200      	movs	r2, #0
  2c32f6:	58c0      	ldr	r0, [r0, r3]
  2c32f8:	f7fd ffbc 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  2c32fc:	bd10      	pop	{r4, pc}
  2c32fe:	46c0      	nop			(mov r8, r8)
  2c3300:	000179e4 	.word	0x000179e4
