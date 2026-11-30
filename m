Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACBD606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IfOSmlxw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dwRsWP1f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=X0LUVB2T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kzgMnUZ33WZg4Ws6Va0aX5U3GjJkUMSxWVGLPXV1TqA=; b=IfOSmlxw/BLDEGodL0NLVRNZbw
	2aI+YSToJRSCdMSg+lRffCNIYiKkz9EKaXKl7sozlfD+W2hTSsSuS3G19tVtlfIEeA3YO6P3wJAnP
	7l38ACqwxPuO8JxQtv1I/e1zB6gRldmhEi8uqejLhEJZ1Mqkn+MTdSb7DsRifp/cLV6HExMUzQ20o
	yKb54uwbdLUtGmwdP80gOgfCyv/MVmTspq1yylCZEYEKgGTlppT0wqaHQUZOK0peEM/Cwgy0bJp7r
	2Ufq19h4UMhPSmRZ8m0nD/6/rWH8yQlUzkkgsDWtuKO5dTfGv6M3EdWjLzeHiLQ3fDbMu38FGESXU
	TDsqHTBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN9-000000044yN-1y1Z;
	Mon, 30 Nov 2026 10:12:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN6-000000044wP-30DN
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:12:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EkEFZnHpszvhXa0JdkEGG3kc5vIQMZHP1XQQ1SiKKoM=; b=dwRsWP1fzz/V+k7HidEAFUsusb
	2IsSbOTp1LgFADOlEPZOYtu5ajXIGEMdOXXxd6tPaYMR9y+icEXOCghGxJwSc6PjL8HLa9ZQ+I+ab
	QtVJnKvdAt+8BtnYk0iP+e7JMmVRA33167LruXq/A3TTggJOZYMhbOwJSv/fjMuMmbhREGKRFxf8d
	dPM4wHEpSeMM+ESACnLpsbsoM9Wo4Fx9ubfBpkVJnJs1QiBUurJ/yHxi+G1Qo3Or0THA4hBT51gvy
	QruX//9l8aaerBle8pSHkhkDsqK7X96yNIt04KTeJxbAuzKCeOMjpRjFEByAbvsfnEhjahBf8h7cA
	MsH/vKZA==;
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN2-00000009kqL-2xlr
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:31 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3ac9f49b984so5672066a91.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033545; x=1796638345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkEFZnHpszvhXa0JdkEGG3kc5vIQMZHP1XQQ1SiKKoM=;
        b=X0LUVB2THe7yixwzFYLMwVgVkrk7c92r6YFVpFzZ+r/2RGllJxb3HHr8tmnfgpqj/8
         zr2/oetuWFn/SPDO5ZR0UPOtNmKK+s864gOO8y84Ke+ZPWFx375C9QKNed+E/0ZXopVo
         e+3w8P4BGNrwAjjfdoAHhxXNZ0l20azWEzKEv6d9fOQOXD0Vew3cYGexFldBAv0GZMdc
         bEOQ6B6gNXhyUva51xRZ2m7Z8h9RRYnCiz+TJF2IeEgWc/QtWhgEXlwyh+cKIrNj+hws
         kP/mnEsjaFEV4BEX9OTUwAGthkxt28IrKxSS3/IES9CwgHU0mPQ7BJHq/r/N82D0LJ3L
         phpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033545; x=1796638345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkEFZnHpszvhXa0JdkEGG3kc5vIQMZHP1XQQ1SiKKoM=;
        b=HFtsujEoVPlX5akbd75QG47xGnvs49EtQTx6mQLMp27PgEaY6IBAwXh4KxRzB1lTbA
         qfa3FU5MUtKXcDy29lxBVjxIUk3asYISMttOZMBCZfFdUdwcBH05ir4gasguYTnQgH0u
         +tjC3ouKkFbL1sC/tR8AO/VMB+xD4b8Pr4k2mFTODCMN+dHazyUm9FH1Rym4HrvjRXjZ
         1ESLQtflvgMd8fiOBG3ZciCTqEnCZCEZHfm/l0POxBYDilM7Bt5Iea5TLlvAnceWzUJr
         5NDmn9aNJ84FZarNe7JF0cRC0CjfzWWQR0sCIzRGil7Ldp5z1RrMMnkV2ZrMvihDDKo6
         KYQw==
