/* _ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleRadioToggleButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53688
 * Address: 0x002c1811  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53688
 * Status: analysis listing
 */

002c1810 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>:
  2c1810:	b510      	push	{r4, lr}
  2c1812:	688b      	ldr	r3, [r1, #8]
  2c1814:	4c16      	ldr	r4, [pc, #88]	(2c1870 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x60>)
  2c1816:	3b01      	subs	r3, #1
  2c1818:	447c      	add	r4, pc
  2c181a:	2b02      	cmp	r3, #2
  2c181c:	d917      	bls.n	2c184e <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x3e>
  2c181e:	4b15      	ldr	r3, [pc, #84]	(2c1874 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x64>)
  2c1820:	58e3      	ldr	r3, [r4, r3]
  2c1822:	681b      	ldr	r3, [r3, #0]
  2c1824:	6f5a      	ldr	r2, [r3, #116]
  2c1826:	2360      	movs	r3, #96
  2c1828:	5cd3      	ldrb	r3, [r2, r3]
  2c182a:	2b00      	cmp	r3, #0
  2c182c:	d110      	bne.n	2c1850 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x40>
  2c182e:	f7c3 fbb5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c1832:	2101      	movs	r1, #1
  2c1834:	4249      	negs	r1, r1
  2c1836:	f0ad fbd9 	bl	36efec <_ZN12SoundManager9playRadioEi>
  2c183a:	4b0f      	ldr	r3, [pc, #60]	(2c1878 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x68>)
  2c183c:	58e3      	ldr	r3, [r4, r3]
  2c183e:	6818      	ldr	r0, [r3, #0]
  2c1840:	6803      	ldr	r3, [r0, #0]
  2c1842:	6c5b      	ldr	r3, [r3, #68]
  2c1844:	4798      	blx	r3
  2c1846:	4b0d      	ldr	r3, [pc, #52]	(2c187c <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x6c>)
  2c1848:	2201      	movs	r2, #1
  2c184a:	58e3      	ldr	r3, [r4, r3]
  2c184c:	701a      	strb	r2, [r3, #0]
  2c184e:	bd10      	pop	{r4, pc}
  2c1850:	f7c3 fba4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c1854:	f0ad f8c6 	bl	36e9e4 <_ZN12SoundManager9stopRadioEv>
  2c1858:	4b07      	ldr	r3, [pc, #28]	(2c1878 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x68>)
  2c185a:	58e3      	ldr	r3, [r4, r3]
  2c185c:	6818      	ldr	r0, [r3, #0]
  2c185e:	6803      	ldr	r3, [r0, #0]
  2c1860:	6c5b      	ldr	r3, [r3, #68]
  2c1862:	4798      	blx	r3
  2c1864:	4b05      	ldr	r3, [pc, #20]	(2c187c <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x6c>)
  2c1866:	2200      	movs	r2, #0
  2c1868:	58e3      	ldr	r3, [r4, r3]
  2c186a:	701a      	strb	r2, [r3, #0]
  2c186c:	e7ef      	b.n	2c184e <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x3e>
  2c186e:	46c0      	nop			(mov r8, r8)
  2c1870:	003b236c 	.word	0x003b236c
  2c1874:	000034a4 	.word	0x000034a4
  2c1878:	00002844 	.word	0x00002844
  2c187c:	000004dc 	.word	0x000004dc
