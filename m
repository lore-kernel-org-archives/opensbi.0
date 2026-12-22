Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8FD606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 12:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AqEJtHRy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb0yhVp9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l9Hn50V5RYFotrKtW5uHumRLcw8tTOomihh1ylfblO0=; b=AqEJtHRynB3GhAH9f5aFgJn7sk
	uaS+NEEyW9kkc9nfJd4qpKFMg1lAuXcnhCRKJ++Jys4HkbUshX+8ymuRV57j9QiFCk1TmhKHvJtlJ
	yhN6h88hXCMi2paDPQKVAhDrZCr6SUahKdsBXDgWhGM2Xe0UULVmUDlywkjdUwOsciJ+1iLZSjBk5
	Bnb1IleBzmpoG2VNJCg9z5BKVIsvNukY4HZYV//surKIXhmlQBr1ZcA4mImoMhTqdEEP2HZhiff2r
	ssa79mJFhX8BTDEuv+fw9ufVl//IsSpGhKv+zms6q5qXb91BqsNnAEbLEEW6Qh7we6YH14EHBP6Ze
	bBXqHmvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzCq-0000000AgAD-0Kmt;
	Tue, 22 Dec 2026 12:43:04 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzCn-0000000Ag9B-3zMd
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 12:43:03 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38431138772so928075eec.1
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943381; x=1798548181; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFpvT5XoCwyKypLqAES2/ZwUbZgSW+HQf8oRtOgDv+E=;
        b=rb0yhVp9zXHWZlTUkzYB1N9WR8X387OsXjoTfc8xUF3lHeB+Hc4Q8p2a42/q9+k5AQ
         YbR9cLaDT1m7/rNm9Pe3xfedcpjG006oOgUCVtqh0efNRS1t8bYO8ByZ5Y5bKVutNbB6
         dsSZ4J/Uj1AeS1fRCzyLhEdSX2iYSEahCt32rZaAl7sxq9fDJCfg1sHrsVximB5OmFqb
         Igbf5hLUVyBZ1Pu8CDDJHGq2DP3Vpx6r7ThCNsaDWCcqjfb4BlhMjTlILDbUh94HENl5
         9Q7Kfxtu2M0SKtxAb5sgCfbRKzNoZW85PtgmnpUdzUDtVZCwrjEOZnUaMmw/wKsmJDXU
         4E+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943381; x=1798548181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFpvT5XoCwyKypLqAES2/ZwUbZgSW+HQf8oRtOgDv+E=;
        b=NCabJxgOByYnthiozkwxB9aFid6EYm1p+aYyWYoUQleRtLl8rGnX/KQ6yub/myal0+
         vDwZkwXPd8Cel9VZBOhCBWlhvJ4k0g+yQfxH9ZNJUoNy1t7Wjrj9fc/BqJi6ELBEuvQh
         kGAwGj50H1c0Ang1SnzrYKnuq3nit8tddme94zfK+lu4HTxpEgREgv3SCC6mFnUvvLy5
         yt/kNnoNr8/CQUYnC2ARU2LTPSKqQFUBa52SvMXP8t46XeS+S7CGuPlujg3yRBmK+OgZ
         5uW9sF8mNNaHwIc5gJ4DH0VyxsHO0hM5hi15/Gq0YhXXdpsTbamlWMMrG6QxRLbMPLi4
         yycQ==
X-Gm-Message-State: AB4q+uGXR9CKkqV01zemhnDN7FrHB2v2oyxUGpcF/0xgyXhSrKCu63/O
	Xa/5ZeQBLskD14n1vhafBBHMdVLoeY5L4S2LL5p6h9yWUksArLuBqmDU/b1GdM3Ud7s=
X-Gm-Gg: AZFdTZfiFYxfC6y/UV3YCHf+XmzKMZ5uPeXq3lMSFrXzMtSpn2Lr0ED/l7NokrsYop9
	KK/WftZD8GQ4YlUW8KkCzkdeNhY2vC7quXtugTfuFPDSRLoyrnBEOdPCy4HBJOR40BcVdwvoon4
	VY5WQVjTOGrtw53hXmYMpsCc2RmQ++4vCZAb4PFSSOLkAdUrsBT6U2xdrf/XvngLRopVdcQhOns
	KyqvLT7CGZ83By9dPbzq2pY7FB+7LKEQ4oxByRi6xEK+KVkzSkdAKBZcnAw3dPvj8Qe3S87khtA
	WePUZaICm+wHNzCdPu2WDLiWZZRU3nogD5lY20pa7D13+vnAHz9EuInSJcOySPjddsoi4wpIvwJ
	R3S4jlbhR9tL8Gk3oacIPocIn160kxWbXh7O8omvmF8+/X3g2qj/yJz3uZliBmRfq52IJS9JYhw
	j/qHCYGf3+UCdSzHJqFUADRlBt92e1y9vmj+mquJ4xN107rQ65DcYd27E/WylLMHrh7pQ0+NwTV
	1eX0oy79Y5xi4D6mMXDm7RMzgnq3QG56ipbtUVQK+IU+/4q3FQm/6DkDKyTS0cyY0/tnDUVWds2
	ODlmb8gT2q3pJL2tTcn5SIRULGxO2VfAWbXWKy+9RMtYfHcDbQM3M0Fc7y2gfI6LckWBswWbVtM
	0BMHs/GIowdzirQ==
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id 5a478bee46e88-38b278d06eamr2569986eec.15.1797943380924;
        Tue, 22 Dec 2026 04:43:00 -0800 (PST)
