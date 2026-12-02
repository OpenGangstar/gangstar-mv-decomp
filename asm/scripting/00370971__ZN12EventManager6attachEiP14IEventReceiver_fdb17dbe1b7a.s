/* _ZN12EventManager6attachEiP14IEventReceiver
 * EventManager::attach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67512
 * Address: 0x00370971  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67512
 * Status: analysis listing
 */

00370970 <_ZN12EventManager6attachEiP14IEventReceiver>:
  370970:	b570      	push	{r4, r5, r6, lr}
  370972:	1c04      	adds	r4, r0, #0
  370974:	2014      	movs	r0, #20
  370976:	1c16      	adds	r6, r2, #0
  370978:	1c0d      	adds	r5, r1, #0
  37097a:	f710 fe95 	bl	2816a8 <_Z11CustomAllocj>
  37097e:	2301      	movs	r3, #1
  370980:	60c6      	str	r6, [r0, #12]
  370982:	6085      	str	r5, [r0, #8]
  370984:	7403      	strb	r3, [r0, #16]
  370986:	6aa3      	ldr	r3, [r4, #40]
  370988:	1c22      	adds	r2, r4, #0
  37098a:	3224      	adds	r2, #36
  37098c:	6002      	str	r2, [r0, #0]
  37098e:	6043      	str	r3, [r0, #4]
  370990:	6018      	str	r0, [r3, #0]
  370992:	62a0      	str	r0, [r4, #40]
  370994:	2001      	movs	r0, #1
  370996:	bd70      	pop	{r4, r5, r6, pc}
