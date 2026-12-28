Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0709606A331
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 01:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KrHxlYhO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=eMiT97P3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vcUWzWHFHKijzSP6d0J3EOfWWmLvkOf9IMTduShjEXU=; b=KrHxlYhOiQjxkoi4sb065OvGjA
	awU2bQzq70j6jFlFRxBiNADQ3U+kCUbhHeQzCfhR+EU8Fk4VZYzVNOSVdS+liri/yg49QhW/yRXeJ
	jm3Po0bzoR63AJGBD60efNPzF5Mbkwvuy7+6Hv+5A4QmGFIhx2KkDDayek1nUScf1sbwGMjBOEm6x
	ASRt8XG/TCH77HdE9PFpU7jPsd33i9eI0Dnng/XvTnBj7Zb8tzPbIoV8WMOIRzeiy9dNSvpLIs7oO
	AcUFruObkH8ui82KrSFaCO+Zbiy/h77FDrok3nzI4xYeYbZuK6ePBIC3tTZgZNpWvjHe+atBuWIsK
	wS5ataZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzOl-00000001P4r-0YAx;
	Mon, 28 Dec 2026 01:19:39 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzOi-00000001P4U-2biw
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 01:19:38 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b7839816d1so5626052c88.1
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 17:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798420775; x=1799025575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+236uIGlnkAwWqYaZH0R8hapd3oSYHISRjNh+ZB7Cw=;
        b=eMiT97P3mIheu3UICeI4MkGrJTPyJCKY3s6bYP487PrPYP+Ylu1z/QFZSRoSBrSamb
         Wfj70BnmoVwJsRuhS0UICtYvgwoPrc8lJwpopg7GxxvIUPesuhkK4aPj6TtysYYVXPc1
         rFwrZgDhsruZxQEPHyhtyxWcHnYff72Osr/xjq95ZeHhIklbhGjH1h+043+oCvTlecqj
         4Die7H7HiQfW2eOVdv50QlIQJRTr17cltwVjl8R7ZRfKT5E4xZLaeK7N+3RdWUEKNrTl
         bThVageoJv6vHSZfC2ANKiknMVH92jP1sCbZwMukXVOmcsF46E3O/cw9xoN5V9Xp6Rbc
         Cj+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798420775; x=1799025575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+236uIGlnkAwWqYaZH0R8hapd3oSYHISRjNh+ZB7Cw=;
        b=RsIA3uQLdL1TRqSEKz3sSRnJNhPxOOheW/Pw3NVH69xfbildczwUEWDdd9LmZHr0+x
         x50DSmVJ25FLcPMVUjfqIoXlAlJbWIBIwSEOPaGKdmrjQVFrVUObcAR7cJ9jnUxnXZVc
         7JO5AxdLqKiDTuHUFV3vR9tByAz1PjLZOux5nUSjmNXWzOLWQQQPA+xfS/zBOVChzXNb
         i3FJpbGLbD3KOmjOIe+LsEFmvr5FmwnB3HwysA6OFuxwgjG24o4KEI9qN2svLfBoDjpg
         LbJHFn70Si5UQIlu24jklfNELkrjvg3cRcYMkg5R1O8JMyThroxW3tPjd0miO9UVav+I
         hzyg==
X-Gm-Message-State: AB4q+uH7ZQsRr2M27bt3viblx/bx7NBzKWWIgchtEQNptYIczGwq+Tiz
	4vvQyx8YXWa8PdJJWzZclho4k+LndhAHyjGtbfEAeKOf68qKbte9BouPE9uOrSoQ5DBmNktk6HL
	jNY6JZbC+zHxJU0kYXHhZ9mNsnsQ1Z0xoTRm1o8aCdpVDLMXcocLGJ3WRfab1u6QKEdcDnDR9Vr
	hqMJVYPUR9+T8+0k61skA2LfX8LM2g7VQFFfiw9V6pvYyWH0V1k9gJ7x4=
