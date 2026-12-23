Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7E0606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDnxPefk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=V6I/uNGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sIGOnpxFsuYsPpVHXyahWiI6BbhqfK9CvAGIEvd+yTw=; b=vDnxPefkAkqQPEKFjUeS2m6P9E
	yOPQEvmk4dh4Jask4V78oql+kryl6smKXW14fRpZOdJog4/wSgQH8nUJb1SIWj6TeYGBX4t+lDvdh
	QePWEdkuxuT3mMk/wITcCejsfI6Nwh+qH++R/IDV7xvZyHhacFk+Xv33MJ50Bwj6oSmRYmbyLEtXu
	H3MnrI6o50nIs1dJsyB4GYnW9MC7B1IgJLjnWYt5VfJGRnG7S8uYe0+BzepHx/HK2kmMhffMMf5hN
	6eRhvKT5Af+KLJC8FEwyy3nw/ajAFYAqV5KFfpH0rVFwupU4RbuuaTOT3tM9I6GPbkLSo8nSNR0OK
	vuq2Zonw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFv-0000000D7aG-3yRt;
	Wed, 23 Dec 2026 12:15:43 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFt-0000000D7Z9-19GR
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:15:43 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1203504f8f.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:15:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028139; cv=none;
        d=google.com; s=arc-20260327;
        b=Et3Ohipa+PK+vU/jDK0+kGb2tAnXL6o+xuHHFpJ5d9epHeXzoEL9d5+IVSOPU0vZ/F
         BkMlt3qnND9kDMwxN4+4iFtaCvtaGuoPbGbJxgPnJ2P3olzb6wp4Teri3pRtjBHjy4CF
         PJsouNgAwd90RsoXV6MeVltB8mGuFs1VzAa89lR2Q9fyjP7WJoe9rh0GPz1RKjAuN8+O
         9gBtrbt6HZn1ZWLhhA6kPq+WFWX1GKiUvcPPLcywTXMnmUrfFnbu4cNov0Bg6rUWyB7C
         r1S2D4NAq2uEUXf9hSX1YmiVY4CVAbM/1xI1orFWgkf9MOZBPupgPCZ3KSLXAQHopxAo
         Nycw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeRR2q7y5Tza4ZPOdTU4m/jmT+lqtZy1o3Lv4cGxSZI=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=pGo84NtZyEsfceBV56d/MAUpn7DaXIF+3D4gzbKwzETXn2ku9sqnv1mCBr0iaa9voa
         aM73RCMDCVsbklZj/ZqR5cYCmx39AB2GWflEIOMVfq28Eu+Gd751l0UufCjfhDo65P7D
         u7IwwZKRhXWbClilGvd/KBhn64MoP8KEAaF13dSzfm0661Pu6R0vfy+o0VFGg4v05ow/
         jBmu3C5dF7wD/WumcH0iIJYECb3UYNkSBhMFvsupHOpJYWVqCORhnkr/yO0QnRJptgF4
         F1Mx5AVGhBGP4cXfhrBzrUTvUBYBFtjrPwvmvnbCMg76hdnx1z5U317ts72sSR07nugl
         VBxA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028139; x=1798632939; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeRR2q7y5Tza4ZPOdTU4m/jmT+lqtZy1o3Lv4cGxSZI=;
        b=V6I/uNGWelbwHl1e5/e1KVoUw1RimX24wiwlAikpKOsCZrj0gJntEwAq/PH+UCbaau
         6GvesZtqINd5eHnMU4gsmXT2gcbOJsYbx7WnWznKSpD1MhQi1p+0kitNHydWBA9eVSK1
         3T2pQf85vyL5PneRjz1GNBX+odSrz0wDqHZZQ8Fx44UUFLWPmYT1WIXh2KPZAt6tZIl2
         n4YKKoUjAMkkaKAb3niYJQPrfJkmW4sQfvFbLcdkMc4jDA5aZcYEGVLN5JieIRa+6a6E
         0eXP4b5ellQxtuJFd9rJ6NpHVMaWmIppGufFdJH4y3/nrMKRRaMYLj3QnuciStH4VQqu
         TaeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028139; x=1798632939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeRR2q7y5Tza4ZPOdTU4m/jmT+lqtZy1o3Lv4cGxSZI=;
        b=PZZQrHSv4C/UtHsl9ulk4LfEi6IQIPzFZqA6tomcXVYoaW1wNQVGWRsPmayoAQfjqZ
         4GhG+cR7F6NTLJvnKskS9RVjPZizcFHMcMkGL6b33TwzhogPS3CI3ATjihUFuRLDAaWg
         kkLSFaSrgNrrnAlaEckfue/fxh0cQaZn//hMuXCoSe7yFlB9eNFyyumXUdCrtcFFbd+9
         Ad+r071Sh9XR9GTpzO61+GpGeQt2pUOsxvM/pD/V+gioAk344GaB5mqThK5nQ5Gx3JFR
         FcybThHYx0KOc10C4iyHXbZr5OJP+xTkDd8uSlSaSDciDDkTN37IZm1zTvfjeZcFNC1p
         blyw==
