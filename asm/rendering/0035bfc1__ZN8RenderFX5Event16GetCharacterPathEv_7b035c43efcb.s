/* _ZN8RenderFX5Event16GetCharacterPathEv
 * RenderFX::Event::GetCharacterPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64123
 * Address: 0x0035bfc1  Size: 0xca
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64123
 * Status: analysis listing
 */

0035bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>:
  35bfc0:	b5f0      	push	{r4, r5, r6, r7, lr}
  35bfc2:	4647      	mov	r7, r8
  35bfc4:	b480      	push	{r7}
  35bfc6:	2325      	movs	r3, #37
  35bfc8:	56c3      	ldrsb	r3, [r0, r3]
  35bfca:	1c05      	adds	r5, r0, #0
  35bfcc:	b0a0      	sub	sp, #128
  35bfce:	1c07      	adds	r7, r0, #0
  35bfd0:	3525      	adds	r5, #37
  35bfd2:	2b00      	cmp	r3, #0
  35bfd4:	d147      	bne.n	35c066 <_ZN8RenderFX5Event16GetCharacterPathEv+0xa6>
  35bfd6:	6804      	ldr	r4, [r0, #0]
  35bfd8:	2c00      	cmp	r4, #0
  35bfda:	d054      	beq.n	35c086 <_ZN8RenderFX5Event16GetCharacterPathEv+0xc6>
  35bfdc:	2544      	movs	r5, #68
  35bfde:	5d63      	ldrb	r3, [r4, r5]
  35bfe0:	1c22      	adds	r2, r4, #0
  35bfe2:	2600      	movs	r6, #0
  35bfe4:	46ec      	mov	ip, sp
  35bfe6:	0619      	lsls	r1, r3, #24
  35bfe8:	3245      	adds	r2, #69
  35bfea:	2bff      	cmp	r3, #255
  35bfec:	d01a      	beq.n	35c024 <_ZN8RenderFX5Event16GetCharacterPathEv+0x64>
  35bfee:	2300      	movs	r3, #0
  35bff0:	56d3      	ldrsb	r3, [r2, r3]
  35bff2:	2b00      	cmp	r3, #0
  35bff4:	d008      	beq.n	35c008 <_ZN8RenderFX5Event16GetCharacterPathEv+0x48>
  35bff6:	1c23      	adds	r3, r4, #0
  35bff8:	1609      	asrs	r1, r1, #24
  35bffa:	3345      	adds	r3, #69
  35bffc:	3101      	adds	r1, #1
  35bffe:	d040      	beq.n	35c082 <_ZN8RenderFX5Event16GetCharacterPathEv+0xc2>
  35c000:	00b2      	lsls	r2, r6, #2
  35c002:	4661      	mov	r1, ip
  35c004:	5053      	str	r3, [r2, r1]
  35c006:	3601      	adds	r6, #1
  35c008:	6c23      	ldr	r3, [r4, #64]
  35c00a:	2b00      	cmp	r3, #0
  35c00c:	d017      	beq.n	35c03e <_ZN8RenderFX5Event16GetCharacterPathEv+0x7e>
  35c00e:	6be0      	ldr	r0, [r4, #60]
  35c010:	7902      	ldrb	r2, [r0, #4]
  35c012:	2a00      	cmp	r2, #0
  35c014:	d008      	beq.n	35c028 <_ZN8RenderFX5Event16GetCharacterPathEv+0x68>
  35c016:	1c1c      	adds	r4, r3, #0
  35c018:	5d63      	ldrb	r3, [r4, r5]
  35c01a:	1c22      	adds	r2, r4, #0
  35c01c:	3245      	adds	r2, #69
  35c01e:	0619      	lsls	r1, r3, #24
  35c020:	2bff      	cmp	r3, #255
  35c022:	d1e4      	bne.n	35bfee <_ZN8RenderFX5Event16GetCharacterPathEv+0x2e>
  35c024:	6d22      	ldr	r2, [r4, #80]
  35c026:	e7e2      	b.n	35bfee <_ZN8RenderFX5Event16GetCharacterPathEv+0x2e>
  35c028:	6803      	ldr	r3, [r0, #0]
  35c02a:	3b01      	subs	r3, #1
  35c02c:	6003      	str	r3, [r0, #0]
  35c02e:	2b00      	cmp	r3, #0
  35c030:	d102      	bne.n	35c038 <_ZN8RenderFX5Event16GetCharacterPathEv+0x78>
  35c032:	2100      	movs	r1, #0
  35c034:	f01b fc16 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  35c038:	2300      	movs	r3, #0
  35c03a:	63e3      	str	r3, [r4, #60]
  35c03c:	6423      	str	r3, [r4, #64]
  35c03e:	1c3d      	adds	r5, r7, #0
  35c040:	3525      	adds	r5, #37
  35c042:	2300      	movs	r3, #0
  35c044:	702b      	strb	r3, [r5, #0]
  35c046:	2e00      	cmp	r6, #0
  35c048:	d00d      	beq.n	35c066 <_ZN8RenderFX5Event16GetCharacterPathEv+0xa6>
  35c04a:	3e01      	subs	r6, #1
  35c04c:	00b3      	lsls	r3, r6, #2
  35c04e:	466c      	mov	r4, sp
  35c050:	18e4      	adds	r4, r4, r3
  35c052:	2300      	movs	r3, #0
  35c054:	272e      	movs	r7, #46
  35c056:	4698      	mov	r8, r3
  35c058:	6821      	ldr	r1, [r4, #0]
  35c05a:	1c28      	adds	r0, r5, #0
  35c05c:	f723 e89c 	blx	27f198 <_stack+0x1ff198>
  35c060:	3c04      	subs	r4, #4
  35c062:	2e00      	cmp	r6, #0
  35c064:	d104      	bne.n	35c070 <_ZN8RenderFX5Event16GetCharacterPathEv+0xb0>
  35c066:	b020      	add	sp, #128
  35c068:	1c28      	adds	r0, r5, #0
  35c06a:	bc04      	pop	{r2}
  35c06c:	4690      	mov	r8, r2
  35c06e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35c070:	1c28      	adds	r0, r5, #0
  35c072:	f722 ea0e 	blx	27e490 <_stack+0x1fe490>
  35c076:	4643      	mov	r3, r8
  35c078:	1828      	adds	r0, r5, r0
  35c07a:	7007      	strb	r7, [r0, #0]
  35c07c:	7043      	strb	r3, [r0, #1]
  35c07e:	3e01      	subs	r6, #1
  35c080:	e7ea      	b.n	35c058 <_ZN8RenderFX5Event16GetCharacterPathEv+0x98>
  35c082:	6d23      	ldr	r3, [r4, #80]
  35c084:	e7bc      	b.n	35c000 <_ZN8RenderFX5Event16GetCharacterPathEv+0x40>
  35c086:	702c      	strb	r4, [r5, #0]
  35c088:	e7ed      	b.n	35c066 <_ZN8RenderFX5Event16GetCharacterPathEv+0xa6>
