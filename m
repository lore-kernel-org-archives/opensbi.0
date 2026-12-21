Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A91606A33C
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2Glssve;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=L/EGb53V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ygiH7gG4LshRo7cK7rh4bqSeUB3u6RU3/i4N2z8I3ZY=; b=b2Glssve1yHgOqT8LZ0PbJLEr1
	kUDrck7By45Uf7dLIOYhOMjjLytF0UvfGTOf9j/cEE3zOnAhQfxHxttZY1E8hjSlMbZvWBC+m1KHI
	wXURh49uF5QXf1NkrZyqs/e97NwXE5PpBAVpmjBiu36kKNdEhvpCrb4P+Fl3t7PBbJYTK6d8uF6AA
	FglWqHU9FU3IQdS5+UFoVR4a0TCzUaPk61AFNT38tsk3pEo7Z6LR0gFULOUoe3fC28XAmKq5uwl1w
	JvHEcehLAYz2Uzto5gJRUj6G7K5tilPPzkUHehu8fZaIYyT/jU+9/rgO+7LH0TNOYD32MxVwsqH2v
	JCsmuLoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrS-00000007U1C-2oh9;
	Mon, 21 Dec 2026 08:35:14 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrP-00000007TxD-3rm5
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:13 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so6689935e9.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 00:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842110; cv=none;
        d=google.com; s=arc-20260327;
        b=HgJuJWWR3qNH0fUxAMJUlyyBD1Wv4TepwsgBUJ/0qVY9s7JCnzJCS5MpWq3wq9Su8A
         KQ/5a/vkjhq3upArakQ5HP0qUGjyFQJxWkPBdCio3jL7a0Aduv3eWfs9MyrJhDKCPeuQ
         fZSLvfdDjVunrjeFPMHjTTWqWmNifjbIoNZE4qNQf+AViXYewLHWUcgu8haUU7D7oINz
         IfIPPCfUyE3cikVPKAe0dFhMyibiWsfgvKf/QIJ+5B+6JoU2EFN4jojVVOACyo3/asin
         FB+eKLUL4J7TPY3du6o5honaOzBvQ96+IAo+yfMiH7RCz2KsCymqi51W4tjnlS7UO6yw
         VB3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ny/j/YERQZclOYisGrZR5z86cZ0UJ1TgjTgOZ7M8Ybo=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=Lzt9IGPHSslW9qErfP0Tr49GLjAl7EZD2wHUbWtK9/v8ODxhcA+Ru7Dkj6Uhc1ulg6
         aPQ+n9tc5npStx87DuLZQlhJ9NLObpWG9+Cc7VNctO/S6kqcPfveB7yD3vdFe60QRAA+
         iQk3Yn/NoiqKIXkPuh1Wbmw6HcJbJuFSfjDsCQvLpnRIlKHgAVIyJisgAPI5BzImOQuW
         BH5kxqWyYNM0v3ZrjKU3H/5tISasNtuzfWAtPEj1Eo7opiiXhX7urF3sCVEJpImENVf6
         jFeP6ZDvSce0422Vdfi1KAtTtASXzSucckTK3id+XEZUsa9FpXUG7c5BhC75EwBAe2HD
         FMpQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797842110; x=1798446910; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ny/j/YERQZclOYisGrZR5z86cZ0UJ1TgjTgOZ7M8Ybo=;
        b=L/EGb53VE2xshYWPbTwwHqyKMCUYBBFleGO8f3kLbemEWJG5ZwNZirCWlAHAY0PHyd
         s8YdX52JEjZzTv5kQH5/YzgQ+Z89I1JqcRkg9Z32O9JJC1AkFtp0BBfL2h0Dr1dam1Wu
         V30uaFx1kAvRmLP1QywKzyZNivd1oLlo2iZ/w1AtZqZzRpDeXQxfSeHb5r51+ERB6Xy/
         VfZ4BbW22yiOgLenR/7H4zwcMw9TibGhqOKDwAdsew5pxv89fqYr9Z3Gwa8wiIlz2LRc
         KOyQeXq/gsWAoNlHuVsl1HIVR2rBN60JlWZPxhjKSK5F5NpbmaAcpmJTa/snFfJKzltY
         Rc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842110; x=1798446910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny/j/YERQZclOYisGrZR5z86cZ0UJ1TgjTgOZ7M8Ybo=;
        b=iMulgfQWmLROQBGOgk4BzuiUG238ouQNiLwiCpj6hoWSlWi+POPzg6PFyawwNakyBO
         Anm5+d4S6vdpmafJdAt2ZjEpiIsOcCu/DU8ZEo/f3uR6jEtWVHIWTfyrpwMa/2nSqYtc
         zBT8PpysruzIEpaDTc4pnGfL98wvX0fSZcmQojKz0ldK0jD+5OsBWrAJ7X89iI4uM9sf
         GSzQ9jFSJP8n99f+1O4EPFirCqiyZKcSvdaYPsmpb5DSZctFRIgwRjLsZ8skBGhGebET
         B8VXu1FSgKMhOyxYyb0N3XRpZW16pJhEozOdgXk6wYXikzC6c9BJGRg1ZNA3wMjUZDjW
         Uz5Q==