X-Gm-Message-State: APuU4Z8WpcbfbPDytaDsO9qWY8txiZLDDx/vr8s/LQIfm9EOOgcHZw2h
	kQHiGrPkTeMjsSiNlyxWV8Zgl7iRNJANkMM41jEb57ep81DLYjiHEZa+1HptapX8QMi/2fJEY6E
	hPq7sKFGuWaBDYsjMNlf+ynKSn6XmmasTNfiMtPF8ftbZwSFv1czsoBONQNMd2WybygqtvBYcOO
	f3zMJS5BpWG+6ke/INJu6e8mZu91+lOCbreWtTLqbKt3eVcRYozHRKlA==
X-Gm-Gg: AZFdTZdz4VqetAQNmsZ/fFZR++n8b4z3V4ngDPhGM/bh2mELmkBimrztS4yEGPznSnW
	DWYz4Hy5eQ+rmY7iY/CdU1yAwM+nb9AMF5X/i+N15hrfETmlbKYjXyuD/nZEINs/0YDhO8GpSh6
	PlIVYXTJDXPZ5jMp8PJHJb8oQDts8kL6HXF+cXBrgv3/CSOtsl00pfTCL6E6vdsw7vB3VYO9wF4
	isJkMaupmpIpOcO45NBQVBI5C1w8azgPQp4ie+8F2cJQycXX5GXSjtLWNppyXFht0pA5owBCnbB
	MBW8tYv4e332eDBEsFuYW9f8nvQw3JxkQa084Eg5HHsRXxQWM5tzN4FOLsu9qkVgOjAASIgbuYC
	bxlkZ98Tv9Sw+oe4/L0OXBP/eeWoEJnYsEH9fnrN/55WtPu0urNRrbZX7q6li/BtZVHPH48bkeY
	cEfD/9leUNcipkrCz1LvkKyXbSOjBlA/Z/gv6Ze6+mGzT4+1wbn7kWbygQq7/ZIgj7ptCS2ofjW
	25p+p94MBtfTD0ruspyrfu9MTBPfgR9z5dfVBZ2nySi8qHzJyUJBLhhY5mD3z1dwiM+yhLZRXQi
	Ic/xVDJZz5NK+8HR7TbWrXsPsbs=
X-Received: by 2002:a17:90b:39a7:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b41c8e0cf0mr21760086a91.12.1796033545379;
        Mon, 30 Nov 2026 02:12:25 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm63076395ad.54.2026.11.30.02.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:25 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 12/23] lib: sbi: dbcn: handle temporary buffer map and unmap errors
Date: Mon, 30 Nov 2026 18:11:36 +0800
Message-Id: <20261130101147.3270879-13-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101228_945638_2DA0BE40 
X-CRM114-Status: GOOD (  12.42  )
X-Spam-Score: -0.2 (/)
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

The console read and write calls access the S-mode buffer between
sbi_hart_protection_temp_map_range() and
sbi_hart_protection_temp_unmap_range() but ignore both return values.
With Smepmp the temporary mapping is verified and can fail, and M-mode
must not read or write the buffer without a valid mapping.

Return SBI_ERR_FAILED without accessing the buffer when the mapping
fails, and report a failed unmap instead of returning success.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_ecall_dbcn.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_ecall_dbcn.c b/lib/sbi/sbi_ecall_dbcn.c
index 76837737..6728e9b3 100644
--- a/lib/sbi/sbi_ecall_dbcn.c
+++ b/lib/sbi/sbi_ecall_dbcn.c
@@ -46,12 +46,14 @@ static int sbi_ecall_dbcn_handler(unsigned long extid, unsigned long funcid,
 					regs->a1, regs->a0, smode,
 					SBI_DOMAIN_READ|SBI_DOMAIN_WRITE))
 			return SBI_ERR_INVALID_PARAM;
-		sbi_hart_protection_temp_map_range(regs->a1, regs->a0);
+		if (sbi_hart_protection_temp_map_range(regs->a1, regs->a0))
+			return SBI_ERR_FAILED;
 		if (funcid == SBI_EXT_DBCN_CONSOLE_WRITE)
 			out->value = sbi_nputs((const char *)regs->a1, regs->a0);
 		else
 			out->value = sbi_ngets((char *)regs->a1, regs->a0);
-		sbi_hart_protection_temp_unmap_range(regs->a1, regs->a0);
+		if (sbi_hart_protection_temp_unmap_range(regs->a1, regs->a0))
+			return SBI_ERR_FAILED;
 		return 0;
 	case SBI_EXT_DBCN_CONSOLE_WRITE_BYTE:
 		sbi_putc(regs->a0);
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
