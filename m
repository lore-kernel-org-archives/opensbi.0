Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EC5606A31D
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybGWruWw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=m8R5MnQW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WMG1205P1pnnBSpHjAkxiPA4NU7hEXt9n4Wp4xUrJ7w=; b=ybGWruWwJzPjf5KvF8CjSW+/fx
	snolONq9/x8VYaQqomnsTEzAZXNr2djwHRfbsKTCzr5/jgjDroWtxxSamciqHb2pXI/TEfKFmlbXZ
	Myx+/ecm6C+5TYrSqsYHYiom2NwfcnXqY04QXmnkHUm6nQjcC/gtoMHBRl8P9c2bFM7KdgE+yPRzp
	yCjZRnTALq478F37ygkmLJvrB/HJm3/WYFIii82vR+Y+mMCeE4SdpDLWddN8diGVOQKkVbiOeM2Nm
	NFDrZcSETpTki0UrqLBeNs/wRNqwsalsGbJXRr3DGp2NMVtxbWlosBEGVkFP9o9ZRREVKFY15fq8c
	wwnPFFbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4p-00000007p6N-0cvD;
	Tue, 08 Dec 2026 00:29:03 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4l-00000007p40-3Sdg
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:29:01 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-389abda70cbso524674eec.0
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689739; x=1797294539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfvDsSh3IX3mkmPJr61zkzrQiJYEkSDeailJeqGucKQ=;
        b=m8R5MnQW6cs8zktS5wZMJBg3drVxVI58n1mzNydGRMRyIC8V2v1oA/HFHlkZJpozzS
         /kxeeGmPEOqxLcNs/vX4+VD4xInpm55YvxFwMe03CdCj0CSc9b+Wbz0j3FO8asA9b8g8
         v/DByYqD2+Jse/dbiixcSEIWOddEIIUa4Wl4TMwNs7NydQVBGTl33Wb3vfS20669Ssuo
         GSV4/Ub9s7tjE0yN2KKSInHC52tfqLQYpDPtF3kL4bf5G4XeLCP7wNzpQEoTb2v12+kb
         jFHsIOi+4cBickxn51ny2TEH9vxnjeGeQGzsUpv128SGJrBG/q6nW07Nw5JshNXdnD1Y
         bC8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689739; x=1797294539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IfvDsSh3IX3mkmPJr61zkzrQiJYEkSDeailJeqGucKQ=;
        b=x/nG9+ngJhyobxeIQ4Pocn+KWXO4yjSqfOHfhxXjDOBPTSPEnDUkLXKKM9HkZ46u+l
         voKBeYfm+wlmXYZAeY80Jeq4mYXmqkAOK8g0gBVOLkVah1rCxuK0ObzqkW9hEwSPW2m9
         hIO1Bqoemp5OE7doi/A+g6it2zMgf2PMT7akm1ITUd0zzoiBSeR7uZbB+rQCBXsH6Jvf
         soHcOI291nDAdhGR4VFWPjk4VRINBQfmF0g3j8jQ/XmTFS2YOB6z+0tPv9Xl9KKyUaKB
         iH0mhJVhckgnjVldrpJTqIy7rqbK2HCKPJJJcqICoWCVpPN5i4f8ZYYSbFzTAhwSecec
         0ZkQ==
X-Gm-Message-State: AB4q+uFbLMB9TaJtFf9uY+oyWHSjwpX9sAt/8aM3/z/5DTGVc9liU8WN
	6W+929Hp9/C594Nno/RWFXrYG096hxPN53ky8WvEbM1+rXsDdBM+kmqWIRGaaG98Yn1eoo6VVxg
	+lUpl+X1qxBzQ1nBQZ7TWAkWP0AtVgaKYiDlVB4v9fLqAxGtWynWGOaupAZrrADB2uvwO/eR128
	S3tUPZ65LSozEJMo86U3/iLQO+ow7HnQNfjKNqUC86mfUany+SksvrUMo=
X-Gm-Gg: AZFdTZeDqLdjyT6q+M3BaGa2xhAN2o4Z4ToGnpRYa3Dt7nQRJw7UChDOp+TyeY9Y1vq
	bepkfBsSGZ7sdfoiEKHgeXVlfk/XllCZwLb1CXSLRqw6OzoMzayp8Jsf2HWvZ6uu0338ufeYrv/
	wP6AwZ64pauUAUeEaZLuU2+3LKFb4nKg8Krhr8LOBrV9BRjPn1HMflBBRCFa9EwsQ2qWISy0GDs
	Q6xj2/4l6xdPubwNDzMN9RrsczV5BrignyOlzTNQMVr0LulDR4rxZgeoLd2fo0InF79X+L/6TuJ
	uRuqX3xz5nUNw7pvdBIyMXH8pFxqNf+7cwdD2HJgs4FsbK4v+QFUb44JsR7is0aVmdVtkb93q2z
	IRJL2oFi5SJesrTRSi9cg768AWJ2PMoNhG9EFetB5qCpBEFt79xxBbLr7tCb8IKnWo+Iv73PRVJ
	hL7J3i193gXBV9Ze0gS8gSc5a+DGrrXFI2BcTaq0Qg653JMljlVPf+rDO7wFLflgdqA/qxTnUMk
	5Rtg+dY0Py2QEImUyBK0H4o+mP5Mt9shEDtRt2JRdmLxu+be/VLZ0l412q9IdgRS7rIonxy6VZ0
	HJUBGT4jfY0LhaDWWClXSEU+vBRxzSWz4kEK7KMXuFOCFZ2AWFw=