X-Gm-Message-State: AB4q+uE4135rffvoTDW8zVHGLun1ORZQAJR6gJzFoX4kgl9UeiltrzsE
	6nFYw8wuh/OrCHffTY/fNt6ngRHPQYjQEUJu0dN54hIPE4epPeEggOLAe/cNstoovo1+QdQAjVC
	38FA8naKHaqcfysi1izgIZIlZisWkzIgy8Cj8SmkpdLXldnoe23sH
X-Gm-Gg: AZFdTZfGzm7WveeWsBkaDUk37RLIulTbcdL//Oz60xHzqWEw2Tg2m2FGCV5cQk1uYxb
	3HeiWL9jLTwOIYYaown2eaEmfvN9SUWbi3lTPDh7/Up+dpEAT0GDw3Tu+nwr+WeOwgl4LnWeFR8
	L6rCK85SCZAsn7tUfncSAQqEEjdxjtl/qDmrwlMQgYdhtySl1Y+HPbSIsf/pYZLruFao73Pf/8a
	Q1565m7AUVobPlwbyXSVu0T1xdsAky2WxvrCbahSmIPSGkHSgZGDdHlz4XXiCOjvmrxZ2Tftspk
	bvnuYbdosFqvociMgvRNkyYCxhVmHCA7HSnte7Ndn/XKzcpjjLwD7Ri/rIrSuclMpiu8qZXy0sp
	xstzwGdddFsHAynRwllNUm/gWcPCws4tJf2NrGCWRsfb4r7H3JiC075kWOnE3omLdfMvVHSzEjI
	Jo4GX51Gte7uyWWFP+a2xMIscCnNzLvtRDNedlHNpyXCG+5XljMMSJI5+VswoLF+TnK+CM3HWW1
	AHqSmk=
X-Received: by 2002:adf:e00e:0:20b0:4c7:d3ec:39a2 with SMTP id
 ffacd0b85a97d-4effb7714cemr7494733f8f.7.1798028139180; Wed, 23 Dec 2026
 04:15:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-3-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-3-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:45:24 +0530
