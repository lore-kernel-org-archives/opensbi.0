Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4C4606A331
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VoUy1rFi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=nex+rLMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YsKkC2NDMgAbERphRVIT9LIk6eVUYd6rdiNeFxTwurs=; b=VoUy1rFiiAHEeIeUIS5xsp3cVE
	U5Ac/0RBi2tlCfQg26fWKR37eLl2KZfHY1GVeZgpCO9MEBFVSGYMPof3vaI7ptvMeEb5dTqcUSOhJ
	T1vzfRcfxdd8XRkatIFx64/jZidJHx9BrOporwjRzqDjisEA58lPKOXhtCkMNp/D8eIkJOABuuYxU
	QKGPRsZxcP8hVTpaVIClwMGiYYkvEMGDBrOKXHPwdJT0PPhFeDysBBvsLYAIgzZcOGsrNH+99S3mc
	a2AKzC8Mj0OdOm0wUywjDXKEvxJz/HYUjccrBoan0aNYWcIDH0DGKbVEwbWDDBujT0ZRCrSG80GnS
	ULpXpE6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNC-0000000454K-3oPs;
	Mon, 30 Nov 2026 10:12:38 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN9-000000044yW-0qCh
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:37 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1563428a91.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033554; x=1796638354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JVu2ntneyyy8xl7a+TjgZcknp9GuQDMaRh8u960Zaw=;
        b=nex+rLMnjvM71a/zAeS9mldKXEbEio18/uPKMIBO5n58JdF+pRa3aJUIs5DXnYwMP9
         qPAI1ABNHcmnCsYBadxx6ve6n8z2XbJe4KajIEJcm5ortdsnBFt3l8zLW/X+oiP8hDAn
         vNbqLBndxgORM+YPZ72aBWFaRzNW8NpzG9eMpfDmpzJrLvNZv2e22+p1IHhCrw7/hEsQ
         pd4TaqIRale6+ykd/YJEF/BoR0/d+tkNaz0KjOweS94wt4si3QDl50Bj3xO6L99h6EsH
         N6HRIF1gRscQeaJPQgwagEcm0xAkvfwIwCoTqvuXS5WPEKbF/yzPPS1rwogUiCeps1EE
         hiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033554; x=1796638354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JVu2ntneyyy8xl7a+TjgZcknp9GuQDMaRh8u960Zaw=;
        b=rwCCrJ4LGCjggcFd9Nt/LSFl7FVk3S57U+0A/9vmzZHOBoeoauJ/JJtveEMl3xTCKG
         pghOlvMgwXkGag/cCEii8dCqWwwlcuA6v4xuo9va0TeBBURuNw0o7WnHdgHwZ2ghqVJ6
         2GZdQKZH3WGYZ4lTJRzWLwMszBL0N/znR4zUlBoRDXF4JlQ21odGzM0VeeZ/k2iADX8K
         k5364kYnUVeBa7ZFtJ4UITgBzmFhP9rLeo96tXJatxns3f30A7UnDZFJqlmclEqDD3IE
         PxACWRqyLDfW7JgNLg+9F7JsnvKAhGNh/4JHpBlA7MtWoh5NV0lPb4KPKjc1DlbVuRe5
         onBw==
X-Gm-Message-State: APuU4Z+2/Q3usj8aTllOkZd8acLTFEr+j/7VfdAmxbYi+kGc8UIIPOsk
	6vJRaIvVc3hQd++mw5p165gr78GkW4Blist06dEkCvs6qZbZo5rsFelMP5SIZ1XF+5ub4gw4EWo
	agSHjlIEq6ma+3n70asahWRiWdX30fuhDAsOM5V13o5N+K1fM1gDMbKjrn/EDl95gbxR1It1d1x
	PyJG2C9F8q8K8MVSnhW9y4rY6xaJsQiU1Cil1/syl8Yjn5ipCYXZO/DA==
X-Gm-Gg: AZFdTZeZMkgdcoBpzGYrqD1hFs9SaNs5Nn+Nk6gZfpG090Nqay/tKvqdmpoKBSdzd60
	fkUDD3Ps+DJSlV/v5ErwtHAjeATT1urOTYBEiiLCuVxAi+Gy36OshaXxL8dLp8WsC9mQgS3ryI/
	1tKcZYXHnrzAXsfvtWO03GrwB4rbwdlkGXvWIwSH+KnPb36duXZLX/nNptWbAFbFd2NV5RJP3A5
	2o3gcvp2UIOXzxHu+jkRWXWcZ+uZmm5HjUFZH3elDna0a70yfjxtkTly9XnXDJtYDXedMYkqOeY
	GzSQIFVbtyDrhACPuuDL1SWWIHrNJaKNYNF0opYpZslQ6CX2op3C8eITGLoN+ji4jCMPfVy50zG
	FT+V60fi9+Azz9n+IyoUUJVUhId+jSpNMiYs6mnj3ME+qcpd6x4v9aJWgFU1BQCBeM6QsfJAkaK
	C7eqljM0iQzZJ0pcANGQPRMu4LCzhH/Nn73xXM8G0joefFGjcSNDc6Zr2Hrx9p9Ywdpal5xJbsE
	ujnsQJQqwvCuVi9AWIMHLiqprudmxxu02WPSLflHNi+VPTtKkNWy3UsgaUTKO/fHNs60w6gaY9f
	WNk/2Z1ddaSd0mLbIsfNGRN5cpA=
