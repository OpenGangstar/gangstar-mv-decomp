/* _ZNK13ScriptManager14getDialogSoundEi
 * ScriptManager::getDialogSound(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70797
 * Address: 0x00306ca5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70797
 * Status: analysis listing
 */

00306ca4 <_ZNK13ScriptManager14getDialogSoundEi>:
  306ca4:	b5f0      	push	{r4, r5, r6, r7, lr}
  306ca6:	23c4      	movs	r3, #196
  306ca8:	009b      	lsls	r3, r3, #2
  306caa:	58c6      	ldr	r6, [r0, r3]
  306cac:	2e00      	cmp	r6, #0
  306cae:	dd11      	ble.n	306cd4 <_ZNK13ScriptManager14getDialogSoundEi+0x30>
  306cb0:	23c5      	movs	r3, #197
  306cb2:	009b      	lsls	r3, r3, #2
  306cb4:	58c7      	ldr	r7, [r0, r3]
  306cb6:	2200      	movs	r2, #0
  306cb8:	683b      	ldr	r3, [r7, #0]
  306cba:	428b      	cmp	r3, r1
  306cbc:	d00d      	beq.n	306cda <_ZNK13ScriptManager14getDialogSoundEi+0x36>
  306cbe:	2204      	movs	r2, #4
  306cc0:	2300      	movs	r3, #0
  306cc2:	e004      	b.n	306cce <_ZNK13ScriptManager14getDialogSoundEi+0x2a>
  306cc4:	58bc      	ldr	r4, [r7, r2]
  306cc6:	1d15      	adds	r5, r2, #4
  306cc8:	428c      	cmp	r4, r1
  306cca:	d006      	beq.n	306cda <_ZNK13ScriptManager14getDialogSoundEi+0x36>
  306ccc:	1c2a      	adds	r2, r5, #0
  306cce:	3301      	adds	r3, #1
  306cd0:	42b3      	cmp	r3, r6
  306cd2:	dbf7      	blt.n	306cc4 <_ZNK13ScriptManager14getDialogSoundEi+0x20>
  306cd4:	2001      	movs	r0, #1
  306cd6:	4240      	negs	r0, r0
  306cd8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306cda:	23c3      	movs	r3, #195
  306cdc:	009b      	lsls	r3, r3, #2
  306cde:	58c3      	ldr	r3, [r0, r3]
  306ce0:	5898      	ldr	r0, [r3, r2]
  306ce2:	e7f9      	b.n	306cd8 <_ZNK13ScriptManager14getDialogSoundEi+0x34>