X-Gm-Message-State: AB4q+uGWayEzYjgupAnmyEiLpdtmVibCrqopD4x11QXCxmORUZMTBNQW
	zW7eQq+TcLc8rGZPx3FaXDSN6d7sawzKkArLZMSPltIWU+BFvHYW/8rtlidjnJhWBgyq6atmUVC
	mSeMOhDKPEqR1A0PHz0tDU2B5F4XXqMDhrxwDvQO8yacP2rxA2Xs/N80=
X-Gm-Gg: AZFdTZf8GozrY0SnusAYqtI4IArzD9uS4rCw2Cm7kNRCK9OjFkNT2//OyycwT50NeNx
	NujEqejEpEzyCtp6x61urV3mCaBKm1ynNaO5xTRgJtgxkVVXbVkBB/GsRZeeHHc6/tl0ps9S8Lm
	Nn0fhL15iIFv6b3QFkirdCwcfceecEEx8EYT6OnVt3SMVVJw7D1D2rnHgwXa6dSg5mXUo+PW0dR
	jwHbaLmpuQeB93rVNzBaG7mQvOH4MhaK2aJZf4kSc+czGQ9ynJIWSUr+cgvLiL0SCwuTppwX+OG
	8kt86UQ6dkpUKz93o9e8+H8RoJBpdutdGVIoIYQcDTfALxu2X5VH255RCCdyFmCIRU0VaFfSKtI
	K8wFWaTPrh6ILjMuVZlKCWPlP/q8ol/PC8fULFRcafuLCdu27uIv3EbOgUlawXJ9t9nEO/D1Cfm
	J3C6drFk2A+9oZUoIb5pXnBCbHsi+8yIyvSqMrZILRJFm9SJ6g5xABAp7bB7CE4Mf40+wWGrc75
	Tw+Kw==
X-Received: by 2002:a05:600c:a010:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bdb2557865mr101800365e9.18.1797842109820; Mon, 21 Dec 2026
 00:35:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206202237.3637455-1-samuel.holland@sifive.com>
