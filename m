Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1447F606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ETybaAFu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rHAQsepL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQQv1csV8DiAtb5+irlxJWAT8rZyJgc4Q3zqUsAAHPY=; b=ETybaAFuVbXM1y+2nIHaF45eaH
	bOGbt3POWTAuEDsnu1Li4oTe92w2/FaSqT5K9JTzhN2csSrJCExla6DK6lb1PB+NcwLUaGLa99upi
	T4o8CdEO756Vb9sO4PAw7oYMX9ruSaHK8G3X6oTWLtpx8WOiPHmGRe9FAj+IsNghdz6HBvgLDJ6SM
	iC9RTUc6JahVJNOmQW9nIn9iBRILusFtIRSHdZkIoP5y7ZVa488LHfcsy93AV8AUfQ3gRptoFw1qY
	Fzysx8wtCS9CXWflF+JSmZpWLbVKGuviiakeY241OmD7Xj+fJHgET+2MmP4NQpXu29TJ/L9KZmNoG
	NV74FunA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLHF-0000000D7xT-2ilb;
	Wed, 23 Dec 2026 12:17:05 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLH9-0000000D7uX-3t3r
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:17:04 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so13092865e9.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028218; cv=none;
        d=google.com; s=arc-20260327;
        b=MIaE+UvBnuAMvC6mBJ5Lg04tRlyEzx2r8Yad2NDZ7hBW6cc95M+5FncAolk/lQsYuG
         nYNumoQZ0miXM4r4w4+P0/nPZIRna3dDZhU3uE3BF7m/7auf1mLnBk2eJ1vK4sNSahs4
         oFmzoyhiSG9/RUXuC+rqFPSdApIoZDtOrIHBAhkCeVNI80q5qDlyY6e54rRtwiH8agPw
         HDVQqETNiKCywaz+oUZxN7rPL50U8DE9n7F+fNXxiVIV3Xh1bnLlXp75OuCIBHZoBN0S
         SQm2JFlhHP5sxjsGXEDvhs8HUohjGZwafQIeCTD7H0UV4kZ8eG7pZe8+yK+gByjHLm0Y
         9qxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZQIWAzg7Avr7UAdPVr9tSNWUF6/IgylYxyToDjSRgKs=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=V+il1IIy0RsV87tXfWBRDFzp6rc69xNNsfXiMs66AwCI7kgsl3ELgtVIcJQYrS1IjS
         UOsjk7JQFr3d+2WQSLFOymvEgTJPlmQQbe5QEK/e927SQ1esqHkdUaC4n4q7hyyfwimf
         IMN8dOL4HldGwSup1l9DJjncM99KJ4vpWzb8JIfmx8AngyCcMpTJio7ExAJ6rnFGUGug
         oxkGLzXIrjKnYV+gn5yweNIbXSOol5UjTq7sFasHPiRD9e/N/UdSnoJojQJoP4ag6m0F
         PkKRwpe/ZmdVsYB034XCPKZfJj4cW/e5hbGwdX7Ug7GDKXZbptUVp6PP5C3tqphJiCKT
         QqIA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028218; x=1798633018; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZQIWAzg7Avr7UAdPVr9tSNWUF6/IgylYxyToDjSRgKs=;
        b=rHAQsepLTb3ZMHd86yq2sC/f6UI9+oFz01aAS5f7ZI7bSvoTEizTNBDn6R1YKI9RXq
         mYe+/od1a2eYSO38hjaUE6qgyBS3oyUxqykVyY3YJgsOUe/D7rrsMoFcVSviI3u4aOX0
         01inRi/hY22VMhuBM2herzA8pDK95rz2r3bIblDaPC+MCuJ+k72tJStYLe+iKJIwHz58
         2Vu4IcW9P4XNwcRI7iXuCtDHmc4cyL0n4cSuW78NQTUfo28pedYGIU1xS0ArAzZFwaDU
         chVA4TRl2qpfzvykdlrLAFlXg1HuDnwPBYDhKLndAWDZjuHGwUr1uEzyS2zOKhSSL67B
         3sdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028218; x=1798633018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQIWAzg7Avr7UAdPVr9tSNWUF6/IgylYxyToDjSRgKs=;
        b=eQpUaTkyvwLKTHya70iMSX5Xz0cU5VFAgJhq1hrXFHsBxKqw/+ARr+3BKdyvKU97ul
         Q8coQSQhpjagovdZWeFCuA76FrMqN+zw3fMd7e5BV+vNlp3ikcEX1NMFuRs4qiDjsOcu
         j2LPUkkZM+xkmUj1nah6Xhg9oyd0lznBVDBBgNsB21j95JmG/5cwdlp3txXa/FCuOjdm
         QUpagfOS82Awcp9y7AsRKXVYedRkpMsi4QfvmnJbn2ncvqggZYIdZzYTljalPtgQtbb9
         UAyuhcBjDQhIYj0F7CKq3nF3K7nYOX2Tes6ubzABQhhI9O5PmKE6YuTBCnahXPY35GpP
         RUWw==
