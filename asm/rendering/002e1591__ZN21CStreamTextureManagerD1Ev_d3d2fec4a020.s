/* _ZN21CStreamTextureManagerD1Ev
 * CStreamTextureManager::~CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48552
 * Address: 0x002e1591  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48552
 * Status: analysis listing
 */

002e1590 <_ZN21CStreamTextureManagerD1Ev>:
  2e1590:	b510      	push	{r4, lr}
  2e1592:	1c04      	adds	r4, r0, #0
  2e1594:	6980      	ldr	r0, [r0, #24]
  2e1596:	2800      	cmp	r0, #0
  2e1598:	d002      	beq.n	2e15a0 <_ZN21CStreamTextureManagerD1Ev+0x10>
  2e159a:	2100      	movs	r1, #0
  2e159c:	f79f ff0c 	bl	2813b8 <_Z10CustomFreePvi>
  2e15a0:	68e0      	ldr	r0, [r4, #12]
  2e15a2:	2800      	cmp	r0, #0
  2e15a4:	d002      	beq.n	2e15ac <_ZN21CStreamTextureManagerD1Ev+0x1c>
  2e15a6:	2100      	movs	r1, #0
  2e15a8:	f79f ff06 	bl	2813b8 <_Z10CustomFreePvi>
  2e15ac:	6820      	ldr	r0, [r4, #0]
  2e15ae:	2800      	cmp	r0, #0
  2e15b0:	d002      	beq.n	2e15b8 <_ZN21CStreamTextureManagerD1Ev+0x28>
  2e15b2:	2100      	movs	r1, #0
  2e15b4:	f79f ff00 	bl	2813b8 <_Z10CustomFreePvi>
  2e15b8:	1c20      	adds	r0, r4, #0
  2e15ba:	bd10      	pop	{r4, pc}
