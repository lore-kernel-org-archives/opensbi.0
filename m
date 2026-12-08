Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FC2606A334
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/rgUu6w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=D0EQw1FU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q8kmVlmcfDxmQli+V6/lQtGIKdbIsbeVI2jVW7thrI8=; b=A/rgUu6wmojHFBojYQNGpfZ7Rh
	PkmainQ/aUd3a/wAJNc364HMjOh93m153gB8BOdHW23eCSixx+vklARiNTqKvivl7vFX6VJbMOHJO
	taVP9bZugLCxr83oMssJnJCzYpTxNvqjF/wsZBUAa78oa/XJGyoC3lftjHPwdfbanXI0YUmeSMq02
	E3Ess4NfKq57HdsN2BUWp4Gs1qxGE7fb0SQ/tTwT4M1nT7G3XYk8bAWc9SN7mscM6RSxOSXOjiukp
	iTJNIsfBm8eDBmMirL4dYVECnGkBC0HFZmGZY0qLfXOpkX1uATNbfsyft8wSZALtmVAiECjemZh08
	VVPkd2uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4q-00000007p7d-2AaR;
	Tue, 08 Dec 2026 00:29:04 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4o-00000007p5Q-1aWJ
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:29:03 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386bd881d39so7158801eec.1
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689741; x=1797294541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5MXtpmK51thTGbwg5woQYotwsg8COyQ9FxSfsEq9cqU=;
        b=D0EQw1FUzfnER/Czpu30p8ImgkkGMtyjiMpUJMVOrEEYt4W3cTJKYNFLEKQ+vksrgs
         u1KoNjqmPvMeNTFbeOEGbsNH+Ze0UOzRGD35cGzp2m1Jj1JyoAuSnHOwu/1Noj+Tf58t
         cVrhcqHYYPzumTIIHvA5Dzf3Xe4dhKAUFP2ATSAEdaaaxbhfmEILsjzwoIYLLGkKU8q2
         WXmb29aPXFDJK29E4n33HQ2s3abv0vG6YX6jU3nWcfQTuS52luhGHnGyIrcJfkUNaLvP
         eTcO1giWBxt684sIzpmPah1jwzFrrNGq7N2vYQ0tYJXNIIWv6nGqAxKkrAAPwfa1VlID
         igEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689741; x=1797294541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5MXtpmK51thTGbwg5woQYotwsg8COyQ9FxSfsEq9cqU=;
        b=rvo1lVmzvUGPW18ZuFwtdTXelCmELAps3lwgNtpd5G+4WdAw/QoBrlSMdsWM7EztM4
         qtQzZ6nm2x2ZZVjfc1YutnQL4B9V837xL2PlQqsJhoRSTmmLjY9qmCRGRSPvammiPbAv
         Z87zZOy7XnicBcm4dctOoyfgM78vKN0XpbFqQKYSl2ly2kfm5xjQBlb+1SqK3qyyrNeR
         0Eade3sfcMRF+5r9/EuwvbjRQQ+jsqka/E6dc3CPVCbkdTeTp9ed3SPwFyVHrjFz20qS
         SFVz63c5EKX2RFU9jpa2uvUe8xoeLoeEZflmxHEa+pOsrFrjmVbxcODueqEqup6wB4kf
         8OSA==
X-Gm-Message-State: AB4q+uGsp9w+AvJzhE9oSGalRsG2eBSvdwvZDkCG+4yrmz0OQiBFd20E
	VL6egWIazOAk6P4H+sjlFXt1LmH+OtoKBB52FsZg3kAdjNGmfF1xlU+omS1Lsp+etX5ohzGuHub
	jc5KdXal14RnjG7eGP0JYZCBsSjmtD697v2g3t9JHj2x79vIT+tqE0A8LOvajiuVqEqaaSUnY8R
	9LShbaQPIg3P9K/Hk6pwXCF9QoZlMREfEXTeUIJjAohlNxDiIZnw4Oujw=