X-Gm-Message-State: AB4q+uGeWzvA0aX4v3HR1biPakGG6tFeZl3vU4TEmjpMUVfcFe8gw02B
	yVZjsjEWiqQcVRVqaVqHy2sEMlBCwe8MoiCqlSUUswnA5tTFJUXOFxcdH5oiqW4h3V4F2NRogvL
	3M9bHdyDalrDlhg3Vq4Bhbrwle1qd2dkzMQwykcviwzGJ2lp4M0ne
X-Gm-Gg: AZFdTZc/kUOFsYy+fTLbMNhLJADHptD+VwG9gPAurU5BGlKaAcVMfC1iL5F8H516kSX
	23srYyrUX+klefPrdo8bXQReyLtmF17fFdaRzoz6V6yFbu1FwKMBsRskhTjugHgFHfOl+vW5MBv
	zBwg3mtTjYvVUiQmCWc/hyFFKjQjnZkoU3FSKWqxtK3HCDrXJ/rEIw7zWSyxR2t/BBFS4zKlf9K
	LPkFCLTDoe1tOP4Yi2e8EKnkawH0dUGACnIigaTCNSm0iMc4iBoOW07sGN1vbxmq1QjOVIoyQoK
	t43t45XGZ+C4H+T5HE6KN1nr14h32DXckAPz46f+m6QmlWmnAaw1dGJDrZlgHZumL4t+172O1rr
	iT8qw0ToLBF7JxX4RnoqS/X6vQVxFNwjXBxXgDQptmef0GL0y1XGpSlq3ArUzOCthsouc4785N6
	zi0aejfAYVXLDwAPXmPuuGqSfsTR4NqWMIcNflqwDrHfP8HtG8rlRJk14SWGRhcdtO2PQU3UtyG
	Jefyg==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr91828095e9.7.1798028217886; Wed, 23 Dec 2026
 04:16:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-8-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-8-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:45 +0530
