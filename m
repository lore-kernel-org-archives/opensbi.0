Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D320606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lybSf+Az;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i+bbfv+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ENKfonclWiQxciIs0X8sJmzHfi8rRKk1scR2zVGHI7U=; b=lybSf+AzVPpC6brX+ftxUkqH3t
	aRrgnArmzuqwKkkb1VsrcTja1/kBbSL24bLYHbsHS3KdFqCki7Cmj8Vn4DckVKFSjL/5aOsXcAOr/
	QAQPW8kS3pYOUj3cW+DEoYhEmcKvlzBJGac/i2yhSYwFkHpUZwNLGyCd1NT4/9/XmmOtlvedyxEiS
	h+3iaw9TclLvt1equQTENV4KcrhBiKQAxR1LLya3sUW29KsHkaZdcf8L5RbZfDY1Ymapk4Ln0AjIe
	zVt/zlRsoWu7TvBzBL6r+3cB9oNgdlZ1eoeegctTYJesnZzx7JMG8AS7yodf29I3s+1Undqre+n6h
	DfMsOS2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdV-00000002T0s-3xyg;
	Sat, 12 Dec 2026 04:23:06 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdO-00000002SvQ-1x3M
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:22:59 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38190551625so2398642eec.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049377; x=1797654177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KsF3R0V5ibSeR8BjBkrqSsNcMmlQwSAexcEHhVHUdU=;
        b=i+bbfv+GCYvZ06lPV1c3oG6pdT/HMIVlNyxieFnYXYd5uMJ75ffTLQwxWdUgpJNKc+
         +Rd22UiyToyQsLWEld+9yjS2iqBOF5BkqitFAJ3imVzqivu3xinkatjm58BZf8wyJZuS
         W9qzz2yH/O9G3/cD1Qu/GLNiZGN760kdGw220OMMP+eEW5ngAd+JpUbJWn7WyUND7nZn
         ggNwJk2H9od5Dfei1nmly2HjWdEsdhGEiPQXb3mQRsGdP7PbU8wabxNcd9PyPlaQLJhe
         f+mAAsGR7uwpTUsNNB+3yuPx4/6BYGBfrhUDaInAHO+xAseJtgRLvmggwGrDD2/q5j00
         Wf0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049377; x=1797654177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KsF3R0V5ibSeR8BjBkrqSsNcMmlQwSAexcEHhVHUdU=;
        b=fm+h2MAlhlMQCV2mRZc7iAbPXWYhdwsYxkguBP35Ah4ndWGuXfZt0UfvgxwzA4XI8V
         KBvFc9iYfsuWkVJQ9m69wh4sy6U49Zx7f5T4VgQQpn/NXCfwrH18gQ604i4XfZXXETaK
         9Q7wd6T3wu0CZduFVC3P52hd7Kw2HsotEmQimf0QEA60P3+GJM7GAwjjjE2jKgQUaRkB
         FhlpgG8O7+oKQ3v4uD2thj6okWoKjZmhaahGiWdSbP/B0BzTT8EJO5I6zBk1NwqU7UDq
         aieS4t0382Muw9Ptu0SRvdjAhYKMEihcRTtZLsZzgidfhAGJyvM63g/P2aa8gu1XSlt2
         apPA==
X-Gm-Message-State: AB4q+uGvzZypPjgmeM20OSFfiswRt+eRqfOWjbYisJcw6dEkfSKQkLYK
	XtkvNK2Mt+3+Rpd9GYpTNxRKNz5KUuxBQ5piQ1Ky+g1bRZa9SWHte6F9KO6cq/MOXpeonHunAtq
	Kahoe+ynzKn/hbRX5XQA+WEcLrFib3HHv4tHZvvOkvWAhppBCu+XqvaU2cpr3hJeSqL6LYOei2l
	TtvGXKH3ndfw/jGJWO7rTUwjoLFrzBVUH7DxGgBFaS7y6Yl37pIKShgsU=
