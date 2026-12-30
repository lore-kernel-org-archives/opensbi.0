Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F54606A31F
	for <opensbi@archiver.kernel.org>; Wed, 30 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t7iyZIrf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=OjKBkVbI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=re4XKzMqNuP3coMhhAGtGVLqcIY8j2aVaj9ftD2VLMQ=; b=t7iyZIrfvKQwFIbvSF5Kj5v8zl
	/K92XWkQ+pIA8eaNFYpNHW10DakycsI4fBgT2IFXPqkdolrwi8PnGVPtqpC1hg+E1zWW2AahxkByo
	A96mHH61kuML2m0tMIVWXXmFxXHzmsk3TonHVal/N65bh8kNYusEWIWYxdU9ilSAHQcEOGeMeWsYo
	jhmX1X6aQ43TbvQOF8hdC1zOt6TupceNLCNvGEFqH1kUvO9LriGe4FF6v0DNTID+IbHg2gV+3yL2P
	GSfexop+eXJHOZAUCjO6Qxzam7w/KH6VxCGYgVJ8zrXAkTaYTrSmJuV23/UEzwq1R1MWqqfuoM7Tm
	vrZAMz2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivr2-00000005ztO-1aYk;
	Wed, 30 Dec 2026 15:44:44 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivqz-00000005zso-4BTF
	for opensbi@lists.infradead.org;
	Wed, 30 Dec 2026 15:44:43 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so47063305e9.1
        for <opensbi@lists.infradead.org>; Wed, 30 Dec 2026 07:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798645480; cv=none;
        d=google.com; s=arc-20260327;
        b=Lmq3jhTYecSm5n/qjp9nDVZBxYzgQP4Y8DuIhJlsCjf2lEJIDWSB83hnQO1GCP/56Y
         Nz4wH6FoDgv93nb6lR8xV4VKdM8RQF5KG3F424fLiw9V8l5qRVOtK7MPtA+xrPiMkM8U
         Y5bcPKHtPjKMiYi8TVfZdbGUTutraJMx0rKJ0dYv4JWBA6ANSLZAvhmLe2tFZ/l8ERM8
         bsh6AAr9fOgWWQ69QoVbthcj9hbUFbjUDGPYDcI5DDZMyiPwRYEYDKFbyRL2x3LOWZmH
         8hyO/SvnoB97S8Y+wtTWIP5VcObzPbEp3HCAT5Ihp53mtVU7cOiWw9M0pUiD0dvljbsJ
         wRbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=MFJzqYRHnj3U48gOSQzFiZ2epFLtZ2NaGAwcUJ4BoeE=;
        fh=/vb2rB49pn2ac6sFgHCyKiLPHEyDQtXHFJGpH21uLRY=;
        b=MdVHqlhbg/O3d5YBpPQpvWKYghEPyQVXkEx8S4iQ0xYTsg1wC6FEvURTryFkNeesuh
         HV8Ekea2/JFWjQcaFe56FM5ZMbFbURaMt89/BJKtx7osOnlBlkQRjuae5Z08vfcbBNr1
         lvh1VkmC3DJlsOKIkusy56yDTDXdS8RRf30fnapxKUYbC/93xR/qnDJ7HUjNXUGdMOpX
         UH9Y5OjG1tAsHwd6uAxkEoML/K4A9UPUW2N05UDjL+e6w6xOf4R+V5KJkgjOzT1J4pq5
         TjqKBwUzPCxGT7IZrFYs/crfYgMwArZn3XY2s3tD0/BINPqc6sc0kJiPCCSIt8462W0P
         E+pg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798645480; x=1799250280; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MFJzqYRHnj3U48gOSQzFiZ2epFLtZ2NaGAwcUJ4BoeE=;
        b=OjKBkVbI/hiO9Xs8A/6p4rPAEGaWsWBQAd4+6x8qv9u1JFnhUbbGkyHmO6m5zWGUPf
         23kBi6onaoH94nPqOev4z7ysbLqBDKxQTlgLM3Dmb3NbOfk7hdqWbU4Ae0v5qlJSTh2P
         7omkGJYO+a2IwInHbkvAFH1jj5qKiyUWSJxArAkZqvTFM8/V1bKpTt0P4ANUncqeK/L4
         4SUDy5sp9wAswH6zfSWbLYRrr0hD4cvao7JrXt4Wly0ps3ZPyChGzw5e393EdkVH8Tuv
         utf8AAnrMhYDcIbfJ1EgV2ZUf8YpmyV7cHP9O2SGf3B1uG7Hzh+liJSiTdu5YtMWKvYI
         bMfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645480; x=1799250280;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFJzqYRHnj3U48gOSQzFiZ2epFLtZ2NaGAwcUJ4BoeE=;
        b=TEOncFRRELilz0lmytmOozulPdtTXMZL+vmlSCKgMJ+Vzh4m+3qTYSEBAaO6QyB0jF
         scor58ex+e5bkJ+BTrhQdu2lJXPmczAVCL8Ihh8I+8E33rlfPX/6qXi9IOrckLJgChr4
         gRbFquaaB29ywAjB2O7WdQe5WXIs+IQiWlvrYgo5jVOUmr5XNZYTep8kUMKWCmIhdJHy
         bdyxwA9SRjiAuuMbNqTRH2P0h6gBSIZG4qm5sU9oVi3784VcWGifPbXkIR0O/tL7cCon
         lQ2CqLWb1aSwx5Ppu3BYLQ4yGQrtFAs4fnLZy+gCUi/ebvbFOGxvsmZCIiiBwd9Q86u9
         m/8A==
