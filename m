Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E77606A32F
	for <opensbi@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JzQySOC2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=jMACagHY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LjCnWoFk2/P3nf9/lKICxFQSAqy6eDEE0zLNl2WyGcY=; b=JzQySOC2MiAOtWl6r4S9w3+5xL
	QnTuwUoELr7zMMmHY1Ir2dL1eatqhRbf1JktWg75vCHZiWC+bRZsvYRcg8JFji4TR6kQx1c4p8XbH
	lGWsP4T3RhbZAvu+VA58qkWUDJKBWGcz9wTTh7yu1D/w+ru+Hyd+w/yq0TvNO0lPWDnggwg7D9L0x
	3tIzkwurwuiBqTLRAorSJYfOx+l/A4hIwHsPjXbf4+UBqiCKyOuhY/knYipCoNOIVVreYldVqtOgG
	i8FQZFDt5FAxAJSRywJ2Tjd5jezQEfpNTk9vtOO/38WI+xIr3K5aZlklOGqxFSqlO4nf5VeVlFxSO
	QCAGhz8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4o-00000007p5e-37yK;
	Tue, 08 Dec 2026 00:29:02 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj4k-00000007p3h-1zPy
	for opensbi@lists.infradead.org;
	Tue, 08 Dec 2026 00:28:59 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-386c336eab8so463394eec.0
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 16:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796689738; x=1797294538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpdVrWM3TDBldsGNZzSN9EkvLHcg9DwParL4g9BBx2A=;
        b=jMACagHYPWHSyHFesKAPGD8pZakoIJBMPOG1ZN2+yvukiy5NZ0QQGWJgfW/WcztJZK
         cgwWbCXVTT+H7LwfxO6519OxOto4OBaZsZLm8BniD/Pk95XTeZUksE0Iqr67yTChCCCi
         8UOIdEbWho7WgD0Do8Mts8rbOyjbHBT1E3feS4XArJclIDvIr6J7r8iDso/TzmDqzB7J
         ADFoHfH7IY3wR63z8B10kr8WV6pnnrA6ST22V5KSXDVklGJgKISx/6hQswmzOvKBcqZH
         RXdMt/MtQFSyQJORvkyc0wnVHThZVVpG+3qDVLvKfSniwEuLnX/AUEfUvEymLPym6fHt
         Pgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689738; x=1797294538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpdVrWM3TDBldsGNZzSN9EkvLHcg9DwParL4g9BBx2A=;
        b=ENtveoO3GgUJyRkh9E9xYHEhkQkE6Z+vVQ5XcmB1qDNXQt1vYFO97eSjsW9n15id2D
         1www7gkh8S48I12n9XJDhMVqko/SiE5vHnQVdbLnFZedBJvYz5UknmH2sSAWaEr+I66a
         VsotpnWjosKn+8a+WqhKuWtBjhXiGvz6b7vgRn2RbFR+xIvCZFi/PDRXHI+Qm0VQ8CVJ
         MNxVvmThzLSYhttAPsFZWcgecznvG0hn9BmZZ7yIZjoM+9/mZrkpfm/vUN2msgfZTgw1
         Mmf2vGL/EBbSNnHYzH8m119LBfVm6aWLmDNTIEQcQ0AiyPaWsjNHcMMgPvoq5EP1heFJ
         PItQ==
X-Gm-Message-State: APuU4Z+adnOOM7uKAw+wMbGuF5hf/7NUXech1ZtMSQ2m4exTtgZy1abD
	P4hXiR0hXKABhRZR6y8tkk9sHgvgJKX+pmZWx4rctL3nLkComel1J2jZRjKzoRoti0pWF1ut1Qn
	rkjHGl/2ccpp6ldNjxFqtbjiPLiQeRdk9d1sEE7RHDTCRaBmhj+rggjifst9a5glo3GdQ59zali
	TTKbBIip47MNuwgYtpErufOmJBaV5ajdHAcotXfFB9XT+Ft7mLidiIW7I=
