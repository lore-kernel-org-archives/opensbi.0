Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8444606A322
	for <opensbi@archiver.kernel.org>; Thu,  3 Dec 2026 06:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LbHf3LEN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpuPwo3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uq9FUfEUrP61MUmk+SaJ8unL+vV9viH5CETzrQqWPYY=; b=LbHf3LENr8BTmfJr80UVfwrhUH
	MMFxWjoFVLoW2hsOAHq0BEem9Slvm1hV7E3BckrjcpR1adGG7MG399ZmVnUWhBR7xxdHN4u6hiHg3
	DyPYjSMXEtDth19EcexKWE0DMrrcKGXgVGgrBTaZm52N9BQhiCmGXuVtHe6eG2Rfy+zBogxVwNO0V
	NfFWfEfPPS8TuE321NQtLTq8M29EfHhy8UZEiqDsWe0LEZfw1VITU2lud9jv2fdy+dVdtbUBDV99J
	ioiy4jB58syZpY02HgjJX4MSXWn+R/5Wdu55CzV3fGnSxAq6daRaJZu6kJEpbtWJZ60zZMLHFTvVk
	Gx3IMMfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0dr-0000000DhvO-473C;
	Thu, 03 Dec 2026 06:50:07 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0dm-0000000Dhru-2clx
	for opensbi@lists.infradead.org;
	Thu, 03 Dec 2026 06:50:07 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b402824d07so8890772a91.1
        for <opensbi@lists.infradead.org>; Wed, 02 Dec 2026 22:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280602; x=1796885402; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5qfLbWStflU2QzMvDBgPb6KAFbUOl1ZkC30AUUugolo=;
        b=PpuPwo3kClAovd98/8RY6HaOH1zuLhMSaSSE0W1TP67nEjC4p0J/ar92dEmGid8Ogb
         /OKFDBzOa4iN2kGoJ/ZtFhcL9foAkO4nIkQy/JSxSCYJG3QFwrluP2ySOQcsfUZRxWrF
         Up5cMzh57WxgXOSlkFdbgGIVFJh+Ux4VxbyjPHau0PUJjIOvtVhU1/XdPY7CIxd0zjcH
         zyneOzqUdzGy0h3eacusKlzUSHkBrB4xwDIHfz5dMmRkH89DMX1neAbGGNtbB6zPfBpP
         us7FEWxtncG/w1epw2lLhnhZqJ9iHGHvf9krctTatFzGHHFqZ79R17H38kWv7JaqUYvC
         G0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280602; x=1796885402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5qfLbWStflU2QzMvDBgPb6KAFbUOl1ZkC30AUUugolo=;
        b=LOz8yCobQW9s9VRBqT4W4Ew5Ruv1J8cQUUTPTWmPmJnxmGwdgFlfbJ4H2IrGyZEB9g
         s9HriHB/+vpgEwdxczrrFa7AitVyPskvvGmXwewFourjY8kLzcdR1WzICuYuzfE4K6qT
         gKErX8Zv35Md8qlfp/4BV9u2OFDDZGBl8Nu6w6i1EzQb/ljhx6kF/sHPQw6JMxJ6u/Np
         b6zmwJdImWtRAMmNPpU/jeYol8RivrKokW+3efZtUynqL9csVrXVp5M7bp3d73bw87zS
         KLzC9jXBES4xZ/VyWN6yKDIuOTfyZCPMzo/ZJWzDv9u8tMf1TPqfCMgOLcItgu2E68vE
         yuIQ==
X-Gm-Message-State: APuU4Z8MwzJP/rIPYD52W1ms0lYkwJS7iUW2TKJh/KKAJnOBajsqztUN
	8QzVlW2FVg1oql9rB2XeMK5ZtZZB7jjWWOhddvg4ZnumBdKdk/ZfhMqzzGIplmgtGMg=
X-Gm-Gg: AZFdTZebliD7/2tPpBWcHf+k31tkMdtQNTf6itTwfWWNDt7XHPSVhDSCzuubvA9Fnj/
	+EvyxJAZuRRioKMIJGIhgzUJX2xRhfUqPs5wsrjLNLZ6xs6uuJ37xN/A4uewyv+PC/3h7Cr9U3f
	ffwyxVQklq5pqTd8b8uGkH+e6lkBmUNUWqnbJPXEiciW6sjA73fXR0J0q3QfvqMDW78g8NJLIOP
	ngzu3cMQZOiiKTCItomKZkfXpo5v/HLV1BRzoMvMQr5eiGsHZtYBwm6Gn2KpyFs1w7yNw6/d9u0
	xtF64o5Wg/LbiXF43uUtneHf7e9L4sI3tJziNV/tQ9nSXXWibR885tbQqjjjSN2/OIcJyaOTbem
	uB9XT9CMeKusqOau52kdSSZeVbT8v0tkUVCzMPhMZ3nW6PMN1wxI/YPF8lq0Cr9pnGtVe7niR/4
	bAXS/5omXFOdaD9uDERaofFR5PTcQusBpUlO10VpSZvUj3jTTKf1yi95GF868FDUJq/hZIw7WmU
	qaeDciDreOz2b85nbkaIfisBshKfABWNysSB4+VGJkcWwwH30swmWz/A0MSd3q8NmSbJHbLrmgv
	H2QsjWDDGngB+jVQEXWlemXnXXWeTJR3YJF91tlmHFJX9G6dZFw07Tk7xA==
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr45885868a91.59.1796280601662;
        Wed, 02 Dec 2026 22:50:01 -0800 (PST)