X-Gm-Features: Aa3M54r1MJPYd4q3BPXqd9Fch0C0AW_lD33_KGH-U2T68vK2t7xADDhOllQHDrE
Message-ID: <CAAhSdy3551FbruT97zxT8Ycq8QF-26PPan9z8b02YNs0vsaaZg@mail.gmail.com>
Subject: Re: [PATCH 7/8] firmware: Drop extra page alignment between sections
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041659_988726_E667A86C 
X-CRM114-Status: GOOD (  17.89  )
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
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFNlY3Rpb25zIG9ubHkgbmVlZCB0byBiZSBh
bGlnbmVkIHRvIG1lZXQgdGhlIGdyYW51bGFyaXR5IGxpbWl0YXRpb25zIG9mCj4gdGhlIFBNUCBy
ZWdpb25zIHRoYXQgcHJvdGVjdCB0aGVtLiBUaGlzIG1lYW5zIGFsaWdubWVudCBpcyBub3QgbmVl
ZGVkCj4gYmV0d2VlbiBzZWN0aW9ucyB0aGF0IHNoYXJlIGEgUE1QIHJlZ2lvbi4gVGhpcyBpcyBh
bHdheXMgdGhlIGNhc2UgZm9yCj4gc2VjdGlvbnMgd2l0aCB0aGUgc2FtZSBwZXJtaXNzaW9ucyAo
c3VjaCBhcyAucm9kYXRhIGFuZCAucmVsYS5keW4sIG9yCj4gLmRhdGEgYW5kIC5ic3MpLiAudGV4
dCBhbmQgLnJvZGF0YSB0ZWNobmljYWxseSBoYXZlIGRpZmZlcmVudAo+IHBlcm1pc3Npb25zLCBi
dXQgc28gZmFyIHRoZXkgaGF2ZSBzaGFyZWQgYSBQTVAgcmVnaW9uIChhbmQgc3RydWN0Cj4gc2Jp
X3NjcmF0Y2ggb25seSB0cmFja3MgZndfcndfb2Zmc2V0LCBub3QgYSBzZXBhcmF0ZSAucm9kYXRh
IG9mZnNldCkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxh
bmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFp
bmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBv
LgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPgo+ICBmaXJtd2FyZS9md19iYXNlLmxkUyAgICAgICAg
ICAgfCA2IC0tLS0tLQo+ICBmaXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMgfCA0IC0tLS0K
PiAgMiBmaWxlcyBjaGFuZ2VkLCAxMCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9maXJt
d2FyZS9md19iYXNlLmxkUyBiL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4gaW5kZXggMjE1NDYwZWYu
LjlmYzUwZmRkIDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4gKysrIGIvZmly
bXdhcmUvZndfYmFzZS5sZFMKPiBAQCAtMjcsOCArMjcsNiBAQAo+Cj4gICAgICAgICAvKiBFbmQg
b2YgdGhlIGNvZGUgc2VjdGlvbnMgKi8KPgo+IC0gICAgICAgLiA9IEFMSUdOKDB4MTAwMCk7IC8q
IEVuc3VyZSBuZXh0IHNlY3Rpb24gaXMgcGFnZSBhbGlnbmVkICovCj4gLQo+ICAgICAgICAgLyog
QmVnaW5uaW5nIG9mIHRoZSByZWFkLW9ubHkgZGF0YSBzZWN0aW9ucyAqLwo+Cj4gICAgICAgICBQ
Uk9WSURFKF9yb2RhdGFfc3RhcnQgPSAuKTsKPiBAQCAtMzksOCArMzcsNiBAQAo+ICAgICAgICAg
ICAgICAgICAuID0gQUxJR04oOCk7Cj4gICAgICAgICB9Cj4KPiAtICAgICAgIC4gPSBBTElHTigw
eDEwMDApOyAvKiBFbnN1cmUgbmV4dCBzZWN0aW9uIGlzIHBhZ2UgYWxpZ25lZCAqLwo+IC0KPiAg
ICAgICAgIC5yZWxhLmR5biA6IHsKPiAgICAgICAgICAgICAgICAgUFJPVklERShfX3JlbGFfZHlu
X3N0YXJ0ID0gLik7Cj4gICAgICAgICAgICAgICAgICooLnJlbGEqKQo+IEBAIC04MSw4ICs3Nyw2
IEBACj4gICAgICAgICAgICAgICAgICooLmh0aWYpCj4gICAgICAgICB9Cj4KPiAtICAgICAgIC4g
PSBBTElHTigweDEwMDApOyAvKiBFbnN1cmUgbmV4dCBzZWN0aW9uIGlzIHBhZ2UgYWxpZ25lZCAq
Lwo+IC0KPiAgICAgICAgIC5ic3MgOgo+ICAgICAgICAgewo+ICAgICAgICAgICAgICAgICBQUk9W
SURFKF9ic3Nfc3RhcnQgPSAuKTsKPiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvcGF5bG9hZHMvdGVz
dC5lbGYubGRTIGIvZmlybXdhcmUvcGF5bG9hZHMvdGVzdC5lbGYubGRTCj4gaW5kZXggNjcxNTVh
YTEuLmJmMGE1OWVmIDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxk
Uwo+ICsrKyBiL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUwo+IEBAIC0zNSw4ICszNSw2
IEBAIFNFQ1RJT05TCj4KPiAgICAgICAgIC8qIEVuZCBvZiB0aGUgY29kZSBzZWN0aW9ucyAqLwo+
Cj4gLSAgICAgICAuID0gQUxJR04oMHgxMDAwKTsgLyogRW5zdXJlIG5leHQgc2VjdGlvbiBpcyBw
YWdlIGFsaWduZWQgKi8KPiAtCj4gICAgICAgICAvKiBCZWdpbm5pbmcgb2YgdGhlIHJlYWQtb25s
eSBkYXRhIHNlY3Rpb25zICovCj4KPiAgICAgICAgIC5yb2RhdGEgOgo+IEBAIC03Miw4ICs3MCw2
IEBAIFNFQ1RJT05TCj4gICAgICAgICAgICAgICAgIFBST1ZJREUoX2RhdGFfZW5kID0gLik7Cj4g
ICAgICAgICB9Cj4KPiAtICAgICAgIC4gPSBBTElHTigweDEwMDApOyAvKiBFbnN1cmUgbmV4dCBz
ZWN0aW9uIGlzIHBhZ2UgYWxpZ25lZCAqLwo+IC0KPiAgICAgICAgIC5ic3MgOgo+ICAgICAgICAg
ewo+ICAgICAgICAgICAgICAgICBQUk9WSURFKF9ic3Nfc3RhcnQgPSAuKTsKPiAtLQo+IDIuNTYu
MQo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRl
YWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVu
c2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
