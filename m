Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D52606A33A
	for <opensbi@archiver.kernel.org>; Sun, 29 Nov 2026 18:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VabIAYaU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMusMU2J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=X5Q6wXM4OW6mfqynnzphpxgsGBo87zGTatMb+n+XZeE=; b=VabIAYaUysYw+en87cLd1Rq7o7
	uD8lkDwVfDpgA4ppTukV1ixFlT3wesgsFZMy1ycXT8Ns95wv7/KVPV2y74ZtiyeQJhsI6bWMWSI0E
	uIh6DW3ylxuRGuoRV2leeJKzTZRV7mXYy+d/O6dYxDgK8vAwX2I3EsjEDOVtr3l2Y5smQKMjkdFTI
	my0BqVPbXi7r+4rPpTJGzkzecKAvm9FO7ptoEAarTvfg3V17gx3uMDDIf4z1hzsYkPjVU/zJdL+we
	h4aNOLiAahDJN4FCAr8w7c4Dps+07soU3raUkSyATapzbfJjpPeQM2jgNUrSNFXZ0xTXMipKDNYVG
	ROWRpYvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjIX-00000002Kqs-0L6J;
	Sun, 29 Nov 2026 18:06:49 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjIU-00000002KqW-13a5
	for opensbi@lists.infradead.org;
	Sun, 29 Nov 2026 18:06:48 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490d59c3edaso6557970f8f.1
        for <opensbi@lists.infradead.org>; Sun, 29 Nov 2026 10:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795975603; cv=none;
        d=google.com; s=arc-20260327;
        b=AzGK+SGYNWP3V9759d3o49uClFbO8Mck9nsN4zLeV3SZ7xag3U0UriKphcn1KC73S8
         0PcbRa9ePOcGCDjOJgeYu2VjHiY2cY6ObHg1hjdHo9XkCvP+apHTsDZvlEvIpfiI2BnB
         ff1y+v1KwUeubSWFkFAUGhN/ffvTSQobfEk5TJkGRtWg0InpoCLCCNRYjtFAwOka4AlG
         V3UUnVlbgUFa0CBgsxnO3tdJ7/mWPhf2QDHkMuvSi34uVmZtyJI5WWso/uhqQ6Oz9B6y
         I+BPmnG4nfdWZn/6VHUdagnMkho1kdT92gfykeYN9HXu/YbYKZtEyYdlujc5en3oCDZ1
         RTag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=q6PDR/sTCAp0YtDXRJjkopKs0s217LdeOYcywV3WQM8=;
        fh=EEk2bX6Y9vQuVyTi9ZfUqARWqQVcsG0LkLaTR4oQlVo=;
        b=InEJ1XnPngK+mm+lo8NIswYW1o5VYFNxgwYhV3TDkFi0xIkI4YfpNd8LwfbnkB4OR+
         jPMMq1cD8eLAeP3fvJeqrYOL6Fw1jJg9PgfiIFKUI39DNFaj5fxSL3u1qNZFvN4L0/GW
         LCmEyxGviFKd/olzIzn/kd/852ckIzCvFYpmV6SdvcS5wKhyjKX6MeoBAuOyXlN+PNKQ
         IIpb8uYo0AX4q6S8yo7NVN/R0uwP3kEPRTJ25SXU+W9J/o9NtEOVibESwR4mUWsIq7V5
         HlmyuM/3cFw8iLyjjW8SxqV0GCWmv9B3RNDNHOWoDYxfimsGaLucLYBYvIQeSQnsGTT/
         e7NQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975603; x=1796580403; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q6PDR/sTCAp0YtDXRJjkopKs0s217LdeOYcywV3WQM8=;
        b=TMusMU2JC1C0L8no3Zdh2lRi7oNp7qCObzLk2x/hqL/gXRM4mh2sblkAEVTIlVLcg5
         bsj2rGrXeccwe0h4Kroe9nRhj9YLSAxaTYj/FVhdXObmc2dcv101egBQXKWFxQV+GWpa
         yVDuBfcG+rHImd+0GCVnaMygGrhM8Gvczu4vq/cn3qwNvU0qgEVZHxdANpBy5Ni/JQpG
         dN7s3t3eIuc7bs/+oSit7hu/FNN1odcXcy/6ch96/zahPqJrGvmjPaxTHdl7otsLxWdr
         DOdYCl/s+wNfsQVCVng4oCw5N6+6cR4v3jkjsRlkhfe8sToxsHsarMUNYdvXB54rR7t5
         0Aew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975603; x=1796580403;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6PDR/sTCAp0YtDXRJjkopKs0s217LdeOYcywV3WQM8=;
        b=ik7eUrQto//sPKvlMRGG+mTPZqabOJtVUt54zERB0QrZXPqgYT6tsjBxrRw56kPt3n
         GRnWpqTkHj6onmWEL/HBUD8V/N1Jtk+vNlwarelINLRQBtbRZjb93O9Yz3MJO+5HtEC7
         TApmCZra5avjO2CIuepRkkyb54fEo0KJMviHvcAeLoZ5pNT58RbxwUcwBdYbc1XzwQeo
         OjOk1N8HJpBMEAZSTs6XKoL8JIr7W7G39l0Yy68RQ72e2NYF58k6/WiDb7lF+D+r1FgL
         nw7WrANFPwGGeDyljuUtcSrBLeoE6dwOrD2I44yneu2qPckMzAR7BFLhzjGeuLLGMsJd
         o69Q==
