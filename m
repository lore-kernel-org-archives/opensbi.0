Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB895606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FIXrKcqK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=EH17tPEo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mt4qAhNHfOjHe45d7yiBNdI3dBYsGMrOoZs4SRQgTgk=; b=FIXrKcqKYlP1w0Gv2susQfdzdj
	sDoPFLBcMplotlBnIpujjMP+kLHcd6l8BDmmpkx73FcvHvdCX3DTNVIRcKnf78XF0S5r9Ow6pa3bu
	oQAu3sm4i92NMLNOaRrq2k7NO3X/TMQBRY5LyKyZetVn/C/jEepwFQu9kVFY6Kq9PIMXqlDMOJ1wz
	5K0hRoUy4Wer5XrHjvPosnURvWsK9NKRXGVy9gKXz2vkOq9jnMi93PY3/HMQ9dKTLBSOpq6G3VuW1
	X8yBO2lNw7Eban2dVSAYQyiQjwb1kT3d31zNxdppsUXrPG0u5ViIrCmKDgX6UO3SaMQOgUptRpJiK
	cH17L3Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3x8-00000001OFY-0X6Z;
	Fri, 11 Dec 2026 16:58:38 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3x6-00000001OFE-0Py8
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:58:37 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso6001295e9.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:58:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008314; cv=none;
        d=google.com; s=arc-20260327;
        b=JKmCCae2ixRiz64/wD5s3CRlo/kyG5sfZdKYPfKS4II6YjHc9cZKEfeMRH/+heEq/1
         +8yYCyn29o5RCNbFAaujOxcYRNPrR3UhidWivmyBGau1UBwH1X/2Ir5USpc52rDwd6ZF
         OZSpbad2zT9zFETW1VsvHRwQsoih0qllmgKDjSfIYKdv0lcF1EE5fOV6HqJ1k6KevlTc
         rF5OwNJI/LMjLn6b05NJIAmPsbQP6nLC1PgxxtEBjMc0R92K8KKUq11UqAex8JRq/V7k
         BwkLbQOyaH4dYWmw654gqSwSLXuhKoeRLAqZXcSuaIAOwBhZ8ZUCzbVoUCoZz0o+plZu
         Axmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNOTOmruJ1eOteWivXw5cm+bAAOvAaX9WBCbHdg2pig=;
        fh=LYq4nXvJXHR6+6YkFMpz8yWg0vAPU6nyP9YDer5e2nc=;
        b=JHcEmtIz2wl2+52ic5/w8X/k8/BOyU2PrR4jlODRS3KKE1KjVSPtu5SZCyVDaJO5uA
         0pzYlQroFVeBFW/Jjzxq5FhzFKVtuNd7Tl29q09g1OfW3+KUhSGC7TkGViV5R2V6xYHj
         2dAb+UxbQY1yEBbLI4qOHYuhd2i0Xbef7j4dtQ7uYYRy5nrmorTAyLYODbdie8nOxw0E
         B2wow+nAW+K+1lFTL2b67XOXXDeuNJwFA3G9i8pWg39XBJwJg+UE0z8WPj0yeq+7bx7C
         NtFTCyWwB+nbyyBb+a0InvLaKFZePqYrdO6PTsfbN4o2C1zD5A4wnI7jBo2CYJK+LtKh
         nhPA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797008314; x=1797613114; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNOTOmruJ1eOteWivXw5cm+bAAOvAaX9WBCbHdg2pig=;
        b=EH17tPEoKvpoj/LchaUpZ0lpCvfnWUkNW64hY7UnvaJZTPhQd1rmF6tF1SaWkOw2/5
         A5AtojzO6udXk+vEc22ZiZNUXOhU/WCXB++3o4YaEqGHBzhqBBpWWbsvTMgv7n/H5X0s
         2eqXC1pJr7eS+MhsprldYXL4sRCk1VmWIVcs451FxA4xju0WQ9hkWKKG5w5iLgwOZ94T
         g9OYKH0Kmh84qjq4wvjztufI5ZeL3CpQQ4w/cYbVXylgUUILTc6lXjw8FUJOwse4WHMM
         accXnY0Yb2jtvmh9LT1UxnxWPn9dAGHITpZeF51BDbc3BetEKwzBh5r8SgtwocR+Ogqz
         uM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008314; x=1797613114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNOTOmruJ1eOteWivXw5cm+bAAOvAaX9WBCbHdg2pig=;
        b=HBUfCMUUpehE5JMl/uQxfg+c91XrRF5YL6P7xn/7OUY+b0AkhzqN4xqosxtoLwbESG
         MVhjuVZdho3vqjYFITCifmIXRo023cI8o6UifGrjyjSPIo6a0qJmRDYg7vz2fTGdE9Dr
         qFEyT1OsTij2LRQujGClhkxs7Zt1uUB0jzB2c3A8RmnT/3OdBEAdr+KiOOy9thLfjDZF
         fmyo1tB+2T6P4jH2/GQeuABFegaHKzzyMKZr4yefQN4ktetx/IVJMNmdsYQsv88RZJtd
         f1U1BBRWcPEd3wNL3N7keybOR955aYTYVEaeRWkRSBaOg2XcYHW1bURLgxYX/npbYNu5
         nQ2A==
