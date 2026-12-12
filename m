Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DBD606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WcohK7Fd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Iamcg8hm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VHhRpJ3duAo6C1EdFeLoB4OGvD6FU+aaJmGoFTYdT1o=; b=WcohK7FdbSglCS1GqDENOasMY3
	dqCY972zPX+O4jlV67CMg8VYFGGDBYcsILakv1CQHTQAXbcfAnHVjsuPgkn9qQsQjSxBVprd+nm+C
	zQfmYhDOljp19985gvs3XljWtvM6z1AU3SYwDfTh1nTczcaVQanqLiw7dUegGOqOleBAYR7rtn6be
	3w1/HT3pAHAVvgsr8TVPmyQiyyXLYizDyhXZQI0D3IJDI08mQ66X316gt1zPbft/urTFaL5VArcBv
	Rv01GyJp9KO+s+mA2gxUFhsWhLuMgz52Ub2dVOPOYPRe8NHzO+RANRpdhUS9EUBM/7qNY66suqd/0
	b8kEzv/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdW-00000002T1Q-1OjG;
	Sat, 12 Dec 2026 04:23:06 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdP-00000002Svy-0gUR
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:23:00 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386c336eab8so1317218eec.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049378; x=1797654178; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIvyMHV1sS6Es9yHietCICyFqJUh3qUNvM7W0S7lLg0=;
        b=Iamcg8hmIHzYKhgefSq6CuWKThcWMFUzAs0eASaDp2P7TvHWzhSduh8W0/jblP56oN
         Y5JHn/S6y2HgNjbUm4RYg2Z63VjjsIa3F4NGQc5AL+sjDJ46DZfoBYS2CYLy3JTfdOZP
         uQr0dnYNmU/dR5gNBL4Vnb1PrvTkxFxvfoOgEpEtqSuy0Nr1XKmMHRgz1CiTF+TcY11h
         DoTDok3o3hlu/EvuyZj6S4mylkPS83Fenr1vyXbQSoHC6ZIhY/WMsg0yGcJGBWvPwNEu
         NwJpinCoIvBs8uylbY2CfkUshwMQgc08Fo25cDtRRZL6JIDTZOKa9ZyHakTOvAcyRDc3
         RC4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049378; x=1797654178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIvyMHV1sS6Es9yHietCICyFqJUh3qUNvM7W0S7lLg0=;
        b=YbPn4nRD/5xUg6XQ5brpXV/h4KL2CVflnQCyHz/16Hv8z0pj20D41w24nukDcdxgcJ
         X5e2ANQtAKxMy/HQQ96zFoVz4koKXAQzz3m9T7nAn6JQEjkrFOnr2fg8t+9Ijr0HeJrr
         DCa4daFOTDh1x6Lw1MUvx8XuVBEYGCK/6+IqfCUb16ZLKB7sbOedmSaNw0Ck7K7GSZzd
         1ckVJ0jZcDcI34DKsmRTCxstN3nxmSNWLOfavAx8DxVui1eHRqqZI/iSsDhAcmovdyXG
         Jl0ZQ/Txb6mqP9hSbATyKfFwoBEF+ptGDbkH7aKcGTKIrUd2CtdPDAm7jzjua4WAiRFV
         yfaQ==
X-Gm-Message-State: AB4q+uGADZzY7cxim0p5rZBIsH2YytGve1s24JODCJoZuciYhX5w4S0L
	LB9HDkwPAxQGmEPWfDoFWSoCBYuZkVoreEaDTgRKUmlEneMTZ8gZwt/IvlYUfBsZg3gPjI6vk76
	vFEWQd45BwImIk3rk49ih77OvI95A9eiT2sPAo0tuycRkDiu0XPAauvBBMzW6n1z7nUtmxYDR2t
	QcUDToLd+36/nY0CmvlG8KJH/rKgpBODYag1JBTnfjvPlyVZWaDyMSnzE=
