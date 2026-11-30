Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C14D606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TuRhvIqc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=k5gyahxg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kMFUc0T5XyGciZzG+WYyQCf1QJwaLBVOfYBjnkhP/LI=; b=TuRhvIqctlGmWbj7b2e0v5lSjM
	O0GWwhm6JuX5yBUdyOaMmN9cWdoFttml6KPSI2vCk9rG8G4fcV164+lcFrsm2Knw2A2fh+//KcG/A
	cGGgnWsTsi5gb+01dGnLUfzPrflx4iF/SDPiAE3BtEgUPQVZZFd9+Dc/pv3J74AufnaUbD+w70sdq
	l0Nd6pghsy8v0+K4QtM1lAS5WMGWBEIviuYiotPOCYvxbe6sIf3CZoI0t55Xdj0aeId1z9fMubGHo
	kawYRdcIn477ki+FW+RLf6D4xeDrRdzWc+PgNeZGAj02CpqLAoPkcNCfJ8/w+WHGH1+4KjAY60Vi8
	5MVc9zkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN2-000000044su-468S;
	Mon, 30 Nov 2026 10:12:28 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMx-000000044nG-27CP
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:27 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cded697ba49so1091794a12.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033543; x=1796638343; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49sZxjLVNisiTUcEow0VB8SM7MebXI0er6K3HDOY/OI=;
        b=k5gyahxg7N3XF3lZPznio7FXPdu5UVWXCt0KPHb9eyaOO4TTL69ZgEAilCrQPD6643
         b5ANUxDpVwD9feL6MPcUCR1Dl/qfkzbNqynX3F8QFzCgvKoIisowhkPsOIuWQBC29IJZ
         g6luxms1x773crx84uZa1xOoVPax1phZMhMiGHi4f2M/poE7+9V5C8WyQX2x1FZmBbrS
         H13OGYr1lKX4HmyBe8H2SKmespszxtgB3NYLGpvGJ2iAMp8XTm9lgEDmRBx0/8OVhVst
         7uvpR6/t9aUUpCe5lzNORT5yFiXqaTMlSWpTEKPhU3X1lnfpSJSTpCvcIyxF7ZrQmcPz
         nUzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033543; x=1796638343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49sZxjLVNisiTUcEow0VB8SM7MebXI0er6K3HDOY/OI=;
        b=23DquhuZM/ApkpToq3OYL7WFvmb9AGuuSY0PNVlAUS3i1+aUxfIGi4Jd1bDxN5VZnM
         p+C/OMAnt5dttriUj2k5kBKfcdqi/aOVRwDxGyYuiLRkCpQx2cNnf9PUCc46uTYSCRE8
         W3Y2P0wEMvlQlmbBl2l1P/jRGzB341jaAhUb+kSDaVRhHw0hPoB3PMpFQEJp86SXRK8o
         zgYCNoFpx7hY1MPpwg9AhF5ad4nhU+Jx6A4M6Eq5XjK6JTassV+fkp4A1Gj72Zb3YdF3
         IEkMBASJQ0RAaMDtUXLi+RyrXtJg3ME03hyLPjo/cOZORd4KD+4ZVuRqTc6M4bUjkonY
         OFqQ==
X-Gm-Message-State: APuU4Z9mQj8onHSFAtSRfwgyRBun7bJwI+PrhKrjRuS7B+s9NtKx3R64
	WJWiDSkiP4mNLhuUUaaBEmDPzLB6Rcm9aCw5lE2j6o/EFTtL/y05XJMr30kqoVIlSgOofE5dJvE
	De7qzkBb/bNBxzw3GTw8zYjePCFX/YY/wW2WT4ygX99LQ+/aLCmngrE67z0b3VX2QsCn60Dch7F
	yxGrOt+nYWlhBhsSzZ59mO9XzFIdYjOs7w9aruSesVfFxdp65r7/k7RQ==
X-Gm-Gg: AZFdTZf7cRjcEnhJB/bHhmIf5PHFM36w0tfzETFjYX+B+TcubkF0nKzmBL68xf5yLPH
	3nzwgJJcJSwwelIeViFNIQdZ9joT2Vr9HFXmdywvVN7IsdZMhFnCF8QwYFPxzIQn+oZ2T5GrtHZ
	c9GI9SQtUmTkOJ+Yu2fermy16XIaGors8PBcsY8rE4ASM48vFVYbhAgLd+fpSdwsRU1LviZCfg6
	LEH8vXxL9Ry8o6OagKQ6sdYo7LWZ3YmDj9f+oAuxEYjUTOKjdVUvyl2PFg7XlC+uujF/OHPIDkQ
	m+Ghj4iOB4OFq973Vj2dPs/uIRTcnrHk17apiLOpJVhy59T3wXoXftYTVdnDJWNI3iYt2RnyUsS
	z6wwcgph7CFTho/sizOCcmD2CvUbFQPA8LSb1/8V0uBFYh3qvx9qVrh8+okKPahoefAtfH3duwU
	Kcl9U4oXlit7dbJDtr9qNR8uQhdz3o/v0QuUAiPjfLUsKhL8Q63LycMwJ/aKpk4DrILsLb78hOG
	S97c6uVolS8pueCz8woAKAFbk3X4IJehLKvGkL0xXfOfk9DwY22LElAG+uwOPlEdaZweL2wnleQ
	YwUbTH2frvtAd0G9BG/cncigKLA=
