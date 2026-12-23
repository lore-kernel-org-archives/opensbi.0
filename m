Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC80606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ieyw5yTy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=MeHMyu0Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5flGEguL1BWVsIuMqIlZ/Jc9hKPDujs29J7+frARqyQ=; b=Ieyw5yTyKz1FR24kGP1Oypqjw0
	/j6u36Yj4zIUVel8Dptxf6DidvnVzbjuax9PfgF+Lxx0IsH9VKEh1qqP/rrC0EIrm/Hr5l30yhagw
	c08xXxi0qFwkuAWicplxDaYg7TURjQHpFuthm7J4GQ56DVGSV9hX2JosjYoD0aL9izNhZqzfvnrz1
	RECwAgRYjCe3YipqxUtvgt8y2UpxWUh0nfCUDMBrqeLYzWsYX4Hv8dez3SEhk1q/pRJQ2GevjzXHD
	Nx6xzfAoH6LNUFuqUQCooiG7JUIu+NUYLjBqxP11wmCnRWCmF4A8n0tG/5/IZMO8niY0ipXV66/Vz
	SdKyb6Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGe-0000000D7jy-0wG7;
	Wed, 23 Dec 2026 12:16:28 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGb-0000000D7jO-1tOT
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:16:26 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so16719075e9.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:16:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028183; cv=none;
        d=google.com; s=arc-20260327;
        b=EydHrh+5UfwmqxDfZf2EGH5gnVIofA6myKhnpRt2kKI5jVg5+/+kBr+5kna31qvcHQ
         cCbshUdH5usvLKiy9+aEe/ef1f9Fq9fNwf5S7XEDUNmSzpCdP94wiowzWBw/kgeenA3S
         LJPTJDG3SzgdW2b3J/p1U9H23qx4bJ5qLWc8iz6qof8BfqgRWcdULfrECcnPOlUrcrGw
         jvI02uamB0EkzwG+JGqjz7oiJwWGV2eDc2rTbwFqZ83zNbTrymXJ3k+bPdAwQo5dm6Tu
         Sq0/1qjZM/25oyJ2RzHmUA8i9A36Gh3ZSLhqgChyyR+qSvJ67Badn8TJX+6J7T8yQgLc
         qZsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f04dgeM+jxOgDkyk0SI15vUkXE+/UA2wYdvn9QTO2Bk=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=MUqbWOZPThy8ehPv9T1VHurr4huXu1mN3fxEFxGa+OkmkW5VY+tBVxwSP0yM3pwXvo
         ayqDRq2gWSYE9FDrEF9bl2U/GQi40ryGI2VStQtYm8BMfrxz1y5+dCs5yWX5FBdOjgcj
         QWMAvkXYXkDcbq9epg096rzy84u5e/7KxjkcTlDlF5vVRgyks1mSdWM98UH1N3qSxX+i
         zbNccEH6EHgxKHK0DhL7GlPuCRO5nSU14NKIi9ly26ABtodoQJT1JrWWisJn5SFA3rna
         m2xp7D9E2EBgdpe+T/rcKJvBDajkUoCoNud7OqQQfNjFWwHqzERlm3HuFdhww/cuKwD7
         dGmA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028183; x=1798632983; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f04dgeM+jxOgDkyk0SI15vUkXE+/UA2wYdvn9QTO2Bk=;
        b=MeHMyu0Yp//fnxfqaN94SaR+CMWVBGKfYMBMzIDWvfGb/9oeYnpGIgWzE3/QNoZ9bK
         NHt9OzGc9+NWq1wWNx73WrHc3Qc6D9aM3s3dZ29PbDBuWjplnP8UHIq4ajbhsL1YeDNZ
         EBLf2QjmMocRA5roonpM0Fr9FUekh+mez6q5KyRTfdfuYmYT/ZhB3LeGhaFfJlF3OKm1
         tUMUjyn4B+LEulsdKVFNpP9SCHtqOp6xoPlMv/IHV2Meo1T5X4JpyVLNC7d74NbBUmOf
         P24GqZy/jA7vUE4ZuLSWmEwRB+AuDV6tvtJVc/ObmuA5PBoMGAJ7tL+lNPV6qXXoNrdH
         n4Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028183; x=1798632983;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f04dgeM+jxOgDkyk0SI15vUkXE+/UA2wYdvn9QTO2Bk=;
        b=hl2idYmYp4nhQZV2eSdGuv7LT9B4u0Hzfdh3/556TjSBknNleCCCLuCzSvuedYETGQ
         mUAVj09y1iipuN3UV+DMfbIO2ok9Z78PxEqC2yyGoPWWsbGoe+a1HfqiBcuMBHOsYOsj
         ETkQQSFP/nA9YJYKWpgck1tNd1eTgPePgeyoW8v6mxt3zcAZEJwKWRw6Be6I85Pnwp3q
         jqOAFu36Wa0d4q129W/a2E2WvHMltOQhvfpmo0/BmOSbj4XQjT9NTvmBBZ6e6Tc280tL
         ilWPOt5LWy/iQQkrBtuhT/rkYdBGtr2S4Vq+Q674QqasLCWm6EW8VnrLsW4F+KrE+LEI
         M51Q==
