Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD0606A32D
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+eX55G5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=JcG9BO54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1imrD2ZrRbWmjfowMBtEH3u2NvHXdS4lSWHe7p9oY8g=; b=2+eX55G5Xmng8tSnR9mEqwEIlH
	05PZGN/f3+f2Xrxcs+XXl2bhS60/nFbP+Er8ZUBszWfSHZ8MppN6Jsuv+R3XZOZLfNbdOKBdUsCV9
	eOHzSEtMYPktNulnL5zVqg/rle11EjndU3qlN9m1uf3ChK/5XHnCPFfgK30CsSBS30vzqT1DQRCPo
	ftGvRRKByjRZ3RczuOAk8wgP2Wvmij2OSlKbgrxIfunwA7ByXUuQiT+V6WXhxmsDoqiP4pPTwvoFb
	7AYQz+MgkMgFg0wvha6VJb2n69Uaz48a5EmAb+3KM3TToBld1hgi4UMqQhHjSQY7ugNOlEuq4qZ/K
	D0A4xfog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNX-000000045SJ-25yU;
	Mon, 30 Nov 2026 10:12:59 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNR-000000045IU-2dYc
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:57 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b600fae14dso3745429b3a.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033573; x=1796638373; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFj/JnzwuE0PzqKKKrwV4rAnGev6s0/p5eQEtZInp8A=;
        b=JcG9BO54xYR9MvqQOJ9fMhTrmSshlXhkgU6jvPb/ogC+MBpEziKF45v3gg6GImlsYt
         7yurvsASV08M8f4PFPpFoVtDYs1YQhYUrjvCoqj2Kxh0kgMfyXFcUSksLq/jV6EssUIl
         c6lnVM0XacTcnT3U7xgxiIzDNsPb/Q2ZWDb6yxUnsMy2tEboIQRUNGe/dr7drhKmVITW
         xKg3vcC2w4tXGZujlAn0JTQasaYROfiSXC6c3+KN8ZPee6v3km12gji67Y1aaJJy5Tbx
         6ztZFe/uE+heNaRZqUOcG6KlbI0U8T/oi6Mc5+yuo8Janu22baUIWNNGJtzkHjIy5j8g
         y+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033573; x=1796638373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFj/JnzwuE0PzqKKKrwV4rAnGev6s0/p5eQEtZInp8A=;
        b=OLAUz2MMLr3PH0MFIsx0fyqCuUr9fAjK9yxSKc/RhZMPJE2DQqVsg/R8Oyxuuduo8o
         DJUWZwgE/Fih2Z4zXFs7PpunuYuB8YqsjMaf/l0OIEpOedUMvuMa1TaEA4J0QVRl9kC0
         JX3f+RBIOZY1THVUk/7WY2uFI3+X2yJXodNc7zz3ziZePfKjIvqUx2rxkv7+jf+VxcQb
         J0WJFqGFdl5aqPZ6glDCiMNuacKGbIxuHjqZOe7PjE/yK83gLaXPXuWUn9X2jM4qpN4F
         npE9sOHsO7f4sCBJV/1K4Fla70JXHhEf5RN/Juu7YL6rRa82GgPexCYt+G+HfBzPFeuh
         eJTQ==
X-Gm-Message-State: APuU4Z/H5t+p2Pj4TmHvzkA3MomHVd+Q/rPDcX4573XT42JWaiE4drDk
	EjpwlLMBdu9UeTlSsr0sgB38n1qtZSeLjhs+07ttq1JftZ8J9kBOmN+37M0CO7FefacI928wsib
	pWTczWoUKf0cBdEx3soet9NX2ckhmsEes4Zq4HD0vuPlCTrYzPJAdmerNKlH8P2Y00zpDBVko7z
	/PY+GYqoWFhj/EzQyLY6WaFGMvZgevRZ3uoBaJroHc1G1Fzmf1abpA6Q==
X-Gm-Gg: AZFdTZewiSlMgwH3Voqx8wUNmjUlofr8k0+DQZ9KIm8sJD7TbOZ/L6pxuHuvSgxYNmX
	Q5gUKBENtMBT24OGXJ01FXHnzs8b/6Tm+DR6QcWKuwXNRtBBwG+3Dn50x+oyas7xqFtNAC0+GDJ
	Oy47GiKMsyjmb9tvS1lstYzQWVp888l3279GkAa69jmWdkhd+v3CeDrLt3BIafZZiWtob0WtZU3
	IGjHwHGt8jNYMFKySrTOEj7VFN1tysGQCX8hD9NeJhNdaOD56O1CfiehCTc4D4wTirO0INKEFus
	ZO6kh50YFDoZWb/N5vaO/JEtmiy5Md9PeNnExFN9f64nrHk7hPyQW3DOMGwTXKFSOY9TBWgdSnv
	y5kBjLvhRQVO+l8qAn7qYSRNqZPvPtjNa+C20qoWl1biZIl4lco28IQTY0ytHfBjRPXE94lLR/s
	MxdTgBO4Dct67Sz/k9UqCNog/xC+DqzNeq8tHgCi3ZwnEzXQxCg+LPThMDdTU+DN6PPq8IO/e5C
	+U1k9QidtHkuRgNFC3uIMaTWnhJ5gXwEplAG45Ab8VDjiNnLg4ezZ059IqN5C2se5mGhFpLxd42
	HpFqsHoP0YA0GHvgdv97Xbwp1kzY