X-Gm-Message-State: APuU4Z+QCQOaLiwifMsnA5U+ZYXUZvRS7hCAgfDyG1eaI1MVZWcFYPRh
	4GIATsd0+jlm9zYhEkGp+nBYXv4sRTj+ZNrrqdoJiSS/VXWHRYrYZDLChXv5ZvScHyWIZ2p8aej
	fBCo3aRZh1h4tvhTcdYLwosRjlz4NIX+zlPCnovBlO8Ds5rLyWcH5S6w=
X-Gm-Gg: AZFdTZeLAOUlZX98+2upoqJ9gadQY6D4+IwVOM2oHkydTrFGBpJsGaGXfKvPJrcWs9J
	R0kNVnyZ6W815yy5axScKvrubd3jIq3zQroAuGuA9i97qi/TEQre6AwNab6EeDSgoeYjUGufLrv
	k0swbcyDXIbjif43OuHjSP39hXgAP+Tzl/3RlPDzVb4iLMw8wT7kYM/miUM0LymYQo1ivxyhmcR
	uKmF6ZYnU6j45IuAPLQN1PyIDXU0TDXhnhDthtjPtU/J8rjb9Gho7+hMLHDNL9KLesOAN1mf2va
	L8dEgSvJyMezh70eqU9/QV/6KtHmBiM+cH5pptuz5ATxV889mnxB2pg6V5oDeP2MgUw/Vspcfei
	dQUgInMMsxUL0mBFZVPiKD9w3tirm0JgSgVcT38sQ19X3qzzvSIGixeZm5wt2WV3no3ZbThodaW
	/hyz8ES1ldv0Mv4voJV6yBGG2ZmPE5QGDuz5WAnuwEoYrCzLXZWKFDP6o=
X-Received: by 2002:a05:600d:11a:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bc279a18b3mr50339025e9.2.1797008313488; Fri, 11 Dec 2026
 08:58:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029124309.3689651-1-mayuresh.chitale@oss.qualcomm.com>
