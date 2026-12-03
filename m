Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B16606A322
	for <opensbi@archiver.kernel.org>; Thu,  3 Dec 2026 02:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jzPcrkTq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kIsDO4eR9iTx6sbNTTA/zgWgCbHsNfFw+8osEIsaJ60=; b=jzPcrkTq4UUpT/4gniaugM/edq
	a9ezaapqr/lDuDmkINTKvQgvokfrZucoKhY+OlWL7KbNECu6OnMBd4Jna8Z/l/9KtvQ76w880ztFf
	ixrbN23rt/kVRXIRu+5soxxyBhgyDu1seA0N8xV5/KDEBs42cDQqKpJyzPh9v6q0KBjuySXSinaRI
	943FJp7+bVkShES9UMuRTcoMghWiWbaUK9pf00qTknpdTx4/wmaZhYVQB5xcjKtSsfuTdQ+JyZ3Lr
	1TChCLpZzcAhu/lDHWiz2amF2LONs6drhDp6FmuEjEWoXoVaYI5wAihfF/eOHX3wEqhs+nzkDa2Y5
	qGVvGV5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwml-0000000DGaZ-2iZz;
	Thu, 03 Dec 2026 02:43:03 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwmf-0000000DGZP-1Sxy
	for opensbi@lists.infradead.org;
	Thu, 03 Dec 2026 02:43:02 +0000
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowABncZIn1xBrRPhEAg--.1135S2;
	Thu, 03 Dec 2026 10:42:49 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: opensbi@lists.infradead.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Anup Patel <anup@brainfault.org>
Subject: [PATCH v2] lib: utils: irqchip: handle IMSIC mask boundaries
Date: Thu,  3 Dec 2026 10:42:46 +0800
Message-ID: <20261203024246.30872-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowABncZIn1xBrRPhEAg--.1135S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKr43KrW3Gry7AFWrAw1fWFg_yoW7Zw4DpF
	45uF90krWjy34I9rsaka4kWa4Syw1kCry3GrWDJwn0k3y7X3W8Wr4j9rn5u348XrsrAry7
	AF4fZF45Way5ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyl14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxAIw28IcxkI7VAK
	I48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7
	xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xII
	jxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x02
	67AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfU5WlkUUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184257_830371_A7C1F8BE 
X-CRM114-Status: GOOD (  16.33  )
X-Spam-Score: -4.2 (----)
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

imsic_data_check() computes an address mask by shifting a one past the
top of the field, which is undefined when that shift equals the word
size. It also validates the group shift when no group field exists.

Form guest, hart and group masks with a checked sbi_make_field_mask()
helper. A zero-width field has an empty mask; non-empty fields must fit
in the word before GENMASK is used. Reuse the guest mask plus page
offset bits for the regset size alignment check. Exclude the page
offset from address comparisons as before; those comparisons identify
the fixed part of the address, not the alignment of each regset.

Fixes: 9f73669959dd ("lib: utils/irqchip: Add IMSIC library")
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Use the shared bitops helper, field-specific names and GENMASK as
suggested by Anup.
Previous version: https://lore.kernel.org/opensbi/20260827115534.49509-1-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and review.
This OpenSBI revision was not built.

 include/sbi/sbi_bitops.h  | 16 ++++++++++++
 lib/utils/irqchip/imsic.c | 62 ++++++++++++++++++++---------------------------
 2 files changed, 42 insertions(+), 36 deletions(-)

diff --git a/include/sbi/sbi_bitops.h b/include/sbi/sbi_bitops.h
index d7825e81ea05fb19a37a7493940a3ae32dbd121f..51978c846eb472a787bc17631b60ad838c286a75 100644
--- a/include/sbi/sbi_bitops.h
+++ b/include/sbi/sbi_bitops.h
@@ -10,6 +10,7 @@
 #ifndef __SBI_BITOPS_H__
 #define __SBI_BITOPS_H__
 
+#include <sbi/sbi_error.h>
 #include <sbi/sbi_types.h>
 
 #define BITS_PER_LONG		(8 * __SIZEOF_LONG__)
@@ -37,6 +38,21 @@
 
 #define GENMASK_ULL(h, l) \
 	(((~0ULL) - (1ULL << (l)) + 1) & (~0ULL >> (BITS_PER_LONG_LONG - 1 - (h))))
