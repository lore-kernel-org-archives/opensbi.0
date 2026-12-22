Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E51606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 12:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRsH2B49;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWF6cddV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OA+WDTSoJQKCcqr9D60giRNS2ORvvrU/4pmW/9j37Xk=; b=FRsH2B49II/IYOqPLaRR9oXA5Q
	WkaB2xEkaIHDB6BTbXHYozyiA8Kwt9uQ+KmBEZzSbNqLgz3MHS5Zphqhj6I5ba3zOdUs3lyPl2RYn
	XDB2PELCJElFmDgjQPh0FlOQQBde2Xgft210BJ/RaLKo6nod1CoaKTlW6GOpce1Xt+s8J7AALr17b
	5jxqxu4qxARzysB5ycqES+yp+FEBieaYDmmN2OQxeiv/X5bdwGJFp3xv2ZsFGV/Ozp7zdDfh24khr
	23ok4vEE75RMasElbEJoPSo1ZtmfWM/z2ll4n5/OTJN97y9XtrPA2NDQXprpP2yrUdW9j9lnapT9D
	/jKgyUYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzCn-0000000Ag8y-02eb;
	Tue, 22 Dec 2026 12:43:01 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzCk-0000000Ag8Q-236j
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 12:42:59 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1470575eec.0
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943377; x=1798548177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XI9i83leFLFg5LY6CQ5GV+xc2iR6SCpBl3jkB9+rj94=;
        b=gWF6cddVaFY9v2Knfvec91qbKFBgIu9GAMyKMF8FtqwBhw+iVXrd9rcKUtTizubgFf
         Plln4dWlq+iHKFGCFeGxNobn+sEeYBibo8941pQgMFb6PBUwEUtD9mfBPpuqtZ48XbYs
         r/l7O3KdYT4EwiwFr+H+/jLNarH/AUv8FO9h5g1UkrhKAWspZQUsesMiiz+4tJxz3PnA
         oNyVefzUnfXlQPgz2h4f9kFGqYghc7Sg+G56s9ZcHdLDnOgyvtAl7eCi+H8vOHVS4hTh
         XKt4brvqXXeh85pdk+xVQwrx9BlPfBj40h0Uw3rundoZfAQULMfo4mtppWoWKa3zk0Ig
         8qYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943377; x=1798548177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XI9i83leFLFg5LY6CQ5GV+xc2iR6SCpBl3jkB9+rj94=;
        b=qGMgwZIYX/iSoyXmva2hEQXs40iODuE1KfNZDBUpP8y/VtAEEvW029X3wesBFQPp5Y
         fHEErtGL2OohKaJ8CGJTjjDK2jOXPTcbODVvutrxHw7uw0KM17cpdYsDRdJ+pde7U9yW
         t6nd4PITXH2jL9PGGfiLzqL3mIEnpQFndi69NKn9IApnFnbSifYWxIbmHk9Buyd6eKLM
         eqchgXY1RHiAw8opYT9gvrfvTxxDXpDNTV9jT7JC1gzpuyPkhi0xzGEc6xIm08KS/1Pf
         yaVI+H1NscJ8dz9xbIxyLiXCdyEw8wgfk3sYR5Dgkd67m2rUG0O7sUakpFaEcHGFuhaM
         Y8eA==
X-Gm-Message-State: AB4q+uEbLygMBu925usXZUPhsMQIME+YiSCXQms/yeKucdS5HgOwrq0i
	Vyh/lAeXZ3o2w92kytZ6079ltEvjeE3/mPiPuaxc2rhWbkn9LNlPSHkGEDA6f4igy9c=
X-Gm-Gg: AZFdTZd9LF3VEx3Z2mItQWB2UVw+X/DrkTuIIOE4Rxs6xITpa/U2vW/IMIEwV6FTqqt
	jO6CrE2EnDKZGkHwetbo8Ac9BanUKl1PoKq7mfzk1chvFZqBq7D4PBWHvSni0J+lTfdXZJTe7KT
	Rz8ffrkkr2nJ3VljJ/zdy2LJV6rGeVBfnkMxtFGsmxMrGqA/ZfoUKQe6Uwx+HPsO+Vd+8/juDPS
	aEA9AHwik1kbwb5eAn3xrXVYMuJYebGPwJ8RldjgaA56YWellAh6qSXvAeqKP10SBwEBcgWF6i6
	ECb1k8DOLDhIHY4YUuGQ+wPX8re+RwDjG/G1W0t+BTnKFZGtR5KvxreQbww6/ybOdCiQcLnzP3v
	mqQMRbxphFLYE1hrnAWtU7yfVtr6KWgax/iUgnotssNTTd+NyaZGRJT61q3KvQ9QwAzhKP5r169
	l2oo+R2FHbVUBixcR+l7kXrgG+VqfhrfoE6cqyrORt2rozynEkw+Z6tTnYBvD5vcY2EylqDAQn4
	9/KtogTvxj7fMS5jJvGaPdc1T99e9+tz5cdM/KUrVNwEznA9RuSxjkzxjslHYhat8VugCa1VsEl
	53BNrhno/VxbNa6bOKmzCYgjPYJD4Q7Q3nIT6TC9V05I9CzmW+QwALdqrjeeQXzmgYbQBzMCbpf
	faIil/MvDZRPs6A==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr2690047eec.5.1797943377042;
        Tue, 22 Dec 2026 04:42:57 -0800 (PST)
