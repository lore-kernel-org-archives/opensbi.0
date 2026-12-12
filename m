Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25EA606A327
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B0GbNgum;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IFocLmkR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0tsV2E7HRdrZIv2E5mUv8o6xglcPmvAWfekWCHDjl1o=; b=B0GbNgumypco92Wrf1CF7VJKTe
	7cqJjf4uoMvv0C6JsxNJbdNxmnfAo+LCUUOrUVaK7BED6MIK+ug/Laotc4/Qi9r6bRIJJuxvOgKbV
	HsoXzE9HCZIWgeBV3kRVH79gclt+ndMsGjiEBO/mPYstwsVejpp6H6r0ggfoOQlWEdpo5+6ENa+70
	b1GpHq7aonyauBMrhVop0Wk1O2GuOcv2fPBPhzXSsttGPw5JVynLfSbjXC3EmP/mxIguxV8XSrOMh
	tx95A5+YVg3ktxyL7ulgdW+2pDdvfLc3+NDakvKautp7EhpHLHnMujKSiORjn7TT/PnYDIXbnwowR
	YHtDQBow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdP-00000002SwI-0zGw;
	Sat, 12 Dec 2026 04:22:59 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdM-00000002SuZ-27uH
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:22:57 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3777383eec.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049375; x=1797654175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLsZ8DkKrdemyjWxGYS8Divc0P0Eog4uZpu0nFqHXrM=;
        b=IFocLmkRC4maZGV1bFPFKC6f8cOgMvpGZkFGua3PxLs/1HuPJk7wVZRfjTvfJsAiQR
         MHZmvOQdReF+fb1l5r0XgEls6qBEN9t3IPb0D5rGFkXwFgCBTGvYTq31s3Cr2gDZCRp8
         a8P7O5YOLieO1ArrTSQxDCmQQeGvWePPHkpmj2EpEzmRCx64Sl/NMTxf9yJJagJrzUQM
         TOUK4ImST9l01BBxtt4JE2cy7Syn4oAoKP08Mex66lZUCKwakn74NXtsAOXvBajlrj2x
         dN3Bbp4Js4R+qwwJzirT+ClL3ND5hcrel5s0+j0skygEZRsrJyHCVKwGadKzQR6cWgzy
         z3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049375; x=1797654175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLsZ8DkKrdemyjWxGYS8Divc0P0Eog4uZpu0nFqHXrM=;
        b=QZ66Oy0ayY84vNPo3fA5RN6SwOKOUUqwN9xaWqAmClzwaYjal1oEYxskuL8I6Lp93Y
         z/C7tnKEgcWJKQzwoP8fpO8wP8ZLTu2DK6H9ia4f/YAROvwaRkyX/eJWTXEuTAxI79cM
         PBxOWnkuViCgdKACxpOljZhUMHg7NgmcI76c/3rIASVrWkf1a3raWAN5LolufxmWvL3f
         i585PoJ2ok3pwAROCSf+2oqguVxAsp9t8P6FIhjy4tFwtPbjk50IDnQb5ZVLxsRK0pqd
         0ZcCwERtvqFuWh/Miwh22pfH83DcmSOKAwiFuS0Yzd3R+B6nHSUDHei82/6quxsyCcZL
         1MbA==
X-Gm-Message-State: AB4q+uEvUvcSgC2L4p0DjICjftiKXRN4KmcDOX5krPatltZemM9xTarJ
	DY4g44eyMieq7/b6zTCvLOvhZZhjMxZ9cD/d3IjryQOSdLreNhcCJGLZfDWxVzFggg2a7G64Ce0
	VJ5hCV6n4MDUSqliD4gwlKS+qOoyK5wb7hihsCgPu2g1g4z8wQOF8SmzluhJbYC3es/Ed1CSHZq
	rGOqOuuZg55H66tNqpMYEgIyHtbuIt/Z7M0kNmhBCrHGtVfHM3u7XcR5o=