X-Received: by 2002:a05:693c:8946:20b0:389:9758:295f with SMTP id 5a478bee46e88-38997582aa0mr5646877eec.29.1796689738378;
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 2/5] lib: sbi_heap: Ensure backing memory is always aligned
Date: Mon,  7 Dec 2026 16:28:48 -0800
Message-ID: <20261208002855.4002960-3-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208002855.4002960-1-samuel.holland@sifive.com>
References: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162859_889493_4248C824 
X-CRM114-Status: GOOD (  19.78  )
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

The heap allocation algorithm assumes that the memory in each free node
is always aligned to 64 bytes (HEAP_ALLOC_ALIGN). This is enforced when
the global heap is created, but not when sbi_heap_init_new() is called
directly. Fix this by moving the enforcement inside sbi_heap_init_new().

After the removal of the housekeeping factor in commit 8dcd1448e71f
("lib: sbi_heap: Allocate list nodes dynamically"), the memory backing
the heap no longer needs stricter alignment than the allocated objects,
so the backing memory alignment expressions can use HEAP_ALLOC_ALIGN
instead of the much larger HEAP_BASE_ALIGN.

Callers cannot align their memory to HEAP_ALLOC_ALIGN unless it is
exported outside the heap library. Instead of doing this, keep callers
simple by performing the alignment inside sbi_heap_init_new(). Heap
areas are likely to be aligned to 64 bytes anyway, and if they are not,
the amount of memory wasted is small. This has the added benefit of
accounting for the memory lost to alignment in the heap's reserved size.

Fixes: 8b898c4e50d8 ("lib: sbi: Support multiple heaps")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_heap.h      |  3 ---
 lib/sbi/sbi_heap.c          | 29 ++++++++++++++++++++---------
 platform/generic/platform.c |  5 ++---
 3 files changed, 22 insertions(+), 15 deletions(-)

