Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF5E606A320
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PZpdGL7C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=cdjjLknL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IrO17bzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNlRqGuWn6Ur3255Y6Pnm4UtQO5YVVm87CeHXzcxc1k=; b=PZpdGL7C3uaYc6jv3oW+RwbXc0
	mwiswkJ3fqf5lILvy1vSjh9Icsmf9g56l00lF21velr1x6i3k4OdRBzYTVQ7SgU8mrQS5CgUcYhfj
	yzSO967R3GOmoO/8dzf1ojFK2MYJeUgZAgvWDoZb1FTo2CizGEmXX0SmDAabKxPwxZGhU0i/23+DP
	M+3E3Vmq93g+JOeesm82TrmlzWhxJsUSBJgVM2y60APTc59O9ix1kPJTDcgi/GSfnMOqOCGFQ+1es
	AShbS13J6cDClJMaG+tO4Of6SdcSW/nOkfId7qAm0bMZpG/9XdQd3tG/HUdiAtIyJ86mdmJUCOBxs
	HH+cmoeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNL-000000045Ej-2Qkt;
	Mon, 30 Nov 2026 10:12:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNJ-000000045CZ-3he6
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:12:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=2F665iw2RlriwsRo97aZBxKaohqxYP5KnUJYcdrbEVc=; b=cdjjLknLDBPaxJobJgMsLj7PbC
	hxA2IPHBguEYd3nkGZ9sVt05N89mfBo9Gu1QiSMeoa5lvafBDDBpZUnx3gvmiM4I6JJRRrA13335U
	y+2nGNCe4q7IzKOz82XCj5mAp/4wWOx9ZXTXdL3292fH3LliBd0/ydckOmdJ84IRuyoQZTuuCnGqV
	ybCv/dXN7CEIW3y5AuxvRpKPPeSgAOLHYHmls+jekKNc38bf5Bm/Pq1VqsgRsvL7LV0fAkxLo9YF1
	v3Jk5hyL2zunn2xrPe04PtiPxtSwNcJp2c/PZNhK2So9IbKym4dlxUWJUlPdNnlVMIr6JtwzM0Cr1
	Adtq0PUQ==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNF-00000009kuH-2unJ
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:44 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8a594d313a3so6703709b3a.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033559; x=1796638359; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2F665iw2RlriwsRo97aZBxKaohqxYP5KnUJYcdrbEVc=;
        b=IrO17bzk+ZWa/1/7AAaK9wWm6FDZE+OkJrF6V0dFSQyAeiguQJ/lvZWE5gtMh1SdlJ
         PXPw2N0EvmK1cC1QcAWpTU4wyXxdhM/ghI9JlrUYHM4HzHkc2k+pdkRUWInHJFokWxwH
         1efqN9ALOmizMdRzSyZstkBf+Pvjp1xhCe7uABs7owOfIBEj7t4jwBlzs533eQIrlyff
         VDsVR4W1owYEYy7pO4K7pPV4qL2sSp2V48mHXVd+l4oZ2QcjV4RgU7t5FH6HYPP6HkCG
         s3yRw+H/v93bD49J0pjB+cDEzNSOkbDwTSbsIHEcLU2sV7tNrXjtlHVnA4cYezqYwo9S
         H/7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033559; x=1796638359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2F665iw2RlriwsRo97aZBxKaohqxYP5KnUJYcdrbEVc=;
        b=1gV5tohejmYrno4UalzWFVUyXEcaMwJohgFF/mCNP9OjfeOLKGMHF4+bkhjO/Qv8/v
         mk041kFkASVK8+fHLWcjF/cGXAFV6IF7ydGISncpPcciBoRO1By/9WkrUBfTGf59coAK
         aoqe69yErrA0x1JDYlWcqDyVodiVq2s3CUaw248hWbWxA52DRKH1uweRdh257iOC7vVc
         SIctCRbuWV6qETO65uQmpnsvhTaZ554ymVB3ARpMicFodZDN9tyKGNs0OjXzlzkDn7gv
         2Iy9d9SOD34ggJ23mZjZVvwMVAavHx1JvOQnZdjnJKS7Qkd6QrNAXpo+Dxq0jl4dG62O
         7Zqg==