Received: from alice-synthesis ([42.247.58.45])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm32342583eec.22.2026.12.22.04.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:42:56 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>
Subject: [PATCH 1/2] lib: sbi_pmu: Reject counter sets containing invalid indices
Date: Tue, 22 Dec 2026 20:42:12 +0800
Message-ID: <b60c0828d21ca541903c3a11618f874011cc8960.1797933222.git.liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_044258_553254_E8D03DA4 
X-CRM114-Status: GOOD (  14.16  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmu_ctr_idx_validate() checks the highest index in the set and
misses holes in the hardware counter range. Counter 1 is unmapped,
and platforms with noncontiguous HPM counters can have other holes.
COUNTER_CFG_MATCH can select another counter in such a set, while
COUNTER_START and COUNTER_STOP can skip the invalid index and return
success.

The SBI PMU extension requires all three calls to return
SBI_ERR_INVALID_PARAM if any counter in the set is invalid. Check
the requested set against the same hardware counter mask used by
COUNTER_GET_INFO before processing any member, including when
SKIP_MATCH is set. Firmware counters are contiguous and only need
the existing bounds check.

Fixes: 13d40f21d588 ("lib: sbi: Add PMU support")
Fixes: c744ed77b18c ("lib: sbi_pmu: Enable noncontigous hpm event and counters")
Assisted-by: Codex:gpt-6
Signed-off-by: Rui Liu <liuruibb0811@gmail.com>
---
Tested on QEMU 10.2.1 virt with the generic defconfig at cca6ee44df0f
on RV32 and RV64. Configuring CPU cycles on {0, 1, 2} used to succeed
with or without SKIP_MATCH. Both calls now return SBI_ERR_INVALID_PARAM.

With counter 20 configured for FW_SET_TIMER (event 0xf0005), both
COUNTER_START and COUNTER_STOP on {1, 20} used to succeed and now
return SBI_ERR_INVALID_PARAM. Without this setup, both calls already
failed on the unpatched firmware. Counter 20 still works on its own.

With pmu-mask=0x7ffe8, COUNTER_GET_INFO reports counter 4 as invalid.
Configuring CPU cycles on {0, 4} and starting and stopping {4, 20}
with counter 20 configured now return SBI_ERR_INVALID_PARAM as well.

 lib/sbi/sbi_pmu.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/lib/sbi/sbi_pmu.c b/lib/sbi/sbi_pmu.c
index d46adc56..12d9a66e 100644
--- a/lib/sbi/sbi_pmu.c
+++ b/lib/sbi/sbi_pmu.c
@@ -221,18 +221,29 @@ static int pmu_ctr_validate(struct sbi_pmu_hart_state *phs,
 	return event_idx_type;
 }
 
+static unsigned long pmu_hw_ctr_mask(struct sbi_scratch *scratch)
+{
+	return sbi_hart_mhpm_mask(scratch) | SBI_PMU_CY_IR_MASK;
+}
+
 static bool pmu_ctr_idx_validate(unsigned long cbase, unsigned long cmask)
 {
-	unsigned long last;
+	unsigned long last, holes;
 
 	if (!cmask)
 		return false;
 
 	last = sbi_fls(cmask);
-	if (cbase > -1UL - last)
+	if (cbase > -1UL - last || cbase + last >= total_ctrs)
 		return false;
 
-	return (cbase + last) < total_ctrs;
+	/* Only the hardware counter range can have holes. */
+	if (cbase >= num_hw_ctrs)
+		return true;
+
+	holes = GENMASK(num_hw_ctrs - 1, 0) &
+		~pmu_hw_ctr_mask(sbi_scratch_thishart_ptr());
+	return !(cmask & (holes >> cbase));
 }
 
 int sbi_pmu_ctr_fw_read(unsigned long cidx, uint64_t *cval, bool high_bits)
@@ -1063,8 +1074,7 @@ int sbi_pmu_ctr_get_info(uint32_t cidx, unsigned long *ctr_info)
 	int width;
 	union sbi_pmu_ctr_info cinfo = {0};
 	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
-	unsigned long counter_mask = (unsigned long)sbi_hart_mhpm_mask(scratch) |
-				     SBI_PMU_CY_IR_MASK;
+	unsigned long counter_mask = pmu_hw_ctr_mask(scratch);
 
 	/* Sanity check */
 	if (cidx >= total_ctrs)

base-commit: cca6ee44df0f41249fd66db85de27cf509aeb95e
-- 
2.53.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