X-Gm-Gg: AZFdTZeGsvf9IhhLsUGgFxoBMQGUdAn87RQbgDV9x1JhSUDYH+PK8xTI6jnNeo3A4V2
	XAc4mMgmnnDF8s5s9ElTGV+HpTjZ+0H+KSBD5Je+EWbGWYN2ZcaqFhEsE9jbCHqKhKnfE/4Voqx
	hLq8uk99rDwHY8bccQO3AilJshoMbinsOMV9GMp563xnEXkI2K3aacMyU4co6AMB5V3BNLq3d17
	p3gN/4LqJA2VSUGPny+wGcGvjNpvG9KKmBFvhMkpho7oelL8jxDvS0d/821rJsiN1pRhuQWKi6P
	AJa0EmgITU+N4JgUzXRvNifjE7DrTMiL+5kbsgGIlWeZscpSD2/XgFQRMeLIZlNJK5kmiqAaziA
	+WZA+8Y1LsZUp9PqR48KeWLM/r4Ivd6k3iBxbqbCmhOvdE/skPznZEX7DetrEgtIw1hCPb5XCMn
	oZyT4LG+RKOWwzI+h0khDop8ymZHFXWnvVgb2Lkx/l4DIEXji0b6iDHB+qbGE/RyVtA9GtRT7y8
	HPOqoGRGSr2A7mW1pIisMTlAmPqkEjLzROlPRxWDBdSeoENZSQ8Au5FlNk8XIKsTVjg6TXGUafs
	K3zhSwil8xWwSPV7Bwy7tncFEoKgP+8JUzYUrfSrIaRn1Em1Xg0=
X-Received: by 2002:a05:7300:6ca6:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389f6394ac6mr826826eec.13.1797049377189;
        Fri, 11 Dec 2026 20:22:57 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:56 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/5] lib: sbi_csr_detect: Use the normal exception handler
Date: Fri, 11 Dec 2026 20:22:40 -0800
Message-ID: <20261212042252.1492778-5-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212042252.1492778-1-samuel.holland@sifive.com>
References: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202258_509016_9FC63653 
X-CRM114-Status: GOOD (  16.05  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The csr_*_allowed() macros swap to the __sbi_expected_trap exception
handler and then check trap.cause to determine if an exception
occurred. However, they do not distinguish between an illegal
instruction exception caused by an unsupported CSR operation, and
any other interrupt or exception that occurs with the swapped mtvec.

We can optimize the fast path and limit where exceptions are ignored,
at the cost of slowing down the exceptional path, by using the normal
exception handler.

This change reduces code size by about 0.6 KiB.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_csr_detect.h | 66 ++++++++++++------------------------
 include/sbi/sbi_scratch.h    |  7 +++-
 lib/sbi/sbi_dbtr.c           |  3 +-
 lib/sbi/sbi_illegal_insn.c   |  7 ++++
 4 files changed, 37 insertions(+), 46 deletions(-)

diff --git a/include/sbi/sbi_csr_detect.h b/include/sbi/sbi_csr_detect.h
index 74ed38be..63d222f2 100644
--- a/include/sbi/sbi_csr_detect.h
+++ b/include/sbi/sbi_csr_detect.h
@@ -11,61 +11,39 @@
 #define __SBI_CSR_DETECT__H
 
 #include <sbi/riscv_encoding.h>
-#include <sbi/sbi_hart.h>
-#include <sbi/sbi_trap.h>
+#include <sbi/sbi_scratch.h>
 
 #define csr_read_allowed(csr_num, pval)					\
 	({								\
-	struct sbi_trap_info trap;					\
-	register ulong mtvec = (ulong)__sbi_expected_trap;		\
-	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
-	register ulong _val;						\
-	trap.cause = 0;							\
-	asm volatile(							\
-		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
-		"csrr %[val], %[csr]\n"					\
-		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec), [val] "=&r" (_val)			\
-	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num)			\
-	    : "a4", "memory");						\
-	*(pval) = _val;							\
-	trap.cause == 0;						\
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();	\
+	bool _allowed;							\
+	scratch->csr_access_allowed = true;				\
+	*(pval) = csr_read(csr_num);					\
+	_allowed = scratch->csr_access_allowed;				\
+	scratch->csr_access_allowed = false;				\
+	_allowed;							\
 	})								\
 
 #define csr_swap_allowed(csr_num, value, poldval)			\
 	({								\
-	struct sbi_trap_info trap;					\
-	register ulong mtvec = (ulong)__sbi_expected_trap;		\
-	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
-	register ulong _old;						\
-	trap.cause = 0;							\
-	asm volatile(							\
-		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
-		"csrrw %[old], %[csr], %[val]\n"			\
-		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec), [old] "=&r" (_old)			\
-	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num),			\
-	      [val] "r" (value)						\
-	    : "a4", "memory");						\
-	*(poldval) = _old;						\
-	trap.cause == 0;						\
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();	\
+	bool _allowed;							\
+	scratch->csr_access_allowed = true;				\
+	*(poldval) = csr_swap((csr_num), (value));			\
+	_allowed = scratch->csr_access_allowed;				\
+	scratch->csr_access_allowed = false;				\
+	_allowed;							\
 	})								\
 
 #define csr_write_allowed(csr_num, value)				\
 	({								\
-	struct sbi_trap_info trap;					\
-	register ulong mtvec = (ulong)__sbi_expected_trap;		\
-	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
-	trap.cause = 0;							\
-	asm volatile(							\
-		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
-		"csrw %[csr], %[val]\n"					\
-		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec)					\
-	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num),			\
-	      [val] "r" (value)						\
-	    : "a4", "memory");						\
-	trap.cause == 0;						\
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();	\
+	bool _allowed;							\
+	scratch->csr_access_allowed = true;				\
+	csr_write((csr_num), (value));					\
+	_allowed = scratch->csr_access_allowed;				\
+	scratch->csr_access_allowed = false;				\
+	_allowed;							\
 	})								\
 
 #endif
