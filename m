Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B7E606A322
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c69oxGAd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=SVWYNM+u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hc/+H2NTJTwZ687haG6OEYpLjfb7diAo/VuW4RiYt2I=; b=c69oxGAdIJey77T9r/l1TKv4sX
	ZjLSWXiY/445jecxUuxEpX7lSBaVFvUWTU0G8GK9WDxmYBnOLCqQ0gP2iSnyY5YjDOt3lmPlRSSOL
	cAcJMi46+bsGcaykIl6NR2lEsvnlu65uwgODVwK8J+oiu77mX/2C+F9o+isgTLsO6Wi8EuAYksr0U
	QIrbu3AQJlRQF1goiimfKWQCtwALUGrX1LFwsS5OOmxS/+4sBFgwn20Mn+PSZg/OKJ58K7Gqz1wHL
	h0HsAqPYYn745UOj4IXxZqIYdyKX6mmmtVh6BQxl7D684DzGOlElx9hPNLRQVEobWFOhOk7D56mTf
	zLjhKPgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLF8-0000000GfDS-0Pvj;
	Fri, 04 Dec 2026 04:49:58 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLF3-0000000GfCu-01jG
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:49:57 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b0dba37a7fso2279957b3.0
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:49:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796359791; cv=none;
        d=google.com; s=arc-20260327;
        b=eKupiZWHtG6Bu1jvBPJkWkGguL9bn1cJTgevoXMl5WFJB1lr1CFFGk+5GRGMDBAEig
         A6IxSvc76Y3w8QI8yrxl3Gpii/o2Jp2ssJqUG/tB3iazOuGjJOBtmJQSpAugxZ72vCqp
         7/vmRFCRJyNaI1Czonunw+zKfsOz6IhlPRxjBfGEulyO9yL8aGYM6sB+T2T/iwiDJpAE
         HSo0w8KE7zS9+XTqI+B5bXZGFmyzmh7/aF1uMZfxJXm3/NZEE9uvUpU85yOxhjJzfFRQ
         ax40esawYnSsRz7z4OcFptQ39Fzl1v9mCN5Toth5Oyny6tXhwkiIlCkEWPWIaH5kTkmq
         9jAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S41WKMD916vIqx6T83mPhqHemPU8p8qW4S5QiMk7KPE=;
        fh=80B4HLBq6YxGKlENmOuo4mGviHqEpy70fCUy6+y/VZM=;
        b=qygIOFKE9T0EPeISXPzM2BlH9c9TqAsDGzLSNUAp7RkaqGk0CxofHXMOQQ3plCPJkZ
         jABcnYyLBkQ4DbuDr3lpMmZ9t5l9DpaXMzqioYWUrxX2nWC1weFO0FxpyXlWrAtJTGxf
         MxPKg+MBX8lwP6QdDcn+KanuOAbjid3xCkIju7QmuD+fQIJ/eb9ztSblxqf88U23NieX
         yEJKHXrFVc2yPpBiFQl6/fp3R0J9hqdwUgkaKygX8lq5OSlDhnI2mzKqn5weFO3LiY2S
         OBVmlfrr+80E4a3AfoYc8K/a7P7I1imBydlfx+xUtt5bIKwyZPf5EM+PW8jzTbvibzVo
         Td2A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=summations.net; s=google; t=1796359791; x=1796964591; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S41WKMD916vIqx6T83mPhqHemPU8p8qW4S5QiMk7KPE=;
        b=SVWYNM+u35ZxD4shY9wFsS+Vf0lm83aA9cNPo05qDlwrMBcJtGY+M/OvzcQQV2gPZa
         NqCPzRohzYexyu38sy18ywTkQs5jNsASaPEC7QadOWjj3h+m9SfMpdYIXIZPYd/q0tkv
         oVPx3tXH05CLG8NLrEsTMER0hWU2Ekf4GHfV8UPGds2buF/i78akV7CyGA1C964K5mY+
         dHZFlgNbgvTnNmYPNmB9ac/cqAsa9c14ZlanFpPvt0jti8S3lXo2ztGgb8nnCJM//NRs
         hu+wVOgBVERWlmHOLkga0zvIpZctx8nHVu2QlOSgJwoX/7ijdo0zjufPVIpqLbb16Kzr
         KQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359791; x=1796964591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S41WKMD916vIqx6T83mPhqHemPU8p8qW4S5QiMk7KPE=;
        b=gpY2nS2zi7z6KKxkYcfXf+S2kNCETnh67lRgfJuDcfgi2B54zgr14yatEjpPWj5rGU
         7M+gkueIJOxlxfg5+QJi+QZKVkWsixRrvgQrwkVQaaSjihGm4EIxAtAlxC5+3+wsOsW8
         Ri+0fOQzPpo+Ofk7mc8GYcax2ZBiRizQkqMSulxfvkFfYptTy7zU3RtqJHhBMtreffU7
         fRIAufnjIMfEeLzu/Mlll/EH/Rw3ahtEahbYQZr2VR5dthKCfZ2MwMzkYu+BxYJ6Hn4D
         P3FEfLzhiipsaand90fU9DcU4o3fBAMyHu6tkBz5IXNRqFjzKGUxbYNOVjczOGp7SjH7
         i17w==
