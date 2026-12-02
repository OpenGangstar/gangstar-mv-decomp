/* _ZN11FileManagerD2Ev
 * FileManager::~FileManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47816
 * Address: 0x00281fad  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47816
 * Status: analysis listing
 */

00281fac <_ZN11FileManagerD2Ev>:
  281fac:	b5f0      	push	{r4, r5, r6, r7, lr}
  281fae:	4647      	mov	r7, r8
  281fb0:	b480      	push	{r7}
  281fb2:	6805      	ldr	r5, [r0, #0]
  281fb4:	1c06      	adds	r6, r0, #0
  281fb6:	682b      	ldr	r3, [r5, #0]
  281fb8:	2b00      	cmp	r3, #0
  281fba:	dd1a      	ble.n	281ff2 <_ZN11FileManagerD2Ev+0x46>
  281fbc:	2400      	movs	r4, #0
  281fbe:	46a0      	mov	r8, r4
  281fc0:	686d      	ldr	r5, [r5, #4]
  281fc2:	00e7      	lsls	r7, r4, #3
  281fc4:	19ed      	adds	r5, r5, r7
  281fc6:	6828      	ldr	r0, [r5, #0]
  281fc8:	2800      	cmp	r0, #0
  281fca:	d001      	beq.n	281fd0 <_ZN11FileManagerD2Ev+0x24>
  281fcc:	f7ff fa24 	bl	281418 <_ZdaPv>
  281fd0:	4643      	mov	r3, r8
  281fd2:	602b      	str	r3, [r5, #0]
  281fd4:	6833      	ldr	r3, [r6, #0]
  281fd6:	685b      	ldr	r3, [r3, #4]
  281fd8:	19df      	adds	r7, r3, r7
  281fda:	6878      	ldr	r0, [r7, #4]
  281fdc:	2800      	cmp	r0, #0
  281fde:	d001      	beq.n	281fe4 <_ZN11FileManagerD2Ev+0x38>
  281fe0:	f7ff fa1a 	bl	281418 <_ZdaPv>
  281fe4:	4643      	mov	r3, r8
  281fe6:	607b      	str	r3, [r7, #4]
  281fe8:	6835      	ldr	r5, [r6, #0]
  281fea:	3401      	adds	r4, #1
  281fec:	682b      	ldr	r3, [r5, #0]
  281fee:	42a3      	cmp	r3, r4
  281ff0:	dce6      	bgt.n	281fc0 <_ZN11FileManagerD2Ev+0x14>
  281ff2:	6868      	ldr	r0, [r5, #4]
  281ff4:	2800      	cmp	r0, #0
  281ff6:	d001      	beq.n	281ffc <_ZN11FileManagerD2Ev+0x50>
  281ff8:	f7ff fa0e 	bl	281418 <_ZdaPv>
  281ffc:	2300      	movs	r3, #0
  281ffe:	606b      	str	r3, [r5, #4]
  282000:	6830      	ldr	r0, [r6, #0]
  282002:	f7ff fa0f 	bl	281424 <_ZdlPv>
  282006:	68b0      	ldr	r0, [r6, #8]
  282008:	2800      	cmp	r0, #0
  28200a:	d001      	beq.n	282010 <_ZN11FileManagerD2Ev+0x64>
  28200c:	f7ff fa04 	bl	281418 <_ZdaPv>
  282010:	2300      	movs	r3, #0
  282012:	1c30      	adds	r0, r6, #0
  282014:	60b3      	str	r3, [r6, #8]
  282016:	bc04      	pop	{r2}
  282018:	4690      	mov	r8, r2
  28201a:	bdf0      	pop	{r4, r5, r6, r7, pc}