diff --git a/include/sbi/sbi_heap.h b/include/sbi/sbi_heap.h
index dd9ed514..ac23627d 100644
--- a/include/sbi/sbi_heap.h
+++ b/include/sbi/sbi_heap.h
@@ -26,9 +26,6 @@ struct sbi_heap_info {
 /* Global heap control structure */
 extern struct sbi_heap_control global_hpctrl;
 
-/* Alignment of heap base address and size */
-#define HEAP_BASE_ALIGN			1024
-
 struct sbi_scratch;
 
 /** Allocate from heap area */
diff --git a/lib/sbi/sbi_heap.c b/lib/sbi/sbi_heap.c
index da596ce4..8926f416 100644
--- a/lib/sbi/sbi_heap.c
+++ b/lib/sbi/sbi_heap.c
@@ -8,6 +8,7 @@
  */
 
 #include <sbi/riscv_locks.h>
+#include <sbi/sbi_bitops.h>
 #include <sbi/sbi_error.h>
 #include <sbi/sbi_heap.h>
 #include <sbi/sbi_list.h>
@@ -20,12 +21,18 @@
 /* Number of heap nodes to allocate at once */
 #define HEAP_NODE_BATCH_SIZE		8
 
+/* Size in bytes of a batch of heap nodes */
+#define HEAP_NODE_BATCH_TOTAL_SIZE	(HEAP_NODE_BATCH_SIZE * sizeof(struct heap_node))
+
 struct heap_node {
 	struct sbi_dlist head;
 	unsigned long addr;
 	unsigned long size;
 };
 
+_Static_assert(HEAP_NODE_BATCH_TOTAL_SIZE % HEAP_ALLOC_ALIGN == 0,
+		"Allocating nodes must maintain heap alignment");
+
 struct sbi_heap_control {
 	spinlock_t lock;
 	unsigned long base GUARDED_BY(&lock);
@@ -41,7 +48,6 @@ struct sbi_heap_control global_hpctrl;
 
 static bool alloc_nodes(struct sbi_heap_control *hpctrl) MUST_HOLD(&hpctrl->lock)
 {
-	size_t size = HEAP_NODE_BATCH_SIZE * sizeof(struct heap_node);
 	struct heap_node *n, *new = NULL;
 
 	/* alloc_with_align() requires at most two free nodes */
@@ -49,8 +55,8 @@ static bool alloc_nodes(struct sbi_heap_control *hpctrl) MUST_HOLD(&hpctrl->lock
 		return true;
 
 	sbi_list_for_each_entry_reverse(n, &hpctrl->free_space_list, head) {
-		if (n->size >= size) {
-			n->size -= size;
+		if (n->size >= HEAP_NODE_BATCH_TOTAL_SIZE) {
+			n->size -= HEAP_NODE_BATCH_TOTAL_SIZE;
 			if (!n->size) {
 				sbi_list_del(&n->head);
 				sbi_list_add_tail(&n->head, &hpctrl->free_node_list);
@@ -64,7 +70,7 @@ static bool alloc_nodes(struct sbi_heap_control *hpctrl) MUST_HOLD(&hpctrl->lock
 
 	for (size_t i = 0; i < HEAP_NODE_BATCH_SIZE; i++)
 		sbi_list_add_tail(&new[i].head, &hpctrl->free_node_list);
-	hpctrl->resv += size;
+	hpctrl->resv += HEAP_NODE_BATCH_TOTAL_SIZE;
 
 	return true;
 }
@@ -239,13 +245,20 @@ void sbi_heap_get_info(struct sbi_heap_control *hpctrl, struct sbi_heap_info *in
 int sbi_heap_init_new(struct sbi_heap_control *hpctrl, unsigned long base,
 		      unsigned long size) NO_THREAD_SAFETY_ANALYSIS
 {
+	unsigned long end, unaligned_size = size;
 	struct heap_node *n;
 
+	end = (base + size) & -HEAP_ALLOC_ALIGN;
+	base = BIT_ALIGN(base, HEAP_ALLOC_ALIGN);
+	size = end - base;
+	if (base > end || size <= HEAP_NODE_BATCH_TOTAL_SIZE)
+		return SBI_EINVAL;
+
 	/* Initialize heap control */
 	SPIN_LOCK_INIT(hpctrl->lock);
 	hpctrl->base = base;
-	hpctrl->size = size;
-	hpctrl->resv = 0;
+	hpctrl->size = unaligned_size;
+	hpctrl->resv = unaligned_size - size;
 	SBI_INIT_LIST_HEAD(&hpctrl->free_node_list);
 	SBI_INIT_LIST_HEAD(&hpctrl->free_space_list);
 	SBI_INIT_LIST_HEAD(&hpctrl->used_space_list);
@@ -263,10 +276,8 @@ int sbi_heap_init(struct sbi_scratch *scratch)
 {
 	/* Sanity checks on heap offset and size */
 	if (!scratch->fw_heap_size ||
-	    (scratch->fw_heap_size & (HEAP_BASE_ALIGN - 1)) ||
 	    (scratch->fw_heap_offset < scratch->fw_rw_offset) ||
-	    (scratch->fw_size < (scratch->fw_heap_offset + scratch->fw_heap_size)) ||
-	    (scratch->fw_heap_offset & (HEAP_BASE_ALIGN - 1)))
+	    (scratch->fw_size < (scratch->fw_heap_offset + scratch->fw_heap_size)))
 		return SBI_EINVAL;
 
 	return sbi_heap_init_new(&global_hpctrl,
diff --git a/platform/generic/platform.c b/platform/generic/platform.c
index 1df0280d..b190e029 100644
--- a/platform/generic/platform.c
+++ b/platform/generic/platform.c
@@ -10,7 +10,6 @@
 #include <libfdt.h>
 #include <platform_override.h>
 #include <sbi/riscv_asm.h>
-#include <sbi/sbi_bitops.h>
 #include <sbi/sbi_hartmask.h>
 #include <sbi/sbi_heap.h>
 #include <sbi/sbi_platform.h>
@@ -42,7 +41,7 @@ static u32 fw_platform_calculate_heap_size(u32 hart_count)
 	/* For TLB fifo */
 	heap_size += SBI_TLB_INFO_SIZE * (hart_count) * (hart_count);
 
-	return BIT_ALIGN(heap_size, HEAP_BASE_ALIGN);
+	return heap_size;
 }
 
 static u32 fw_platform_get_heap_size(const void *fdt, u32 hart_count)
@@ -61,7 +60,7 @@ static u32 fw_platform_get_heap_size(const void *fdt, u32 hart_count)
 
 	val = (fdt32_t *)fdt_getprop(fdt, config_offset, "heap-size", &len);
 	if (len > 0 && val)
-		return BIT_ALIGN(fdt32_to_cpu(*val), HEAP_BASE_ALIGN);
+		return fdt32_to_cpu(*val);
 
 default_config:
 	return fw_platform_calculate_heap_size(hart_count);
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