X-Gm-Message-State: APuU4Z8KFHTRpI1QXGRRkdJ/ih6S7GDWvEeY56l+35hd6xR8iKvJ/8Tt
	2R6UUlYWeyGQi9V3PEJ8AngcFNQN/n1dNWGEFmV3W1bw++K2tWOiqYEB2YdzoyYF1caTJizgs+j
	Gn1Tnqy6CDZQz7qZu8w3P+yeng6JpwGXVeDgMrqEKIbwTuDzOn0xpc8FNiiqy99LEHC47wrMDAP
	J6AaUuY4pXRZb+RkkO2sha35X2yaA9C/RgO8UfXnu20ShxLi46lh7DTA==
X-Gm-Gg: AZFdTZcDi+4AUVaug2PnNLan6crwlEQ1ingJzp+afFRnbLCkI1fT2zJnZ/J5oV1ursH
	EwG6zxkOXEitYmYSf+vDE41wUildxIXjjxMUPV4NKf6YEIYH2ZONUCZpNfx+IoHIh0kNsZmcoRJ
	gYhoXZT6K85MRu68ZrqDyv3H1pbpMopGTf56GGf3s90U6Bnu/fwUS3Y0fVOeHLkMoN9AFuNZNJ9
	+BL0BYzmi5moCHjtk6IN19Y3dy+3grgmU3koeUvPoHF6B6fgy5r3wb+S4DP8hu2EYLqm17gZeAR
	kFlaXIiEM5fA4Rk7E0Jw8n57lrfaDBHm8cltNt8zN7uUbcD1fx7i3DnGqWdoxXrFPvt/4Y+J2Xn
	RsDwZHvwHdXQQPCJnU/Re8eBrFmYtupD89tzUpQLyOG4aIy18qhaD581+QmSYVIBxD1AR/JDR8B
	d0gfi1PT12oyDRJ7THhYtXRb5WXFT9LMEzlR2LD3UCoVLZwLq85xQ5zqRmD/vlEpLfoPYulVP2P
	iKVhasuRfhQah3TTx4awKcfSUeDjtJqz/JOFjf9D+McFDYpTsMkNeBpc9Yt4xl8Jq1+Z91TmHlD
	OUFmlyQYa4k3M3HcV/AwiBsQ2mgH
X-Received: by 2002:a05:6a00:340a:b0:89e:848a:fc97 with SMTP id d2e1a72fcca58-8c87c95be2bmr31177545b3a.35.1796033559136;
        Mon, 30 Nov 2026 02:12:39 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1d71dsm17665234b3a.53.2026.11.30.02.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:38 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 17/23] platform: generic: eswin: verify PMP configure/unconfigure
Date: Mon, 30 Nov 2026 18:11:41 +0800
Message-Id: <20261130101147.3270879-18-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101242_095661_EC872AF6 
X-CRM114-Status: GOOD (  16.51  )
X-Spam-Score: -0.2 (/)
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

Use verified PMP set and disable operations in the Eswin domain
protection callbacks to detect hardware programming failures.