X-Gm-Gg: AZFdTZe1+aroFAOfHF1DwvxJhRznCWt+6BPxd97UtUqg8syYU3sspx2r7iOF5xzjzZh
	SXTJZQPUypz09VVz+TEbqEeNRNIExHkzbLJuV8YYLcmBeAKlIBOQG1l84P3QStd5DaASLTErKKS
	/MA9MdElbXOt5GwRmnHp8n9tDXgo3eHGIv33ySy/F4lQZPeSSSurluk9th+dOFWbEyzFw6MIfDM
	E0aa1n9Mw3VTW7vl4ton2HKOiKHY6rLWRsx2itDLpD7oQ5BWeNbXoi0G+46Fa4pGaL2hIctHet7
	nwHsooBAtnNO5oEXYlNyGkhnT5yQrnxIOC8JHq2u2nR05SFMweR07QdON5Xhc3PLxviDX7IP9aH
	qHz2sMgc981eq8/evpoyvDReYc7cKcs3YLqGi4aqzZ1HlwNBpead5+6W52CoGR83dxHRBi4dZ9A
	H3ADV+0J2dIICPqqSuIOGQOLdzMvlfQfsbo2TnUVQxehzYCtA19Zhv8j7LWz4G6yymn2ulCtsTq
	DFe/7crkh6owCo4mqXjRNDEtY5dCrdzVy+sEk1ogvID0dPDpyqGLdgHKEXFuezDZ+3MMOud8RJm
	nTlSKTpydwzSIcoZa8P5eKd6CAARjPYlOIMy9mFogcNmZqsqHEI=
X-Received: by 2002:a05:7301:1604:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-38752130265mr13190923eec.25.1796689741173;
        Mon, 07 Dec 2026 16:29:01 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:29:00 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 5/5] lib: sbi_heap: Add support for growing heaps
