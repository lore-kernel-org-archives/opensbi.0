Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1004D606A31F
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dDBMcIQD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DfKpFAc6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EoVAxXLDSYx4VOr20iMa+0UdbhNFQ32zGd/DUYuVCQk=; b=dDBMcIQDbVcKIxPtI6lwIBX478
	Sa48q35I8rmTwqFrCxcApoMEGqdVMQhPlxAa8d8SELWQOp5sf0LkQqwebq9WCFl2xcntTjaM1HSwF
	Uwh/SaZNN/SCU51enz1wVu7R9lGfBLXWsjlKkP5wv28jsx7n9LrO6wQMlHbGnLfFBc5U6Bx+lfjAP
	zzExxbFCvFlnkzmsq44F+ahPVUOeEK6q+s74vAp09N7iIgvKh/M4LYCjFIq22s/kpnApAP980rGUo
	/NLMxA/RPKrD2GeOrVwAHIJYFo8bFin+6VXc6Mn1oM6keFizPQGXB30uS+TyFsf8ZGz0+5zgdpjgf
	xb03Pqyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLHI-0000000D7zm-32Px;
	Wed, 23 Dec 2026 12:17:08 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLHF-0000000D7xP-3e96
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:17:07 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so1467363f8f.2
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:17:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028224; cv=none;
        d=google.com; s=arc-20260327;
        b=jvPmuNLfWmTN2WqCyICNj4mLcgufaN6fKpJmFlVxLmBUcVVMmytv13ZeowumRM88qE
         dGX2CpYJPswup0c/+n0kFOLO9grcPF4uYaDJaxgx+CvJcJg2d9lva/X2lRgAGzz0N0zU
         xO9Ho1qGHWsrC+98RCqkZo5WI9P3tkFp9f9ei9JKdafFgGNHeiOoUkWN27zr6V6gImhO
         6f9wVhm7lSPoj8QXzjxfsbVfEETlWvzTGAiUiy55Xibn3X86RY4gWHYVj1nHuilCIWPK
         IIIaPOGduRT2JV+mZCKw2ApVN4n+tccV98Tti+DySVqCJzIU/zMpHIg+CuB1BY0F641y
         bYbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pVD82ekSC+t0/je39/tUGnEf7sYyH2CKSeLUadD4xgg=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=khcbwjqHKSaJOyLIkD1MAAVSInfeszZ6xNtiQvfxHUfYPtKzh4TnQMrI+loy3osNPC
         Ut3tbtkV4NrQL3uq1nONYxTxGqWWosJcGAQ5ZNgeIlzyMmBBs8Jh60B4SCHjHsfR/qRx
         oENHVyEoVgcq0SWu5fQEQoCQorrOCsL6Qa67Rou4AanTBiLQb4QaAOzcNb/tGDTTugY2
         1CbuNR0dzTD1oQUfjWxUXhCrXL12bOUwLNlLSgubOpxquGxYhQH/s+5O69SzfXjpQGSE
         cEjADkf8Gc6hKDajvP1yXsUDT/nmRstZk7wCh2afZYV1yayKeGhpiWRIyTeGOHYWCX06
         4R7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028224; x=1798633024; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pVD82ekSC+t0/je39/tUGnEf7sYyH2CKSeLUadD4xgg=;
        b=DfKpFAc695bnnGcpRf1olOkFCtg/JZFWvo3HEk5Kgye0ggb351XOBdfA9C8im5R8Q0
         zEMpvSJFm8W9DmTi8MO8p94FQn5+bjBKLZxZCVIR0/E6ep3U/AZlO0qhynqUFsw4TxZT
         ZV0lC4zI5xaO85OuH2sCptJg+WwW43CfqYhOvrWPeU0/EJW/Mc/kwT4Ye9oTgBaT71KL
         cK+3f32zomyKTOQnbcwbB/JbNnKZb/qo3CfhugC2QV16C62T3bSmIaYIk+Ff50oE0YuS
         DzwgV44AVirAYpbST8oElNuGt6EZ/ABzkmj+WWSxgLxqAGjDpakLmEG8DNvXghuQw6UT
         bBoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028224; x=1798633024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pVD82ekSC+t0/je39/tUGnEf7sYyH2CKSeLUadD4xgg=;
        b=peeUOOADb5pBELij/jcJkAzqy+cgW7JcILnmQCcQDUUlULietdcxTwFtPz94za5mxx
         y19kF+srkDik8Dxa5zT4TSQGNlnWbHkXJZW80LuVeQas4GMgkoglm8QFSAUPDPiBWSUs
         mdnYEGhisbtjUyCvYEhJSLQdRG+eirPizkzeIaGWxuIV1TBJ33dUKfkHSkLlev/D9sNJ
         wf1fNeHFdMqwWmGijYVKmeohsxovMjnDSoS7OcMOMo4QTCltqLMQ7HS7+xyPbwgcsK92
         Lv1j+aQE5iCiXJ65aAXq6zESfbSxyDwIv2q0oe+J9TSFloaYD1iykYT2mZg+KHdyxALt
         Jx3g==
