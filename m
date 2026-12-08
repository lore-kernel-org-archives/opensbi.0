Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A9606A32D
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TuryPHuO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UnSm63zF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXRCA9i8Ucude8zBrx4D66tHb56Q/yQfBm82o48Fh8Q=; b=TuryPHuOkyydLHsDyyEZ2BgpnC
	FN4YEryz7WStNvxb4K4vr88JmK2mBi2VP/CiU0VJsfc1D7gF5Lv6FwEFpBqqt0QP8OZICrPzPIQNU
	jo02b+Idt0iDD8SScEUuedlIgTRfPFWePHmipcTFi2UVLqFcYs02hR90rNdCGRh/h6eym/xzYnfxz
	+5S+WY756VhqbzFvOAixE4QRZjsMVuwMRINDB6y6uhOtvXE/vFyEAXfQOqpW3LJ+LnMj7Ut+rLTcn
	qL870RBdBUh3rF94HVfluDaSahFQLXb7fb+C86uwLqnups12Uc9Rbd12Fi/u33T3zE0knOWq6NVHV
	GWGzHLPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4q-00000007p7E-1O0f;
	Tue, 08 Dec 2026 00:29:04 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4m-00000007p4U-2Lz5
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:29:01 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8713640eec.0
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689740; x=1797294540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9uidGnQArzZoozUQVi2Wt/ndJ6483oU0w5yHnMrIZY=;
        b=UnSm63zFciG9KER+gQfCvZW97dzAPXGMb6tU2oR9MrTtp1RUs3Vvf8Tt/gwEBtxlyd
         au2G+Z0HB5ACTVwHBf5cRse+6i7BCxLxWun+PfA7VzLt7lNb57sX0s+9ABf0DI5fN4et
         huL34ErtnpXKyxTxGtl0AoL7dFM084vna+z4NqkUmYWvP9hUzFJm4miS9Jad38TxI0KU
         ePM+EKijJslD9yAiJrHvdeehTWyyGywy1LzW1UtPx+e1QFLm06XqNlQtWnBcv157EeWQ
         FGyn7bTpCtjDfNWBeE5dtqRpj6OVMq0lLaku/qc1br28oVQnosR/1KV8la7j+FVr8bnF
         1uiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689740; x=1797294540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9uidGnQArzZoozUQVi2Wt/ndJ6483oU0w5yHnMrIZY=;
        b=tRj03ybxrQ8M9FKMVxNINkBMD0rTGm6X62Dq9AMaLZzc/F2YD64UJoPjjYdwbZw/tM
         o8935BI6Jh/Z91gMSi2BK14s4QLVFPvIu4UA9F6t+lPtPZsqlOLmPSIqfpW/dP6RX4wf
         n1yOY9rP9KHdPp1uV2mddNUOR2xaq8o1DUVdYt2kU3xGDvC03wiIaYJV7XP0nPaf+aAS
         8NHXjhevmtpaD9wsP6l3wv7H9hFf0uHZYZgWciiWftQTbtNAtNdGwPpEHVUwjeIArdS0
         hoFSwbteOUeFAzbauZYBquh4I6WC6rQgUDd98NlXoPLWvzsUsyrrtuwHF2dlMnXei8vU
         tSpQ==
X-Gm-Message-State: AB4q+uEYwu5lB/sBkO1H+39PGXyTSDXLujdHbVgwKdn0IvWTXWss4w6D
	sJVEA4aEqeOBVf40wwgLD65K/vEiLKnNOUcoAsXH4pEhRd+mPFGKDA7oZxQdlLwzEsVTkQ9Aqyt
	yNvem//VHE3Ny5Jo5VDr50/kHP/VL0ax2dvOym1O+V3DsTOwxoIMgMVZRJZ44v9mu51C2d43Rt0
	4RLYVdnChC5Uhu13SGM1/bS6jQ4/is+YfkfkU0fn2pRbcalkONygKfbMc=
X-Gm-Gg: AZFdTZfo3BLIpdpIy0mhexUgjNqk6cZbwCAYys8lFudDSlEh15m1toldY749qMyYU1g
	yzsWbzIJROfuTZHGKRGoeOR6eSOBvZXlvXxw6IaqIxgC90mY50cHOgJzizGBsmqumrGGOl/aCLx
	smw7dNgGBLeNnEf4whOmSZDQW0BjgR81foJKCu6fqw21GQipkEX6DA5FB5eB6GFuahCW0JQzcLS
	43O529M7OQkciycMqDI51YpJRoztc6RNA/DaMO1vkqAlQWYDMpz+yu3FVTLDcrL02nWEy148uIX
	lWso1DRkjSTxPzhhzERoL3R0AtBDng82MPHkJ7251wv+FFhsSKRRMK8uLFjkCzC71SmLJ2/5xHk
	6aD08peRuAb/xG3dWPwLDjzV1dJr2P/wIqZc+2lmwnNbW0wO2/9bmir6f43o0WzEcirSwDqqWMn
	ZTwvedKC3c/1yJbATXuPlLyZnR0rX4BoRrxBoLP6rNI0apLVEXT9wWpI2sTZ6rSMcAkIAsJ2G3f
	koToF9wk4i9lr7t4w2KPnwICfmRonrYyZZkD2zMOfL6YK54Ge4SDtP+J+CpdrHf2cARwGxCS3A1
	gsQviOmTn2s/rvhL7Oa4NMFVznebj/ZTwp28T7ggirUZbjKdhuA=
X-Received: by 2002:a05:693c:2a16:b0:386:a520:1029 with SMTP id 5a478bee46e88-387520d02cdmr12193399eec.9.1796689739295;
        Mon, 07 Dec 2026 16:28:59 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:28:59 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 3/5] lib: sbi_heap: Remove sbi_heap_control::base
Date: Mon,  7 Dec 2026 16:28:49 -0800
Message-ID: <20261208002855.4002960-4-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208002855.4002960-1-samuel.holland@sifive.com>
References: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162900_600777_AE6C77A1 
X-CRM114-Status: UNSURE (   7.28  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This member is never read, and it is not meaningful when a heap is
backed by multiple discontiguous memory areas.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/sbi/sbi_heap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/sbi/sbi_heap.c b/lib/sbi/sbi_heap.c
index 8926f416..a64b8591 100644
--- a/lib/sbi/sbi_heap.c
+++ b/lib/sbi/sbi_heap.c
@@ -35,7 +35,6 @@ _Static_assert(HEAP_NODE_BATCH_TOTAL_SIZE % HEAP_ALLOC_ALIGN == 0,
 
 struct sbi_heap_control {
 	spinlock_t lock;
-	unsigned long base GUARDED_BY(&lock);
 	unsigned long size GUARDED_BY(&lock);
 	unsigned long resv GUARDED_BY(&lock);
 	struct sbi_dlist free_node_list GUARDED_BY(&lock);
@@ -256,7 +255,6 @@ int sbi_heap_init_new(struct sbi_heap_control *hpctrl, unsigned long base,
 
 	/* Initialize heap control */
 	SPIN_LOCK_INIT(hpctrl->lock);
-	hpctrl->base = base;
 	hpctrl->size = unaligned_size;
 	hpctrl->resv = unaligned_size - size;
 	SBI_INIT_LIST_HEAD(&hpctrl->free_node_list);
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