X-Forwarded-Encrypted: i=1; AL+hErFh3kYsYNT7Pdlwa7nel0cF6Gp2xDr7orWGiiff2pd78y23bXncDRi+idIWdjt/EcueyeizQM0g@lists.infradead.org
X-Gm-Message-State: APuU4Z8D73SmFjL74LOmi1xZ1eG9k45101L4a3ajrL3cCI4GJaR+7wLn
	WkLX2nvKuPs2vQ0wtXwf0C3GVzCk646zi7Z7DDNr06mmWB911ZTW7KFy9O0SHDo2tUdq2GpuYIq
	6WjKCNUzd4fpMCrXEfAACQ6i1ewq+ZUvM71b0dmRB+14=
X-Gm-Gg: AZFdTZfdRe2vCxl61KRZYiHhdZFRjjHGCO20DLqzX+eerDHQ9qUwAaysou5VHMiwQSS
	lXJjxv8Unzd3bR53kOSOK9W95ZFOPe0uS07mO7uwqVNxpgEW7/RNWpnqrPEG8WbKsgKFtMGO5Iy
	C+EMXQ/MPHdHwsO4vPe7TxHSArmaMrU/eXUQ58BAX3Gfd9bW6IiyInYPmD7+4ou5Xx7qzrJF46l
	mDZTl9IIAl6ebQYGgrAGm5VKY3i02oADpV9Bfj9DUfyOvDAYMLzc1IIA7Et9073kKXR1Ii77l+f
	45iuot629O1ByVUfwereSrmvklzUTSMtieKN53/OrzxFZmp/rNzrmtdL+6zPFWAUPeBRnhX3af8
	lt+2zsZ43714n+Q1oAjrs/5zQMZ2Y53bsCfqNKAJDOiZaySImkF1Iv4OzppekxZ6bNRw7k7Txyb
	tmbRnhet9m0Fk2ujFAUqiQFpGqNA==
X-Received: by 2002:a05:690e:144e:b0:67c:608:b373 with SMTP id
 956f58d0204a3-67f724a9627mr412832d50.99.1796359791345; Thu, 03 Dec 2026
 20:49:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125030930.3743680-1-liutong@iscas.ac.cn> <aw46zcDMQvRJouZR@hu-himchau-blr.qualcomm.com>
 <20261204011116.1667950-1-liutong@iscas.ac.cn>
In-Reply-To: <20261204011116.1667950-1-liutong@iscas.ac.cn>
From: Rahul Pathak <rahul@summations.net>
Date: Fri, 4 Dec 2026 10:19:40 +0530
X-Gm-Features: Aa3M54puP36CwfSiwjSwa5AgkYDgRenWSdeXiMo3RzXOk_pYxXWqwznERavBA2I
Message-ID: <CABdD5xneoioCdzWpmW91AvYqn9rPaRcojNiighMxo4x8wA2F3w@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: dbtr: validate trigger configuration before
 writing CSR
To: liutong <liutong@iscas.ac.cn>
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, opensbi@lists.infradead.org, 
	Anup Patel <apatel@ventanamicro.com>, Nicholas Piggin <npiggin@gmail.com>, 
	Heinrich Schuchardt <xypron.glpk@gmx.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_204953_129248_B9199E64 
X-CRM114-Status: GOOD (  11.95  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG9udCB1c2UgdGhlIHNhbWUgdGhyZWFkIGZvciBuZXcgdmVyc2lvbiBvZiBwYXRjaAoKCk9uIEZy
aSwgRGVjIDQsIDIwMjYgYXQgNjo0MeKAr0FNIGxpdXRvbmcgPGxpdXRvbmdAaXNjYXMuYWMuY24+
IHdyb3RlOgo+Cj4gSGkgSGltYW5zaHUsCj4KPiBUaGFua3MgZm9yIHRoZSByZXZpZXcuIFRoZSBw
YXRjaCB5b3UgcXVvdGVkIGlzIHYxLCB3aGljaCB3ZW50IG91dCB3aXRoCj4gdW5yZXNvbHZlZCBj
b25mbGljdCBtYXJrZXJzIGJ5IG1pc3Rha2U7IHNvcnJ5IGFib3V0IHRoYXQuCj4KPiB2MiB3YXMg
cG9zdGVkIG9uIE5vdiAyNiBpbiB0aGlzIHNhbWUgdGhyZWFkIGFuZCBhbHJlYWR5IHJlc29sdmVz
IGl0Lgo+IEl0IGFsc28gYWRkcyB0aGUgbWlzc2luZyBmb3J3YXJkIGRlY2xhcmF0aW9uIG9mIGRi
dHJfdHJpZ2dlcl92YWxpZCgpCj4gYW5kIGZyZWVzIHRoZSB0cmlnZ2VyIHNsb3QgaWYgdGhlIG5l
dyBjaGVjayBmYWlscyBpbiBpbnN0YWxsX3RyaWc6Cj4KPiAgIGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL29wZW5zYmkvMjAyNjExMjYwMjQ1MTkuMjUxNjQyLTEtbGl1dG9uZ0Bpc2Nhcy5hYy5jbi8K
Pgo+IEkgaGFkIENjJ2QgdjIgdG8gaGNoYXVoYW5AdmVudGFuYW1pY3JvLmNvbSByYXRoZXIgdGhh
biB5b3VyIGN1cnJlbnQKPiBhZGRyZXNzLCB3aGljaCBtYXkgYmUgd2h5IGl0IGRpZCBub3QgcmVh
Y2ggeW91LiBDb3VsZCB5b3UgcGxlYXNlIHJldmlldwo+IHYyIGluc3RlYWQ/Cj4KPiBUaGFua3Ms
Cj4gbGl1dG9uZwo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0
cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3Bl
bnNiaQo=
