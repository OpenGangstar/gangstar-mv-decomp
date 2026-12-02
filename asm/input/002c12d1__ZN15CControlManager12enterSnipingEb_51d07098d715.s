/* _ZN15CControlManager12enterSnipingEb
 * CControlManager::enterSniping(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58963
 * Address: 0x002c12d1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58963
 * Status: analysis listing
 */

002c12d0 <_ZN15CControlManager12enterSnipingEb>:
  2c12d0:	b510      	push	{r4, lr}
  2c12d2:	2301      	movs	r3, #1
  2c12d4:	7681      	strb	r1, [r0, #26]
  2c12d6:	76c3      	strb	r3, [r0, #27]
  2c12d8:	2103      	movs	r1, #3
  2c12da:	f7ff ffb9 	bl	2c1250 <_ZN15CControlManager5enterEi>
  2c12de:	bd10      	pop	{r4, pc}