X-Gm-Message-State: AB4q+uHc1U3W9Ve9D/JjU4O02MUi+c1JmdfqNJA4kEvuOnd5fUul2SeX
	P1/laMinqToDuualL+kXwiyT9PJIrNiW8V1b+hVT8WxUNYeSV1jOk+pLSi5QAs8CZEABj+D9aXL
	CuRz1brJS/NAJlesxjZxRHXAuxuJGKS4bq8eFFjX5ozw9Mvn8EYIDu8U=
X-Gm-Gg: AZFdTZd66HHnUP+7JgBqdMAR4JyLEaEY+pGehbIcrbCktv+IrYPVjsexpzrC9R2rDAa
	JveL2S2h1Tqm8McsPSMWIOoKjkoM8Xb0VQzm/qUfoEyUHctAgEek4kwCeDb2xe8mkZeBGCyHX1F
	21DbEIqJExkO3iTIFYcArOOAg8W7e0fl2S2LKQ1ldGFTngECa5xsc7MfaVT8WvR6ZnJlYetMhlt
	5f+d+bJOMIqJVe8v10TRKv5VpfAnf+YbOlpS7fU+NVmtVKAfDbWXvJYNcUenCx79A6PoiEQ56wF
	yosobUtYLjgs2asjRgFDT40L5eektathxaGLDdeuxfl2NRVhziLijrKaHgOYJyF3Lfa4HnI6IKY
	y/Y/2Es8eqzhphe8jWeWsR7SWAvqevC2NG0WinJ4rf12WWAbf2RvXZAv5jrNqgyz0DATm9pLLCk
	+o2OcYcRcHtF44cXqKa9AAMEoBxu2Y0XTcJH78qmo5AG2h2nuxACuVi1pJUHT0cIRQR0J5Runoe
	vxC
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id
 5b1f17b1804b1-4bdcf85b852mr420430745e9.2.1798645480104; Wed, 30 Dec 2026
 07:44:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Anup Patel <anup@brainfault.org>
Date: Wed, 30 Dec 2026 21:14:27 +0530
X-Gm-Features: Aa3M54q9JbOgTtaf14-9VcswMNaLtJLVZPe5i3Yi9LW1pRJZBeRpdN1-7KyrFq4
Message-ID: <CAAhSdy2peB1ygYRBmOyyrdhL3wBWSiQtfyAA33yz-pvYYF6U=g@mail.gmail.com>
Subject: OpenSBI v1.10 Released
To: OpenSBI <opensbi@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_074442_050547_CE90BC18 
X-CRM114-Status: UNSURE (   5.36  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

The OpenSBI v1.10 is now available on GitHub at:
https://github.com/riscv-software-src/opensbi/releases

This release includes the following changes:

General:
- Bound MPXY channel access to owning domain
- Extended hart protection abstraction to allow ID configuration
- Allowed platforms to override local TLB operations
- Introduced domain initialization order
- Added thread safety analysis support
- Added fixed 128-byte header for firmware binaries
- Added domain notifier infrastructure
- Added RISC-V Worlds ISA extension support
- Used cached CPU DT information for faster look-up and parsing
- Made HART to domain assignment atomic
- Extended domain switches to preserve hypervisor and VS state
- Added mailbox channel reference count
- Added support for growing heaps
- Upgraded LibFDT sources to v1.8.1 release

Platforms:
- Added Metanoia MT2824 platform support
- Added SpacemiT K3 platform support
- Added Anlogic DR1V90 platform support

Drivers:
- Added RPMI MPXY driver for logging service group (EXPERIMENTAL)
- Extended RISC-V IMSIC driver for M-mode MSI handling
- Extended RISC-V APLIC driver for M-mode wired interrupt handling
- Added MPXY RPMI domain bridge driver support
- Added Bouffalo Lab BL808 UART driver

In addition to the above, there are many minor fixes and improvements.
Many thanks to everyone who has contributed to this release.

Best Regards,
Anup Patel

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
