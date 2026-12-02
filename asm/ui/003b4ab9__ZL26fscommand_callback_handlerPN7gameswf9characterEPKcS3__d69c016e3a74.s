/* _ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_
 * fscommand_callback_handler(gameswf::character*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20163
 * Address: 0x003b4ab9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:menufx.cpp
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: (20050, 'menufx.cpp')
 * Alias local source evidence: [(20050, 'menufx.cpp')]
 * Alias symbol indices: 20163
 * Status: analysis listing
 */

003b4ab8 <_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_>:
  3b4ab8:	b570      	push	{r4, r5, r6, lr}
  3b4aba:	6b03      	ldr	r3, [r0, #48]
  3b4abc:	1c04      	adds	r4, r0, #0
  3b4abe:	1c0e      	adds	r6, r1, #0
  3b4ac0:	1c15      	adds	r5, r2, #0
  3b4ac2:	2b00      	cmp	r3, #0
  3b4ac4:	d003      	beq.n	3b4ace <_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_+0x16>
  3b4ac6:	6ac0      	ldr	r0, [r0, #44]
  3b4ac8:	7902      	ldrb	r2, [r0, #4]
  3b4aca:	2a00      	cmp	r2, #0
  3b4acc:	d006      	beq.n	3b4adc <_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_+0x24>
  3b4ace:	2294      	movs	r2, #148
  3b4ad0:	5898      	ldr	r0, [r3, r2]
  3b4ad2:	1c31      	adds	r1, r6, #0
  3b4ad4:	1c2a      	adds	r2, r5, #0
  3b4ad6:	f7fb fff5 	bl	3b0ac4 <_ZN8RenderFX9FSCommandEPKcS1_>
  3b4ada:	bd70      	pop	{r4, r5, r6, pc}
  3b4adc:	6803      	ldr	r3, [r0, #0]
  3b4ade:	3b01      	subs	r3, #1
  3b4ae0:	6003      	str	r3, [r0, #0]
  3b4ae2:	2b00      	cmp	r3, #0
  3b4ae4:	d102      	bne.n	3b4aec <_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_+0x34>
  3b4ae6:	2100      	movs	r1, #0
  3b4ae8:	f7c2 febc 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4aec:	2300      	movs	r3, #0
  3b4aee:	62e3      	str	r3, [r4, #44]
  3b4af0:	6323      	str	r3, [r4, #48]
  3b4af2:	e7ec      	b.n	3b4ace <_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_+0x16>