X-Gm-Gg: AZFdTZdNlQOXMsEz5eBs2ldMovwS47kfmJfJEhNG2+ZJFnVCOgsMv4ku+y3wTPWH5EY
	j9MHMbF9nW6fMSh9HqHmE72cNPT7QYeWb3wNsWXZR96Z0WuxJBY9Cie+fjUqtRMo4zMQjrEUb9t
	SOHm5D5LqL5EycWx9dfRTHw7W5qwd7bei1aonx2AxtXdJfki1zLwavfi/RId/5SnNsZ4gQB/kjr
	0AscqGIJvlvIGLMISWTtkk4uZiphkhzdEkKDpIYEv1DzXPMMzJI/zwMeZCbVmcPNRU3ESdLDnQw
	F7RiAwLhnCz9+OXwBGcz3Lo0mUTiptpbcefJIrH/EG21yQV08YQp3/9V6JUewBJ4veSGVyFwTY6
	UkFgN3vI5ksc2yHBEdLNeaOUJrUrprLYcWdcbyar0dtPVX2nEo+ZGRJNk/SknRJ+B+viM6gBLtg
	e7cJ24wAoZOkIxnCTqnaFSJ2rJbxH9l8fd8VBgxwU+ff4VHAtUxl9LnXx1WvdRQro1B52tSlgMj
	eA4eMBnZ6qgeT9/oAvcQ2Lbovbn0nN5wAZZC4hLl5qY3gzdHHK83vYlrK3ehY03Z43+h61Dil8o
	2XTSqJeqkR1/KFpJ8+b3gC6Ad6f1uAHGrygRhUHFdy/umDYmjmvbpovx9vtys2O4zastv13R
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr28177568eec.20.1798420775350;
        Sun, 27 Dec 2026 17:19:35 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm78105440c88.14.2026.12.27.17.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:19:35 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] platform: generic: Move T-HEAD PMU registration to .pmu_init
Date: Sun, 27 Dec 2026 17:19:20 -0800
Message-ID: <20261228011934.536758-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_171936_707665_D259ABA5 
X-CRM114-Status: GOOD (  14.96  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T-HEAD PMU device was being registered in .extensions_init because
that was the closest hook available when the driver was added. Now that
.pmu_init can be extended, it is the right place to register the device.
This allows a bit more code to be shared between the platform overrides.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 platform/generic/allwinner/sun20i-d1.c    |  3 +--
 platform/generic/include/thead/c9xx_pmu.h |  2 +-
 platform/generic/sophgo/sg2042.c          |  2 +-
 platform/generic/thead/thead-generic.c    | 15 +--------------
 platform/generic/thead/thead_c9xx_pmu.c   |  5 ++++-
 5 files changed, 8 insertions(+), 19 deletions(-)

diff --git a/platform/generic/allwinner/sun20i-d1.c b/platform/generic/allwinner/sun20i-d1.c
index aeec078e..463a83e4 100644
--- a/platform/generic/allwinner/sun20i-d1.c
+++ b/platform/generic/allwinner/sun20i-d1.c
@@ -207,8 +207,6 @@ static int sun20i_d1_extensions_init(bool cold_boot)
 	if (rc)
 		return rc;
 
-	thead_c9xx_register_pmu_device();
-
 	/* auto-detection doesn't work on t-head c9xx cores */
 	/* D1 has 29 mhpmevent csrs, but only 3-9,13-17 have valid value */
 	hfeatures = sbi_hart_features_ptr(sbi_scratch_thishart_ptr());
@@ -223,6 +221,7 @@ static int sun20i_d1_platform_init(const void *fdt, int nodeoff,
 {
 	generic_platform_ops.final_init = sun20i_d1_final_init;
 	generic_platform_ops.extensions_init = sun20i_d1_extensions_init;
+	generic_platform_ops.pmu_init = thead_c9xx_pmu_init;
 
 	return 0;
 }
diff --git a/platform/generic/include/thead/c9xx_pmu.h b/platform/generic/include/thead/c9xx_pmu.h
index bb1d831a..1921c38e 100644
--- a/platform/generic/include/thead/c9xx_pmu.h
+++ b/platform/generic/include/thead/c9xx_pmu.h
@@ -2,6 +2,6 @@
 #ifndef __RISCV_THEAD_C9XX_PMU_H____
 #define __RISCV_THEAD_C9XX_PMU_H____
 
-void thead_c9xx_register_pmu_device(void);
+int thead_c9xx_pmu_init(void);
 
 #endif // __RISCV_THEAD_C9XX_PMU_H____
diff --git a/platform/generic/sophgo/sg2042.c b/platform/generic/sophgo/sg2042.c
index 81b28376..5fdf7b58 100644
--- a/platform/generic/sophgo/sg2042.c
+++ b/platform/generic/sophgo/sg2042.c
@@ -59,7 +59,6 @@ static int sophgo_sg2042_extensions_init(bool cold_boot)
 			return rc;
 	}
 
-	thead_c9xx_register_pmu_device();
 	return 0;
 }
 
