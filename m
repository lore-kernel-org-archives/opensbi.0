Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD95606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 09:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N01hf0Qk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Subject:Message-ID:Date:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pUBRA7mejOUFARv1F2/3IZICiuq4j5Wi5PMSHh43+PA=; b=N01hf0QkCoDDwfSGS8xZbQbSzO
	Ly8evv1wuZwayOGkUVwbr8psSYqEDQE5JR1Y4YWe4LhFhqJ+VJ1SUT/cG7+9lNb/2X8FNYRVmVEhr
	/swZ+rJOLpO7Ao0wowu5eKQAqEiDf6H+3zvdxDvVUaFBQXw6EZfd0zDanDBw8vYE7ILJxL+Sc+pis
	kxU9qS/531p3I8L5LYbDdvXd6N+f9rZjiHqdijQVIF0PEzEckFRpYvgTKqt4KaFKRdo9RhGzFfvJC
	7sF0phPJAeT0XKZ/qz1XIT0W4F5OHKkoFLxllR3LwgJfW9PwYav2vk9kn9rw7Cc2a7kSWrSvozU61
	GarT4qfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTJJ-00000003hhY-3VMR;
	Tue, 29 Dec 2026 09:16:01 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTJE-00000003hhA-3lea
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 09:16:00 +0000
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowAB3ootHejNrlRgWAA--.719S3;
	Tue, 29 Dec 2026 17:15:51 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: opensbi@lists.infradead.org
Date: Tue, 29 Dec 2026 17:15:51 +0800
Message-ID: <179853575198.1308201.2594194505930214562@otcaix.iscas.ac.cn>
Subject: [PATCH] lib: sbi: Clear vstart before vector save/restore
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowAB3ootHejNrlRgWAA--.719S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJr48uw45Cr4fCr4kJF45trb_yoW8CF1fpw
	4DZ3Zxtw4UJr43Zw4rGa1xAFWFgF93Cr47Jrs5J3WF9Fy8CFyvyFnYqFyjqFy3Gr97Ar40
	v3y2vryfG39rZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
	wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
	14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE14v_GF
	Wl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r15MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUkIPSUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_011557_342008_FC7F1995 
X-CRM114-Status: UNSURE (   4.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Whole-register vector load and store instructions (vl8r.v / vs8r.v)
honor vstart per the RVV 1.0 specification (sections 3.7 and 7.9) and
skip bytes 0 .. vstart - 1 when vstart is non-zero.

In sbi_vector_save(), dst->vstart is saved before SAVE_VREG(0), but
vstart is left non-zero, so a domain entering M-mode mid-vector
instruction leaves the first vstart bytes of v0..v7 unwritten in
dst->vregs. In sbi_vector_restore(), RESTORE_VREG(0) executes before
vsetvl resets vstart, so calling sbi_vector_restore() with non-zero
vstart skips loading the first vstart bytes of v0..v7.

Clear vstart via csr_write(vstart, 0) immediately before SAVE_VREG(0)
in sbi_vector_save() and before RESTORE_VREG(0) in sbi_vector_restore().

Tested the save/restore sequences (repro.c, vstart=5) with GCC 14.2.0
and Clang 19.1.1 under QEMU 10.2.1 (VLEN 128, 256, 512, 1024 with
rvv_ta_all_1s=true, rvv_ma_all_1s=true) and QEMU 11.1.4:
- Before: save_corrupted_bytes=5, restore_corrupted_bytes=5
  (saved_v0[0..4]=55, restored_v0[0..4]=33), exit code 1.
- After: save_corrupted_bytes=0, restore_corrupted_bytes=0,
  restored_vstart=3 across all VLENs, exit code 0.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/lib/sbi/sbi_vector.c b/lib/sbi/sbi_vector.c
index 53c2e5a..255d320 100644
--- a/lib/sbi/sbi_vector.c
+++ b/lib/sbi/sbi_vector.c
@@ -37,6 +37,7 @@ void sbi_vector_save(struct sbi_vector_context *dst)
 	dst->vtype = csr_read(vtype);
 
 	/* Step 3: Save vector registers */
+	csr_write(vstart, 0);
 #define SAVE_VREG(i)							\
 	({								\
 	asm volatile(							\
@@ -70,6 +71,7 @@ void sbi_vector_restore(const struct sbi_vector_context *src)
 	vlenb = csr_read(CSR_VLENB);
 
 	/* Step 2: Restore vector registers */
+	csr_write(vstart, 0);
 #define RESTORE_VREG(i)							\
 	({								\
 	asm volatile(							\


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