X-Received: by 2002:a17:90b:278c:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b41c97ac78mr34761658a91.53.1796033554076;
        Mon, 30 Nov 2026 02:12:34 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm17581862a12.13.2026.11.30.02.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:33 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 15/23] lib: sbi: sse: handle temporary attribute buffer map/unmap errors
Date: Mon, 30 Nov 2026 18:11:39 +0800
Message-Id: <20261130101147.3270879-16-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021235_577334_0EAA1575 
X-CRM114-Status: GOOD (  12.55  )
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

The SSE read and write attribute calls access the S-mode buffer
between sbi_hart_protection_temp_map_range() and
sbi_hart_protection_temp_unmap_range() but ignore both return values.
With Smepmp the temporary mapping is verified and can fail, and M-mode
must not touch the buffer without a valid mapping.

Return SBI_ERR_FAILED without accessing the buffer when the mapping
fails, releasing the event reference taken by the read path, and
report a failed unmap instead of returning success. When an attribute
check already failed, keep that error code.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_sse.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/lib/sbi/sbi_sse.c b/lib/sbi/sbi_sse.c
index 767ea128..52c996b2 100644
--- a/lib/sbi/sbi_sse.c
+++ b/lib/sbi/sbi_sse.c
@@ -1022,7 +1022,13 @@ int sbi_sse_read_attrs(uint32_t event_id, uint32_t base_attr_id,
 	if (ret)
 		return ret;
 
-	sbi_hart_protection_temp_map_range(output_phys_lo, sizeof(unsigned long) * attr_count);
+	ret = sbi_hart_protection_temp_map_range(output_phys_lo,
+						 sizeof(unsigned long) *
+						 attr_count);
+	if (ret) {
+		sse_event_put(e);
+		return SBI_ERR_FAILED;
+	}
 
 	/*
 	 * Copy all attributes at once since struct sse_event_attrs is matching
@@ -1035,22 +1041,27 @@ int sbi_sse_read_attrs(uint32_t event_id, uint32_t base_attr_id,
 	attrs = (unsigned long *)output_phys_lo;
 	copy_attrs(attrs, &e_attrs[base_attr_id], attr_count);
 
-	sbi_hart_protection_temp_unmap_range(output_phys_lo, sizeof(unsigned long) * attr_count);
-
+	ret = sbi_hart_protection_temp_unmap_range(output_phys_lo,
+						   sizeof(unsigned long) *
+						   attr_count);
 	sse_event_put(e);
 
-	return SBI_OK;
+	return ret ? SBI_ERR_FAILED : SBI_OK;
 }
 
 static int sse_write_attrs(struct sbi_sse_event *e, uint32_t base_attr_id,
 			   uint32_t attr_count, unsigned long input_phys)
 {
-	int ret = 0;
+	int ret = 0, rc;
 	unsigned long attr = 0, val;
 	uint32_t id, end_id = base_attr_id + attr_count;
 	unsigned long *attrs = (unsigned long *)input_phys;
 
-	sbi_hart_protection_temp_map_range(input_phys, sizeof(unsigned long) * attr_count);
+	ret = sbi_hart_protection_temp_map_range(input_phys,
+						 sizeof(unsigned long) *
+						 attr_count);
+	if (ret)
+		return SBI_ERR_FAILED;
 
 	for (id = base_attr_id; id < end_id; id++) {
 		val = attrs[attr++];
@@ -1066,7 +1077,11 @@ static int sse_write_attrs(struct sbi_sse_event *e, uint32_t base_attr_id,
 	}
 
 out:
-	sbi_hart_protection_temp_unmap_range(input_phys, sizeof(unsigned long) * attr_count);
+	rc = sbi_hart_protection_temp_unmap_range(input_phys,
+						  sizeof(unsigned long) *
+						  attr_count);
+	if (rc && !ret)
+		ret = SBI_ERR_FAILED;
 
 	return ret;
 }
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
