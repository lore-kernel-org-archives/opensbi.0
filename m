Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43877606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fqodBtYs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TRn/JPT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W73So1+2AE2jzOwB2PtKAeX8JpPtKraL9xGupmKnR34=; b=fqodBtYsDUTRDjrKe0SakgZS1v
	P2PUFQjDHj+7Flhh8SHxOmKaU7E0efZeuvI9i+VVKpOYGN9Vj+FZb+pOzTdSnneVR1uwyNl+grgye
	pXu55u9RHMXiYbklGbOWUBCYnulZLuI0cV3yR9rcD7tJaK6ZqF3jqbfhlvN6vgXJpiqM9SzAqL1nv
	o7BXbemzJiCxYdwbxVTGKAJx/Wgv0xLxzaIKrrXYQ7h+Ny/4SqOgDvnyjvfDm0tlKapmznlOmle5x
	9AlvJc/Oq/dwjus1ACWxKFbkBFv4zYFDo5QplBTllQ8aGo8CssjNoi/hyodYtQ1RZYCZu8hTOTdxh
	jJDP1dmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMg-000000044YO-2nxN;
	Mon, 30 Nov 2026 10:12:06 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMe-000000044Wy-2Zdw
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:05 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5331151b3a.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033524; x=1796638324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJohJ4Eb/tAf0gklceFNwrMR5iF6FF5vmKAIFGA5RaY=;
        b=TRn/JPT49p9zOF3gOSIj0se5aBbFbTwbVQZO5825fX/ruKx3/aL2N5/sRqtVMkhmao
         C6YxjRfD6Q90zYauRz+qA9V0zvLsRLkl6EAYpqwLC2vb8RC6+ZdZTLXvxSCRsD81ddta
         VjrnbE1yOJ/q2RyZHpZrS73UfEdCvJSutivGq0E9aVhll0Z+XwczoPBYB5n6hmkKbaYQ
         EVIsOcCDXQ0k+ala4CDOMXObymnNywz6S+i1mMhORZWas6EGuc0rITHp11wSuBU9hTLb
         f8UGSF9aFTrQwrl3rEH7pPsHoT78iHmEplfvhM6Jgjh+U++8Ico6O5w9iK5P1+xomlS0
         x7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033524; x=1796638324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TJohJ4Eb/tAf0gklceFNwrMR5iF6FF5vmKAIFGA5RaY=;
        b=ap80kaXKx1SkeILXfozf3EG0yz+RYiikNBB2ix7uU5iXvZ+8WnvZGugOZ8ODKu4yYH
         gFd3BLEtD8m5v7uoDZ3P7pO0WzQXVcfQSmyLtmSuUKmWKbDXiPUYVEErJSnb7w4v/aZi
         4fldweRhf/hbVBRUYuYgqd1mRlLFX3aGZd/cWlpILR6pKmbM9qxuNIHl+G+QhzPNCoy6
         k6jiGP0N6rsfR4TkT13n2W6LKEZArfaWyLRSA0GI3b1H/A6SHYslY99zBbdqWDUrtLux
         K/E50BZB1M1LJoqbIb9Sf1eVF8QblHGJfgdMzjJCHUr8iCxPplH8FvOacdxDL+MsGOXy
         YMqA==
X-Gm-Message-State: APuU4Z8u95umIzj9nZZ0g9o4ePpMmSbJcRWFz5wxsfM2xjBaq2JGcJjV
	1u7a5E0W1PlSmG2Fo3PiMPBwChLJnJr2ChEQCTmtXCS0/VmctFnV8lNv6RoQEccKBKV2v8E2clP
	VsGXQpWtVWKjVhhkbiD0c0Nk9D1oWvC9nlpdWtWMLpwTqQffhwLEv1kil1O+QbugoEwsPzfUyzt
	/hwqY1fDAIsTyHgChnITmGSMUK5IfxIptOwLn1faii/mbeGw0sTTC+Ww==