X-Gm-Gg: AZFdTZf5CgWg62ShW4dl5xtJWO3/f2APqPIRrli2XeCk+3nSPSCUmya4sSgxx/HQQFu
	R57/2vl4oIbugW4OzfcAUc/RE3HlaawLDntmRNB29LcCNDHfTvSWQQDqohnFw5VKMClfUzEbYHO
	Er/mtW7h5BjHG8rA2/tiTZ5MVSsygG1EgvVqgoDC8wjsdBip+eJFTC4uEvkxlJEOJ5pvlgzOFp+
	gkhb4yZaiPPhDHB/DzzLE0BPbU92BL+hPMlKyIRDzx6zYf5wCfqrBfdmAasMO4XCtkJ+V16Yb+l
	bWNBXLlfrGU+mBePTTTPU+4noxm/Kb/+19VBzGp57BUlhNI1D5DWkWPx9Yl6nJX6G31YjEWEueY
	1rVq3RErxeRremR23u5dZJSLJ+g82IHf0ZjvYhl6eD88qwE7oAMJTIoRtAqYNCu8NX3WIAArYV+
	RywCzyYBlULtRhKwt0Y99Obv0LY5qn9AYmzrJaAg+htx7snM9MjPYqx1oBhCch4q5SKG9lZ+xLM
	O5FaKb2ceLJbvYaPyo6GFCkJaAfCN7Ciy21idp2NmYJvsnmjsx+M7v5K4aQlA60mjPckeo9FTaE
	tIrtMivAQgKB9jOaVyHzjz4HHD7ePNRMxmexcHxrNoBgA7CO674=
X-Received: by 2002:a05:7300:c01a:10b0:386:b076:a940 with SMTP id 5a478bee46e88-389ac0d06e6mr1210459eec.26.1796689737421;
        Mon, 07 Dec 2026 16:28:57 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm53795680eec.21.2026.12.07.16.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:28:57 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 1/5] lib: sbi_heap: Read all information with the heap locked
Date: Mon,  7 Dec 2026 16:28:47 -0800
Message-ID: <20261208002855.4002960-2-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208002855.4002960-1-samuel.holland@sifive.com>
References: <20261208002855.4002960-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162858_516139_230406E9 
X-CRM114-Status: GOOD (  13.26  )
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

sbi_boot_print_general() is called after wake_coldboot_harts(), so it
runs in a multi-threaded context. Since hpctrl->resv can be modified by
alloc_nodes() during an allocation, both sbi_heap_used_space_from() and
sbi_heap_reserved_space_from() have a potential data race.

Since all of the information gathering functions are called together, we
can avoid additional locking overhead by returning all four metrics from
one function.

Fixes: 8dcd1448e71f ("lib: sbi_heap: Allocate list nodes dynamically")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_heap.h | 33 ++++++++++-----------------------
 lib/sbi/sbi_heap.c     | 26 ++++++++++----------------
 lib/sbi/sbi_init.c     | 10 ++++++----
 3 files changed, 26 insertions(+), 43 deletions(-)

diff --git a/include/sbi/sbi_heap.h b/include/sbi/sbi_heap.h
index a4b3f0c6..dd9ed514 100644
--- a/include/sbi/sbi_heap.h
+++ b/include/sbi/sbi_heap.h
@@ -15,6 +15,14 @@
 /* Opaque declaration of heap control struct */
 struct sbi_heap_control;
 
+/** A snapshot of information about a heap's size and usage */
+struct sbi_heap_info {
+	unsigned long size;
+	unsigned long resv;
+	unsigned long used;
+	unsigned long free;
+};
+
 /* Global heap control structure */
 extern struct sbi_heap_control global_hpctrl;
 
@@ -68,29 +76,8 @@ static inline void sbi_free(void *ptr)
 	return sbi_free_from(&global_hpctrl, ptr);
 }
 
-/** Amount (in bytes) of free space in the heap area */
-unsigned long sbi_heap_free_space_from(struct sbi_heap_control *hpctrl);
-
-static inline unsigned long sbi_heap_free_space(void)
-{
-	return sbi_heap_free_space_from(&global_hpctrl);
-}
-
-/** Amount (in bytes) of used space in the heap area */
-unsigned long sbi_heap_used_space_from(struct sbi_heap_control *hpctrl);
-
-static inline unsigned long sbi_heap_used_space(void)
-{
-	return sbi_heap_used_space_from(&global_hpctrl);
-}
-
-/** Amount (in bytes) of reserved space in the heap area */
-unsigned long sbi_heap_reserved_space_from(struct sbi_heap_control *hpctrl);
-
-static inline unsigned long sbi_heap_reserved_space(void)
-{
-	return sbi_heap_reserved_space_from(&global_hpctrl);
-}
+/** Get size and usage information for a given heap area */
+void sbi_heap_get_info(struct sbi_heap_control *hpctrl, struct sbi_heap_info *info);
 
 /** Initialize heap area */
 int sbi_heap_init(struct sbi_scratch *scratch);
