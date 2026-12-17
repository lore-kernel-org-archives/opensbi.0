Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD696606A31D
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TccIz7/K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxYXnYzm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4pFox6doqzAS7+EJEwy0FqyOJGlsTrrdjUPjJdmuie4=; b=TccIz7/KnyYvuLMU9DRdr4bX4T
	fZ2NQZQILUavtDhmnJbfLokA6nfAOvVCCS8oE2GKe/5KZ93o/HsYuICp2AzZvAaWysBCoBmcqcOdi
	GkvRZV1RSvvEsOKhmyi62awY5dKAHPM6e2FJ/o28j5O6O77BGRTn7T+E+jsZKVKSzQ9LABE1o0q01
	99Lhgspm64r1oQSbZd/tgh6i1aHAHpOyqvgQYEyq2hTk148zXEqN7AKKudbiEvb0+APxmWUG6XOYH
	z7XtciMU2RycYiFGixmVm6P9XJd9hfQnEE0oXKHpXan9c/yf7pTBCQoDN6Efh9cGMPSbqvch2q/rF
	j2OUd6yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Y7-0000000GOp5-1uQA;
	Thu, 17 Dec 2026 10:17:23 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Y2-0000000GOno-1mLh
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 10:17:20 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8b2382bf051so275568b3a.3
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 02:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502637; x=1798107437; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdxNu11QAigqfIsQUxrNVEc6PBNm1OYgMNeu6MOgcsk=;
        b=kxYXnYzmpN0qZTZvye0q5vQotFJV7sdS0p19wX0XP/2RE9nn0tsPLn8hVaY3y9BdEu
         vbN+S2Nieb3jBZBM/o2uITxHKsZzxUTPgMdnkNu8ZUULKwBUMMNfm07j0JMXhQHJcBTQ
         jft3rqSylDbia4SVAPmi321MrikTp0cl5c5PdmMxWCmvHCjd7e/+kP9/gtIq50RKCG4v
         bqUb7o6HKUy6TLAlqe8pL2djXTlZKzjX7iJ1e+az+vZAiR3IID1147xxRW8K85Npow9C
         nJ+vs2EcjOJwWm3nMthBEQsEIXuZMxKKOyL1CVkvBCnRgMLR8Cs6wA1Rr0mCf7Lhn44M
         VGQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502637; x=1798107437;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdxNu11QAigqfIsQUxrNVEc6PBNm1OYgMNeu6MOgcsk=;
        b=OizWxVHhOHWg9G1ZhnTF+Kbfy9pm2fNvDDjvB83O6Y3iNzk+0NU9Ew2xkRHDgVnyA0
         d8RydIXIAxYhuHwaYLrDE/JLbraI4gx6kI8wEwtfSZL7abl3erxCXXvQtnVclzt2GVHd
         2dNrNSOmrrzWqwUif1Iez6KNG6mqSGML8Y/LutQt8gSaGSDvQX9DGM//X5MjEuB+M3As
         OcBkk2ovWGclSF1ebwedqWapyOrqi0e4xDncieNqewqL5gRnxTQf44/19sEK5N5oeJi9
         yU1y0KQv6fsyOTeh+Oz0/ag9KyzzNbexh+ijHCSQ+Ae3vqBz4B/JzGc46xRXWgZk+1RJ
         OOcA==
X-Gm-Message-State: AB4q+uGPwQYphxB+zgpOWbW4X8TCL3tuXUwXyvs/pUUFvIgL1yq2T5tP
	SLeVuXcDrixcR39ujRzXF9Q36oxUmiHacLZ5FjAkFrJqmjD6ha9eCo8Unp9HmI3/n98=
X-Gm-Gg: AZFdTZdzhFc3hSY6p28q1rfNHlqBNR4uEzv34TqlmiaQD7jcRrhWkNtc+kgKu4z8FVf
	wZJDEug+wOPJZE0Y6jbE/TQ3EMX4nsjmdVPcPPdHFngzx0N5NRFI0ZyHqUXHRUvxeK5p1jDdYzz
	XHbNws1Q0P9eMXJ1VH7Ifn2xT3M3f2ZyqN8Rn6NPITcMhVcUJQKBqPuDOWReW/ysnBLDFTdfv7F
	EmRIKimYpu/4Nq0jeMXNR+aHe/GUYctLcUaFsCKzWnplLTLGqch5I9L59erDJKuogEd2fAZWrVl
	mvz6Q5EEKWShL8qTN+v8bSV+XBYPpIjdZnCRQHoGLQY+slZhMuBRXMgWV7nAfbOfvCuA+d1f4ay
	kRXNMNexnIC1e6camsx/YKUoO9pKRX+OPyptS6dQJ/MQyGKxTzt9NwW99xuK1+EDw4qWIrs//p7
	w0t+wVd9gNckltJVWbWs9Uq3mamDYFHpelU1PGKng5vjpgRgkCnx5cmwohSrE9+84qnovG26vQC
	Dc5wESOmiC0met0A+dRxFcKy/CvSgHR4mG/VutVKA4sC9o9C+4tgN/X4QZwMIT5M1XEPeNP/9EY
	6wosaMluzazliNIUsEIoP2GjVOetOGpdYiyOibkldYq6poNmTuzvVxfVgQ==
X-Received: by 2002:a05:6a00:2e06:b0:8a0:1dab:fd50 with SMTP id d2e1a72fcca58-8f21062ef55mr1109850b3a.20.1797502637016;
        Thu, 17 Dec 2026 02:17:17 -0800 (PST)
Received: from alice-synthesis ([42.247.58.44])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm8004605b3a.28.2026.12.17.02.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:16 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
Subject: Re: [PATCH] lib: utils/mpxy: Fix RPMI bridge source driver matching
Date: Thu, 17 Dec 2026 18:17:00 +0800
Message-ID: <20261217101703.9424-1-liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAAVgOkJradO7Dd0sMn0OZDKDRNn_y1mc5sp-pKhDRmLGsuz-Tg@mail.gmail.com>
References: <20261215005833.33421-1-liuruibb0811@gmail.com> <CAAVgOkJR3yYRN_Bqo2jaQAAATQBEQxBbQL3YHY6nUaDV56abUQ@mail.gmail.com> <20261216100414.170208-1-liuruibb0811@gmail.com> <CAAVgOkJradO7Dd0sMn0OZDKDRNn_y1mc5sp-pKhDRmLGsuz-Tg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_021718_463548_B61E1167 
X-CRM114-Status: UNSURE (   7.50  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oza,

Thanks for sharing your DT configuration.

I retested OpenSBI master (426a7e2c9ae2) with the generic defconfig.
Both bridge options were enabled, and the MM source driver was in
the generated array.

I used your bridge node on QEMU sifive_u with two bare-metal S-mode
applications sharing hart 1. Both successfully set up MPXY shared
memory. On both RV32 and RV64, GET_CHANNEL_IDS(0) returned channel 2
in the destination domain and no channels in the source domain.

I changed only the MM driver to use struct sbi_rpmi_bridge_src and
its two-argument probe, leaving the bridge and its carray unchanged.
The source domain then saw channel 1, and two consecutive MM
COMMUNICATE requests succeeded on both architectures.

Would you be open to this smaller change for the next revision of
my patch?

Regards,
Rui

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
