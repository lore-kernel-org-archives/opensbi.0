Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19893606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c5UuivPE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=kokbEmLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HM82LJo636XF0pHte9xQJKaAyve3l7HubXzDDeX8I9I=; b=c5UuivPEDlsAmhqCB4NtrpT8Im
	zGHq/a3+w8PFnCT/7rUB/OlEdslFdSob263hXWkUYFVyx1x9V2mkqU2FJQ0dEJyusbR3FiVb3+UHJ
	ugxKv/9fpNsgHgrx1P5m8/nNak2esqjaCJmLC4zmXn8omN8v5xWNi5f2yjHdcjOgOPieMhQ+q3h4t
	0PPyMqsnFO1BGgVMxkYZJJmVMBQEZoe2z8HSKNEbZzf/BEBJDrCskBveoSsrWpBCVuBxm8BllUB9q
	u3M/YrhZP8OHkjPWu1eE2QczGzHPkzJ7wc6I1mlJUs0ChG6u+1I9nN4hGI/mIayIvlQ3erYuXjgBK
	Sn5TgM9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMa-000000044Ua-2qUG;
	Mon, 30 Nov 2026 10:12:00 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMW-000000044T3-3aP9
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:11:59 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8b271e573adso4322115b3a.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033516; x=1796638316; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaUFMZgV5t11K86PtlNBqB3rSr6oIyDuPRteAlPbMII=;
        b=kokbEmLmE+YDkQFXqJjW++xF2eOJRDt0skyv7UwvHBFJ2j6u+8d+4QQXEQ1we+hHKv
         Y6US5Z09zl05MZLr86oJkFUgVwumpqopU2UOfHKMJiMkQeT/6vj3eV4zu5MNMq5aiqEn
         QowgpnEj8FvZBXmGaPVxzgm+U8gb+PZ1Ed1y9AdAUfXpZLOCXW4rbUkbJDSwNr4WBKxv
         Mup9lDmOsIrN4CImZ9BGOmon98lZ69bxSgpYbyHYno2ggxHLBQcyrdINT2JWlzJlyOoy
         gCvNPmfJeusKy2XNfG5WAB6MaPI3RZTnRp59CaxtLRpm6fEhvM1sAhkDOiDeZY2U7BqR
         dQrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033516; x=1796638316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaUFMZgV5t11K86PtlNBqB3rSr6oIyDuPRteAlPbMII=;
        b=U1fuYOn4RdZlEHPY2j+O/h/yTxgNZkx/hma2cFUAA0zo5s+qQt4s31AJIDW4HE5/t3
         PphiIJxxMSBoZl0Edu+X25Bpshl9Pmu+1dAclDz1y/L37DWEl35gE0XAPpWTRQ58oNdq
         xuU0hv0/bzfj7Pxb0AdCJ6yrcoTeh2esPQ47UHyTxVz650nzWtkVE5G2JmOSuXbTWGVq
         yVY8jfZEw5irNrVBD70DJYNzWwNGQM7fwSImE1A24bhVrhDxvAzwEVrULlxz9paWQgMr
         /wrhCtAylQu+IYf1Y5HGniNndNV/uICfMp+8h09ww/IybaraHM/NRKKd0u5lxdTNoCeF
         CILQ==
X-Gm-Message-State: APuU4Z/3DxNFlS+ezhVIZbVeUfjQIOhlUjpjg7xvx7Hi6SI+5YPFQh6K
	OLaz8CuLLuppChFsrS6Sa0eZ7WuzxbCU41kCYar2cd8+Xpy2+BHXh3mFwOoFV9GSE974/03Jutn
	7Nns6pF54bczbUVCpiUJ0caP5ioCnl/4Esxmj62K6+MGzX1YcGVPf6QOdK8dda6La3VzlUmz92G
	5+9EsiIH98TkLMTGd9rWFS2NkkSdyAfdTF9x6NWJsLu0OtmvCzyzmDYQ==
X-Gm-Gg: AZFdTZelE4YXYwMoItdB6uoWgRsjP08+htJ05KONko/c7bxHyzc5bTbYmUKtW++5SwH
	BtZO/uVN6abQFQNRMFoargt3f9ey3sgESvzZ2Rgi6yptDquWHw7Y/Ci6OIPZwdlfmQbDcDerB7t
	reB7ldywQG6Znd9Q+gmQpIr1OKbT6tZjTpqPQrP2WFzFu53x8Ec3bSy5gBhZXjXnQZ5Aeh4Awwc
	3MKrMjB37I24Sg31FKgrnYsApKZHDrzWZ+lFmvzJk1GUoRC45bxnqMTLsbvZkgdV0CLk1//Dkkg
	w5IWNsYK2iqzvtzCebJTwYvyA2YM0kIdHrl0Z0RLQKT08YJylYJBegUac0K0pu1tASg5GQCWGBD
	vIvG5jsNY3BxchqDAkaEMxooTg91sG1BsWlWDEeLyG6zcLo3ZO+Lavl2+2XD9pQBZuq7O0quFlg
	femsUH+uYP4r8ZGWZYCw9FyjJFZHdigBKWBPzDk6CVRk0ehN7Nq+7TgOiLWszeoy1GEE6vBKT46
	owKMLFP49dCHr8XJC6tof1SUAlEbejz9qraY8uefIotNGOT4V4dnVS2FHNHMBtPl/iVyRakZOtw
	di8cgXLcyymnA2TbR2KclivpFTQ=