X-Received: by 2002:a17:90b:5907:b0:3b5:29e:11b4 with SMTP id 98e67ed59e1d1-3b5029e1464mr15390563a91.44.1796033542484;
        Mon, 30 Nov 2026 02:12:22 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm25703964a91.4.2026.11.30.02.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:22 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 11/23] lib: sbi: dbtr: handle temporary shmem map and unmap errors
Date: Mon, 30 Nov 2026 18:11:35 +0800
Message-Id: <20261130101147.3270879-12-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021226_416896_53B4BEA5 
X-CRM114-Status: GOOD (  10.89  )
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

The debug trigger calls access the S-mode shared memory between
sbi_hart_protection_temp_map_range() and
sbi_hart_protection_temp_unmap_range() but ignore both return values.
With Smepmp the temporary mapping is verified and can fail, and M-mode
must not touch the shared memory without a valid mapping.

Return SBI_ERR_FAILED without accessing the shared memory when the
mapping fails, and report a failed unmap instead of returning success.
When a call already fails for another reason, keep that error code.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_dbtr.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/lib/sbi/sbi_dbtr.c b/lib/sbi/sbi_dbtr.c
index c97e625f..ae757f8a 100644
--- a/lib/sbi/sbi_dbtr.c
+++ b/lib/sbi/sbi_dbtr.c
@@ -657,8 +657,9 @@ int sbi_dbtr_read_trig(unsigned long smode,
 
 	shmem_base = hart_shmem_base(hs);
 
-	sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
-					   trig_count * sizeof(*entry));
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       trig_count * sizeof(*entry)))
+		return SBI_ERR_FAILED;
 	for_each_trig_entry(shmem_base, trig_count, typeof(*entry), entry) {
 		xmit = &entry->data;
 		trig = INDEX_TO_TRIGGER((_idx + trig_idx_base));
@@ -671,8 +672,9 @@ int sbi_dbtr_read_trig(unsigned long smode,
 		xmit->tdata2 = cpu_to_lle(trig->tdata2);
 		xmit->tdata3 = cpu_to_lle(trig->tdata3);
 	}
-	sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
-					     trig_count * sizeof(*entry));
+	if (sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						 trig_count * sizeof(*entry)))
+		return SBI_ERR_FAILED;
 
 	return SBI_SUCCESS;
 }
@@ -702,8 +704,9 @@ int sbi_dbtr_install_trig(unsigned long smode,
 		return SBI_ERR_NO_SHMEM;
 
 	shmem_base = hart_shmem_base(hs);
-	sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
-					   trig_count * sizeof(*entry));
+	if (sbi_hart_protection_temp_map_range((unsigned long)shmem_base,
+					       trig_count * sizeof(*entry)))
+		return SBI_ERR_FAILED;
 
 	/*
 	 * SBI v3.0 sec 19.4 requires SBI_ERR_NOT_SUPPORTED when a trigger
@@ -801,8 +804,9 @@ int sbi_dbtr_install_trig(unsigned long smode,
 
 	}
 
-	sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
-					     trig_count * sizeof(*entry));
+	if (sbi_hart_protection_temp_unmap_range((unsigned long)shmem_base,
+						 trig_count * sizeof(*entry)))
+		return SBI_ERR_FAILED;
 
 	return SBI_SUCCESS;
 }
@@ -885,7 +889,9 @@ int sbi_dbtr_update_trig(unsigned long smode,
 	tdata3_impl = tdata_implemented(CSR_TDATA3);
 
 	for_each_trig_entry(shmem_base, trig_count, typeof(*entry), entry) {
-		sbi_hart_protection_temp_map_range((unsigned long)entry, sizeof(*entry));
+		if (sbi_hart_protection_temp_map_range((unsigned long)entry,
+						       sizeof(*entry)))
+			return SBI_ERR_FAILED;
 		trig_idx = entry->id.idx;
 
 		if (trig_idx >= hs->total_trigs) {
@@ -915,7 +921,9 @@ int sbi_dbtr_update_trig(unsigned long smode,
 		}
 
 		dbtr_trigger_setup(trig, &entry->data);
-		sbi_hart_protection_temp_unmap_range((unsigned long)entry, sizeof(*entry));
+		if (sbi_hart_protection_temp_unmap_range((unsigned long)entry,
+							 sizeof(*entry)))
+			return SBI_ERR_FAILED;
 		dbtr_trigger_enable(trig);
 	}
 
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