X-Gm-Message-State: AB4q+uEamF9/RQkCwH63w0FoVK3B2U9/qAY0wcA0V25J/daODhbOn1IP
	3KxOY7HlSnJcDqlr1a9vzH96TjjuD+z2ADvFXTgeJnaN83X8kZdsET9k/QMo8DwOPdL7nIzvU+x
	VDzu+35l3A3kiMbcyPFKnMATvfPKhq9isy0qo5xDj1w==
X-Gm-Gg: AZFdTZdDbLZD8FdBavPkVxE2PIQuaTmlzuH4JASiQQDa7oAd9+dBf4G3X6Nzdffq1Lb
	ANl9hBg3hrKQ+40FlBtHnoNBOMXdnTF08WJX+aK33juIw1KTj8YUQb2zoFcK2IbFBDFc3Boccmf
	P3HtzFjB2mEp2i3CPEkWwoR0OKD1TDQXK2ggl0aId0URFmltkkFdxE722z4UtexP4kOZpztSrgg
	Cn0rkzBm49yHPIyPHHI+DtX/oR6vKCrgngYChb8K0YL0o2qHTw0sNq0+OAUxCaytHa1m/8hokan
	ORhRW00OZSgDKJU3bLBlfEchmsc3gdANA6lwok/Zxw6vT3Frq/0/+LkH0mrnoY0xnskog3EVyr6
	qUVqomcx7m/z27AdQVQbNCzKXU5BFmsOHUAz9hxpQH72ZyBIwCretOKsqY+alOTjZ9bSs0DmDFA
	uI/K7WDDRZGbkhxnduj9ZEkEeOBLz9whU14QdcP5D3uzhE69TYQvkR+WcoKJnASkUmAugHeA7Qy
	cOUiA==
X-Received: by 2002:a05:6000:40db:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4f00e1d937dmr10195487f8f.53.1798028223799; Wed, 23 Dec 2026
 04:17:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-9-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-9-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:51 +0530