@@ -67,6 +66,7 @@ static int sophgo_sg2042_platform_init(const void *fdt, int nodeoff, const struc
 {
 	generic_platform_ops.early_init = sophgo_sg2042_early_init;
 	generic_platform_ops.extensions_init = sophgo_sg2042_extensions_init;
+	generic_platform_ops.pmu_init = thead_c9xx_pmu_init;
 
 	return 0;
 }
diff --git a/platform/generic/thead/thead-generic.c b/platform/generic/thead/thead-generic.c
index c83eb55c..5391fbed 100644
--- a/platform/generic/thead/thead-generic.c
+++ b/platform/generic/thead/thead-generic.c
@@ -28,19 +28,6 @@ static int thead_tlb_flush_early_init(bool cold_boot)
 	return generic_early_init(cold_boot);
 }
 
-static int thead_pmu_extensions_init(bool cold_boot)
-{
-	int rc;
-
-	rc = generic_extensions_init(cold_boot);
-	if (rc)
-		return rc;
-
-	thead_c9xx_register_pmu_device();
-
-	return 0;
-}
-
 static void thead_jtlb_local_sfence_vma(struct sbi_tlb_info *tinfo)
 {
 	sbi_pmu_ctr_incr_fw(SBI_PMU_FW_SFENCE_VMA_RCVD);
@@ -66,7 +53,7 @@ static int thead_generic_platform_init(const void *fdt, int nodeoff,
 	if (quirks->errata & THEAD_QUIRK_ERRATA_TLB_FLUSH)
 		generic_platform_ops.early_init = thead_tlb_flush_early_init;
 	if (quirks->errata & THEAD_QUIRK_ERRATA_THEAD_PMU)
-		generic_platform_ops.extensions_init = thead_pmu_extensions_init;
+		generic_platform_ops.pmu_init = thead_c9xx_pmu_init;
 	if (quirks->errata &THEAD_QUIRK_ERRATA_JTLB) {
 		sbi_memcpy(&tlb_local_ops, sbi_tlb_get_local_operations(), sizeof(tlb_local_ops));
 		tlb_local_ops.local_sfence_vma = thead_jtlb_local_sfence_vma;
diff --git a/platform/generic/thead/thead_c9xx_pmu.c b/platform/generic/thead/thead_c9xx_pmu.c
index 0b61e92a..bdd61122 100644
--- a/platform/generic/thead/thead_c9xx_pmu.c
+++ b/platform/generic/thead/thead_c9xx_pmu.c
@@ -13,6 +13,7 @@
 #include <sbi/sbi_bitops.h>
 #include <sbi/sbi_ecall_interface.h>
 #include <sbi/sbi_pmu.h>
+#include <platform_override.h>
 
 static void thead_c9xx_pmu_ctr_enable_irq(uint32_t ctr_idx)
 {
@@ -63,7 +64,9 @@ static const struct sbi_pmu_device thead_c9xx_pmu_device = {
 	.hw_counter_irq_bit = thead_c9xx_pmu_irq_bit,
 };
 
-void thead_c9xx_register_pmu_device(void)
+int thead_c9xx_pmu_init(void)
 {
 	sbi_pmu_set_device(&thead_c9xx_pmu_device);
+
+	return generic_pmu_init();
 }
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/thead-pmu-init

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