X-Gm-Message-State: APuU4Z+biPmDqz2cflVe8BhKFFCwUXCLuvRs9ehbomOin3BiUl4Ab3g9
	Em52hexmVgF4cr4PHJ6pmrz2e3cMOrEOWerKN6u07GHy4Kss6MEgiHuCA49h6BvWWAB4nGzRAXI
	oTx9jc1n1KXLgHz5+xcb+qB9OMzO17Fl8XQ==
X-Gm-Gg: AZFdTZdIXps/t/OIeBJ0QyhmHsNjyPeoWSbApe5j/4qad4l+9k2FJaUyHkl7nDcRVDP
	Pl5dVZVtkqjkcqsHLkLQtb2LEwgboW+FYz0fyoI66r6GxWsG/xtclSvMnxFZ+h0L8bor6brEUcv
	wmeNHZ8A8GcC4BVSJdJXpSGCsUOFRnaatipTrvBLlQZUjfwnF6FMulOmKqfaNd/FFVpeIy2EgB4
	pqNuTWHS2VtfoT84Qd88Kc7nyTfR2VQK082LRPny0+yUJzY3GUWvB6+JwPaalrxbXyiverIgouM
	lKkmH8EzVt4K/+moZtjcbwhzTAd0VWbHnjvKlRQ3v+PjcS4rJMD5TyfLTI5MjJpI9FV31EpcwGJ
	Eqi6GERJF4XwAhIvcgYPM2dw7h/Lxj+TdZXIuulYortVVf8P3AkAWApGg+zrFESXo0DOhcxPQE8
	Op3tDFhm4OlP8Jy2EqLQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6000:41d2:b0:4a7:5eea:fd1a with SMTP id
 ffacd0b85a97d-4abab4f5a9fmr61185743f8f.1.1795975602498; Sun, 29 Nov 2026
 10:06:42 -0800 (PST)
Received: from 808827137638 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 03:06:42 +0900
From: Surya <saisurya.musham11@gmail.com>
Date: Mon, 30 Nov 2026 03:06:42 +0900
X-Gm-Features: Aa3M54pR0GGU1btOOY1f50FtNMvtmx1jHuig39xNGej7XHwL1MY5YCq0iA2K-8A
Message-ID: <CALZNkXmnrL28p8SsTk=KXpc_GuFtAd+am=To8GbNO2H5MBJszg@mail.gmail.com>
Subject: [PATCH] lib: sbi: Check DBCN buffer access permission
To: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_100646_311175_F82B9E78 
X-CRM114-Status: UNSURE (   7.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug console write operation reads from the supervisor buffer,
whereas the debug console read operation writes to it.

Require only the access permission used by the requested operation.
This allows valid read-only buffers for console writes and write-only
buffers for console reads.

Signed-off-by: Surya <saisurya.musham11@gmail.com>
---
 lib/sbi/sbi_ecall_dbcn.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_ecall_dbcn.c b/lib/sbi/sbi_ecall_dbcn.c
index 76837737..7610b8ec 100644
--- a/lib/sbi/sbi_ecall_dbcn.c
+++ b/lib/sbi/sbi_ecall_dbcn.c
@@ -22,6 +22,7 @@ static int sbi_ecall_dbcn_handler(unsigned long
extid, unsigned long funcid,
 {
 	ulong smode = (csr_read(CSR_MSTATUS) & MSTATUS_MPP) >>
 			MSTATUS_MPP_SHIFT;
+	unsigned long access_flags;

 	switch (funcid) {
 	case SBI_EXT_DBCN_CONSOLE_WRITE:
@@ -42,9 +43,11 @@ static int sbi_ecall_dbcn_handler(unsigned long
extid, unsigned long funcid,
 		if (regs->a2)
 			return SBI_ERR_FAILED;

+		access_flags = (funcid == SBI_EXT_DBCN_CONSOLE_WRITE) ?
+				SBI_DOMAIN_READ : SBI_DOMAIN_WRITE;
 		if (!sbi_domain_check_addr_range(sbi_domain_thishart_ptr(),
-					regs->a1, regs->a0, smode,
-					SBI_DOMAIN_READ|SBI_DOMAIN_WRITE))
+				regs->a1, regs->a0, smode,
+				access_flags))
 			return SBI_ERR_INVALID_PARAM;
 		sbi_hart_protection_temp_map_range(regs->a1, regs->a0);
 		if (funcid == SBI_EXT_DBCN_CONSOLE_WRITE)
-- 
2.34.1

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