X-Gm-Features: Aa3M54obPYTT213fJCeeoo23BrskRhkBoPO5X5of1R9D2egs73571b1MP9bzNI8
Message-ID: <CAAhSdy13PW_nF_PZjSiCxbcHR9nRcD83yvX4FP8XuJ_zFR7n-g@mail.gmail.com>
Subject: Re: [PATCH 2/8] firmware: Remove old _fw_reloc_end linker symbol
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041541_330914_A65DF122 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAxMDowNeKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFRoaXMgd2FzIG9ubHkgdXNlZCBieSB0aGUg
Y29weS1iYXNlIHJlbG9jYXRpb24gY29kZSB0aGF0IHdhcyByZW1vdmVkIGluCj4gY29tbWl0IDc2
ZDdlOWI4ZWU3MiAoImZpcm13YXJlOiByZW1vdmUgY29weS1iYXNlIHJlbG9jYXRpb24iKS4KPgo+
IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29t
PgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoK
QXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFu
dXAKCgo+IC0tLQo+Cj4gIGZpcm13YXJlL2Z3X2R5bmFtaWMuZWxmLmxkUyB8IDIgLS0KPiAgZmly
bXdhcmUvZndfanVtcC5lbGYubGRTICAgIHwgMiAtLQo+ICBmaXJtd2FyZS9md19wYXlsb2FkLmVs
Zi5sZFMgfCAyIC0tCj4gIDMgZmlsZXMgY2hhbmdlZCwgNiBkZWxldGlvbnMoLSkKPgo+IGRpZmYg
LS1naXQgYS9maXJtd2FyZS9md19keW5hbWljLmVsZi5sZFMgYi9maXJtd2FyZS9md19keW5hbWlj
LmVsZi5sZFMKPiBpbmRleCBkMWUyZWE4OS4uN2VlMDc4NzAgMTAwNjQ0Cj4gLS0tIGEvZmlybXdh
cmUvZndfZHluYW1pYy5lbGYubGRTCj4gKysrIGIvZmlybXdhcmUvZndfZHluYW1pYy5lbGYubGRT
Cj4gQEAgLTEzLDYgKzEzLDQgQEAgRU5UUlkoX3N0YXJ0KQo+ICBTRUNUSU9OUwo+ICB7Cj4gICAg
ICAgICAjaW5jbHVkZSAiZndfYmFzZS5sZFMiCj4gLQo+IC0gICAgICAgUFJPVklERShfZndfcmVs
b2NfZW5kID0gLik7Cj4gIH0KPiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvZndfanVtcC5lbGYubGRT
IGIvZmlybXdhcmUvZndfanVtcC5lbGYubGRTCj4gaW5kZXggZDFlMmVhODkuLjdlZTA3ODcwIDEw
MDY0NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2p1bXAuZWxmLmxkUwo+ICsrKyBiL2Zpcm13YXJlL2Z3
X2p1bXAuZWxmLmxkUwo+IEBAIC0xMyw2ICsxMyw0IEBAIEVOVFJZKF9zdGFydCkKPiAgU0VDVElP
TlMKPiAgewo+ICAgICAgICAgI2luY2x1ZGUgImZ3X2Jhc2UubGRTIgo+IC0KPiAtICAgICAgIFBS
T1ZJREUoX2Z3X3JlbG9jX2VuZCA9IC4pOwo+ICB9Cj4gZGlmZiAtLWdpdCBhL2Zpcm13YXJlL2Z3
X3BheWxvYWQuZWxmLmxkUyBiL2Zpcm13YXJlL2Z3X3BheWxvYWQuZWxmLmxkUwo+IGluZGV4IGYx
YTU0NGI4Li40NGZhNGMzZiAxMDA2NDQKPiAtLS0gYS9maXJtd2FyZS9md19wYXlsb2FkLmVsZi5s
ZFMKPiArKysgYi9maXJtd2FyZS9md19wYXlsb2FkLmVsZi5sZFMKPiBAQCAtMjcsNiArMjcsNCBA
QCBTRUNUSU9OUwo+ICAgICAgICAgICAgICAgICAuID0gQUxJR04oOCk7Cj4gICAgICAgICAgICAg
ICAgIFBST1ZJREUoX3BheWxvYWRfZW5kID0gLik7Cj4gICAgICAgICB9Cj4gLQo+IC0gICAgICAg
UFJPVklERShfZndfcmVsb2NfZW5kID0gLik7Cj4gIH0KPiAtLQo+IDIuNTYuMQo+Cj4KPiAtLQo+
IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3Bl
bnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
