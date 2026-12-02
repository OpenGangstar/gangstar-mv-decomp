/* _ZN11FileManagerD1Ev
 * FileManager::~FileManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66758
 * Address: 0x0028201d  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66758
 * Status: analysis listing
 */

0028201c <_ZN11FileManagerD1Ev>:
  28201c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28201e:	4647      	mov	r7, r8
  282020:	b480      	push	{r7}
  282022:	6805      	ldr	r5, [r0, #0]
  282024:	1c06      	adds	r6, r0, #0
  282026:	682b      	ldr	r3, [r5, #0]
  282028:	2b00      	cmp	r3, #0
  28202a:	dd1a      	ble.n	282062 <_ZN11FileManagerD1Ev+0x46>
  28202c:	2400      	movs	r4, #0
  28202e:	46a0      	mov	r8, r4
  282030:	686d      	ldr	r5, [r5, #4]
  282032:	00e7      	lsls	r7, r4, #3
  282034:	19ed      	adds	r5, r5, r7
  282036:	6828      	ldr	r0, [r5, #0]
  282038:	2800      	cmp	r0, #0
  28203a:	d001      	beq.n	282040 <_ZN11FileManagerD1Ev+0x24>
  28203c:	f7ff f9ec 	bl	281418 <_ZdaPv>
  282040:	4643      	mov	r3, r8
  282042:	602b      	str	r3, [r5, #0]
  282044:	6833      	ldr	r3, [r6, #0]
  282046:	685b      	ldr	r3, [r3, #4]
  282048:	19df      	adds	r7, r3, r7
  28204a:	6878      	ldr	r0, [r7, #4]
  28204c:	2800      	cmp	r0, #0
  28204e:	d001      	beq.n	282054 <_ZN11FileManagerD1Ev+0x38>
  282050:	f7ff f9e2 	bl	281418 <_ZdaPv>
  282054:	4643      	mov	r3, r8
  282056:	607b      	str	r3, [r7, #4]
  282058:	6835      	ldr	r5, [r6, #0]
  28205a:	3401      	adds	r4, #1
  28205c:	682b      	ldr	r3, [r5, #0]
  28205e:	42a3      	cmp	r3, r4
  282060:	dce6      	bgt.n	282030 <_ZN11FileManagerD1Ev+0x14>
  282062:	6868      	ldr	r0, [r5, #4]
  282064:	2800      	cmp	r0, #0
  282066:	d001      	beq.n	28206c <_ZN11FileManagerD1Ev+0x50>
  282068:	f7ff f9d6 	bl	281418 <_ZdaPv>
  28206c:	2300      	movs	r3, #0
  28206e:	606b      	str	r3, [r5, #4]
  282070:	6830      	ldr	r0, [r6, #0]
  282072:	f7ff f9d7 	bl	281424 <_ZdlPv>
  282076:	68b0      	ldr	r0, [r6, #8]
  282078:	2800      	cmp	r0, #0
  28207a:	d001      	beq.n	282080 <_ZN11FileManagerD1Ev+0x64>
  28207c:	f7ff f9cc 	bl	281418 <_ZdaPv>
  282080:	2300      	movs	r3, #0
  282082:	1c30      	adds	r0, r6, #0
  282084:	60b3      	str	r3, [r6, #8]
  282086:	bc04      	pop	{r2}
  282088:	4690      	mov	r8, r2
  28208a:	bdf0      	pop	{r4, r5, r6, r7, pc}