X-Gm-Features: Aa3M54qZp4PUjLpFKs4Y8e4RkL9P9Js74AyMZD_j6pFMbJNFSYOqqq4XPhLmdG0
Message-ID: <CAAhSdy1RWmWWR1usQ_fhW=N45aHVVPCi7AFZY0BGtVK=OOuQUw@mail.gmail.com>
Subject: Re: [PATCH 8/8] firmware: Move .rela.dyn to the RW PMP region
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041705_935280_0BC463FC 
X-CRM114-Status: GOOD (  19.87  )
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
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFRvIGFsbG93IHVzaW5nIE5BUE9UIFBNUCBy
ZWdpb25zLCBib3RoIFJPIGFuZCBSVyBmaXJtd2FyZSBQTVAgcmVnaW9ucwo+IGFyZSBzaXplZCB0
byBhIHBvd2VyIG9mIHR3byBieXRlcy4gVGhlIFJPIHJlZ2lvbiBvZiBhIGN1cnJlbnQgT3BlblNC
SQo+IGJ1aWxkIGlzIGFib3V0IDEwIHRpbWVzIGxhcmdlciB0aGFuIHRoZSBSVyByZWdpb24sIGJv
dGggZXhjbHVkaW5nCj4gLnJlbGEuZHluLiBBcyBhIHJlc3VsdCwgaXQgaXMgbXVjaCBtb3JlIGV4
cGVuc2l2ZSBmb3IgLnJlbGEuZHluIHRvIHB1c2gKPiB0aGUgUk8gcmVnaW9uIHNpemUgdG8gdGhl
IG5leHQgcG93ZXIgb2YgdHdvLCBjb21wYXJlZCB0byB0aGUgUlcgcmVnaW9uLgo+Cj4gVGhlcmUg
aXMgbm8gc2VjdXJpdHkgY29uY2VybiB3aXRoIHB1dHRpbmcgLnJlbGEuZHluIGluIHRoZSBSVyBy
ZWdpb24sCj4gc2luY2UgdGhlIGNvbnRlbnRzIGFyZSBvbmx5IHVzZWQgb25jZSwgbG9uZyBiZWZv
cmUgUE1QIENTUnMgYXJlIGZpcnN0Cj4gcHJvZ3JhbW1lZC4gSW4gZmFjdCwgYmVjYXVzZSB0aGUg
ZGF0YSBpcyB1c2VkIG9ubHkgZHVyaW5nIGNvbGQgYm9vdCwgdGhlCj4gc2VjdGlvbiBjYW4gYmUg
cmVjbGFpbWVkIGFzIGFkZGl0aW9uYWwgaGVhcCBzcGFjZSwgd2hpY2ggYWxzbyByZXF1aXJlcwo+
IGl0IHRvIGJlIGluIHRoZSBSVyBoYWxmIG9mIHRoZSBmaXJtd2FyZS4KPgo+IFNpZ25lZC1vZmYt
Ynk6IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJl
dmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlz
IHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+
Cj4gIGZpcm13YXJlL2Z3X2Jhc2UubGRTICAgICAgICAgICB8IDIwICsrKysrKysrKy0tLS0tLS0t
LS0tCj4gIGZpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUyB8IDEyICsrKysrKy0tLS0tLQo+
ICAyIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDE3IGRlbGV0aW9ucygtKQo+Cj4g
ZGlmZiAtLWdpdCBhL2Zpcm13YXJlL2Z3X2Jhc2UubGRTIGIvZmlybXdhcmUvZndfYmFzZS5sZFMK
PiBpbmRleCA5ZmM1MGZkZC4uYTA0YTBhMGQgMTAwNjQ0Cj4gLS0tIGEvZmlybXdhcmUvZndfYmFz
ZS5sZFMKPiArKysgYi9maXJtd2FyZS9md19iYXNlLmxkUwo+IEBAIC0yOSwyOSArMjksMjEgQEAK
Pgo+ICAgICAgICAgLyogQmVnaW5uaW5nIG9mIHRoZSByZWFkLW9ubHkgZGF0YSBzZWN0aW9ucyAq
Lwo+Cj4gLSAgICAgICBQUk9WSURFKF9yb2RhdGFfc3RhcnQgPSAuKTsKPiAtCj4gICAgICAgICAu
cm9kYXRhIDoKPiAgICAgICAgIHsKPiArICAgICAgICAgICAgICAgUFJPVklERShfcm9kYXRhX3N0
YXJ0ID0gLik7Cj4gICAgICAgICAgICAgICAgICooLnJvZGF0YSAucm9kYXRhLiopCj4gICAgICAg
ICAgICAgICAgIC4gPSBBTElHTig4KTsKPiArICAgICAgICAgICAgICAgUFJPVklERShfcm9kYXRh
X2VuZCA9IC4pOwo+ICAgICAgICAgfQo+Cj4gLSAgICAgICAucmVsYS5keW4gOiB7Cj4gLSAgICAg
ICAgICAgICAgIFBST1ZJREUoX19yZWxhX2R5bl9zdGFydCA9IC4pOwo+IC0gICAgICAgICAgICAg
ICAqKC5yZWxhKikKPiAtICAgICAgICAgICAgICAgUFJPVklERShfX3JlbGFfZHluX2VuZCA9IC4p
Owo+IC0gICAgICAgfQo+IC0KPiAtICAgICAgIFBST1ZJREUoX3JvZGF0YV9lbmQgPSAuKTsKPiAt
Cj4gICAgICAgICAvKiBFbmQgb2YgdGhlIHJlYWQtb25seSBkYXRhIHNlY3Rpb25zICovCj4KPiAg
ICAgICAgIC8qCj4gICAgICAgICAgKiBQTVAgcmVnaW9ucyBtdXN0IGJlIHRvIGJlIHBvd2VyLW9m
LTIuIFJYL1JXIHdpbGwgaGF2ZSBzZXBhcmF0ZQo+ICAgICAgICAgICogcmVnaW9ucywgc28gZW5z
dXJlIHRoYXQgdGhlIHNwbGl0IGlzIHBvd2VyLW9mLTIuCj4gICAgICAgICAgKi8KPiAtICAgICAg
IC4gPSBBTElHTigxIDw8IExPRzJDRUlMKFNJWkVPRigudGV4dCkgKyBTSVpFT0YoLnJvZGF0YSkg
KyBTSVpFT0YoLnJlbGEuZHluKSkpOwo+ICsgICAgICAgLiA9IEFMSUdOKDEgPDwgTE9HMkNFSUwo
U0laRU9GKC50ZXh0KSArIFNJWkVPRigucm9kYXRhKSkpOwo+Cj4gICAgICAgICBQUk9WSURFKF9m
d19yd19zdGFydCA9IC4pOwo+Cj4gQEAgLTc3LDYgKzY5LDEyIEBACj4gICAgICAgICAgICAgICAg
ICooLmh0aWYpCj4gICAgICAgICB9Cj4KPiArICAgICAgIC5yZWxhLmR5biA6IHsKPiArICAgICAg
ICAgICAgICAgUFJPVklERShfX3JlbGFfZHluX3N0YXJ0ID0gLik7Cj4gKyAgICAgICAgICAgICAg
ICooLnJlbGEqKQo+ICsgICAgICAgICAgICAgICBQUk9WSURFKF9fcmVsYV9keW5fZW5kID0gLik7
Cj4gKyAgICAgICB9Cj4gKwo+ICAgICAgICAgLmJzcyA6Cj4gICAgICAgICB7Cj4gICAgICAgICAg
ICAgICAgIFBST1ZJREUoX2Jzc19zdGFydCA9IC4pOwo+IGRpZmYgLS1naXQgYS9maXJtd2FyZS9w
YXlsb2Fkcy90ZXN0LmVsZi5sZFMgYi9maXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMKPiBp
bmRleCBiZjBhNTllZi4uMTJmMTY4YTAgMTAwNjQ0Cj4gLS0tIGEvZmlybXdhcmUvcGF5bG9hZHMv
dGVzdC5lbGYubGRTCj4gKysrIGIvZmlybXdhcmUvcGF5bG9hZHMvdGVzdC5lbGYubGRTCj4gQEAg
LTQ1LDEyICs0NSw2IEBAIFNFQ1RJT05TCj4gICAgICAgICAgICAgICAgIFBST1ZJREUoX3JvZGF0
YV9lbmQgPSAuKTsKPiAgICAgICAgIH0KPgo+IC0gICAgICAgLnJlbGEuZHluIDogewo+IC0gICAg
ICAgICAgICAgICBQUk9WSURFKF9fcmVsYV9keW5fc3RhcnQgPSAuKTsKPiAtICAgICAgICAgICAg
ICAgKigucmVsYSopCj4gLSAgICAgICAgICAgICAgIFBST1ZJREUoX19yZWxhX2R5bl9lbmQgPSAu
KTsKPiAtICAgICAgIH0KPiAtCj4gICAgICAgICAvKiBFbmQgb2YgdGhlIHJlYWQtb25seSBkYXRh
IHNlY3Rpb25zICovCj4KPiAgICAgICAgIC4gPSBBTElHTigweDEwMDApOyAvKiBFbnN1cmUgbmV4
dCBzZWN0aW9uIGlzIHBhZ2UgYWxpZ25lZCAqLwo+IEBAIC03MCw2ICs2NCwxMiBAQCBTRUNUSU9O
Uwo+ICAgICAgICAgICAgICAgICBQUk9WSURFKF9kYXRhX2VuZCA9IC4pOwo+ICAgICAgICAgfQo+
Cj4gKyAgICAgICAucmVsYS5keW4gOiB7Cj4gKyAgICAgICAgICAgICAgIFBST1ZJREUoX19yZWxh
X2R5bl9zdGFydCA9IC4pOwo+ICsgICAgICAgICAgICAgICAqKC5yZWxhKikKPiArICAgICAgICAg
ICAgICAgUFJPVklERShfX3JlbGFfZHluX2VuZCA9IC4pOwo+ICsgICAgICAgfQo+ICsKPiAgICAg
ICAgIC5ic3MgOgo+ICAgICAgICAgewo+ICAgICAgICAgICAgICAgICBQUk9WSURFKF9ic3Nfc3Rh
cnQgPSAuKTsKPiAtLQo+IDIuNTYuMQo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4g
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQo=
