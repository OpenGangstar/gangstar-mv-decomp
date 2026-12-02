/* _ZN11FileManager5_LoadEiPi
 * FileManager::_Load(int, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69100
 * Address: 0x00281b71  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69100
 * Status: analysis listing
 */

00281b70 <_ZN11FileManager5_LoadEiPi>:
  281b70:	b570      	push	{r4, r5, r6, lr}
  281b72:	6884      	ldr	r4, [r0, #8]
  281b74:	010b      	lsls	r3, r1, #4
  281b76:	1c15      	adds	r5, r2, #0
  281b78:	18e4      	adds	r4, r4, r3
  281b7a:	6823      	ldr	r3, [r4, #0]
  281b7c:	2b00      	cmp	r3, #0
  281b7e:	dd07      	ble.n	281b90 <_ZN11FileManager5_LoadEiPi+0x20>
  281b80:	3301      	adds	r3, #1
  281b82:	6023      	str	r3, [r4, #0]
  281b84:	2a00      	cmp	r2, #0
  281b86:	d001      	beq.n	281b8c <_ZN11FileManager5_LoadEiPi+0x1c>
  281b88:	68a3      	ldr	r3, [r4, #8]
  281b8a:	6013      	str	r3, [r2, #0]
  281b8c:	6860      	ldr	r0, [r4, #4]
  281b8e:	bd70      	pop	{r4, r5, r6, pc}
  281b90:	6803      	ldr	r3, [r0, #0]
  281b92:	00c9      	lsls	r1, r1, #3
  281b94:	685b      	ldr	r3, [r3, #4]
  281b96:	58c8      	ldr	r0, [r1, r3]
  281b98:	2301      	movs	r3, #1
  281b9a:	1c21      	adds	r1, r4, #0
  281b9c:	6023      	str	r3, [r4, #0]
  281b9e:	3108      	adds	r1, #8
  281ba0:	f0e8 f896 	bl	369cd0 <_ZN10FileStream4LoadEPKcPi>
  281ba4:	6060      	str	r0, [r4, #4]
  281ba6:	2d00      	cmp	r5, #0
  281ba8:	d001      	beq.n	281bae <_ZN11FileManager5_LoadEiPi+0x3e>
  281baa:	68a3      	ldr	r3, [r4, #8]
  281bac:	602b      	str	r3, [r5, #0]
  281bae:	2301      	movs	r3, #1
  281bb0:	7323      	strb	r3, [r4, #12]
  281bb2:	e7eb      	b.n	281b8c <_ZN11FileManager5_LoadEiPi+0x1c>
