Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8DA606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gvG/xl6V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=K95a2viP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wtJ7NF3PXYiW0+5ilZbraTbefExeKIEhHMnRCGJnjhY=; b=gvG/xl6VKqtsD7gJJIhqEj/8EA
	4MdPa5AOV0ttWL2XVWBJCPi+Tq1f7tHzZWHed0RBO8dE8nezEfkOYC1uV0rroXr/4lm1XX8e7nOj+
	DkZIC1840Gv4LQtGw42y9eSS7XAAtPrqCuJ+MILN1Lo0IFeG4X6uw/KcoJncRp4sNDZ5ozNR28Xi9
	ASysIoxHqlkPs1siCcM5a5rCRe7THyrEBaekJmHECRsssQKaLSxi95+/y+XDDjk3JDOvuqh414Lmr
	i0HbwDZtc4d7QxqBZmj++H2xaz4cUZKGgwSpJJLCU233q1vJT5CaIPFoJDTHvmNPdIp1ZEGUrN/ki
	RISRDu/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN1-000000044qw-3Dpy;
	Mon, 30 Nov 2026 10:12:27 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMu-000000044ko-2WEt
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:26 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b271e573adso4322255b3a.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033540; x=1796638340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=th35639WHOTTJp6D+abbz92kzYBjyzH4OiGAGM5WWng=;
        b=K95a2viP07KkkjFmInyZ6Frz7ounKmZi5SzbjyZdyi1fm15iUikNMIJTuO3KxG5Xb7
         MBLla40AkytXooCL1RSXFrRQkEw7hEHHTgxib3oPzbbrorAnMiDKgdMLhLwaYwyPh4kj
         PoyekJnzgtX2bA9I1xC2awpehX3ipHxrQ+XgA+HGFwF8L5m/74pgGXEN7vlwtnfT/sVK
         X9R9g2MBC/9oa47NkljnZCCBnXTYXVTvy0l1h2I3PIlxpsOpa3QIoMrY3KvauyIqmSwP
         ObwwefDpNkjrBe8Yph/PcB+8PgAw0QP5Zo5vjVKWBK90yfuzSRmMogx02rInnvaR9+pB
         Ru+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033540; x=1796638340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=th35639WHOTTJp6D+abbz92kzYBjyzH4OiGAGM5WWng=;
        b=kZCL0Y6KRKzqksvIC8x7o1x8ytutplw4eryUNL2dEZOvuB2NoNoolj5rSbNyTKUXwB
         aKS9tEbNX7WSryJc4KivVuIoe91Uzd1DKFDCdnYTfR1cSpgzqjfkrC6u+pfMIiCQGclV
         qmiF3rTpTeVjCKi35pjZnd09+8Ov3ZSS7vnzwhYp2FDMR5uoVM4cmqPRyaYj3AmYaUWz
         LnW46U1CTlzOmYZiDyzHiAcVBzS6yDQlRx6bFFm3zhWW7gZwOaWd7Y5Qtcl8SCf7TIzk
         me/Vu7ZTSIwe/A3TTvrE12pyEfTdsMn7jeB+6/7f/6G5G2O4RRXuM3gyWjE0N1O1NPm/
         CGpw==
X-Gm-Message-State: APuU4Z9ZfSimvSQnhjHp+TywhkJmVfgD6LLtMOxVZ70YTyftzQxnf1dx
	5U0DcBVkOM4lbzTxzmlJTGlOsmAXfqhG611KhLMz4vbZ0K1y2uVi2ePyeTzHbhe3UL1JckRuh5J
	D4G9yAgU5jd4mh43Hrhf8MTp7e+J2ZGvBOfOQdAfolGwh7TrkNFhtq0n8eFqGoELO0Re6c7UO9S
	1YeTHtnIcQMji1ux9yJDkWX3jR9fSJB4gPCCHzIMBZ3AiloLJAvFKGPw==