X-Gm-Gg: AZFdTZdP1D1CU510pXZzrwH1HksKH6Q9zZqSu32jait4Z6YlmFDeCQjQd/ciO/CO/k7
	5caxWDwwuhlx4qFNju7ae4/qwkxik1rr68Xt6TqwTFxLkdv5UQqqDSJd/7B0pjMufz4meecNnVI
	ABZP1GTZ/AM1JyCzqLtaJFYXN6MrmQsRkgvTFJ+tg6vNlkUpAtSFwHmloHB0/+j5WHpnIPoX1jc
	itTX2w73Lgs6H9Hp5g2Gisn3oeGFM+lJTe2vv2/ujvuXQWfqTQ2qVetu0JBMeSSweLFTQqj2jUe
	sFmI/wc/60ZTt8TWQpzrknhdDdnMoXa1Y6fLDJtvJ308L5xA0LtNW3pLIzGZskmBbhwYdTUtG87
	LcdSrZKZTIXwf400E844t4/4XQkjUhUswSNeU7bRWSFk7jvAVe4Nu0qiFwoOvqvUbrg7w2+fA8o
	3BM3WlRo3bZceRPF4zlyt2qG8HCjhYZHoUKVCfnhFX/Xnyo/XadCm1puRGEjHYjJhGIB1ELazy3
	Ad9e+NGlt65G72NMCAI7srrgK0CxC4PhJfU7djtrtUEJljtXftvIbHuznq7IIGzcHeEPaIQyUed
	xoDZSH2TN59ZErh4bnKyPgu7sh34TT8tMqIY+/unkgnWdeEAsbKo
X-Received: by 2002:a05:7301:fa0e:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-389e3671641mr4665626eec.41.1797049375253;
        Fri, 11 Dec 2026 20:22:55 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:54 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 2/5] lib: sbi_csr_detect: Improve the API
Date: Fri, 11 Dec 2026 20:22:38 -0800
Message-ID: <20261212042252.1492778-3-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212042252.1492778-1-samuel.holland@sifive.com>
References: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202256_570761_49854C8E 
X-CRM114-Status: GOOD (  19.99  )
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

Currently these macros require the caller to provide a trap context
which is filled in by the exception handler. However, no caller accesses
any of the trap context fields, except to compare `cause` with zero.

Hide the trap context inside the macros as an implementation detail.
Instead, return a Boolean indication of if the CSR access was allowed,
exactly as the macro names would suggest. This greatly simplifies the
calling code, and avoids needing to initialize the other fields in the
trap context.

Since all callers must be rewritten anyway, add a csr_swap_allowed()
macro that further simplifies callers and deduplicates the trap handling
code when a CSR is both read and written.

This change reduces code size by about 6.3 KiB.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_csr_detect.h           |  43 ++++++--
 lib/sbi/sbi_dbtr.c                     |  27 ++---
 lib/sbi/sbi_hart.c                     | 134 +++++++++----------------
 lib/utils/irqchip/imsic.c              |   5 +-
 platform/generic/tenstorrent/ascalon.c |  10 +-
 5 files changed, 95 insertions(+), 124 deletions(-)

diff --git a/include/sbi/sbi_csr_detect.h b/include/sbi/sbi_csr_detect.h
index 8a10dde4..24128f9f 100644
--- a/include/sbi/sbi_csr_detect.h
+++ b/include/sbi/sbi_csr_detect.h
@@ -14,27 +14,49 @@
 #include <sbi/sbi_hart.h>
 #include <sbi/sbi_trap.h>
 
-#define csr_read_allowed(csr_num, trap)					\
+#define csr_read_allowed(csr_num, pval)					\
 	({								\
+	struct sbi_trap_info trap;					\
 	register ulong mtvec = sbi_hart_expected_trap_addr();		\
-	register struct sbi_trap_info *tinfo asm("a3") = (trap);	\
-	register ulong ret = 0;						\
-	tinfo->cause = 0;						\
+	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
+	register ulong _val;						\
+	trap.cause = 0;							\
 	asm volatile(							\
 		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
-		"csrr %[ret], %[csr]\n"					\
+		"csrr %[val], %[csr]\n"					\
 		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec), [ret] "=&r" (ret)			\
+	    : [mtvec] "+&r"(mtvec), [val] "=&r" (_val)			\
 	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num)			\
 	    : "a4", "memory");						\
-	ret;								\
+	*(pval) = _val;							\
+	trap.cause == 0;						\
 	})								\
 