X-Gm-Message-State: AB4q+uEVTTpRqvgd54QoBfTHiKxg9VN/RmwuUqVS/xvLJ5gvWk2MDsz2
	M3ATwLBJEWvS71HHwo44KzMvokka7piBENE9gf2q314BLGhkCTLG8BTbiMFIPCLv7TtB6MTqm9c
	xNZ3ov0N8OKB6SoONo2Ah6J/VtzixaeZmQbRAkJ+j0Pti58WB5dhV
X-Gm-Gg: AZFdTZc4/yFoZpNC7JtiBI3hgvP23Mmd0rJlZ3RaPQcp8+9yxhFiuB2eKRNjbTPN6om
	sjylcdgi/EKB8N2Kx6IcMxp7YwFcft59ilK2i4IZYMtCs6tdQc8NcTDLIjfKoERJrp8ium5DfD+
	mihwB7BhxbmxLLGiz3Dor4pv+Q+kwNVIaz3LeswQMJtEUY9AH/JJd9hM48W2IgiLkMjDBwJsir4
	mktQlwzlxSs4aD46kgHRqtw+uI7BrXyd4wlB2F/9MkVJHP3DdLtIYV9l46S8eIO0qI0OmUZbpyW
	ZkMg00d1q3s+s5pC7Z2bFFJHPC3fRtkWST9XfDQ0i3a7tKvzAtdx/1g+NfBcG6bs2bbN7BkbTu7
	kfExANID9ThdK4IHwKyV//rfqR4fUxa0biEVsXik0+DsZCsPhcw2ePiBeet8UI9w0/jWxIaE8j4
	rG5pSR/082SXntCJZ8ebL7Q2dQEAhOyvkRIw68d9utX9Rrm4x5sfhJMD80FR/iyq62Qeh3BC5sn
	TpEfg==
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id
 5b1f17b1804b1-4bdcf8ab6b1mr69599975e9.18.1798028183486; Wed, 23 Dec 2026
 04:16:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-4-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-4-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:11 +0530
X-Gm-Features: Aa3M54rPQlrP8yvvAauI27B020G_wCk2kxnVD6myJBNt0ziGyvKzS3tbS__eSKs
Message-ID: <CAAhSdy0N31JXjKJfyn-D_ZWJx4nRjxwQSaV4HwM5y=-jg6E0oA@mail.gmail.com>
Subject: Re: [PATCH 3/8] firmware: Avoid GOT/PLT indirection for .Lstack_corrupt_msg
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041625_508462_024EA406 
X-CRM114-Status: GOOD (  15.07  )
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
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFNpbmNlIE9wZW5TQkkgZG9lcyBub3QgcGVy
Zm9ybSBkeW5hbWljIGxpbmtpbmcgYW5kIGFsbCBzeW1ib2xzIGFyZQo+IGxvY2FsLCBzeW1ib2wg
YWRkcmVzc2VzIHNob3VsZCBhbHdheXMgYmUgbG9hZGVkIHdpdGggdGhlIGBsbGFgIHBzZXVkby0K
PiBpbnN0cnVjdGlvbi4gU2VlIGNvbW1pdCA4NmMwMWE3M2ZmOWQgKCJsaWI6IHNiaTogQXZvaWQg
R09UIGluZGlyZWN0aW9uCj4gZm9yIGdsb2JhbCBzeW1ib2wgcmVmZXJlbmNlcyIpLiBGaXggdGhl
IG9uZSBpbnN0YW5jZSBvZiBgbGFgIGFkZGVkIHNpbmNlCj4gdGhhdCBjaGFuZ2UuCj4KPiBGaXhl
czogZWRmYmMxMjg1ZGQ5ICgiZmlybXdhcmU6IEluaXRpYWwgY29tcGlsZXIgYnVpbHQtaW4gc3Rh
Y2sgcHJvdGVjdG9yIHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBIb2xsYW5kIDxz
YW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVs
IDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9v
cGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+Cj4gIGZpcm13YXJlL2Z3X2Jhc2Uu
UyB8IDIgKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvZndfYmFzZS5TIGIvZmlybXdhcmUvZndfYmFzZS5T
Cj4gaW5kZXggZDJjMDhhNWEuLjNiYzMxM2M3IDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2Jh
c2UuUwo+ICsrKyBiL2Zpcm13YXJlL2Z3X2Jhc2UuUwo+IEBAIC05NzYsNyArOTc2LDcgQEAgX3Jl
c2V0X3JlZ3M6Cj4gICAgICAgICAuZ2xvYmwgX19zdGFja19jaGtfZmFpbAo+ICAgICAgICAgLnR5
cGUgX19zdGFja19jaGtfZmFpbCwgJWZ1bmN0aW9uCj4gIF9fc3RhY2tfY2hrX2ZhaWw6Cj4gLSAg
ICAgICBsYSAgICAgIGEwLCAuTHN0YWNrX2NvcnJ1cHRfbXNnCj4gKyAgICAgICBsbGEgICAgIGEw
LCAuTHN0YWNrX2NvcnJ1cHRfbXNnCj4gICAgICAgICBjYWxsICAgIHNiaV9wYW5pYwo+Cj4gICNp
ZmRlZiBGV19GRFRfUEFUSAo+IC0tCj4gMi41Ni4xCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5n
IGxpc3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlz
dApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