X-Gm-Gg: AZFdTZfzyVIAJT79bHw76Q2Jr8oIdpvIJY25c00pFU0+lMmV6yr0C/doCQdB9WI0eH9
	Rshkhv415qhHDXo7UjE8QrA1lhuZZOOiZ9cmgkgrwip2+C/4hitJMXr2YZr7sKxctTlAqk4Jl9h
	ua+c/fCkHREHtHTSTTA3RUKNxz1vU7WkDoXQF6cftaFibPVNs7ks7IkQ1nXEZHuRUbzMxixfjZ8
	OhYQyky3uAd2nwbNcOMNRH127KOxnLwasZGkVhAJaZupSm31AxbO/fs67ED+rL8TA+puRmiPTDi
	O5tSVOy4+aATADV3aR5AELl8LUaSIt/fKsVReFU5/RB2WCJ/BI8V5YutmWvesoXu/om7b0lSsSk
	4cuaI4CUNWkiawhi5UNP3PH6t0yFYxAGmlO9ZTom2rCBPRmk7jDiExpv15xGBuoZlheMRE2hF0n
	NkNuu1GlMUNSDtlkhbvM7CQoTsXL9SA82w4iFo+vceWJmIG9sWa3J0eZ8tI/1rMz1Tt9yy4V+yM
	nxiMHu2ynGX50VGWob1Ckq+mE4ukJg1cKlj5AcLQj8WTg81jk98LaWdGeYhj/rhOZk1UzHAsouk
	Ypw9SkeLw05GEGJ+aLKzrmbB9iM=
X-Received: by 2002:a05:6372:a702:b0:3eb:9e92:e1df with SMTP id adf61e73a8af0-4014c949a9cmr29859464637.54.1796033539650;
        Mon, 30 Nov 2026 02:12:19 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm17857938b3a.35.2026.11.30.02.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:19 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 10/23] lib: sbi: hart_pmp: verify temporary Smepmp map and unmap operations
Date: Mon, 30 Nov 2026 18:11:34 +0800
Message-Id: <20261130101147.3270879-11-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021220_652047_F412974A 
X-CRM114-Status: GOOD (  10.20  )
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

Use sbi_hart_pmp_set_verified() in sbi_hart_smepmp_temp_map_range() and
sbi_hart_pmp_disable_verified() in sbi_hart_smepmp_temp_unmap_range().

Return programming and verification errors from both operations so a
successful return confirms that the requested entry update took effect.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_hart_pmp.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 27894bae..1e88be73 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -419,6 +419,7 @@ int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
 	/* shared R/W access for M and S/U mode */
 	unsigned int pmp_flags = (PMP_W | PMP_X);
 	unsigned long order, base = 0;
+	int rc;
 
 	if (!is_valid_pmp_idx(sbi_hart_pmp_count(scratch), start))
 		return SBI_EFAIL;
@@ -442,20 +443,31 @@ int sbi_hart_smepmp_temp_map_range(struct sbi_scratch *scratch,
 	sbi_platform_pmp_set(sbi_platform_ptr(scratch), start,
 			     SBI_DOMAIN_MEMREGION_SHARED_SURW_MRW, pmp_flags,
 			     base, order);
-	sbi_hart_pmp_set(start, pmp_flags, base, order);
+	rc = sbi_hart_pmp_set_verified(start, pmp_flags, base, order);
+	if (rc) {
+		/* Do not leave a stale or wrong shared entry behind */
+		sbi_hart_pmp_disable(start);
+		sbi_platform_pmp_disable(sbi_platform_ptr(scratch), start);
+	}
 
-	return SBI_OK;
+	return rc;
 }
 
 int sbi_hart_smepmp_temp_unmap_range(struct sbi_scratch *scratch,
 				     unsigned long addr, unsigned long size,
 				     unsigned int start)
 {
+	int rc;
+
 	if (!is_valid_pmp_idx(sbi_hart_pmp_count(scratch), start))
 		return SBI_EFAIL;
 
+	rc = sbi_hart_pmp_disable_verified(start);
+	if (rc)
+		return rc;
+
 	sbi_platform_pmp_disable(sbi_platform_ptr(scratch), start);
-	return sbi_hart_pmp_disable(start);
+	return SBI_OK;
 }
 
 int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