X-Gm-Gg: AZFdTZflFBeNTUCcTaU/vFziXDM4nXEIVqB5xXeLb28xKU4bLj8WIgps6BsYtBW3/Qa
	NbOmQclJZrZP2Uy4x86hJSYmtPO6FLxVLm9Oy1BQ/BbGFsJZENtnpfDlSU3639OVhlYAzADzkCT
	qlIhNtkbDnHhmPZaaDiLDVunnJDTio+6soE0D7B2eA3sudODvtW8zmNmphMo81DR4HIlnJlRZpt
	ulQxEmRjE8ALPNUAJ6z8M5+MiNan59VWuXTdzW7Leb4R9mXZlwHF3OhGM3RuzaU0kVAuSJDAL5S
	3oH96MrzFCVoHPJ70m3gs+zU8TEKWMpDCIan2QNHJdShF01KKmWihtYZfMTN1b7/WkpFIf0y8P6
	Ld1NBpRnwWuKOoLMlhuR4GGTOb2R3Ky0S1rBhv3D8g7YDyTFPTUOHjUhuwPPNePsqR/EIIbj2kF
	BwBDmHqdCgf1kD8h7KjEXHLfnCGq1Oq8/zLgvOjayy4uVOg8uDBLWbxliVgG+ZgpeBL4bhv0mXo
	jalZKvdmkS6JaXt3svj1ZK/Z7t6us87OhbX2YH27xx1c3eQ2PV1uLw37+GrFY9IDGH3TsGJc4SV
	QB+n6VzsC5aTGp/akn6eA7YXQnYepYET4v9Kl6VATjO0X4e5VKE=
X-Received: by 2002:a05:7300:a90:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-389f46cbe14mr851096eec.3.1797049378148;
        Fri, 11 Dec 2026 20:22:58 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:57 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 5/5] lib: sbi: Extend csr_write_num() to detect CSRs
Date: Fri, 11 Dec 2026 20:22:41 -0800
Message-ID: <20261212042252.1492778-6-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212042252.1492778-1-samuel.holland@sifive.com>
References: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202259_241861_98E947CF 
X-CRM114-Status: GOOD (  13.76  )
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

csr_{read,write}_num() already support pmpaddr* and mhpmcounter* CSRs.
Now that possibly-trapping CSR access does not require special inline
assembly, and ignores only specific illegal instruction exceptions, we
can safely replace csr_write_num() with csr_swap_num_allowed() which
provides a superset of the functionality. This allows us to use loops
to detect the pmpaddr* and mhpmcounter* CSRs. Since there is no current
need for a csr_read_num_allowed(), leave csr_read_num() alone.

This change reduces code size by about 2.6 KiB.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/riscv_asm.h | 11 ++++++-
 lib/sbi/riscv_asm.c     | 28 +++++++++++++++--
 lib/sbi/sbi_hart.c      | 69 +++++++----------------------------------
 3 files changed, 46 insertions(+), 62 deletions(-)

diff --git a/include/sbi/riscv_asm.h b/include/sbi/riscv_asm.h
index 7765edb7..6c44c8d3 100644
--- a/include/sbi/riscv_asm.h
+++ b/include/sbi/riscv_asm.h
@@ -81,6 +81,8 @@
 
 #ifndef __ASSEMBLER__
 