Received: from alice-synthesis ([42.247.58.45])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm32342583eec.22.2026.12.22.04.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:43:00 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>
Subject: [PATCH 2/2] lib: sbi_pmu: Honor the requested set for fixed counters
Date: Tue, 22 Dec 2026 20:42:13 +0800
Message-ID: <669b4e3581f398ccc4f76b84fc19e3d8f70cadff.1797933222.git.liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <b60c0828d21ca541903c3a11618f874011cc8960.1797933222.git.liuruibb0811@gmail.com>
References: <b60c0828d21ca541903c3a11618f874011cc8960.1797933222.git.liuruibb0811@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_044301_992130_2BB3879E 
X-CRM114-Status: GOOD (  13.51  )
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

For cycles and instructions, pmu_ctr_find_hw() returns the fixed
counter immediately on harts with neither Sscofpmf nor XAndesPMU.
On other harts it can fall back to the fixed counter if no
programmable counter matches. Neither path checks whether the
caller requested that fixed counter. As a result, COUNTER_CFG_MATCH
can return counter 0 for CPU cycles when the set contains only
counter 3.

Shift the mask by the counter base once and exclude fixed counters
outside the requested set before either path can select them. This
still allows a programmable counter in the set to match the event.

Fixes: 13d40f21d588 ("lib: sbi: Add PMU support")
Fixes: 0c304b661965 ("lib: sbi: Allow programmable counters to monitor cycle/instret events")
Assisted-by: Codex:gpt-6
Signed-off-by: Rui Liu <liuruibb0811@gmail.com>
---
Tested on QEMU 10.2.1 virt with the generic defconfig on RV32 and
RV64. With -cpu rv32 or -cpu rv64, requesting CPU cycles with
counter_idx_base = 3 and counter_idx_mask = 1 now selects counter 3
instead of 0. The device tree maps CPU cycles to counter 3. After
COUNTER_START, hpmcounter3 advanced during a loop in S-mode.

With sscofpmf=true,smcntrpmf=true added to each CPU model, asking
for CPU cycles on counter 2 alone or instructions on counter 0 alone
previously selected a fixed counter outside the set. Both calls now
return SBI_ERR_NOT_SUPPORTED.

 lib/sbi/sbi_pmu.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/sbi/sbi_pmu.c b/lib/sbi/sbi_pmu.c
index 12d9a66e..dba794c1 100644
--- a/lib/sbi/sbi_pmu.c
+++ b/lib/sbi/sbi_pmu.c
@@ -826,11 +826,15 @@ static int pmu_ctr_find_hw(struct sbi_pmu_hart_state *phs,
 	if (cbase >= num_hw_ctrs)
 		return SBI_EINVAL;
 
+	cmask <<= cbase;
+	fixed_ctr = pmu_ctr_find_fixed_hw(event_idx);
+	if (fixed_ctr >= 0 && !(cmask & BIT(fixed_ctr)))
+		fixed_ctr = SBI_ENOTSUPP;
+
 	/**
 	 * If Sscofpmf or Andes PMU is present, try to find
 	 * the programmable counter for cycle/instret as well.
 	 */
-	fixed_ctr = pmu_ctr_find_fixed_hw(event_idx);
 	if (fixed_ctr >= 0 &&
 	    !sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCOFPMF) &&
 	    !sbi_hart_has_extension(scratch, SBI_HART_EXT_XANDESPMU))
@@ -854,8 +858,7 @@ static int pmu_ctr_find_hw(struct sbi_pmu_hart_state *phs,
 				continue;
 		}
 		/* Fixed counters should not be part of the search */
-		ctr_mask = temp->counters & (cmask << cbase) &
-			   (~SBI_PMU_FIXED_CTR_MASK);
+		ctr_mask = temp->counters & cmask & ~SBI_PMU_FIXED_CTR_MASK;
 		for_each_set_bit_from(cbase, &ctr_mask, SBI_PMU_HW_CTR_MAX) {
 			/**
 			 * Some of the platform may not support mcountinhibit.
-- 
2.53.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