diff --git a/lib/sbi/sbi_heap.c b/lib/sbi/sbi_heap.c
index cda124a4..da596ce4 100644
--- a/lib/sbi/sbi_heap.c
+++ b/lib/sbi/sbi_heap.c
@@ -217,29 +217,23 @@ void sbi_free_from(struct sbi_heap_control *hpctrl, void *ptr)
 	spin_unlock(&hpctrl->lock);
 }
 
-unsigned long sbi_heap_free_space_from(struct sbi_heap_control *hpctrl)
+void sbi_heap_get_info(struct sbi_heap_control *hpctrl, struct sbi_heap_info *info)
+	MUST_NOT_HOLD(&hpctrl->lock)
 {
+	unsigned long free = 0;
 	struct heap_node *n;
-	unsigned long ret = 0;
 
 	spin_lock(&hpctrl->lock);
-	sbi_list_for_each_entry(n, &hpctrl->free_space_list, head)
-		ret += n->size;
-	spin_unlock(&hpctrl->lock);
 
-	return ret;
-}
+	sbi_list_for_each_entry(n, &hpctrl->free_space_list, head)
+		free += n->size;
 
-unsigned long sbi_heap_used_space_from(struct sbi_heap_control *hpctrl)
-	NO_THREAD_SAFETY_ANALYSIS
-{
-	return hpctrl->size - hpctrl->resv - sbi_heap_free_space();
-}
+	info->size = hpctrl->size;
+	info->resv = hpctrl->resv;
+	info->used = hpctrl->size - hpctrl->resv - free;
+	info->free = free;
 
-unsigned long sbi_heap_reserved_space_from(struct sbi_heap_control *hpctrl)
-	NO_THREAD_SAFETY_ANALYSIS
-{
-	return hpctrl->resv;
+	spin_unlock(&hpctrl->lock);
 }
 
 int sbi_heap_init_new(struct sbi_heap_control *hpctrl, unsigned long base,
diff --git a/lib/sbi/sbi_init.c b/lib/sbi/sbi_init.c
index 16dd79d7..5281d3ca 100644
--- a/lib/sbi/sbi_init.c
+++ b/lib/sbi/sbi_init.c
@@ -81,6 +81,7 @@ static void sbi_boot_print_general(struct sbi_scratch *scratch)
 	const struct sbi_system_suspend_device *susp_dev;
 	const struct sbi_cppc_device *cppc_dev;
 	const struct sbi_platform *plat = sbi_platform_ptr(scratch);
+	struct sbi_heap_info heap_info;
 
 	if (scratch->options & SBI_SCRATCH_NO_BOOT_PRINTS)
 		return;
@@ -131,12 +132,13 @@ static void sbi_boot_print_general(struct sbi_scratch *scratch)
 	sbi_printf("Firmware RW Size            : %d KB\n",
 		   (u32)((scratch->fw_size - scratch->fw_rw_offset) / 1024));
 	sbi_printf("Firmware Heap Offset        : 0x%lx\n", scratch->fw_heap_offset);
+	sbi_heap_get_info(&global_hpctrl, &heap_info);
 	sbi_printf("Firmware Heap Size          : "
 		   "%d KB (total), %d KB (reserved), %d KB (used), %d KB (free)\n",
-		   (u32)(scratch->fw_heap_size / 1024),
-		   (u32)(sbi_heap_reserved_space() / 1024),
-		   (u32)(sbi_heap_used_space() / 1024),
-		   (u32)(sbi_heap_free_space() / 1024));
+		   (u32)(heap_info.size / 1024),
+		   (u32)(heap_info.resv / 1024),
+		   (u32)(heap_info.used / 1024),
+		   (u32)(heap_info.free / 1024));
 	sbi_printf("Firmware Scratch Size       : "
 		   "%d B (total), %d B (used), %d B (free)\n",
 		   SBI_SCRATCH_SIZE,
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