diff --git a/include/sbi/sbi_scratch.h b/include/sbi/sbi_scratch.h
index 06097c8a..8ba4ea1c 100644
--- a/include/sbi/sbi_scratch.h
+++ b/include/sbi/sbi_scratch.h
@@ -46,8 +46,10 @@
 #define SBI_SCRATCH_OPTIONS_OFFSET		(14 * __SIZEOF_POINTER__)
 /** Offset of hartindex member in sbi_scratch */
 #define SBI_SCRATCH_HARTINDEX_OFFSET		(15 * __SIZEOF_POINTER__)
+/** Offset of csr_access_allowed member in sbi_scratch */
+#define SBI_SCRATCH_CSR_ACCESS_ALLOWED_OFFSET	(16 * __SIZEOF_POINTER__)
 /** Offset of extra space in sbi_scratch */
-#define SBI_SCRATCH_EXTRA_SPACE_OFFSET		(16 * __SIZEOF_POINTER__)
+#define SBI_SCRATCH_EXTRA_SPACE_OFFSET		(17 * __SIZEOF_POINTER__)
 /** Maximum size of sbi_scratch (4KB) */
 #define SBI_SCRATCH_SIZE			(0x1000)
 
@@ -91,6 +93,8 @@ struct sbi_scratch {
 	unsigned long options;
 	/** Index of the hart */
 	unsigned long hartindex;
+	/** Flag if possibly-trapping CSR access is allowed */
+	unsigned long csr_access_allowed;
 };
 
 /**
@@ -113,6 +117,7 @@ assert_member_offset(struct sbi_scratch, tmp0, SBI_SCRATCH_TMP0_OFFSET);
 assert_member_offset(struct sbi_scratch, tmp1, SBI_SCRATCH_TMP1_OFFSET);
 assert_member_offset(struct sbi_scratch, options, SBI_SCRATCH_OPTIONS_OFFSET);
 assert_member_offset(struct sbi_scratch, hartindex, SBI_SCRATCH_HARTINDEX_OFFSET);
+assert_member_offset(struct sbi_scratch, csr_access_allowed, SBI_SCRATCH_CSR_ACCESS_ALLOWED_OFFSET);
 
 /** Possible options for OpenSBI library */
 enum sbi_scratch_options {
diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
index 2655132b..c5a8f118 100644
--- a/lib/sbi/sbi_dbtr.c
+++ b/lib/sbi/sbi_dbtr.c
@@ -14,8 +14,9 @@
 #include <sbi/sbi_console.h>
 #include <sbi/sbi_domain.h>
 #include <sbi/sbi_dbtr.h>
-#include <sbi/sbi_heap.h>
+#include <sbi/sbi_hart.h>
 #include <sbi/sbi_hart_protection.h>
+#include <sbi/sbi_heap.h>
 #include <sbi/riscv_encoding.h>
 #include <sbi/riscv_asm.h>
 
diff --git a/lib/sbi/sbi_illegal_insn.c b/lib/sbi/sbi_illegal_insn.c
index fa82264a..34624027 100644
--- a/lib/sbi/sbi_illegal_insn.c
+++ b/lib/sbi/sbi_illegal_insn.c
@@ -47,6 +47,7 @@ static int misc_mem_opcode_insn(ulong insn, struct sbi_trap_regs *regs)
 
 static int system_opcode_insn(ulong insn, struct sbi_trap_regs *regs)
 {
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
 	bool do_write	= false;
 	int rs1_num	= GET_RS1_NUM(insn);
 	ulong rs1_val	= GET_RS1(insn, regs);
@@ -55,6 +56,12 @@ static int system_opcode_insn(ulong insn, struct sbi_trap_regs *regs)
 	ulong csr_val, new_csr_val;
 
 	if (prev_mode == PRV_M) {
+		/* Are we inside one of the macros in sbi_csr_detect.h? */
+		if (scratch->csr_access_allowed) {
+			regs->mepc += 4;
+			scratch->csr_access_allowed = false;
+			return 0;
+		}
 		sbi_printf("%s: Failed to access CSR %#x from M-mode",
 			__func__, csr_num);
 		return SBI_EFAIL;
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