+
+/* Form a shifted field mask without shifting by the word size. */
+static inline int sbi_make_field_mask(u32 bits, u32 shift, unsigned long *mask)
+{
+	if (!bits) {
+		*mask = 0;
+		return 0;
+	}
+	if (shift >= BITS_PER_LONG || bits > BITS_PER_LONG - shift)
+		return SBI_EINVAL;
+
+	*mask = GENMASK(shift + bits - 1, shift);
+	return 0;
+}
+
 /**
  * sbi_ffs - find first (less-significant) set bit in a long word.
  * @word: The word to search
diff --git a/lib/utils/irqchip/imsic.c b/lib/utils/irqchip/imsic.c
index 41cfadeb982d9f04b01c623597d5b91fe392df09..e24d80b2f87fbd2825940536595d951a6cc550e0 100644
--- a/lib/utils/irqchip/imsic.c
+++ b/lib/utils/irqchip/imsic.c
@@ -11,6 +11,7 @@
 #include <sbi/riscv_asm.h>
 #include <sbi/riscv_io.h>
 #include <sbi/riscv_encoding.h>
+#include <sbi/sbi_bitops.h>
 #include <sbi/sbi_console.h>
 #include <sbi/sbi_csr_detect.h>
 #include <sbi/sbi_domain.h>
@@ -302,8 +303,10 @@ static int imsic_warm_irqchip_init(struct sbi_irqchip_device *dev)
 
 int imsic_data_check(struct imsic_data *imsic)
 {
-	u32 i, tmp;
-	unsigned long base_addr, addr, mask;
+	unsigned long guest_mask, hart_mask, group_mask;
+	unsigned long fixed_mask, base_addr, addr;
+	u32 i;
+	int rc;
 
 	/* Sanity checks */
 	if (!imsic ||
@@ -311,27 +314,24 @@ int imsic_data_check(struct imsic_data *imsic)
 	    (IMSIC_MAX_ID < imsic->num_ids))
 		return SBI_EINVAL;
 
-	tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
-	if (tmp < imsic->guest_index_bits)
-		return SBI_EINVAL;
-
-	tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT -
-	      imsic->guest_index_bits;
-	if (tmp < imsic->hart_index_bits)
-		return SBI_EINVAL;
-
-	tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT -
-	      imsic->guest_index_bits - imsic->hart_index_bits;
-	if (tmp < imsic->group_index_bits)
-		return SBI_EINVAL;
+	rc = sbi_make_field_mask(imsic->guest_index_bits, IMSIC_MMIO_PAGE_SHIFT,
+				 &guest_mask);
+	if (rc)
+		return rc;
+	rc = sbi_make_field_mask(imsic->hart_index_bits,
+				 IMSIC_MMIO_PAGE_SHIFT + imsic->guest_index_bits,
+				 &hart_mask);
+	if (rc)
+		return rc;
 
-	tmp = IMSIC_MMIO_PAGE_SHIFT + imsic->guest_index_bits +
-	      imsic->hart_index_bits;
-	if (imsic->group_index_shift < tmp)
-		return SBI_EINVAL;
-	tmp = imsic->group_index_bits + imsic->group_index_shift - 1;
-	if (tmp >= BITS_PER_LONG)
+	if (imsic->group_index_bits &&
+	    imsic->group_index_shift < IMSIC_MMIO_PAGE_SHIFT +
+				       imsic->guest_index_bits + imsic->hart_index_bits)
 		return SBI_EINVAL;
+	rc = sbi_make_field_mask(imsic->group_index_bits, imsic->group_index_shift,
+				 &group_mask);
+	if (rc)
+		return rc;
 
 	/*
 	 * Number of interrupt identities should be 1 less than
@@ -345,24 +345,14 @@ int imsic_data_check(struct imsic_data *imsic)
 		return SBI_EINVAL;
 
 	/* Match patter of each regset */
-	base_addr = imsic->regs[0].addr;
-	base_addr &= ~((1UL << (imsic->guest_index_bits +
-				 imsic->hart_index_bits +
-				 IMSIC_MMIO_PAGE_SHIFT)) - 1);
-	base_addr &= ~(((1UL << imsic->group_index_bits) - 1) <<
-			imsic->group_index_shift);
+	fixed_mask = ~(group_mask | hart_mask | guest_mask |
+		       (IMSIC_MMIO_PAGE_SZ - 1));
+	base_addr = imsic->regs[0].addr & fixed_mask;
 	for (i = 0; i < IMSIC_MAX_REGS && imsic->regs[i].size; i++) {
-		mask = (1UL << imsic->guest_index_bits) * IMSIC_MMIO_PAGE_SZ;
-		mask -= 1UL;
-		if (imsic->regs[i].size & mask)
+		if (imsic->regs[i].size & (guest_mask | (IMSIC_MMIO_PAGE_SZ - 1)))
 			return SBI_EINVAL;
 
-		addr = imsic->regs[i].addr;
-		addr &= ~((1UL << (imsic->guest_index_bits +
-					 imsic->hart_index_bits +
-					 IMSIC_MMIO_PAGE_SHIFT)) - 1);
-		addr &= ~(((1UL << imsic->group_index_bits) - 1) <<
-				imsic->group_index_shift);
+		addr = imsic->regs[i].addr & fixed_mask;
 		if (base_addr != addr)
 			return SBI_EINVAL;
 	}

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
