Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6E1606A31A
	for <opensbi@archiver.kernel.org>; Sun, 20 Dec 2026 12:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08mHvMKd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=q7eEk1AC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gVLbNxRh24e98V4fYVPci5Bk4A9LZDrvrGvz/MI7MTU=; b=08mHvMKdrDRWEwxS/Dog4Gcz7E
	Gnq+Bb6Gz/Pct+WlXKe/TlMOWIi5NO4SAimeUKhptoxe/105jDCyjoGT/D+OF6N+l3pzXFNQscA0t
	YHaPKrxc7zpIQF844W8wPoCx6BSPtcGHdvlTNUaJDDxycYqR9OwsUIoZTxq95CiSQwIJkDQb25nmn
	+r+NepD/K1yXavRLzfVdzgToEvFkQ3wrnpDIuWQHVnuJQOxuyEQCLQ5nDE+jNxd2xERHxyB+L7Ney
	ybnka66VKxLhTHcduTnl/CKLKR0HC0+sgCD31Mp+OkzUhIOJPGzAQqTd9mgiTaz2bAOg53cW0LGPh
	u7mc1e9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGFf-00000006Brx-2qhB;
	Sun, 20 Dec 2026 12:42:59 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGFc-00000006Brf-39Kw
	for opensbi@lists.infradead.org;
	Sun, 20 Dec 2026 12:42:57 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23269965e9.0
        for <opensbi@lists.infradead.org>; Sun, 20 Dec 2026 04:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797770574; cv=none;
        d=google.com; s=arc-20260327;
        b=oq2pAvVCghrQjCos0m+XOXbvLlTXiuY6ylLmrPAFfWMurOnUi1K2uzVUKPV051cIF4
         T8V6lXwI7wUiyIt4xsppMw8VegYaVpmQg6uqQCrZe9sdlk81V3V79Ai+qu2gW3ltmhg0
         cMqoxE8s0K/3NUadLUV9OqO3TKXKVoaY4v3YOE/8SqqVYcklr1449lbabCivlA9kfvEz
         Sk1cAcn/ZwVXJEN/5KzjOcbxvtK5JXt+L+HtoVu22B2vpVlFpUQkN1xGGq3OV9jdF67l
         NDpxuwpG/1LYCp5XW8xFp/395VQMuAwQRDNxP1AA08GHF6KzMWE3WGTe4q1QFV4+0LOK
         cnEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uH1Pb5VBn26pCliJk9z83P2SCfg0WKRJs8dVqY2BQFY=;
        fh=j6rc51AWEQIduiFDFRDvYgYQBLVmfT3WvNe3z6zEMdM=;
        b=Jlpss+JlpD+jVTJrbXwoG/rAbgs0clwExKi+Tu1HDbhOMpxLPqTQjTeoBw7OXE+L7v
         5PDj5BYj1oHTZVDJVSHPTO+vMY4ZrQwsa6N4jTBv/NbbJo0pRio7Ul7d/XtzhQbbfwRv
         o4NuCM2WYCDsUwM3vWzWv20FfvLwqv1zd7fPfYPC/H24hp/sYX5spYb31Z3bQWWRvpmC
         Jvfn8duwRoORVZIQwtKTYmIJHS+X2lKE31/kVCulgJEqMcDGujZHa5pDo2idqU7UHwMj
         fxZX4cR2U+uT1c7aSWZ7NqhT7i0MGQkOxV0TYTaDK8BH5+Kpzj/h2MtumxFHj8AHkjFq
         7dwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797770574; x=1798375374; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH1Pb5VBn26pCliJk9z83P2SCfg0WKRJs8dVqY2BQFY=;
        b=q7eEk1AC+ahC8/DdWotecUPkmqM1iPOvlEuaJTLb8d65C5JeNvWnXNNFrZBXrccLy8
         wFvM/K4XHvf582gTNLk8Q9Q/ZM2QHFFJpWEISUY28G6b05PgkYgx/zNAoqJfSpYCBSG4
         ULD72ypdRTbEQKs8nW63adtypMP9u+Uz0QshtmxjmKUmNBhQQdHetLFb1/1dSrP7IB1C
         PZ7ELSBJOXX1//xpluQ2Re5G8cEQonbfoLY0w3ogEFbI3GIdN4mvCPwH63D2YrikNoeB
         J5rA4aWrKbxJ2tES50dQp8EaLVn+bxlV5ogrKtgivjBItgkPhMcYIpTCan/t+hJ+qOBj
         VjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770574; x=1798375374;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uH1Pb5VBn26pCliJk9z83P2SCfg0WKRJs8dVqY2BQFY=;
        b=S5vBPTg+ZidCAHYRGePF3mpxOBjzhdvCjT02eedZK/Su4BCEoP2Z58yoV6DyE+iotC
         6Ja5MWeRSM4j056+3t6EFrzsnE7eDHpWnu/2/2ZQl2Hbdy1B9uXoadeM+rbh4OGtf9Gq
         FvDnITMU0iZAmZW+RV1XxB0bs/WwfFLYqn/cjcE6KFGdbuRG6rPdO6JdsZKBrswI6Qcb
         S/vl9kyYn4CLT4aX/SIgjPFOBKEINC9uQ7W9oiXQa/cKFvSgYAvG4apaejLWPTNK5Wi8
         1E0xG0zq63Mf3ZSCyv82yNmBjMsDcAI0QaIweiokV4XBx23NBpIMvhnW4x5gvMq+7vez
         BAFg==