-#define csr_write_allowed(csr_num, trap, value)				\
+#define csr_swap_allowed(csr_num, value, poldval)			\
 	({								\
+	struct sbi_trap_info trap;					\
 	register ulong mtvec = sbi_hart_expected_trap_addr();		\
-	register struct sbi_trap_info *tinfo asm("a3") = (trap);	\
-	tinfo->cause = 0;						\
+	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
+	register ulong _old;						\
+	trap.cause = 0;							\
+	asm volatile(							\
+		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
+		"csrrw %[old], %[csr], %[val]\n"			\
+		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
+	    : [mtvec] "+&r"(mtvec), [old] "=&r" (_old)			\
+	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num),			\
+	      [val] "r" (value)						\
+	    : "a4", "memory");						\
+	*(poldval) = _old;						\
+	trap.cause == 0;						\
+	})								\
+
+#define csr_write_allowed(csr_num, value)				\
+	({								\
+	struct sbi_trap_info trap;					\
+	register ulong mtvec = sbi_hart_expected_trap_addr();		\
+	register struct sbi_trap_info *tinfo asm("a3") = &trap;		\
+	trap.cause = 0;							\
 	asm volatile(							\
 		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
 		"csrw %[csr], %[val]\n"					\
@@ -43,6 +65,7 @@
 	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num),			\
 	      [val] "r" (value)						\
 	    : "a4", "memory");						\
+	trap.cause == 0;						\
 	})								\
 
 #endif
diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
index c97e625f..2655132b 100644
--- a/lib/sbi/sbi_dbtr.c
+++ b/lib/sbi/sbi_dbtr.c
@@ -13,7 +13,6 @@
 #include <sbi/sbi_byteorder.h>
 #include <sbi/sbi_console.h>
 #include <sbi/sbi_domain.h>
-#include <sbi/sbi_trap.h>
 #include <sbi/sbi_dbtr.h>
 #include <sbi/sbi_heap.h>
 #include <sbi/sbi_hart_protection.h>
@@ -52,21 +51,19 @@ void sbi_dbtr_set_device(const struct sbi_dbtr_device *dev)
 
 #define tdata_read_safe(__csr)						\
 	({								\
-		struct sbi_trap_info __trap = {0};			\
-		csr_read_allowed((__csr), &__trap);			\
+		unsigned long __val;					\
+		csr_read_allowed((__csr), &__val) ? __val : 0;		\
 	})
 
 #define tdata_write_safe(__csr, __value)				\
 	({								\
-		struct sbi_trap_info __trap = {0};			\
-		csr_write_allowed((__csr), &__trap, (__value));		\
+		csr_write_allowed((__csr), (__value));			\
 	})
 
 #define tdata_implemented(__csr)					\
 	({								\
-		struct sbi_trap_info __trap = {0};			\
-		csr_read_allowed((__csr), &__trap);			\
-		!__trap.cause;						\
+		unsigned long __val;					\
+		csr_read_allowed((__csr), &__val);			\
 	})
 
 #define INDEX_TO_TRIGGER(_index)					\
