Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90DF606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r+00Mq1u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LeyOKgOA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jRPHq2sstgadD3kwlPXrSrMrl0eWZG6WUCdeYNRCWJg=; b=r+00Mq1umONvf0zIq32s1pYh+b
	RrWxqY0fjvcjjYjHzZvuXmege+ksYxo3vW3LEZTKKsHhUi4LaybaaI7l9UBrUmV/lCbyqpWKrNKrt
	65ris17+/On0tZO8hA/j35Fb4XkwUQ2B2TXmizNkMkZ+O2xY6OP3jLOtO+RZLuFbJyKpq6z0jh222
	OZBtz381rv41cfvEl/xGeqve1HXIjVusxnImWV8Vj4MXgBRu+aQ2L220mQa/sq+eTZuof54qQcOdV
	l2BhtXr9lVjq4SFVyis1F4MbgRbU4J3CgWsi5MxbP4RelbUrihSE2OJl79lqTt7g3FTTNg/zOrwWZ
	EKuuL25g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMd-000000044WA-3FfR;
	Mon, 30 Nov 2026 10:12:03 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMZ-000000044Tz-1osK
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:00 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5836137b3a.0
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033518; x=1796638318; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQOWvolqxqN0iq20JqHy/VBU/i3Tez2oou1NVOUs0qg=;
        b=LeyOKgOALiRWAmzHUFt55CjFvkAR8M1WvNsFIX39DHJGggbPmI+lRLsbuj0pgTyRYb
         5Hb5Xk9Gdg6EUERgwHc++tLFgbcJhw96Ui9iRxnE+2oU1clehH7dmUesjjLq6Wkov2bk
         exei2XEoSwnCdnnc4Ai5k2TGGndYr3veeKYAybcqbQ1kgiNzkd4pFdGykc2HuJNJW2c4
         o8kknGGDOd73W58I3ybV6GzX6PN/jHC/eWIFg9MJ2NpyrsLes2/D1LUGq70Ua4Wvw02H
         /nOaT/EaleeAqzBJoK5Ok3dN2+N1SDFmSEiTSeHd3ImB/BcVaX9cVROs0tWSaYbmV7iW
         V4WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033518; x=1796638318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RQOWvolqxqN0iq20JqHy/VBU/i3Tez2oou1NVOUs0qg=;
        b=V5HbVw1I8VloYiqi97xk97roqXqk2RW6oqC5+Qx+edFiGvzHlUtbo1yt1571UaNBsv
         2PDgEeRaMBUbEW7Ud9Xupg+QZSmPgYbJCpc0KJipa8umlUskXktRVNAP/8dqD8n2h6ek
         3bWvsZEI3VHVOZU8lorXwWhYBj3lQ7+SMj8IDgcuMSKO8wmh7MbB3lL9BemRvrkPfkFm
         yhjRqFIFvqD33bsq9v7v2LvywgNfdv2flG+ZlWxasGmpl9VOUK1vaZe4b2pzbFBUbU8l
         R1nrS3XTgrkwRNlvgFxm0CK7KWZ0PaknWPNL3tpW3ZVBefdFZ0Kshq22cQJiLIJVVq+p
         CyOg==
X-Gm-Message-State: APuU4Z99BgQafgW5Jh0bP3riSO6V6XIGkeTSoYfYzBK53tQa5wkBQXNM
	w93uTvR1R8JKMsarDbV0bk9DryZGb2/2oLSiWMvo9c3wSCNCaWJ1jzaSXuRAf2oj1T7ZwDbSLIJ
	6aUHvLU2XUD9bVyf1aEsFf1nbnF0OgCRcro3qerTG/FRUSuDblmx/3tE0bn9rihK3wuNaZ48czf
	JkUufWfvFthewXhM9tUo6jyAAT6HeYFq9GmvISvlUcqCGlHOZCzyhqLA==
X-Gm-Gg: AZFdTZcOHylGAr8i9LlRLvVhyN9ItLbbQXCphcNbQ9LN4u4bBBFmimuc+55Sx5fnKui
	ItMgDlvCJFCGwlAQRs1VxMCxxPvaAbgd3tjMjyiyp/L/H+P9d6mxppmCjw+F0PzAmzJ2qwpilkt
	rXFiYx9U+MPmKbXvn2K6c+Zy5rTjqhXstEJb62Bdpuv4QVH13O+P8+jsP/TC01pBZbzN/GGQoXX
	FTSSVQ1au3144FrJaJfvPF2xbv7xOfMDR7gS7XEMCVI6g6qDOOQZP1VUhLWSKsGVEXwocfRHO86
	nzRGkQ81DHXsXAHXq3SjS2ACt+Y7AYx1IGpDMxTYEnqvt7W3Lo/+s8SYP69jcpjmcSWG+G6QJyH
	BPmXo7I5cps+Jn3ffGPHj0bSPAUJXMpL44Cpa1CDcP7SRmALe5WMY6F2AqIgDeC7mda403ongrL
	F0CxydfxiiXeEYipUkaWigCi0gXrlYTDHoAWkgTqIiijZPrVn8FKw1/1z9VfPNM/Hp9kW4U1ReD
	BRg30Oa1DEZCyJ/aXK22O0nlxBinvcYc4HMRkcwxNmbFArRfpMWZEkIweRwtQ216N2+lwX4M/qN
	8qqTR4wsJN0K4ddDNHaAvrqaQyU=