In-Reply-To: <20261029124309.3689651-1-mayuresh.chitale@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 11 Dec 2026 22:28:22 +0530
X-Gm-Features: Aa3M54pb155hO28sjX7l_kz0mm41HGEtpegVU1xpnfxFLT8Tw8LKNsUkzu8pD98
Message-ID: <CAAhSdy2JAEaC8rCQRv5kMhC-GcM2dGp3EQ=4TtB67tpHyEFKbg@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi_pmu: Allow resetting an already stopped counter
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_085836_175047_E3C0AD34 
X-CRM114-Status: GOOD (  16.81  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBPY3QgMjksIDIwMjYgYXQgNjoxM+KAr1BNIE1heXVyZXNoIENoaXRhbGUKPG1heXVy
ZXNoLmNoaXRhbGVAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBLZXJuZWwgc2JpX3BtdSBk
cml2ZXIgaXNzdWVzIGEgY291bnRlciBzdG9wIHdpdGggU0JJX1BNVV9TVE9QX0ZMQUdfUkVTRVQK
PiB3aGlsZSByZW1vdmluZyBhIHBlcmYgZXZlbnQuIFRoaXMgaXMgZG9uZSBhZnRlciB0aGUgY291
bnRlciBpcyBzdG9wcGVkCj4gd2hpY2ggY2F1c2VzIHBtdV9jdHJfc3RvcF9odygpIHRvIGZhaWwg
d2l0aCBTQklfRUFMUkVBRFlfU1RPUFBFRC4KPgo+IEFsbG93IHBtdV9jdHJfc3RvcF9odyB0byBj
b21wbGV0ZSB0aGUgcmVxdWVzdGVkIHJlc2V0IGFuZCByZXR1cm4KPiBzdWNjZXNzLCB3aGlsZSBz
dGlsbCByZXBvcnRpbmcgZXJyb3IgaW4gb3RoZXIgY2FzZXMuCj4KPiBGaXhlczogYzUwNzdkNDk3
ZDBmICgibGliOiBzYmlfcG11OiBGaXggY291bnRlciBhbmQgZXZlbnQgaW5mbyBlcnJvciBjb2Rl
cyBhcyBwZXIgU0JJIHYzLjAgc3BlYyIpCj4gU2lnbmVkLW9mZi1ieTogTWF5dXJlc2ggQ2hpdGFs
ZSA8bWF5dXJlc2guY2hpdGFsZUBvc3MucXVhbGNvbW0uY29tPgoKVGhpcyBpcyBhbHJlYWR5IHRh
a2VuIGNhcmUgYnkgdGhlIHBhdGNoCiJsaWI6IHNiaV9wbXU6IGZpeCBtYXBwaW5nIHJlc2V0IGZv
ciBhbHJlYWR5IHN0b3BwZWQgY291bnRlcnMiCgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+ICBsaWIv
c2JpL3NiaV9wbXUuYyB8IDE5ICsrKysrKysrKysrKy0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQs
IDEyIGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3Ni
aS9zYmlfcG11LmMgYi9saWIvc2JpL3NiaV9wbXUuYwo+IGluZGV4IGEwNDNkYzdjLi4wMWM0NWY3
YSAxMDA2NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9wbXUuYwo+ICsrKyBiL2xpYi9zYmkvc2JpX3Bt
dS5jCj4gQEAgLTcyMSwxNiArNzIxLDIxIEBAIGludCBzYmlfcG11X2N0cl9zdG9wKHVuc2lnbmVk
IGxvbmcgY2Jhc2UsIHVuc2lnbmVkIGxvbmcgY21hc2ssCj4KPiAgICAgICAgICAgICAgICAgZWxz
ZSBpZiAoZXZlbnRfaWR4X3R5cGUgPT0gU0JJX1BNVV9FVkVOVF9UWVBFX0ZXKQo+ICAgICAgICAg
ICAgICAgICAgICAgICAgIHJldCA9IHBtdV9jdHJfc3RvcF9mdyhwaHMsIGNpZHgsIGV2ZW50X2Nv
ZGUpOwo+IC0gICAgICAgICAgICAgICBlbHNlCj4gKyAgICAgICAgICAgICAgIGVsc2Ugewo+ICAg
ICAgICAgICAgICAgICAgICAgICAgIHJldCA9IHBtdV9jdHJfc3RvcF9odyhjaWR4KTsKPiArICAg
ICAgICAgICAgICAgICAgICAgICBpZiAocmV0ICYmIHJldCAhPSBTQklfRUFMUkVBRFlfU1RPUFBF
RCkKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4KPiAtICAg
ICAgICAgICAgICAgaWYocmV0KQo+IC0gICAgICAgICAgICAgICAgICAgICAgIHJldHVybiByZXQ7
Cj4gLQo+IC0gICAgICAgICAgICAgICBpZiAoY2lkeCA+IChDU1JfSU5TVFJFVCAtIENTUl9DWUNM
RSkgJiYgZmxhZyAmIFNCSV9QTVVfU1RPUF9GTEFHX1JFU0VUKSB7Cj4gLSAgICAgICAgICAgICAg
ICAgICAgICAgcGhzLT5hY3RpdmVfZXZlbnRzW2NpZHhdID0gU0JJX1BNVV9FVkVOVF9JRFhfSU5W
QUxJRDsKPiAtICAgICAgICAgICAgICAgICAgICAgICBwbXVfcmVzZXRfaHdfbWhwbWV2ZW50KGNp
ZHgpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGlmIChmbGFnICYgU0JJX1BNVV9TVE9QX0ZM
QUdfUkVTRVQgJiYKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgY2lkeCA+IChDU1JfSU5T
VFJFVCAtIENTUl9DWUNMRSkpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBo
cy0+YWN0aXZlX2V2ZW50c1tjaWR4XSA9IFNCSV9QTVVfRVZFTlRfSURYX0lOVkFMSUQ7Cj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwbXVfcmVzZXRfaHdfbWhwbWV2ZW50KGNpZHgp
Owo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmV0ID0gMDsKPiArICAgICAgICAg
ICAgICAgICAgICAgICB9Cj4gICAgICAgICAgICAgICAgIH0KPiArCj4gKyAgICAgICAgICAgICAg
IGlmIChyZXQpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIHJldDsKPiAgICAgICAg
IH0KPgo+ICAgICAgICAgLyogQ2xlYXIgUE1VIG92ZXJmbG93IGludGVycnVwdCB0byBhdm9pZCBz
cHVyaW91cyBvbmVzICovCj4gLS0KPiAyLjQzLjAKPgoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0
Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