@@ -231,7 +228,6 @@ static inline void sbi_free_trigger(struct sbi_dbtr_trigger *trig)
 
 int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
 {
-	struct sbi_trap_info trap = {0};
 	unsigned long tdata1;
 	unsigned long val;
 	int i;
@@ -263,12 +259,10 @@ int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
 		goto _probed;
 
 	for (i = 0; i < RV_MAX_TRIGGERS; i++) {
-		csr_write_allowed(CSR_TSELECT, &trap, i);
-		if (trap.cause)
+		if (!csr_write_allowed(CSR_TSELECT, i))
 			break;
 
-		val = csr_read_allowed(CSR_TSELECT, &trap);
-		if (trap.cause)
+		if (!csr_read_allowed(CSR_TSELECT, &val))
 			break;
 
 		/*
@@ -278,16 +272,13 @@ int sbi_dbtr_init(struct sbi_scratch *scratch, bool coldboot)
 		if (val != i)
 			break;
 
-		val = csr_read_allowed(CSR_TINFO, &trap);
-		if (trap.cause) {
+		if (!csr_read_allowed(CSR_TINFO, &val)) {
 			/*
 			 * If reading tinfo caused an exception, the
 			 * debugger must read tdata1 to discover the
 			 * type.
 			 */
-			tdata1 = csr_read_allowed(CSR_TDATA1,
-						  &trap);
-			if (trap.cause)
+			if (!csr_read_allowed(CSR_TDATA1, &tdata1))
 				break;
 
 			if (TDATA1_GET_TYPE(tdata1) == 0)
diff --git a/lib/sbi/sbi_hart.c b/lib/sbi/sbi_hart.c
index ae24720e..50b6db68 100644
--- a/lib/sbi/sbi_hart.c
+++ b/lib/sbi/sbi_hart.c
@@ -420,49 +420,31 @@ bool sbi_hart_has_csr(struct sbi_scratch *scratch, enum sbi_hart_csrs csr)
 static unsigned long hart_pmp_get_allowed_addr(void)
 {
 	unsigned long val = 0;
-	struct sbi_trap_info trap = {0};
 
-	csr_write_allowed(CSR_PMPCFG0, &trap, 0);
-	if (trap.cause)
-		return 0;
-
-	csr_write_allowed(CSR_PMPADDR0, &trap, PMP_ADDR_MASK);
-	if (!trap.cause) {
-		val = csr_read_allowed(CSR_PMPADDR0, &trap);
-		if (trap.cause)
-			val = 0;
-	}
+	if (csr_write_allowed(CSR_PMPCFG0, 0) &&
+	    csr_write_allowed(CSR_PMPADDR0, PMP_ADDR_MASK))
+		csr_read_allowed(CSR_PMPADDR0, &val);
 
 	return val;
 }
 
 static int hart_mhpm_get_allowed_bits(void)
 {
-	unsigned long val = ~(0UL);
-	struct sbi_trap_info trap = {0};
+	unsigned long oldval, val;
 	int num_bits = 0;
 
 	/**
 	 * It is assumed that platforms will implement same number of bits for
 	 * all the performance counters including mcycle/minstret.
 	 */
-	csr_write_allowed(CSR_MHPMCOUNTER3, &trap, val);
-	if (!trap.cause) {
-		val = csr_read_allowed(CSR_MHPMCOUNTER3, &trap);
-		csr_write(CSR_MHPMCOUNTER3, 0);
-		if (trap.cause)
-			return 0;
-
-		num_bits = sbi_fls(val) + 1;
+	if (csr_swap_allowed(CSR_MHPMCOUNTER3, -1UL, &oldval)) {
+		val = csr_swap(CSR_MHPMCOUNTER3, oldval);
+		num_bits += sbi_fls(val) + 1;
 	}
-#if __riscv_xlen == 32
-	csr_write_allowed(CSR_MHPMCOUNTER3H, &trap, val);
-	if (!trap.cause) {
-		val = csr_read_allowed(CSR_MHPMCOUNTER3H, &trap);
-		csr_write(CSR_MHPMCOUNTER3H, 0);
-		if (trap.cause)
-			return num_bits;
 
+#if __riscv_xlen == 32
+	if (csr_swap_allowed(CSR_MHPMCOUNTER3H, -1UL, &oldval)) {
+		val = csr_swap(CSR_MHPMCOUNTER3, oldval);
 		num_bits += sbi_fls(val) + 1;
 	}
 #endif
@@ -535,7 +517,6 @@ static int smrnmi_hart_init(struct sbi_scratch *scratch)
 
 static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 {
-	struct sbi_trap_info trap = {0};
 	struct sbi_hart_features *hfeatures =
 		sbi_scratch_offset_ptr(scratch, hart_features_offset);
 	unsigned long val, oldval;
@@ -562,14 +543,10 @@ static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 	if (rc)
 		return rc;
 
-#define __check_hpm_csr(__csr, __mask) 					  \
-	oldval = csr_read_allowed(__csr, &trap);			  \
-	if (!trap.cause) {						  \
-		csr_write_allowed(__csr, &trap, 1UL);			  \
-		if (!trap.cause && csr_swap(__csr, oldval) == 1UL) {	  \
-			(hfeatures->__mask) |= BIT(__csr - CSR_MCYCLE);	  \
-		}							  \
-	}
+#define __check_hpm_csr(__csr, __mask) 				\
+	if (csr_swap_allowed(__csr, 1UL, &oldval) &&		\
+	    csr_swap(__csr, oldval) == 1UL)			\
+		(hfeatures->__mask) |= BIT(__csr - CSR_MCYCLE);
 
 #define __check_hpm_csr_2(__csr, __mask)	 		  \
 	__check_hpm_csr(__csr + 0, __mask)	 		  \
@@ -584,43 +561,31 @@ static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 	__check_hpm_csr_8(__csr + 0, __mask) 			  \
 	__check_hpm_csr_8(__csr + 8, __mask)
 
-#define __check_csr(__csr, __rdonly, __wrval, __field, __skip)		\
-	oldval = csr_read_allowed(__csr, &trap);			\
-	if (!trap.cause) {						\
-		if (__rdonly) {						\
-			(hfeatures->__field)++;				\
-		} else {						\
-			csr_write_allowed(__csr, &trap, __wrval);	\
-			if (!trap.cause) {				\
-				if ((csr_swap(__csr, oldval) & __wrval) == __wrval)	\
-					(hfeatures->__field)++;		\
-				else					\
-					goto __skip;			\
-			} else {					\
-				goto __skip;				\
-			}						\
-		}							\
-	} else {							\
-		goto __skip;						\
-	}
-#define __check_csr_2(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr(__csr + 1, __rdonly, __wrval, __field, __skip)
-#define __check_csr_4(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_2(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_2(__csr + 2, __rdonly, __wrval, __field, __skip)
-#define __check_csr_8(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_4(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_4(__csr + 4, __rdonly, __wrval, __field, __skip)
-#define __check_csr_16(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_8(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_8(__csr + 8, __rdonly, __wrval, __field, __skip)
-#define __check_csr_32(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_16(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_16(__csr + 16, __rdonly, __wrval, __field, __skip)
-#define __check_csr_64(__csr, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_32(__csr + 0, __rdonly, __wrval, __field, __skip)	\
-	__check_csr_32(__csr + 32, __rdonly, __wrval, __field, __skip)
+#define __check_csr(__csr, __wrval, __field, __skip)		\
+	if (csr_swap_allowed(__csr, __wrval, &oldval) &&	\
+	    (csr_swap(__csr, oldval) & __wrval) == __wrval)	\
+		(hfeatures->__field)++;				\
+	else							\
+		goto __skip;
+
+#define __check_csr_2(__csr, __wrval, __field, __skip)		\
+	__check_csr(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr(__csr + 1, __wrval, __field, __skip)
+#define __check_csr_4(__csr, __wrval, __field, __skip)		\
+	__check_csr_2(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr_2(__csr + 2, __wrval, __field, __skip)
+#define __check_csr_8(__csr, __wrval, __field, __skip)		\
+	__check_csr_4(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr_4(__csr + 4, __wrval, __field, __skip)
+#define __check_csr_16(__csr, __wrval, __field, __skip)		\
+	__check_csr_8(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr_8(__csr + 8, __wrval, __field, __skip)
+#define __check_csr_32(__csr, __wrval, __field, __skip)		\
+	__check_csr_16(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr_16(__csr + 16, __wrval, __field, __skip)
+#define __check_csr_64(__csr, __wrval, __field, __skip)		\
+	__check_csr_32(__csr + 0, __wrval, __field, __skip)	\
+	__check_csr_32(__csr + 32, __wrval, __field, __skip)
 
 	/**
 	 * Detect the allowed address bits & granularity. At least PMPADDR0
@@ -631,7 +596,7 @@ static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 		hfeatures->pmp_log2gran = sbi_ffs(val) + 2;
 		hfeatures->pmp_addr_bits = sbi_fls(val) + 1;
 		/* Detect number of PMP regions. At least PMPADDR0 should be implemented*/
-		__check_csr_64(CSR_PMPADDR0, 0, val, pmp_count, __pmp_skip);
+		__check_csr_64(CSR_PMPADDR0, val, pmp_count, __pmp_skip);
 	}
 __pmp_skip:
 	/* Detect number of MHPM counters */
@@ -655,10 +620,9 @@ __pmp_skip:
 
 
 #define __check_priv(__csr, __base_priv, __priv)			\
-	val = csr_read_allowed(__csr, &trap);				\
-	if (!trap.cause && (hfeatures->priv_version >= __base_priv)) {	\
-		hfeatures->priv_version = __priv;			\
-	}
+	if (csr_read_allowed(__csr, &val) &&				\
+	    (hfeatures->priv_version >= __base_priv))			\
+		hfeatures->priv_version = __priv;
 
 	/* Detect if hart supports Priv v1.10 */
 	__check_priv(CSR_MCOUNTEREN,
@@ -673,12 +637,9 @@ __pmp_skip:
 #undef __check_priv_csr
 
 #define __check_ext_csr(__base_priv, __csr, __ext)			\
-	if (hfeatures->priv_version >= __base_priv) {			\
-		csr_read_allowed(__csr, &trap);				\
-		if (!trap.cause)					\
-			__sbi_hart_update_extension(hfeatures,		\
-						    __ext, true);	\
-	}
+	if (hfeatures->priv_version >= __base_priv &&			\
+	    csr_read_allowed(__csr, &val))				\
+		__sbi_hart_update_extension(hfeatures, __ext, true);
 
 	/* Counter overflow/filtering is not useful without mcounter/inhibit */
 	/* Detect if hart supports sscofpmf */
@@ -706,8 +667,7 @@ __pmp_skip:
 #undef __check_ext_csr
 
 #define __check_csr_existence(__csr, __csr_id)				\
-	csr_read_allowed(__csr, &trap);					\
-	if (!trap.cause)						\
+	if (csr_read_allowed(__csr, &val))				\
 		__set_bit(__csr_id, hfeatures->csrs);
 
 	__check_csr_existence(CSR_CYCLE, SBI_HART_CSR_CYCLE);
diff --git a/lib/utils/irqchip/imsic.c b/lib/utils/irqchip/imsic.c
index 04aef64b..e54bc16b 100644
--- a/lib/utils/irqchip/imsic.c
+++ b/lib/utils/irqchip/imsic.c
@@ -243,7 +243,7 @@ static void imsic_local_eix_update(unsigned long id,
 
 void imsic_local_irqchip_init(void)
 {
-	struct sbi_trap_info trap = { 0 };
+	unsigned long value;
 
 	/*
 	 * This function is expected to be called from:
@@ -255,8 +255,7 @@ void imsic_local_irqchip_init(void)
 	 */
 
 	/* If Smaia not available then do nothing */
-	csr_read_allowed(CSR_MTOPI, &trap);
-	if (trap.cause)
+	if (!csr_read_allowed(CSR_MTOPI, &value))
 		return;
 
 	/* Setup threshold to allow all enabled interrupts */
diff --git a/platform/generic/tenstorrent/ascalon.c b/platform/generic/tenstorrent/ascalon.c
index 485144cd..70e8b4d6 100644
--- a/platform/generic/tenstorrent/ascalon.c
+++ b/platform/generic/tenstorrent/ascalon.c
@@ -14,11 +14,10 @@
 
 void tt_ascalon_discover_pmas_from_boot_hart(void)
 {
-	struct sbi_trap_info trap = {0};
+	unsigned long value;
 
 	/* Whisper virtual platform does not implement PMA */
-	csr_read_allowed(CSR_PMACFG0, &trap);
-	if (trap.cause)
+	if (!csr_read_allowed(CSR_PMACFG0, &value))
 		return;
 
 	for (unsigned int i = 0; i < TT_MAX_PMAS; i++) {
@@ -36,11 +35,10 @@ void tt_ascalon_discover_pmas_from_boot_hart(void)
 
 void tt_ascalon_verify_pmas_nonboot_hart(void)
 {
-	struct sbi_trap_info trap = {0};
+	unsigned long value;
 
 	/* Whisper virtual platform does not implement PMA */
-	csr_read_allowed(CSR_PMACFG0, &trap);
-	if (trap.cause)
+	if (!csr_read_allowed(CSR_PMACFG0, &value))
 		return;
 
 	for (unsigned int i = 0; i < TT_MAX_PMAS; i++) {
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
