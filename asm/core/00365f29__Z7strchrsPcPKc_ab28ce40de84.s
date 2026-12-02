/* _Z7strchrsPcPKc
 * strchrs(char*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49661
 * Address: 0x00365f29  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:strchrs; source-marker subsystem differs:persistence
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49661
 * Status: analysis listing
 */

00365f28 <_Z7strchrsPcPKc>:
  365f28:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  365f2a:	1c0c      	adds	r4, r1, #0
  365f2c:	1c05      	adds	r5, r0, #0
  365f2e:	f718 eab0 	blx	27e490 <_stack+0x1fe490>
  365f32:	1c06      	adds	r6, r0, #0
  365f34:	1c20      	adds	r0, r4, #0
  365f36:	f718 eaac 	blx	27e490 <_stack+0x1fe490>
  365f3a:	1c01      	adds	r1, r0, #0
  365f3c:	2000      	movs	r0, #0
  365f3e:	2e00      	cmp	r6, #0
  365f40:	dd15      	ble.n	365f6e <_Z7strchrsPcPKc+0x46>
  365f42:	2900      	cmp	r1, #0
  365f44:	dd0f      	ble.n	365f66 <_Z7strchrsPcPKc+0x3e>
  365f46:	782f      	ldrb	r7, [r5, #0]
  365f48:	2300      	movs	r3, #0
  365f4a:	56e3      	ldrsb	r3, [r4, r3]
  365f4c:	46ac      	mov	ip, r5
  365f4e:	063f      	lsls	r7, r7, #24
  365f50:	163f      	asrs	r7, r7, #24
  365f52:	42bb      	cmp	r3, r7
  365f54:	d00d      	beq.n	365f72 <_Z7strchrsPcPKc+0x4a>
  365f56:	2300      	movs	r3, #0
  365f58:	e002      	b.n	365f60 <_Z7strchrsPcPKc+0x38>
  365f5a:	56e2      	ldrsb	r2, [r4, r3]
  365f5c:	42ba      	cmp	r2, r7
  365f5e:	d008      	beq.n	365f72 <_Z7strchrsPcPKc+0x4a>
  365f60:	3301      	adds	r3, #1
  365f62:	4299      	cmp	r1, r3
  365f64:	dcf9      	bgt.n	365f5a <_Z7strchrsPcPKc+0x32>
  365f66:	3001      	adds	r0, #1
  365f68:	3501      	adds	r5, #1
  365f6a:	4286      	cmp	r6, r0
  365f6c:	dce9      	bgt.n	365f42 <_Z7strchrsPcPKc+0x1a>
  365f6e:	2300      	movs	r3, #0
  365f70:	469c      	mov	ip, r3
  365f72:	4660      	mov	r0, ip
  365f74:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