X-Received: by 2002:a05:6a00:1896:b0:886:73c9:89d7 with SMTP id d2e1a72fcca58-8c87bcbdd63mr31082521b3a.11.1796033572669;
        Mon, 30 Nov 2026 02:12:52 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm17329789b3a.3.2026.11.30.02.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:52 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 22/23] platform: generic: sifive: dump static PMP entries at boot
Date: Mon, 30 Nov 2026 18:11:46 +0800
Message-Id: <20261130101147.3270879-23-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021253_834921_EAB1E0F0 
X-CRM114-Status: GOOD (  11.59  )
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

Print the static PMP entries after they are enforced on the cold boot
hart, one line per entry: PMP[n]: <lower>-<upper> L:<l> A:<a> R:<r>
W:<w> X:<x>. The values are decoded from the PMP CSRs read back with
sbi_hart_pmp_read(), not from the parsed region table, so the log shows
what hardware actually holds. A is the raw pmpcfg A field (0=OFF,
1=TOR, 2=NA4, 3=NAPOT). An OFF entry is the lower bound of the
following TOR entry and a TOR entry is the upper bound, so the missing
bound is shown as dots.

PMP[0]: 0x000000007f002000-.................. L:1 A:0 R:0 W:0 X:0
PMP[1]: ..................-0x000000007fe00000 L:1 A:1 R:0 W:0 X:0
PMP[2]: 0x000000007ff00000-0x0000000080000000 L:1 A:3 R:0 W:0 X:0
PMP[3]: 0x0000000480000000-.................. L:1 A:0 R:0 W:0 X:0
PMP[4]: ..................-0x0000008000000000 L:1 A:1 R:0 W:0 X:0

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 platform/generic/sifive/sifive_pmp.c | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/platform/generic/sifive/sifive_pmp.c b/platform/generic/sifive/sifive_pmp.c
index 2a4b08d2..58fe7006 100644
--- a/platform/generic/sifive/sifive_pmp.c
+++ b/platform/generic/sifive/sifive_pmp.c
@@ -213,6 +213,54 @@ static bool sifive_pmp_entry_matches(struct sbi_scratch *scratch,
 	return true;
 }
 
+/* Dump static PMP entries from their programmed CSRs. */
+static void sifive_pmp_dump(void)
+{
+	unsigned int i;
+	unsigned long prot, base, end, log2len;
+	const char *dots = (__riscv_xlen == 64) ?
+			   ".................." : "..........";
+
+	for (i = 0; i < unsafe_region_entries; i++) {
+		unsigned int l, a, r, w, x;
+		pmp_t pmp;
+
+		if (sbi_hart_pmp_read(&pmp, i)) {
+			sbi_printf("PMP[%u]: read failed\n", i);
+			continue;
+		}
+
+		l = !!(pmp.cfg & PMP_L);
+		a = (pmp.cfg & PMP_A) >> 3;
+		r = !!(pmp.cfg & PMP_R);
+		w = !!(pmp.cfg & PMP_W);
+		x = !!(pmp.cfg & PMP_X);
+
+		switch (pmp.cfg & PMP_A) {
+		case PMP_A_TOR:
+			end = pmp.addr << PMP_SHIFT;
+			sbi_printf("PMP[%u]: %s-0x%" PRILX
+				   " L:%u A:%u R:%u W:%u X:%u\n",
+				   i, dots, end, l, a, r, w, x);
+			break;
+		case PMP_A_NA4:
+		case PMP_A_NAPOT:
+			sbi_pmp_decode(&pmp, &prot, &base, &log2len);
+			end = base + (1UL << log2len);
+			sbi_printf("PMP[%u]: 0x%" PRILX "-0x%" PRILX
+				   " L:%u A:%u R:%u W:%u X:%u\n",
+				   i, base, end, l, a, r, w, x);
+			break;
+		default:
+			end = pmp.addr << PMP_SHIFT;
+			sbi_printf("PMP[%u]: 0x%" PRILX "-%s"
+				   " L:%u A:%u R:%u W:%u X:%u\n",
+				   i, end, dots, l, a, r, w, x);
+			break;
+		}
+	}
+}
+
 /*
  * Check that every region can be encoded for this hart and that no
  * locked PMP entry conflicts with it. Read-only: no CSR is written.
@@ -463,6 +511,7 @@ int sifive_pmp_init(bool cold_boot)
 		sbi_printf("SiFive static PMP : %u PMP entries locked at "
 			   "PMP[0..%u]\n",
 			   unsafe_region_entries, unsafe_region_entries - 1);
+		sifive_pmp_dump();
 	}
 
 	return 0;
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
