Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4378606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zn96+NSC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=H4OXn9HE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7mGZkFYP24THGIoh+bc1MwR/7lz8dBaCA13j4Gnfkn0=; b=zn96+NSCa3AbsfmTB+sWvfN8fF
	+vtrdEa/CCvlwS/jk71JIafGzt2zYjOlFnPa7Bhe1pWC+CeXxfMiH/+zJKlxS6IlYYz0bkKNhMb1B
	OVXNCiFHBUPDI4hwJATOU4Eacs+v0WnUB3Wgq6VQ234IzRZATvxNRl+uS6WAHJSM4ll63Fdvbcntc
	KykAmICflWMBHKdegk2Yu8aHzLyyANaDi3J7tRMGRunAiNL8sBsRCs04SANm9+OWUed1WRK8cVle5
	hiXT5P5GRo6Av3+jztOttiRDZ9IICSP6Mz0msF1mgkHnsa4hkP76YzN0SjT+ViXHZXh1/DQjF9kx5
	fVy1wSog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNZ-00000000e81-4BCl;
	Fri, 11 Dec 2026 12:05:37 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNX-00000000e7Z-3qGb
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 12:05:37 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a358881793so495170f8f.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 04:05:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990734; cv=none;
        d=google.com; s=arc-20260327;
        b=O3ntW6haXpElVMDiwnbRSfavwbgjx9ejQ7Yh9PZbaj72SqVN+D3miIM93JV0Zhv1pT
         HwhphUQAaC/LvqiwmQJCuiWVwYupUHO6qTio4a4zL60nU3GPv1K1mALtnMl7PkQQiAof
         u1yJlzypgTckuly8OEYrGmgYGtsirnjib/5FLxor5sTBzSFzGiukVBINKcjbl5E5vPR4
         0F3c/mB5yj4uUKzQwYjLr6myZe7bWSq6SKNosUWWD3e63HEDHUqfblxwi17XhEb70cnD
         cvb0nNfWZsfDpjrGWm8KH6Zh7KT4XgWVmKPbrhAtfBkchWWV7s+06+F30ulnd/LLEJ6C
         8M9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GQ/taDr/V30KRendQVILjZVVtTnEGzz4KM/eLgKAX0k=;
        fh=hAP2YcDDJlgYLvL9eAVf0bcD6hKhF0jf14e1pyZ2VBc=;
        b=GNU5crMhMLbRGwsxTLL79ar1DptfpkYu25etprR1AO+WGI+agynonjw2duJApEXUfK
         TcIxC/sYkS1qGr4P8CXGdalex8RBOh3ACAJrKYJJ6cqrjkR8ipGlaZKEHu96UQQyk8iM
         zB/mcb3A1iicL0geG745xo9AHstlD9UuB2BLJkH7goXuKdlqQUrFK817C9sCwHyX3PRr
         kRDL4d59ZrJGaQhrr9fIED5LHeTV6NvJ5ikbyaAAAwRxHKWC0sH2NxVq9UDKTeERjZSB
         T++Y07XKEWtXExaN7MZIr9mlF3/EkjJYWmfxrUCykIZuGzIW7KHb7rhwYoEOCs2RA3iu
         hoRg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796990734; x=1797595534; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQ/taDr/V30KRendQVILjZVVtTnEGzz4KM/eLgKAX0k=;
        b=H4OXn9HEWkqBrI+TsTSZTlFiTxDWNxVO7lRLGXFDn9LcyFPxWgCGokrBBOHCf4JcEm
         aTZQAmnIq0Spnc88L9fXS+38S+5DC9GZjQYml9HazCiQHZepO85RAwYIequ7lXmGjqjW
         NkhbmVWmhNkkFg6V7B0saOtDcXkbOpXzli60ioozRID6rPg/ALxLBLYua5QVlnA9vHVk
         V+6XrFjtAX855UzNb+lv0YD4EaQUr7G5kqcs6eWPNsdiRbY/zSETAQVFclxT2BNsZfDt
         eHuNWzLw36OD/ojxyHDuGCjIN/2QDy0GW8Qa2gGdbyptWGp4McsSLCfPlOAL5DKjzw2r
         GIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990734; x=1797595534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQ/taDr/V30KRendQVILjZVVtTnEGzz4KM/eLgKAX0k=;
        b=sA4EH4Y5BRmomqLjIug3H6iUByPYxiJ+Y0n/QJt4SylvmciSPRiYy3SLhHbJD/IoEE
         LCvFwSDvVkYJc0P9iNqWABX2HqH5KZa+0q62pl3TBIsDwOnE7sbdIM0KoKaQC3Ux5k4U
         2GXLll8G67I8plLclI6p/mKlAfliW4T65uSe5VNiayoyBEyRwcnaO2xV447q7V3ly4uq
         iYzu1ykY0S5r3x7rBwJ8KD8U/Amf+WNGUgme/p68fCxg4Yf5SvJd4DLES3Q5nnZtqAzG
         Qxa5vl04+5EDzjgEafK2QKJIXEef04wRPReXcHoDk1TEL4tztWKbUdL3+X/rz7f256ok
         sZDw==
X-Forwarded-Encrypted: i=1; AL+hErHP1B/bAxyOju6/hjy5kjPpQ1qfK6ER/AAB3umbX34HGKmMJmpMQ65+NWp92pzOTsa1a80xfIiM@lists.infradead.org
X-Gm-Message-State: AB4q+uGIREhRxpR1MWPOvWXIsgpulm/2NY/0wLF+XIrrIUH2dM8ULvbQ
	xe/vv6FOjMv4hyyiz3dSKcZXqVkOT/mL3yIIf6PIm/i/eYWsunXr0wYv1CFFrP0LC6aUTYSY3/q
	WdvmpaVzVElEMUdnimd7UBkmBDBl+S0OJqewpLiXe9A==
