Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2432606A327
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=voRkYqhN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=SlBPgBM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t3kj9o4/ROzpBar9YoS8NJDUNUVeLVVmnWS5IOWEhpM=; b=voRkYqhNXAlPMz2dOMAfATdG/l
	g8cFSeyiPYT8VkWGa7vrrOdR9HOiicn9X0Btk7cQP2EdzAcAE6RDf83Vr/bKmlwI4CBMBTuKyZSJ/
	8KVwyoBV9foeoGfb6izFfKo4jotIu05X6NN0mBdQ2JjjK+5r05dtALBSUD9rF2JsNV2VOkHCxfoRP
	frN53GkjnNtu/k2AOuTbmEjZgXVKZQ4IiCfZ3HxsYZmgwHDvj/G22ZKIHrsXFlGQbmuNDQKIPLZNS
	nG9D6LDZIrp6BbvIh6+4lVulw1SaMU+tnQCBhRkmyWZJugir0Q9LG7RGx2jQ6WwR3G7GdeasNDZ+b
	mZFbL2sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNX-000000045RV-0FTx;
	Mon, 30 Nov 2026 10:12:59 +0000
Received: from mail-pf1-f170.google.com ([209.85.210.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNP-000000045I0-38MY
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:55 +0000
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a070781f63so4789838b3a.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033571; x=1796638371; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsUr04p+5Yp74kE4z9bwSYgoRtYBupkGfDzySpXXiqQ=;
        b=SlBPgBM3dku6qT+7jVHMNb5ynSmnxwOsvPs+AlpKTT1I/q4JUJDkyoSGpYmuFUl5OI
         J4Ik9mp1NwhUi2et3PHS1aXbcAbz0JBfM8Gqu7WvkK+NIB8pWF9VahAxCFWD1i5kP8/l
         YTltxZuB7CCg/SpMLyaMoFvvx37gZa/hHNqssgeKWCj6maSV3F6c8Po3PbRubSZIRQxH
         U+n4cqw1MX3IqZizhLkxpzkHS/nnx6D+wkmyLMH1+3R0YHUxDLgACP2kkD+T2iqEnbmC
         KdxGf/Iwh0XE34dLBqSOAccYyOFkTB2C/mlK9Gv3IeoLsY+AzQv4ffafa9+1+BZLT5ps
         90YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033571; x=1796638371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MsUr04p+5Yp74kE4z9bwSYgoRtYBupkGfDzySpXXiqQ=;
        b=umkJs/m0/nT+Mp2spgveSTUiVQRBAqBHLXELQVmBjoGORaHOe/4kOuYeK/e9k/8JHh
         CHrRDtWCoIffWnKGCvFoUWwkato03oC+JXBex2J+ka2qOkB061rd1QuqMnuEcUCgL52x
         woLtEtx+mkp6TNlRAZHF4vSXXvjnT251iiEWllr2kfHqCMawhwslc+dnKGDoV8URzHxl
         /EwHUFpy+mnR3ZMymLDK2aRdRK5WdROvWvv5cPxikvsPhzbofqy/PBPP8Y5OcBRTp2PD
         8U7OcmvO0UAzX61bMiFgl8fMw6Ux813aZJr2fT62ZQCfZJyqL3UDFvgB70jdfWeoyeyf
         VQQA==
X-Gm-Message-State: APuU4Z+MsdxJjzzgp6JlzbSamB2KljzeL2oYdY0iS4Rr4k3/AZwbpcP3
	l+6F0lLEtJkHjq22Tc6cK23GQ+zFVppe5mz2Nz3r6HujPajQ8nImugMyOTnkiB1muVKdyCLp8Uj
	4bNTxRrfFbCbzNb4T7vpIRRyxk+xMIPtr09NGL3BSZA7InNxVwRh4O3oPhaVniZ8REHnqr1RrFF
	hn9/aejePELE+32I3VPmtCUFQNNvzDutnsedhhQqonhfyRgkzSse6+3Q==
X-Gm-Gg: AZFdTZeQmJcu4RLdVRTT3xAAAuKpXQ0i3be23K6R1sg5yfUHyTHsPw6+nHOgWbKT9Ma
	a40IF+6MWw4N9Ubf3In8cIOTyF5DhLUw7kJlJUieT2iRFsasKWOH0x5MjJXV8SkX36j1kqUVkTo
	hycUbu7BieSdV0rOhoBEgjdt/VSR2tbuQ0djA9OB0mMazSswE8+uZh1+iCezuxFtDwvjCsUaPK+
	ElqhiCIyf5BO/yf+dCVyuHpbkHgHYLRaK2VGfhTRYSFWy+B8a6ndPmqf3Rh7mr7zEJt9md9rdhr
	WRRF9sHat08Bl3LDW+fI5ysoa++kk7HOxzGgB+AVcP+Vh4rTajecb8tnqsXFBgALlQKKB/Ksvxd
	5X+JVXqvsxIhIBBCyBTRGb2Nl5TOBmnRqAi4T3J003G0Gicaza/2q8nXD3Ir+f75JDkkvBc3wn7
	kmZRCS7XTeeMGQT2odXjGwhVL7tMl1NrNMRph39ph1LhiA5PbpvlHmVvOkRx4s1fxTGHl14Q7hX
	aM5/6zO9jVWnKZd5rOZWG5u/hKgP5AUg3JCGo+XhqtT5tOXygJbcSBIhJIOXr863IRzIlgnkJi0
	XZf4rZBraCShNogm3rHJugZTrOo=
X-Received: by 2002:aa7:9311:0:b0:8a0:3ed7:93a7 with SMTP id d2e1a72fcca58-8c87c38b689mr31927808b3a.32.1796033570401;
        Mon, 30 Nov 2026 02:12:50 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfafsm17702613b3a.50.2026.11.30.02.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:49 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 21/23] platform: generic: sifive: add Smepmp MMIO regions in sifive_pmp_init
Date: Mon, 30 Nov 2026 18:11:45 +0800
Message-Id: <20261130101147.3270879-22-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021253_522955_002F255D 
X-CRM114-Status: GOOD (  15.72  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move and rename sifive_smepmp_setup() to static
sifive_pmp_add_mmio_regions() in sifive_pmp.c, and invoke it from
sifive_pmp_init() before parsing or enforcing static PMP regions. The
helper belongs with sifive_pmp_init() because both prepare SiFive PMP
and domain configuration.

The helper now runs after generic_early_init() instead of before it.
Thus, MMIO ranges are registered later, and helper errors are returned
after generic_early_init() rather than before it.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 platform/generic/sifive/sifive_dev_platform.c | 41 -----------------
 platform/generic/sifive/sifive_pmp.c          | 46 +++++++++++++++++--
 2 files changed, 43 insertions(+), 44 deletions(-)

diff --git a/platform/generic/sifive/sifive_dev_platform.c b/platform/generic/sifive/sifive_dev_platform.c
index 6a1b5ed3..c38daa7d 100644
--- a/platform/generic/sifive/sifive_dev_platform.c
+++ b/platform/generic/sifive/sifive_dev_platform.c
@@ -5,54 +5,13 @@
  */
 
 #include <platform_override.h>
-#include <sbi/sbi_hart.h>
-#include <sbi/sbi_scratch.h>
 
 int sifive_pmp_init(bool cold_boot);
 
-/*
- * Instead of allocating individual PMP entries for each M-mode
- * MMIO driver, configure SMEPMP regions to grant R/W permission
- * to peripheral and system ports for all privilege modes.
- * Finer-grained access control is enforced by wgChecker rules.
- */
-static int sifive_smepmp_setup(void)
-{
-	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
-	int rc;
-
-	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP))
-		return 0;
-
-	/* Peripheral port region: 0 to 2GiB */
-	rc = sbi_domain_root_add_memrange(0x0, 0x80000000, 0x80000000,
-					  SBI_DOMAIN_MEMREGION_MMIO |
-					  SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW);
-	if (rc)
-		return rc;
-
-#if __riscv_xlen > 32
-	/* System port region: 512GiB to 1TiB */
-	rc = sbi_domain_root_add_memrange(0x8000000000ULL, 0x8000000000ULL, 0x8000000000ULL,
-					  SBI_DOMAIN_MEMREGION_MMIO |
-					  SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW);
-	if (rc)
-		return rc;
-#endif
-
-	return 0;
-}
-
 static int sifive_early_init(bool cold_boot)
 {
 	int rc;
 
-	if (cold_boot) {
-		rc = sifive_smepmp_setup();
-		if (rc)
-			return rc;
-	}
-
 	rc = generic_early_init(cold_boot);
 	if (rc)
 		return rc;
diff --git a/platform/generic/sifive/sifive_pmp.c b/platform/generic/sifive/sifive_pmp.c
index 1717b471..2a4b08d2 100644
--- a/platform/generic/sifive/sifive_pmp.c
+++ b/platform/generic/sifive/sifive_pmp.c
@@ -399,19 +399,59 @@ static struct sbi_hart_protection sifive_pmp_protection = {
 	.temp_unmap_range = sifive_pmp_temp_unmap_range,
 };
 
+/*
+ * Instead of allocating individual PMP entries for each M-mode
+ * MMIO driver, configure SMEPMP regions to grant R/W permission
+ * to peripheral and system ports for all privilege modes.
+ * Finer-grained access control is enforced by wgChecker rules.
+ */
+static int sifive_pmp_add_mmio_regions(void)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	int rc;
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP))
+		return 0;
+
+	/* Peripheral port region: 0 to 2GiB */
+	rc = sbi_domain_root_add_memrange(
+		0x0, 0x80000000, 0x80000000,
+		SBI_DOMAIN_MEMREGION_MMIO |
+			SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW);
+	if (rc)
+		return rc;
+
+#if __riscv_xlen > 32
+	/* System port region: 512GiB to 1TiB */
+	rc = sbi_domain_root_add_memrange(
+		0x8000000000ULL, 0x8000000000ULL, 0x8000000000ULL,
+		SBI_DOMAIN_MEMREGION_MMIO |
+			SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW);
+	if (rc)
+		return rc;
+#endif
+
+	return 0;
+}
+
 int sifive_pmp_init(bool cold_boot)
 {
 	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
 	int rc;
 
 	if (cold_boot) {
+		rc = sifive_pmp_add_mmio_regions();
+		if (rc)
+			return rc;
+
 		rc = sifive_pmp_parse_regions(fdt_get_address());
-		if (rc || !unsafe_region_entries)
+		if (rc)
 			return rc;
-	} else if (!unsafe_region_entries) {
-		return 0;
 	}
 
+	if (!unsafe_region_entries)
+		return 0;
+
 	rc = static_pmp_enforce(scratch);
 	if (rc)
 		return rc;
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