In-Reply-To: <20261206202237.3637455-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 21 Dec 2026 14:04:57 +0530
X-Gm-Features: Aa3M54qKTxM_at7zNw6kEn7kwY9yQc-ukvhHwfpN5Qztfk7Jzdo4Z_CWgElnkz4
Message-ID: <CAAhSdy2vrYYGo9Zzji9LB1Cx7woB=d==10auQ7t-PmSVAjM-SQ@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi_console: Lock console_out_lock in sbi_putc()
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003511_988529_F49BACE2 
X-CRM114-Status: GOOD (  20.12  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgNywgMjAyNiBhdCAxOjUy4oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gc2JpX3B1dGMoKSB3YXMgY2FsbGVkIGZyb20g
aW5zaWRlIHRoZSBwcmludGYgY29kZSB3aXRoIHRoZSBsb2NrIGhlbGQsCj4gYnV0IGl0IGlzIGFs
c28gZXhwb3J0ZWQgYW5kIGNhbGxlZCBmcm9tIGVsc2V3aGVyZSBpbiB0aGUgZmlybXdhcmUuCj4g
VGhlIGxhY2sgb2YgbG9ja2luZyBkb2VzIG5vdCBhbGxvdyBhbnkgZGF0YSByYWNlcyB3aXRoIGNv
bnNvbGVfdGJ1ZiwKPiBidXQgaXQgZG9lcyBhbGxvdyB0aGUgZHJpdmVyJ3MgY29uc29sZV9wdXRz
L2NvbnNvbGVfcHV0YyBvcGVyYXRpb25zIHRvCj4gYmUgY2FsbGVkIGNvbmN1cnJlbnRseSBmcm9t
IG11bHRpcGxlIGhhcnRzLCB3aGljaCBtb3N0IGRyaXZlcnMgY2Fubm90Cj4gaGFuZGxlLiBBZGRp
dGlvbmFsbHksIGl0IGFsb3dzIGNvbnNvbGUgb3V0cHV0IHRvIGJlIGludGVybGVhdmVkLCB3aGlj
aAo+IGlzIHVuZGVzaXJlYWJsZSBmb3IgcmVhZGFiaWxpdHkuCj4KPiBGaXhlczogZTFlOGYxODEz
MDgwICgiY29uc29sZTogcHJvdGVjdCBvdXRwdXQgd2l0aCBhIHNwaW5sb2NrIikKPiBTaWduZWQt
b2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0u
CgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQg
dGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAt
LS0KPgo+ICBsaWIvc2JpL3NiaV9jb25zb2xlLmMgfCAxMyArKysrKysrKysrLS0tCj4gIDEgZmls
ZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2xpYi9zYmkvc2JpX2NvbnNvbGUuYyBiL2xpYi9zYmkvc2JpX2NvbnNvbGUuYwo+IGluZGV4
IGQ3NjA4ODVlLi5iZWYzMzEzOSAxMDA2NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9jb25zb2xlLmMK
PiArKysgYi9saWIvc2JpL3NiaV9jb25zb2xlLmMKPiBAQCAtNzksMTEgKzc5LDE4IEBAIHN0YXRp
YyB2b2lkIG5wdXRzX2FsbChjb25zdCBjaGFyICpzdHIsIHVuc2lnbmVkIGxvbmcgbGVuKQo+ICAg
ICAgICAgICAgICAgICBwICs9IG5wdXRzKCZzdHJbcF0sIGxlbiAtIHApOwo+ICB9Cj4KPiAtdm9p
ZCBzYmlfcHV0YyhjaGFyIGNoKQo+ICtzdGF0aWMgdm9pZCBwdXRjX3VubG9ja2VkKGNoYXIgY2gp
Cj4gIHsKPiAgICAgICAgIG5wdXRzX2FsbCgmY2gsIDEpOwo+ICB9Cj4KPiArdm9pZCBzYmlfcHV0
YyhjaGFyIGNoKQo+ICt7Cj4gKyAgICAgICBzcGluX2xvY2soJmNvbnNvbGVfb3V0X2xvY2spOwo+
ICsgICAgICAgcHV0Y191bmxvY2tlZChjaCk7Cj4gKyAgICAgICBzcGluX3VubG9jaygmY29uc29s
ZV9vdXRfbG9jayk7Cj4gK30KPiArCj4gIHZvaWQgc2JpX3B1dHMoY29uc3QgY2hhciAqc3RyKQo+
ICB7Cj4gICAgICAgICB1bnNpZ25lZCBsb25nIGxlbiA9IHNiaV9zdHJsZW4oc3RyKTsKPiBAQCAt
MTQ3LDcgKzE1NCw3IEBAIHR5cGVkZWYgX19idWlsdGluX3ZhX2xpc3QgdmFfbGlzdDsKPiAgc3Rh
dGljIHZvaWQgcHJpbnRjKGNoYXIgKipvdXQsIHUzMiAqb3V0X2xlbiwgY2hhciBjaCwgaW50IGZs
YWdzKQo+ICB7Cj4gICAgICAgICBpZiAoIW91dCkgewo+IC0gICAgICAgICAgICAgICBzYmlfcHV0
YyhjaCk7Cj4gKyAgICAgICAgICAgICAgIHB1dGNfdW5sb2NrZWQoY2gpOwo+ICAgICAgICAgICAg
ICAgICByZXR1cm47Cj4gICAgICAgICB9Cj4KPiBAQCAtNTAxLDYgKzUwOCw2IEBAIHZvaWQgc2Jp
X2NvbnNvbGVfc2V0X2RldmljZShjb25zdCBzdHJ1Y3Qgc2JpX2NvbnNvbGVfZGV2aWNlICpkZXYp
Cj4KPiAgICAgICAgIGlmIChmbHVzaF9lYXJseV9maWZvKSB7Cj4gICAgICAgICAgICAgICAgIHdo
aWxlICghc2JpX2ZpZm9fZGVxdWV1ZSgmY29uc29sZV9lYXJseV9maWZvLCAmY2gpKQo+IC0gICAg
ICAgICAgICAgICAgICAgICAgIHNiaV9wdXRjKGNoKTsKPiArICAgICAgICAgICAgICAgICAgICAg
ICBwdXRjX3VubG9ja2VkKGNoKTsKPiAgICAgICAgIH0KPiAgfQo+IC0tCj4gMi41Ni4xCj4KPiBi
YXNlLWNvbW1pdDogZDAxMzllZGYzMTY4YmI2M2RmOWIyYTQ5OWU5MDMxYTFhOGVkZDY1ZQo+IGJy
YW5jaDogdXAvZml4LWNvbnNvbGUtbG9jawo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+
IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5z
YmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL29wZW5zYmkK
