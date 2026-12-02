/* _ZN6MemMgr4FreeEPv
 * MemMgr::Free(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47846
 * Address: 0x00281011  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemMgr
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47846
 * Status: analysis listing
 */

00281010 <_ZN6MemMgr4FreeEPv>:
  281010:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281012:	4b20      	ldr	r3, [pc, #128]	(281094 <_ZN6MemMgr4FreeEPv+0x84>)
  281014:	4a20      	ldr	r2, [pc, #128]	(281098 <_ZN6MemMgr4FreeEPv+0x88>)
  281016:	1c05      	adds	r5, r0, #0
  281018:	447b      	add	r3, pc
  28101a:	589b      	ldr	r3, [r3, r2]
  28101c:	1c0c      	adds	r4, r1, #0
  28101e:	4299      	cmp	r1, r3
  281020:	d029      	beq.n	281076 <_ZN6MemMgr4FreeEPv+0x66>
  281022:	2900      	cmp	r1, #0
  281024:	d003      	beq.n	28102e <_ZN6MemMgr4FreeEPv+0x1e>
  281026:	23c8      	movs	r3, #200
  281028:	58c2      	ldr	r2, [r0, r3]
  28102a:	3a01      	subs	r2, #1
  28102c:	50c2      	str	r2, [r0, r3]
  28102e:	23c4      	movs	r3, #196
  281030:	58ef      	ldr	r7, [r5, r3]
  281032:	2f00      	cmp	r7, #0
  281034:	d010      	beq.n	281058 <_ZN6MemMgr4FreeEPv+0x48>
  281036:	1c2a      	adds	r2, r5, #0
  281038:	2300      	movs	r3, #0
  28103a:	6851      	ldr	r1, [r2, #4]
  28103c:	1a61      	subs	r1, r4, r1
  28103e:	d407      	bmi.n	281050 <_ZN6MemMgr4FreeEPv+0x40>
  281040:	005e      	lsls	r6, r3, #1
  281042:	18f6      	adds	r6, r6, r3
  281044:	6890      	ldr	r0, [r2, #8]
  281046:	00b6      	lsls	r6, r6, #2
  281048:	19ae      	adds	r6, r5, r6
  28104a:	3604      	adds	r6, #4
  28104c:	4281      	cmp	r1, r0
  28104e:	d313      	bcc.n	281078 <_ZN6MemMgr4FreeEPv+0x68>
  281050:	3301      	adds	r3, #1
  281052:	320c      	adds	r2, #12
  281054:	42bb      	cmp	r3, r7
  281056:	d3f0      	bcc.n	28103a <_ZN6MemMgr4FreeEPv+0x2a>
  281058:	1c20      	adds	r0, r4, #0
  28105a:	f0f3 fb5b 	bl	374714 <malloc_usable_size>
  28105e:	23d4      	movs	r3, #212
  281060:	58ea      	ldr	r2, [r5, r3]
  281062:	1c07      	adds	r7, r0, #0
  281064:	1a12      	subs	r2, r2, r0
  281066:	50ea      	str	r2, [r5, r3]
  281068:	1c20      	adds	r0, r4, #0
  28106a:	f0f4 fdb9 	bl	375be0 <free>
  28106e:	23cc      	movs	r3, #204
  281070:	58ea      	ldr	r2, [r5, r3]
  281072:	1bd7      	subs	r7, r2, r7
  281074:	50ef      	str	r7, [r5, r3]
  281076:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  281078:	1c20      	adds	r0, r4, #0
  28107a:	f7fe f907 	bl	27f28c <mspace_usable_size>
  28107e:	1c21      	adds	r1, r4, #0
  281080:	1c07      	adds	r7, r0, #0
  281082:	68b0      	ldr	r0, [r6, #8]
  281084:	f7fe fc94 	bl	27f9b0 <mspace_free>
  281088:	23cc      	movs	r3, #204
  28108a:	58ea      	ldr	r2, [r5, r3]
  28108c:	1bd7      	subs	r7, r2, r7
  28108e:	50ef      	str	r7, [r5, r3]
  281090:	e7f1      	b.n	281076 <_ZN6MemMgr4FreeEPv+0x66>
  281092:	46c0      	nop			(mov r8, r8)
  281094:	003f2b6c 	.word	0x003f2b6c
  281098:	000007b0 	.word	0x000007b0