X-Received: by 2002:a05:6a00:10d3:b0:882:2195:5a73 with SMTP id d2e1a72fcca58-8c87daf4268mr23375650b3a.29.1796033518430;
        Mon, 30 Nov 2026 02:11:58 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm5667375b3a.38.2026.11.30.02.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:11:58 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 02/23] lib: sbi: hart_pmp: export start-aware PMP operations
Date: Mon, 30 Nov 2026 18:11:26 +0800
Message-Id: <20261130101147.3270879-3-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021159_476296_9357EC0C 
X-CRM114-Status: UNSURE (   9.67  )
X-CRM114-Notice: Please train this message.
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

Export sbi_hart_oldpmp_configure(), sbi_hart_smepmp_configure(),
sbi_hart_pmp_unconfigure(), sbi_hart_smepmp_temp_map_range(),
and sbi_hart_smepmp_temp_unmap_range() for platform protection
providers.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_hart_pmp.h | 19 +++++++++++++++++++
 lib/sbi/sbi_hart_pmp.c     | 27 +++++++++++++--------------
 2 files changed, 32 insertions(+), 14 deletions(-)

diff --git a/include/sbi/sbi_hart_pmp.h b/include/sbi/sbi_hart_pmp.h
index 6a8b3e79..d9151531 100644
--- a/include/sbi/sbi_hart_pmp.h
+++ b/include/sbi/sbi_hart_pmp.h
@@ -21,6 +21,7 @@ int sbi_hart_pmp_set(unsigned int n, unsigned long prot,
 int sbi_hart_pmp_get(unsigned int n, unsigned long *prot_out,
 		     unsigned long *addr_out, unsigned long *log2len);
 
+struct sbi_domain;
 struct sbi_scratch;
 
 unsigned int sbi_hart_pmp_count(struct sbi_scratch *scratch);
@@ -30,4 +31,22 @@ bool sbi_hart_smepmp_is_fw_region(unsigned int pmp_idx);
 void sbi_hart_pmp_fence(void);
 int sbi_hart_pmp_init(struct sbi_scratch *scratch);
 
+/*
+ * Entries below start are caller-owned. Regular domain entries begin at
+ * start. Smepmp reserves entry start for temporary mappings and begins
+ * domain entries at start + 1. Firmware entry indices remain absolute.
+ */
+int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start);
+int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start);
+void sbi_hart_pmp_unconfigure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start);
+int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
+				   unsigned long addr, unsigned long size,
+				   unsigned int start);
+int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
+				     unsigned long addr, unsigned long size,
+				     unsigned int start);
+
 #endif
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 4182459b..1a36621d 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -9,6 +9,7 @@
 #include <sbi/sbi_domain.h>
 #include <sbi/sbi_hart.h>
 #include <sbi/sbi_hart_protection.h>
+#include <sbi/sbi_hart_pmp.h>
 #include <sbi/sbi_hfence.h>
 #include <sbi/sbi_math.h>
 #include <sbi/sbi_platform.h>
@@ -227,8 +228,8 @@ static bool is_valid_pmp_idx(unsigned int pmp_count, unsigned int pmp_idx)
 	return false;
 }
 
-static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom, unsigned int start)
+int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start)
 {
 	struct sbi_domain_memregion *reg;
 	unsigned int pmp_log2gran, pmp_bits;
@@ -323,10 +324,9 @@ static int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 	return 0;
 }
 
-static int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
-					  unsigned long addr,
-					  unsigned long size,
-					  unsigned int start)
+int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
+				   unsigned long addr, unsigned long size,
+				   unsigned int start)
 {
 	/* shared R/W access for M and S/U mode */
 	unsigned int pmp_flags = (PMP_W | PMP_X);
@@ -359,10 +359,9 @@ static int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
 	return SBI_OK;
 }
 
-static int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
-					    unsigned long addr,
-					    unsigned long size,
-					    unsigned int start)
+int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
+				     unsigned long addr, unsigned long size,
+				     unsigned int start)
 {
 	if (!is_valid_pmp_idx(sbi_hart_pmp_count(scratch), start))
 		return SBI_EFAIL;
@@ -371,8 +370,8 @@ static int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
 	return sbi_hart_pmp_disable(start);
 }
 
-static int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom, unsigned int start)
+int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start)
 {
 	struct sbi_domain_memregion *reg;
 	unsigned long pmp_addr, pmp_addr_max;
@@ -412,8 +411,8 @@ static int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 	return 0;
 }
 
-static void sbi_hart_pmp_unconfigure(struct sbi_scratch *scratch,
-				     struct sbi_domain *dom, unsigned int start)
+void sbi_hart_pmp_unconfigure(struct sbi_scratch *scratch,
+			      struct sbi_domain *dom, unsigned int start)
 {
 	unsigned int i, pmp_count = sbi_hart_pmp_count(scratch);
 
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
