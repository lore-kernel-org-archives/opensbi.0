Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A37D606A31F
	for <opensbi@archiver.kernel.org>; Sun,  6 Dec 2026 20:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gi79DOs6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Y2CtnBo/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Upsjx7dr1cojm++wIUeuxIAQ9YNwP1zY2I5N/oUgEoM=; b=Gi79DOs6/lb/rpdijH7JEoF+vs
	jh6xSmhOt0PZ5LY8ipmJSy6qg4lwvU8YDTgoqPSTnVM5UneU1QQlqhAsxbT1lrVyyETKgCSihwX0E
	tEMGBlrwb+hX9m7cFCloOWbHyQ6tp9fS3xyPyIJ1OYU/sWJ0BzIUXzw3Ygi9mbhxfxmJTvcT1qN5L
	T2MaqcQqyimqK2qBtLviLdbEy36coID8Lrxzy5v8/jtH/cXcN97eP7qhFvViO+aPHsRuSqfHxeZHj
	4KdJ08K0EIhu4WOzSb0vq4HTjdXWnUSC55AFjdFLDwVHSa5ZgA3lwcvsLm2VfXcJ3mz4QJ27sqQn4
	FrbRy8pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIks-000000042BJ-3GLq;
	Sun, 06 Dec 2026 20:22:42 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaIkq-000000042Az-1N9I
	for opensbi@lists.infradead.org;
	Sun, 06 Dec 2026 20:22:41 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5924798eec.0
        for <opensbi@lists.infradead.org>; Sun, 06 Dec 2026 12:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796588559; x=1797193359; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxrLr36dHPuiZ+HIfyJZyTus0hJ+X+LT/jZwjYBYKEc=;
        b=Y2CtnBo/WGj6nnUvfv6/Tn6L1w2w2kuFDGALEceAqksaVt/BgUbJcgmZc+V4ELPk/D
         9oPl3m3TPCH9wKi7UWv004oc71+0h5J0pSjTJuPeJzIreK6E2cu3kVgdFiFZ34UxUrMS
         ynB2eQ/omhH+RM6WODLHrvw9LXLc+ZrrYGCrTpNDMIPt9Alx7+n2T5LLX0gUM1FZhU/P
         ihHHHbMuPFceQqoHx+xfQKbLG1fOmDhRpL5pat7wDBvZq92m73iFug27K8055xWf0sUc
         6HhrhQ/VjXBLitKE+NA8cyqXAWtxY7IPzO3kXK2OQ7+cvVGgK2cIZ6BYDkhqfA3yljhL
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588559; x=1797193359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxrLr36dHPuiZ+HIfyJZyTus0hJ+X+LT/jZwjYBYKEc=;
        b=SWJEXi/qOq47WCdLzmkwglJwmiISDp66TvYYNiqvkopzJ0kk3ambwfh2bGPDujYnQx
         hgLdn+aav41RLEImCXW/M1gnCzSKorDquqWA9IfVoU/c6Njjsf1csquRtrgUm+pKxZF1
         wt1H0yNoAEF44ICYLjLl6VLOHtqkMyssRPvcldG5sR3W8kEmKTiCjl5SHIxwyCsM7BSm
         AvtVigYhPLqM9HINM+ZqDbenyq7KSEqzDPE2TtkKSSzxVsEWpMNG2lofERGrLWUB+LMf
         wKn/fEL//hiI6c/loJyW2jKupml9JOE1v/dLseogfXAiK2RTOwWVUQ+6+an8ryfeLvHn
         bX/A==
X-Gm-Message-State: AB4q+uEC4eOlQXcCC/g2FZk3CrZEAEQF2zptgf+BoSXtYmuz0ud63iw+
	NdzjyvX2OwVYIPOPMoOKZCUspQqHsj/blQoaxYgG3FpzcL3uD0ummhfKZnSzCTbmM5ksihjD7MA
	KLvpE8u88ICd2hGB5sav856iXo7sF4gJwujBOZQ/XH29UBHthBzhdSlNBMVe2j6/N4CJrNdobmw
	PiCs5UXRAcz9ty9lhHbqwc6/Va2h/ok4+08pTH79WppVW/NIobGynTPHs=