X-Gm-Message-State: AB4q+uFCaossmkRHJptpXEdUYVKQjxRKMOpX2mqb/YoxAvlpbfWCfclR
	o0heu2e2tCmqJHo5jX58IRSjJeudcUs8n2EFg9oBYMFxhmFZ7gvmPkKP85opbTlDwNAL5K1AlYi
	/N+UzrcRfO/8zl1cTeOr5brfZVIaLw13S96Y8ZO4MjF8EeFT9RldTogx/3g==
X-Gm-Gg: AZFdTZePTHFwRjTp0f95Gg4g23VhUtnkRuHvSPmlBqddeeMOTiyhuDOS3VxbuCdtd6K
	R7zfExdOskDFPXgOpRy5lB9FX8De49C/YD/Xvc/W00PSm7aOtoB0GxTNZeyk7ky7jT+HUBUs3g7
	yR8oDbUET69RMBHjQHGHE2NTdkCrWGI95IgR83rNLn4DsdogIukn2lMl3zYJaGZM5rjxTFnGFmo
	qtMXKNLsTiQ2Qqj2Xn8Zmbm2y3ySsKmwLHj72ll9JY2dcFlkdTieNTkICKSZzDG5dsiLzeRtyIx
	eY9PnOpRxPYDRzy71TgzxGpsq43/IxyVTD6fO1qr3Kphzvqq3dRKUWwKlGIuKR74cfPVAqzHEQo
	gPMk0bb8d89H7UQholkDGuCGVmLf42NgJwjRzD7fE7G6cnzdREkpT3wrG+2fzcx0NZppBK82Rvm
	uVah8sxjBeB5/oHCQiA1bWlhzTWljnGfUdMvtyZanrsHvuZlzestWdPDO3B6b4G3AjQNVcGqQAY
	g==
X-Received: by 2002:a05:600c:a00f:b0:4bc:2f60:29e4 with SMTP id
 5b1f17b1804b1-4bdb256913amr82269115e9.34.1797770574166; Sun, 20 Dec 2026
 04:42:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Anup Patel <anup@brainfault.org>
Date: Sun, 20 Dec 2026 18:12:42 +0530
X-Gm-Features: Aa3M54qLAP38KFGZmb7tP7c-pJHreOet06UEfBzkHvnHDxWOq0H7JkYtydSO8oI
Message-ID: <CAAhSdy37HirjrrrkgorDE=H=pfU5gV0Ra+OBSOAEwTeHkjVDWw@mail.gmail.com>
Subject: Upcoming OpenSBI v1.10 release
To: OpenSBI <opensbi@lists.infradead.org>
Cc: Atish Patra <atish.patra@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_044256_849081_CC9DA181 
X-CRM114-Status: UNSURE (   3.54  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

We are close to the OpenSBI v1.10 release. I plan to complete
this release by the end of Dec (30th or 31st Dec 2026).

This week and next week, I will be mostly merging fixes and few
of the in-flight patches.

I understand it is holiday season for a lot of people but I request
everyone to test the latest OpenSBI on their RISC-V platforms.

Best Regards,
Anup

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