X-Gm-Gg: AZFdTZfMjz67tKsckQoWgj4jo232JC6D/651w6G7FQyUma4pzeUpTeFmEcMZgI2KquU
	68Rhx8236qs3nB+gale6Wu9nTJsgaBSHme/nX9zJ4CqPcWjm1gKLG3aDBEq/OkZ31k/L0OuW7Wr
	xMhFyb6yty1M5lMlDZQO97IffQmqLWmJ1EPPwZvvlvhMZfLO6XNWdFBHYyy15Zj4MgYXpJ8gbyh
	R9qu4jS1VzQzNUacaMCwavQizQ+ABwR2U+r7iC0i/0kqd15dH7X3SEIy+ROgt+R8OIjBnugjQGC
	CuG3Rh3/aBSxHpImNJPj1WIDlJ5n/wN09aCzKpuMy4Mga9sW3DIKUsAI2Lu7aM68enbHMFkOLcO
	cq/mvp6hkd2S81w6tuvNXjk+xJQ5wfrx4mBVNRw3DGkW1HkoToKVjnx4I1A59Uta8PbOWgtIq72
	kjmqolgx+cTg/S5+LZ+Oi60BUAIER32vIzJv7tYMu088uuuppPfyMB5Mk=
X-Received: by 2002:a05:6000:2503:b0:4e4:13d5:d8b6 with SMTP id
 ffacd0b85a97d-4e413d5d8d0mr1257414f8f.28.1796990733957; Fri, 11 Dec 2026
 04:05:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028000329.504700-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261028000329.504700-1-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 11 Dec 2026 17:35:22 +0530
X-Gm-Features: Aa3M54pJJR713yii9ZITEQ4d7QQNNaj9GO61NZXxyWvZ4oW5fXhvrxXYS3On2NU
Message-ID: <CAAhSdy1qA-OQVYiw80J1bsSJeu5iojRvwQDbUOKwrACWzaAn4A@mail.gmail.com>
Subject: Re: [PATCH 1/1] lib: sbi_domain: logical constraints in sbi_domain_context_exit()
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_040535_983213_84ED2532 
X-CRM114-Status: GOOD (  15.88  )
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

T24gV2VkLCBPY3QgMjgsIDIwMjYgYXQgNTozM+KAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBXZSBjaGVjayB0aGF0
IHRtcCBpcyBub24tTlVMTCBpbiBvbmUgc3RhdGVtZW50IGFuZCBpbiBhIGxhdGVyIHN0YXRlbWVu
dAo+IHdlIGhhcHBpbHkgZGVyZWZlcmVuY2UgaXQuCj4KPiBJZiBoYXJ0X2NvbnRleHRfZ2V0KCkg
cmV0dXJucyBOVUxMLCB0aGUgaGFydC1kb21haW4gY29tYmluYXRpb24gaXMKPiBvYnZpb3VzbHkg
aW52YWxpZCBhbmQgd2Ugc2hvdWxkIHNpbXBseSBjb250aW51ZSBpbiB0aGUgbG9vcC4KPgo+IEFk
ZHJlc3Nlcy1Db3Zlcml0eS1JRDogMTY4MDc5NSAoIkRlcmVmZXJlbmNlIGFmdGVyIG51bGwgY2hl
Y2siKQo+IEZpeGVzOiA1NWI2YjczNDM1ZWMgKCJsaWI6IHNiaV9kb21haW46IEludHJvZHVjZSBk
b21haW4gaW50aWFsaXphdGlvbiBvcmRlciIpCj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2No
dWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgoKTEdUTS4KClJldmll
d2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBh
dGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4gLS0tCj4gIGxp
Yi9zYmkvc2JpX2RvbWFpbl9jb250ZXh0LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX2Rv
bWFpbl9jb250ZXh0LmMgYi9saWIvc2JpL3NiaV9kb21haW5fY29udGV4dC5jCj4gaW5kZXggOTg3
YWM3ZmEuLjg4YWZiYjYzIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2RvbWFpbl9jb250ZXh0
LmMKPiArKysgYi9saWIvc2JpL3NiaV9kb21haW5fY29udGV4dC5jCj4gQEAgLTMwNyw3ICszMDcs
NyBAQCBpbnQgc2JpX2RvbWFpbl9jb250ZXh0X2V4aXQodm9pZCkKPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGNvbnRpbnVlOwo+Cj4gICAgICAgICAgICAgICAgICAgICAgICAgdG1w
ID0gaGFydF9jb250ZXh0X2dldChkb20sIGhhcnRpbmRleCk7Cj4gLSAgICAgICAgICAgICAgICAg
ICAgICAgaWYgKHRtcCAmJiB0bXAtPmluaXRpYWxpemVkKQo+ICsgICAgICAgICAgICAgICAgICAg
ICAgIGlmICghdG1wIHx8IHRtcC0+aW5pdGlhbGl6ZWQpCj4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBjb250aW51ZTsKPgo+ICAgICAgICAgICAgICAgICAgICAgICAgIGlmICghZG9t
X2N0eCB8fCB0bXAtPmRvbS0+aW5pdF9vcmRlciA8IGRvbV9jdHgtPmRvbS0+aW5pdF9vcmRlcikK
PiAtLQo+IDIuNTMuMAo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
b3BlbnNiaQo=