X-Gm-Gg: AZFdTZfmu0gq/4mPQoLyLgDiNCmY4EXKQaNeCPE0g4G/pz9sFVaLQasb8//AD6EbekS
	LAhILuVQAjm1PIpVZAqEZjArqDDEUp7j5fkvRpRR41+kG1qWiLVNQw7caRueUulACD2EaYCxWVm
	JB98/1qEOTHC0vvThcL150ZaQ52BwB1OfbzT+3Cr1iIQBEwdrgQGT0tqAwMtKShDkuQ+6S0wCYz
	6as0EN7JN/+fBP4rp3ivzs59Bq4EUgjaxZ1bqXAepA4cE5BJq9I4TPjd/23wLdzacHMk491kkmI
	sgDPI4uk5sbgCHMwXtPqpZiVewKwgLWr1IgXO8NIU82+Q4zJI23KuUfgb8GDfFnPVujxZthRetK
	HukceC3/BhN3ASgwnYvXDcIzhD6Wd7XoazbplagjOjCaoCfnXU2R2anMv9mds6sFAze376FJZ17
	2Mts4aVRhp5TE7Fb42JdHehDChYF71FLz0ua5p4ll5XKgH/NE3HLxad1/Q6fSAL/bsYuetRyxVl
	RbBW3FkQRVpa3pNdgfHVmWJpYZ+GFTgdKI/Tv+vvrs1mM5sz3ZNNt7UQZsdsMTeD+2OhSXOxpqw
	UMkmeIUto15CRp/tu4CVbSum/JrBORpvuDmt5jsB6X+i6sGpoak=
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr8247705eec.37.1796588558589;
        Sun, 06 Dec 2026 12:22:38 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm49244235eec.7.2026.12.06.12.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:22:38 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] lib: sbi_console: Lock console_out_lock in sbi_putc()
Date: Sun,  6 Dec 2026 12:22:30 -0800
Message-ID: <20261206202237.3637455-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_122240_382217_38AEFDD7 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sbi_putc() was called from inside the printf code with the lock held,
but it is also exported and called from elsewhere in the firmware.
The lack of locking does not allow any data races with console_tbuf,
but it does allow the driver's console_puts/console_putc operations to
be called concurrently from multiple harts, which most drivers cannot
handle. Additionally, it alows console output to be interleaved, which
is undesireable for readability.

Fixes: e1e8f1813080 ("console: protect output with a spinlock")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/sbi/sbi_console.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/lib/sbi/sbi_console.c b/lib/sbi/sbi_console.c
index d760885e..bef33139 100644
--- a/lib/sbi/sbi_console.c
+++ b/lib/sbi/sbi_console.c
@@ -79,11 +79,18 @@ static void nputs_all(const char *str, unsigned long len)
 		p += nputs(&str[p], len - p);
 }
 
-void sbi_putc(char ch)
+static void putc_unlocked(char ch)
 {
 	nputs_all(&ch, 1);
 }
 
+void sbi_putc(char ch)
+{
+	spin_lock(&console_out_lock);
+	putc_unlocked(ch);
+	spin_unlock(&console_out_lock);
+}
+
 void sbi_puts(const char *str)
 {
 	unsigned long len = sbi_strlen(str);
@@ -147,7 +154,7 @@ typedef __builtin_va_list va_list;
 static void printc(char **out, u32 *out_len, char ch, int flags)
 {
 	if (!out) {
-		sbi_putc(ch);
+		putc_unlocked(ch);
 		return;
 	}
 
@@ -501,6 +508,6 @@ void sbi_console_set_device(const struct sbi_console_device *dev)
 
 	if (flush_early_fifo) {
 		while (!sbi_fifo_dequeue(&console_early_fifo, &ch))
-			sbi_putc(ch);
+			putc_unlocked(ch);
 	}
 }
-- 
2.56.1

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
branch: up/fix-console-lock

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