Date: Mon,  7 Dec 2026 16:28:51 -0800
Message-ID: <20261208002855.4002960-6-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208002855.4002960-1-samuel.holland@sifive.com>
References: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162902_456682_96257220 
X-CRM114-Status: GOOD (  17.52  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This cleanly separates the two steps of creating a heap and adding a
backing memory area to it. The initial set of nodes comes from the new
memory area instead of being stored in the `struct sbi_heap_control`,
so adding the first memory area is not special. sbi_heap_alloc_new()
now returns with the `struct sbi_heap_control` initialized.

This is useful for both the global heap, so memory reclaimed after cold
boot can be reused as normal heap memory; and so that custom heaps for
purposes such as Smmpt table allocation can be sized more dyanmically.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_heap.h |  6 +++--
 lib/sbi/sbi_heap.c     | 55 +++++++++++++++++++++++++++---------------
 2 files changed, 40 insertions(+), 21 deletions(-)

diff --git a/include/sbi/sbi_heap.h b/include/sbi/sbi_heap.h
index ac23627d..0b691a79 100644
--- a/include/sbi/sbi_heap.h
+++ b/include/sbi/sbi_heap.h
@@ -76,10 +76,12 @@ static inline void sbi_free(void *ptr)
 /** Get size and usage information for a given heap area */
 void sbi_heap_get_info(struct sbi_heap_control *hpctrl, struct sbi_heap_info *info);
 
+/** Add memory to a heap area */
+int sbi_heap_grow(struct sbi_heap_control *hpctrl, unsigned long base, unsigned long size);
+
 /** Initialize heap area */
 int sbi_heap_init(struct sbi_scratch *scratch);
-int sbi_heap_init_new(struct sbi_heap_control *hpctrl, unsigned long base,
-		       unsigned long size);
+
 int sbi_heap_alloc_new(struct sbi_heap_control **hpctrl);
 
 #endif
diff --git a/lib/sbi/sbi_heap.c b/lib/sbi/sbi_heap.c
index 5b0f808d..3c5aa542 100644
--- a/lib/sbi/sbi_heap.c
+++ b/lib/sbi/sbi_heap.c
@@ -40,7 +40,6 @@ struct sbi_heap_control {
 	struct sbi_dlist free_node_list GUARDED_BY(&lock);
 	struct sbi_dlist free_space_list GUARDED_BY(&lock);
 	struct sbi_dlist used_space_list GUARDED_BY(&lock);
-	struct heap_node init_free_space_node GUARDED_BY(&lock);
 };
 
 struct sbi_heap_control global_hpctrl;
@@ -241,33 +240,47 @@ void sbi_heap_get_info(struct sbi_heap_control *hpctrl, struct sbi_heap_info *in
 	spin_unlock(&hpctrl->lock);
 }
 
-int sbi_heap_init_new(struct sbi_heap_control *hpctrl, unsigned long base,
-		      unsigned long size) NO_THREAD_SAFETY_ANALYSIS
+int sbi_heap_grow(struct sbi_heap_control *hpctrl, unsigned long base, unsigned long size)
+	MUST_NOT_HOLD(&hpctrl->lock)
 {
 	unsigned long end, unaligned_size = size;
 	struct heap_node *n;
 
-	end = (base + size) & -HEAP_ALLOC_ALIGN;
+	/* Allocate a batch of nodes up front to bootstrap the lists */
+	end = (base + size - HEAP_NODE_BATCH_TOTAL_SIZE) & -HEAP_ALLOC_ALIGN;
 	base = BIT_ALIGN(base, HEAP_ALLOC_ALIGN);
 	size = end - base;
-	if (base > end || size <= HEAP_NODE_BATCH_TOTAL_SIZE)
+	if (base > end)
 		return SBI_EINVAL;
 
-	/* Initialize heap control */
-	SPIN_LOCK_INIT(hpctrl->lock);
-	hpctrl->size = unaligned_size;
-	hpctrl->resv = unaligned_size - size;
-	SBI_INIT_LIST_HEAD(&hpctrl->free_node_list);
-	SBI_INIT_LIST_HEAD(&hpctrl->free_space_list);
-	SBI_INIT_LIST_HEAD(&hpctrl->used_space_list);
-
-	/* Prepare free space list */
-	n = &hpctrl->init_free_space_node;
+	/* Use the first node from the batch for the added free space */
+	n = (struct heap_node *)end;
 	n->addr = base;
 	n->size = size;
+
+	spin_lock(&hpctrl->lock);
+
 	sbi_list_add_tail(&n->head, &hpctrl->free_space_list);
 
-	return 0;
+	/* ...and record the remainder of the batch as free nodes */
+	for (size_t i = 1; i < HEAP_NODE_BATCH_SIZE; i++)
+		sbi_list_add_tail(&n[i].head, &hpctrl->free_node_list);
+
+	hpctrl->size += unaligned_size;
+	hpctrl->resv += unaligned_size - size;
+
+	spin_unlock(&hpctrl->lock);
+
+	return SBI_OK;
+}
+
+static void sbi_heap_init_new(struct sbi_heap_control *hpctrl)
+	NO_THREAD_SAFETY_ANALYSIS
+{
+	SPIN_LOCK_INIT(hpctrl->lock);
+	SBI_INIT_LIST_HEAD(&hpctrl->free_node_list);
+	SBI_INIT_LIST_HEAD(&hpctrl->free_space_list);
+	SBI_INIT_LIST_HEAD(&hpctrl->used_space_list);
 }
 
 int sbi_heap_init(struct sbi_scratch *scratch)
@@ -278,9 +291,11 @@ int sbi_heap_init(struct sbi_scratch *scratch)
 	    (scratch->fw_size < (scratch->fw_heap_offset + scratch->fw_heap_size)))
 		return SBI_EINVAL;
 
-	return sbi_heap_init_new(&global_hpctrl,
-				  scratch->fw_start + scratch->fw_heap_offset,
-				  scratch->fw_heap_size);
+	sbi_heap_init_new(&global_hpctrl);
+
+	return sbi_heap_grow(&global_hpctrl,
+			     scratch->fw_start + scratch->fw_heap_offset,
+			     scratch->fw_heap_size);
 }
 
 int sbi_heap_alloc_new(struct sbi_heap_control **hpctrl)
@@ -291,6 +306,8 @@ int sbi_heap_alloc_new(struct sbi_heap_control **hpctrl)
 	if (!heap)
 		return SBI_ENOMEM;
 
+	sbi_heap_init_new(heap);
+
 	*hpctrl = heap;
 
 	return SBI_OK;
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