X-Gm-Gg: AZFdTZcr8+wsMqe1E5buUS1SpOEicdf4mx4S9Lvrm0Gt4STv5X9cdBy3R16LWMCCiu0
	K7/eTFaW9Foso1jJQjEX7vqhwpVZCNhRSxuep2JZawbC/+MC5+OkB/wvrzYZWPWmKfRBZkApofa
	I3S+WO65tpswB5H0zV0gLvyQYVDA70q6tZ7qHXM5UoNNflQehiVIuxbRkXQqeHAipQ3eCtu9/6O
	JTit/gMO8ZZjbReoWCpoj+iebzWDKULg/JfKGCPCMCz8xsgiIh0Fir7SgHZaipub14BOOvN8WSc
	nmb7owHyQxtOiWGrUXL4TlYbpShQphyWee/0s0eyOpYkhZo2CVf3Y81QqRho14S5O8cIfGZ9SL9
	TD0jItbn6bNEKG/AG5s/Z/buW0tiQ22uyPT3ytqxWbYWOFgQUy7EmjLfNlzsCBGr9gJX++tEdsS
	giOKvhT/oerL6gB6GQbdryBmGovh1MC/ua/r23CS6utXAc3+Mqq4Qj860YjMQsq2N7ox88gkrNj
	SGph7lteRcYEfP+qoga8joSwg/zJwfLg+3VDtbKsSBVOPRr2lLpyqE8M2A2xoXCgvatoO8ufRPK
	Y6hue3NOkrwWNrXWuUi8xiINtq4b89W+tj48iMGrUL0Gc3+K
X-Received: by 2002:a05:6a00:14c3:b0:87d:ee98:606 with SMTP id d2e1a72fcca58-8c87bfa8121mr33159636b3a.23.1796033523820;
        Mon, 30 Nov 2026 02:12:03 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm16932063b3a.21.2026.11.30.02.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:03 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 04/23] lib: sbi: hart_pmp: add sbi_hart_pmp_addr_mask()
Date: Mon, 30 Nov 2026 18:11:28 +0800
Message-Id: <20261130101147.3270879-5-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021204_703003_AF9F4EAC 
X-CRM114-Status: GOOD (  10.10  )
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

Add sbi_hart_pmp_addr_mask() to construct a mask from the
hart's implemented PMP address width. Callers can use it to
ignore unimplemented bits when comparing PMP state.

Return an all-ones mask when the reported width is zero or
at least BITS_PER_LONG, avoiding invalid shifts.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_hart_pmp.h |  1 +
 lib/sbi/sbi_hart_pmp.c     | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/include/sbi/sbi_hart_pmp.h b/include/sbi/sbi_hart_pmp.h
index d9151531..ae4320c9 100644
--- a/include/sbi/sbi_hart_pmp.h
+++ b/include/sbi/sbi_hart_pmp.h
@@ -27,6 +27,7 @@ struct sbi_scratch;
 unsigned int sbi_hart_pmp_count(struct sbi_scratch *scratch);
 unsigned int sbi_hart_pmp_log2gran(struct sbi_scratch *scratch);
 unsigned int sbi_hart_pmp_addrbits(struct sbi_scratch *scratch);
+unsigned long sbi_hart_pmp_addr_mask(struct sbi_scratch *scratch);
 bool sbi_hart_smepmp_is_fw_region(unsigned int pmp_idx);
 void sbi_hart_pmp_fence(void);
 int sbi_hart_pmp_init(struct sbi_scratch *scratch);
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 1a36621d..bda641c5 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -14,6 +14,7 @@
 #include <sbi/sbi_math.h>
 #include <sbi/sbi_platform.h>
 #include <sbi/sbi_pmp.h>
+#include <sbi/sbi_scratch.h>
 #include <sbi/sbi_tlb.h>
 #include <sbi/riscv_asm.h>
 
@@ -164,6 +165,16 @@ unsigned int sbi_hart_pmp_addrbits(struct sbi_scratch *scratch)
 	return hfeatures->pmp_addr_bits;
 }
 
+unsigned long sbi_hart_pmp_addr_mask(struct sbi_scratch *scratch)
+{
+	unsigned int bits = sbi_hart_pmp_addrbits(scratch);
+
+	if (!bits || bits >= BITS_PER_LONG)
+		return ~0UL;
+
+	return (1UL << bits) - 1;
+}
+
 bool sbi_hart_smepmp_is_fw_region(unsigned int pmp_idx)
 {
 	if (!fw_smepmp_ids_inited)
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