+#include <sbi/sbi_types.h>
+
 #define csr_swap(csr, val)                                              \
 	({                                                              \
 		register unsigned long __v = (unsigned long)(val);      \
@@ -178,7 +180,14 @@
 
 unsigned long csr_read_num(int csr_num);
 
-void csr_write_num(int csr_num, unsigned long val);
+bool csr_swap_num_allowed(int csr_num, unsigned long val, unsigned long *old);
+
+unsigned long csr_swap_num(int csr_num, unsigned long val);
+
+static inline void csr_write_num(int csr_num, unsigned long val)
+{
+	csr_swap_num(csr_num, val);
+}
 
 #define wfi()                                             \
 	do {                                              \
diff --git a/lib/sbi/riscv_asm.c b/lib/sbi/riscv_asm.c
index a1e0f2f8..9b991b2d 100644
--- a/lib/sbi/riscv_asm.c
+++ b/lib/sbi/riscv_asm.c
@@ -9,10 +9,11 @@
 
 #include <sbi/riscv_asm.h>
 #include <sbi/riscv_encoding.h>
+#include <sbi/sbi_console.h>
 #include <sbi/sbi_error.h>
 #include <sbi/sbi_platform.h>
-#include <sbi/sbi_console.h>
 #include <sbi/sbi_pmp.h>
+#include <sbi/sbi_scratch.h>
 
 /* determine CPU extension, return non-zero support */
 int misa_extension_imp(char ext)
@@ -188,11 +189,16 @@ unsigned long csr_read_num(int csr_num)
 #undef switchcase_csr_read
 }
 
-void csr_write_num(int csr_num, unsigned long val)
+bool csr_swap_num_allowed(int csr_num, unsigned long val, unsigned long *old)
 {
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	bool allowed;
+
+	scratch->csr_access_allowed = true;
+
 #define switchcase_csr_write(__csr_num, __val)		\
 	case __csr_num:					\
-		csr_write(__csr_num, __val);		\
+		*old = csr_swap(__csr_num, __val);	\
 		break;
 #define switchcase_csr_write_2(__csr_num, __val)	\
 	switchcase_csr_write(__csr_num + 0, __val)	\
@@ -258,6 +264,7 @@ void csr_write_num(int csr_num, unsigned long val)
 	switchcase_csr_write_64(CSR_CUSTOM9_M_RW_BASE, val)
 
 	default:
+		scratch->csr_access_allowed = false;
 		sbi_panic("%s: Unknown CSR %#x", __func__, csr_num);
 		break;
 	}
@@ -271,4 +278,19 @@ void csr_write_num(int csr_num, unsigned long val)
 #undef switchcase_csr_write_4
 #undef switchcase_csr_write_2
 #undef switchcase_csr_write
+
+	allowed = scratch->csr_access_allowed;
+	scratch->csr_access_allowed = false;
+
+	return allowed;
+}
+
+unsigned long csr_swap_num(int csr_num, unsigned long val)
+{
+	unsigned long old;
+
+	if (!csr_swap_num_allowed(csr_num, val, &old))
+		sbi_panic("%s: CSR %#x access failed", __func__, csr_num);
+
+	return old;
 }
diff --git a/lib/sbi/sbi_hart.c b/lib/sbi/sbi_hart.c
index 50b6db68..d50852c6 100644
--- a/lib/sbi/sbi_hart.c
+++ b/lib/sbi/sbi_hart.c
@@ -543,50 +543,6 @@ static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 	if (rc)
 		return rc;
 
-#define __check_hpm_csr(__csr, __mask) 				\
-	if (csr_swap_allowed(__csr, 1UL, &oldval) &&		\
-	    csr_swap(__csr, oldval) == 1UL)			\
-		(hfeatures->__mask) |= BIT(__csr - CSR_MCYCLE);
-
-#define __check_hpm_csr_2(__csr, __mask)	 		  \
-	__check_hpm_csr(__csr + 0, __mask)	 		  \
-	__check_hpm_csr(__csr + 1, __mask)
-#define __check_hpm_csr_4(__csr, __mask)	 		  \
-	__check_hpm_csr_2(__csr + 0, __mask) 			  \
-	__check_hpm_csr_2(__csr + 2, __mask)
-#define __check_hpm_csr_8(__csr, __mask)	 		  \
-	__check_hpm_csr_4(__csr + 0, __mask) 			  \
-	__check_hpm_csr_4(__csr + 4, __mask)
-#define __check_hpm_csr_16(__csr, __mask)	 		  \
-	__check_hpm_csr_8(__csr + 0, __mask) 			  \
-	__check_hpm_csr_8(__csr + 8, __mask)
-
-#define __check_csr(__csr, __wrval, __field, __skip)		\
-	if (csr_swap_allowed(__csr, __wrval, &oldval) &&	\
-	    (csr_swap(__csr, oldval) & __wrval) == __wrval)	\
-		(hfeatures->__field)++;				\
-	else							\
-		goto __skip;
-
-#define __check_csr_2(__csr, __wrval, __field, __skip)		\
-	__check_csr(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr(__csr + 1, __wrval, __field, __skip)
-#define __check_csr_4(__csr, __wrval, __field, __skip)		\
-	__check_csr_2(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr_2(__csr + 2, __wrval, __field, __skip)
-#define __check_csr_8(__csr, __wrval, __field, __skip)		\
-	__check_csr_4(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr_4(__csr + 4, __wrval, __field, __skip)
-#define __check_csr_16(__csr, __wrval, __field, __skip)		\
-	__check_csr_8(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr_8(__csr + 8, __wrval, __field, __skip)
-#define __check_csr_32(__csr, __wrval, __field, __skip)		\
-	__check_csr_16(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr_16(__csr + 16, __wrval, __field, __skip)
-#define __check_csr_64(__csr, __wrval, __field, __skip)		\
-	__check_csr_32(__csr + 0, __wrval, __field, __skip)	\
-	__check_csr_32(__csr + 32, __wrval, __field, __skip)
-
 	/**
 	 * Detect the allowed address bits & granularity. At least PMPADDR0
 	 * should be implemented.
@@ -596,28 +552,25 @@ static int hart_detect_features(struct sbi_scratch *scratch, bool cold_boot)
 		hfeatures->pmp_log2gran = sbi_ffs(val) + 2;
 		hfeatures->pmp_addr_bits = sbi_fls(val) + 1;
 		/* Detect number of PMP regions. At least PMPADDR0 should be implemented*/
-		__check_csr_64(CSR_PMPADDR0, val, pmp_count, __pmp_skip);
+		for (unsigned int csr = CSR_PMPADDR0; csr <= CSR_PMPADDR63; csr++) {
+			if (!csr_swap_num_allowed(csr, val, &oldval) ||
+			    (csr_swap_num(csr, oldval) & val) != val)
+				break;
+			hfeatures->pmp_count++;
+		}
 	}
-__pmp_skip:
 	/* Detect number of MHPM counters */
-	__check_hpm_csr(CSR_MHPMCOUNTER3, mhpm_mask);
 	hfeatures->mhpm_bits = hart_mhpm_get_allowed_bits();
-	__check_hpm_csr_4(CSR_MHPMCOUNTER4, mhpm_mask);
-	__check_hpm_csr_8(CSR_MHPMCOUNTER8, mhpm_mask);
-	__check_hpm_csr_16(CSR_MHPMCOUNTER16, mhpm_mask);
+	for (unsigned int csr = CSR_MHPMCOUNTER3; csr <= CSR_MHPMCOUNTER31; csr++) {
+		if (csr_swap_num_allowed(csr, 1UL, &oldval) &&
+		    csr_swap_num(csr, oldval) == 1UL)
+			hfeatures->mhpm_mask |= BIT(csr - CSR_MCYCLE);
+	}
 
 	/**
 	 * No need to check for MHPMCOUNTERH for RV32 as they are expected to be
 	 * implemented if MHPMCOUNTER is implemented.
 	 */
-#undef __check_csr_64
-#undef __check_csr_32
-#undef __check_csr_16
-#undef __check_csr_8
-#undef __check_csr_4
-#undef __check_csr_2
-#undef __check_csr
-
 
 #define __check_priv(__csr, __base_priv, __priv)			\
 	if (csr_read_allowed(__csr, &val) &&				\
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