X-Received: by 2002:a05:6a00:4c19:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8c87d32b35cmr29542982b3a.56.1796033515713;
        Mon, 30 Nov 2026 02:11:55 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e485f5sm17630530b3a.22.2026.11.30.02.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:11:55 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 01/23] lib: sbi: hart_pmp: add start entry to configure/unconfigure/temp_map
Date: Mon, 30 Nov 2026 18:11:25 +0800
Message-Id: <20261130101147.3270879-2-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021158_063117_0AF61F86 
X-CRM114-Status: GOOD (  16.55  )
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

Add a start argument to the underlying PMP configure, unconfigure,
and temporary-mapping functions. Entries below start are not touched.
Regular domain entries begin at start; Smepmp uses start for temporary
mappings and begins domain entries at start + 1.

The struct sbi_hart_protection callbacks have fixed signatures, so
route the existing pmp_protection and epmp_protection providers
through default static wrappers that pass start=0. This preserves
their behavior.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_hart_pmp.c | 99 +++++++++++++++++++++++++++++-------------
 1 file changed, 68 insertions(+), 31 deletions(-)

diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index c530739f..4182459b 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -138,7 +138,6 @@ int sbi_hart_pmp_get(unsigned int n, unsigned long *prot_out, unsigned long *add
  * unmapped. sbi_hart_protection_temp_map_range/sbi_hart_protection_temp_unmap_range
  * function pair should be used to map/unmap the shared memory.
  */
-#define SBI_SMEPMP_RESV_ENTRY		0
 
 static DECLARE_BITMAP(fw_smepmp_ids, PMP_COUNT);
 static bool fw_smepmp_ids_inited;
@@ -229,7 +228,7 @@ static bool is_valid_pmp_idx(unsigned int pmp_count, unsigned int pmp_idx)
 }
 
 static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom)
+				     struct sbi_domain *dom, unsigned int start)
 {
 	struct sbi_domain_memregion *reg;
 	unsigned int pmp_log2gran, pmp_bits;
@@ -248,15 +247,15 @@ static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 	 */
 	csr_set(CSR_MSECCFG, MSECCFG_RLB);
 
+	if (!is_valid_pmp_idx(pmp_count, start))
+		return SBI_EFAIL;
+
 	/* Disable the reserved entry */
-	sbi_hart_pmp_disable(SBI_SMEPMP_RESV_ENTRY);
+	sbi_hart_pmp_disable(start);
 
 	/* Program M-only regions when MML is not set. */
-	pmp_idx = 0;
+	pmp_idx = start + 1;
 	sbi_domain_for_each_memregion(dom, reg) {
-		/* Skip reserved entry */
-		if (pmp_idx == SBI_SMEPMP_RESV_ENTRY)
-			pmp_idx++;
 		if (!is_valid_pmp_idx(pmp_count, pmp_idx))
 			return SBI_EFAIL;
 
@@ -295,11 +294,8 @@ static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 	csr_set(CSR_MSECCFG, MSECCFG_MML);
 
 	/* Program shared and SU-only regions */
-	pmp_idx = 0;
+	pmp_idx = start + 1;
 	sbi_domain_for_each_memregion(dom, reg) {
-		/* Skip reserved entry */
-		if (pmp_idx == SBI_SMEPMP_RESV_ENTRY)
-			pmp_idx++;
 		if (!is_valid_pmp_idx(pmp_count, pmp_idx))
 			return SBI_EFAIL;
 
@@ -328,13 +324,17 @@ static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 }
 
 static int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
-				     unsigned long addr, unsigned long size)
+					  unsigned long addr,
+					  unsigned long size,
+					  unsigned int start)
 {
 	/* shared R/W access for M and S/U mode */
 	unsigned int pmp_flags = (PMP_W | PMP_X);
 	unsigned long order, base = 0;
 
-	if (sbi_hart_is_pmp_enabled(SBI_SMEPMP_RESV_ENTRY))
+	if (!is_valid_pmp_idx(sbi_hart_pmp_count(scratch), start))
+		return SBI_EFAIL;
+	if (sbi_hart_is_pmp_enabled(start))
 		return SBI_ENOSPC;
 
 	for (order = MAX(sbi_hart_pmp_log2gran(scratch), log2roundup(size));
@@ -351,23 +351,28 @@ static int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
 		}
 	}
 