Received: from leo ([140.116.247.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm2845139a91.8.2026.12.02.22.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:50:01 -0800 (PST)
From: Po-Kai Wang <ascodeasice@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	cleger@rivosinc.com,
	Po-Kai Wang <ascodeasice@gmail.com>
Subject: [PATCH] firmware: fw_base: access mstatush only on harts that have it
Date: Thu,  3 Dec 2026 14:49:20 +0800
Message-ID: <20261203064920.1318111-1-ascodeasice@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_225002_701176_21A1E945 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -2.1 (--)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CLEAR_MDT writes mstatush on RV32, but mstatush only exists since
privileged spec v1.12. On Allwinner V821 (Andes A27, RV32) the write
raises an illegal instruction exception and the boot hangs before the
console is up.

MDT resets to 1 with Smdbltrp, so the write cannot simply be removed.
Instead, probe mstatush once on the boot hart and skip CLEAR_MDT on all
harts when it is missing. A hart without mstatush has neither Smdbltrp
nor Smrnmi, so the probe is safe from the issue that made commit
0cfd6c0b5ec0 ("lib: sbi: Move Zkr entropy initialization from fw_base.S
to init_coldboot") avoid trap-based detection here.

On RV32 each CLEAR_MDT, including the one on every M-mode trap, costs 3
more instructions. RV64 is unchanged.

Fixes: c46a937fd907 ("lib: sbi: add Smdbltrp ISA extension support")
Signed-off-by: Po-Kai Wang <ascodeasice@gmail.com>
---
Tested on QEMU virt (rv32 with smdbltrp=true, and rv64) and on an
Allwinner V821 board. On the board, OpenSBI prints nothing without the
patch, and Linux boots to a shell with it. I have no
hardware that implements mstatush, so that path is only tested on QEMU.

This looks like the same hang as GitHub issue #404:
https://github.com/riscv-software-src/opensbi/issues/404

 firmware/fw_base.S | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/firmware/fw_base.S b/firmware/fw_base.S
index d2c08a5a..41878969 100644
--- a/firmware/fw_base.S
+++ b/firmware/fw_base.S
@@ -42,8 +42,11 @@
 
 .macro CLEAR_MDT tmp
 #if __riscv_xlen == 32
+	lw	\tmp, _mstatush_present
+	beqz	\tmp, .Lskip_mdt_\@
 	li 	\tmp, MSTATUSH_MDT
 	csrc	CSR_MSTATUSH, \tmp
+.Lskip_mdt_\@:
 #else
 	li 	\tmp, MSTATUS_MDT
 	csrc	CSR_MSTATUS, \tmp
@@ -201,6 +204,24 @@ _bss_zero:
 	add	s4, s4, __SIZEOF_POINTER__
 	blt	s4, s5, _bss_zero
 
+#if __riscv_xlen == 32
+	/*
+	 * mstatush only exists since privileged spec v1.12. Without it the
+	 * csrc traps to 1: and _mstatush_present stays zero. Such a hart
+	 * has no Smdbltrp (MDT lives in mstatush on RV32), so there is no
+	 * MDT to clear.
+	 */
+	lla	s4, 1f
+	csrw	CSR_MTVEC, s4
+	li	t0, MSTATUSH_MDT
+	csrc	CSR_MSTATUSH, t0
+	lla	t0, _mstatush_present
+	li	s4, 1
+	sw	s4, (t0)
+	.align	3
+1:
+#endif
+
 	/* Setup temporary trap handler */
 	lla	s4, _start_hang
 	csrw	CSR_MTVEC, s4
@@ -501,6 +522,10 @@ _boot_lottery:
 	RISCV_PTR	0
 _boot_status:
 	RISCV_PTR	0
+#if __riscv_xlen == 32
+_mstatush_present:
+	.word	0
+#endif
 
 	.section .entry, "ax", %progbits
 	.align 3

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