Return the first error from eswin_eic7700_pmp_configure(). The void
eswin_eic7700_pmp_unconfigure() callback logs failures and continues
with the remaining updates; it does not return errors to its caller.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 platform/generic/eswin/eic770x.c | 53 +++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/platform/generic/eswin/eic770x.c b/platform/generic/eswin/eic770x.c
index e69ead38..11bbbcae 100644
--- a/platform/generic/eswin/eic770x.c
+++ b/platform/generic/eswin/eic770x.c
@@ -397,6 +397,7 @@ static int eswin_eic7700_pmp_configure(struct sbi_scratch *scratch,
 	struct sbi_domain_memregion *reg, *prev = NULL;
 	unsigned int pmp_idx, pmp_max;
 	unsigned int i, j;
+	int rc;
 
 	/* Process the first free range A [3-5] */
 	pmp_idx = PMP_FREE_A_START,
@@ -431,13 +432,19 @@ static int eswin_eic7700_pmp_configure(struct sbi_scratch *scratch,
 		if (pmp_idx >= pmp_max)
 			goto no_more_pmp;
 
-		sbi_hart_pmp_set(pmp_idx++, sbi_domain_get_oldpmp_flags(reg),
-				 reg->base, reg->order);
+		rc = sbi_hart_pmp_set_verified(pmp_idx++,
+					       sbi_domain_get_oldpmp_flags(reg),
+					       reg->base, reg->order);
+		if (rc)
+			return rc;
 		prev = reg;
 	}
 	/* Disable the rest */
-	while (pmp_idx < pmp_max)
-		sbi_hart_pmp_disable(pmp_idx++);
+	while (pmp_idx < pmp_max) {
+		rc = sbi_hart_pmp_disable_verified(pmp_idx++);
+		if (rc)
+			return rc;
+	}
 
 	/* Process the second free range B [7-7] */
 	pmp_idx = PMP_FREE_B_START,
@@ -450,12 +457,18 @@ static int eswin_eic7700_pmp_configure(struct sbi_scratch *scratch,
 		if (pmp_idx >= pmp_max)
 			goto no_more_pmp;
 
-		sbi_hart_pmp_set(pmp_idx++, sbi_domain_get_oldpmp_flags(reg),
-				 reg->base, reg->order);
+		rc = sbi_hart_pmp_set_verified(pmp_idx++,
+					       sbi_domain_get_oldpmp_flags(reg),
+					       reg->base, reg->order);
+		if (rc)
+			return rc;
 	}
 	/* Disable the rest */
-	while (pmp_idx < pmp_max)
-		sbi_hart_pmp_disable(pmp_idx++);
+	while (pmp_idx < pmp_max) {
+		rc = sbi_hart_pmp_disable_verified(pmp_idx++);
+		if (rc)
+			return rc;
+	}
 
 	sbi_hart_pmp_fence();
 	return 0;
@@ -467,15 +480,27 @@ no_more_pmp:
 static void eswin_eic7700_pmp_unconfigure(struct sbi_scratch *scratch,
 					  struct sbi_domain *dom)
 {
+	int rc;
+
 	/* Enable P550 internal + System Port */
-	sbi_hart_pmp_set(PMP_FREE_A_START + PMP_FREE_A_COUNT - 1, 0, 0,
-			 log2roundup(EIC770X_MEMPORT_BASE));
+	rc = sbi_hart_pmp_set_verified(PMP_FREE_A_START + PMP_FREE_A_COUNT - 1,
+				       0, 0, log2roundup(EIC770X_MEMPORT_BASE));
+	if (rc)
+		sbi_printf("%s: failed to set PMP entry: %d\n", __func__, rc);
 
-	for (unsigned int i = 0; i < PMP_FREE_A_COUNT - 1; i++)
-		sbi_hart_pmp_disable(i + PMP_FREE_A_START);
+	for (unsigned int i = 0; i < PMP_FREE_A_COUNT - 1; i++) {
+		rc = sbi_hart_pmp_disable_verified(i + PMP_FREE_A_START);
+		if (rc)
+			sbi_printf("%s: failed to disable PMP entry: %d\n",
+				   __func__, rc);
+	}
 
-	for (unsigned int i = 0; i < PMP_FREE_B_COUNT; i++)
-		sbi_hart_pmp_disable(i + PMP_FREE_B_START);
+	for (unsigned int i = 0; i < PMP_FREE_B_COUNT; i++) {
+		rc = sbi_hart_pmp_disable_verified(i + PMP_FREE_B_START);
+		if (rc)
+			sbi_printf("%s: failed to disable PMP entry: %d\n",
+				   __func__, rc);
+	}
 }
 
 static struct sbi_hart_protection eswin_eic7700_pmp_protection = {
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