-	sbi_platform_pmp_set(sbi_platform_ptr(scratch), SBI_SMEPMP_RESV_ENTRY,
-			     SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW,
-			     pmp_flags, base, order);
-	sbi_hart_pmp_set(SBI_SMEPMP_RESV_ENTRY, pmp_flags, base, order);
+	sbi_platform_pmp_set(sbi_platform_ptr(scratch), start,
+			     SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW, pmp_flags,
+			     base, order);
+	sbi_hart_pmp_set(start, pmp_flags, base, order);
 
 	return SBI_OK;
 }
 
 static int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
-				       unsigned long addr, unsigned long size)
+					    unsigned long addr,
+					    unsigned long size,
+					    unsigned int start)
 {
-	sbi_platform_pmp_disable(sbi_platform_ptr(scratch), SBI_SMEPMP_RESV_ENTRY);
-	return sbi_hart_pmp_disable(SBI_SMEPMP_RESV_ENTRY);
+	if (!is_valid_pmp_idx(sbi_hart_pmp_count(scratch), start))
+		return SBI_EFAIL;
+
+	sbi_platform_pmp_disable(sbi_platform_ptr(scratch), start);
+	return sbi_hart_pmp_disable(start);
 }
 
 static int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom)
+				     struct sbi_domain *dom, unsigned int start)
 {
 	struct sbi_domain_memregion *reg;
 	unsigned long pmp_addr, pmp_addr_max;
@@ -380,7 +385,7 @@ static int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 	pmp_bits = sbi_hart_pmp_addrbits(scratch) - 1;
 	pmp_addr_max = (1UL << pmp_bits) | ((1UL << pmp_bits) - 1);
 
-	pmp_idx = 0;
+	pmp_idx = start;
 	sbi_domain_for_each_memregion(dom, reg) {
 		if (!is_valid_pmp_idx(pmp_count, pmp_idx))
 			return SBI_EFAIL;
@@ -408,11 +413,11 @@ static int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 }
 
 static void sbi_hart_pmp_unconfigure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom)
+				     struct sbi_domain *dom, unsigned int start)
 {
-	int i, pmp_count = sbi_hart_pmp_count(scratch);
+	unsigned int i, pmp_count = sbi_hart_pmp_count(scratch);
 
-	for (i = 0; i < pmp_count; i++) {
+	for (i = start; i < pmp_count; i++) {
 		/* Don't revoke firmware access permissions */
 		if (sbi_hart_smepmp_is_fw_region(i))
 			continue;
@@ -422,22 +427,54 @@ static void sbi_hart_pmp_unconfigure(struct sbi_scratch *scratch,
 	}
 }
 
+static int sbi_hart_oldpmp_configure_default(struct sbi_scratch *scratch,
+					     struct sbi_domain *dom)
+{
+	return sbi_hart_oldpmp_configure(scratch, dom, 0);
+}
+
+static int sbi_hart_smepmp_configure_default(struct sbi_scratch *scratch,
+					     struct sbi_domain *dom)
+{
+	return sbi_hart_smepmp_configure(scratch, dom, 0);
+}
+
+static void sbi_hart_pmp_unconfigure_default(struct sbi_scratch *scratch,
+					     struct sbi_domain *dom)
+{
+	sbi_hart_pmp_unconfigure(scratch, dom, 0);
+}
+
+static int sbi_hart_smepmp_temp_map_range_default(struct sbi_scratch *scratch,
+						  unsigned long addr,
+						  unsigned long size)
+{
+	return sbi_hart_smepmp_temp_map_range(scratch, addr, size, 0);
+}
+
+static int sbi_hart_smepmp_temp_unmap_range_default(struct sbi_scratch *scratch,
+						    unsigned long addr,
+						    unsigned long size)
+{
+	return sbi_hart_smepmp_temp_unmap_range(scratch, addr, size, 0);
+}
+
 static struct sbi_hart_protection pmp_protection = {
 	.name = "pmp",
 	.rating = 100,
 	.type = SBI_HART_PROTECTION_TYPE_MEMORY,
-	.configure = sbi_hart_oldpmp_configure,
-	.unconfigure = sbi_hart_pmp_unconfigure,
+	.configure = sbi_hart_oldpmp_configure_default,
+	.unconfigure = sbi_hart_pmp_unconfigure_default,
 };
 
 static struct sbi_hart_protection epmp_protection = {
 	.name = "epmp",
 	.rating = 200,
 	.type = SBI_HART_PROTECTION_TYPE_MEMORY,
-	.configure = sbi_hart_smepmp_configure,
-	.unconfigure = sbi_hart_pmp_unconfigure,
-	.temp_map_range = sbi_hart_smepmp_temp_map_range,
-	.temp_unmap_range = sbi_hart_smepmp_temp_unmap_range,
+	.configure = sbi_hart_smepmp_configure_default,
+	.unconfigure = sbi_hart_pmp_unconfigure_default,
+	.temp_map_range = sbi_hart_smepmp_temp_map_range_default,
+	.temp_unmap_range = sbi_hart_smepmp_temp_unmap_range_default,
 };
 
 int sbi_hart_pmp_init(struct sbi_scratch *scratch)
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
