Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D3B606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 05:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RmgJwzLA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VdoPlNE4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8d+SvzHx4iP2O2czoEzIBHzv6HTBzIrYTW9okOejU0w=; b=RmgJwzLAFXEA2dy80wC+rCPQac
	T6af98wCeKj6WG1Kmokmz+OGFc4O7vQV9KfqTijdYqOeRv2kIYiPDLouUHH4EdGc3xMsa8gn2nLww
	LeQYRIkUnpzMFcGff4iTLerqpTBCSdvQTYjhEtVfPJ8tSbMIdXZHpAo12ZqL11nSgfuw23ZQOyvTm
	2iOxUe/JJ6CipcAApg6zEWeY41KjMA9TpBN7iSe68R8UKM18duJrHcBqCxo/LAM7jrCfE/s/Yxo/A
	NnOBmqkvDh7rGfvgzG7IaWAKH40lRJaOeBvXY01pJOA2zvKs5Vt2aCYMV+CEEHKM32OIgnfrnzDex
	yid2lhHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxbj-0000000G2QN-2FBs;
	Fri, 25 Dec 2026 05:12:47 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxbh-0000000G2Q0-2eMZ
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 05:12:47 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bd84544573so23341215e9.0
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 21:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798175564; cv=none;
        d=google.com; s=arc-20260327;
        b=TxAMpEWnDrmxHVtd1auLL1bsnCq7rWeKtENxOzrkCWKzcpRouzcp8pFzSTUgfktdrE
         jmkDRuCyTMxI2R1HtBsKliUusWqZcR8K77Fvjg+F6EtvCQyHNv7cLs4j6UFe5sVFJFSa
         h2AIoi+PthykZJefPrDC/c6J2+bjt1iNp7O/XsvUK96aBKrnl5/hFPmYyu97qNY7vb2o
         rnwpgGHIkKuRPQAppaSPunRqjM9XCyN8jsntO5ABVIU+IH4kePHcF3rMlAbC9ZL2K24W
         JsWw3L7yEQHhgzH5Nn3VLHch5I1mS0YZc08/5P12QFg5Uhszx4wdA7JydBHZpqEdK0Id
         BWdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XrLkFFX1ota0/M6+5ZIW6m7PmbYyHS5iCobj+DSyXzg=;
        fh=7goSbiOhTdyHwg+g9pgBXnE/+kUqP7xDcYsecKm+HWA=;
        b=s+YHkXtwB1KLgD8i46SAN7bIE22a0LdPSzPUheZV2tyqGvMfHwu+cktOqkqDH7LPFX
         +pVS5FObXaOfRoIEAhFYIyY6kPCWKFpRejwv7OMmo8YWJ8ZNjm8V1ohZs+16azXQIV9R
         sgg6PIRMdH3tFG1o44BXoX3CHEs71521/DZZ6pmfyyyoPkM8YCTuiZGYYpf+9WQbK2h1
         EAAhVil1fF5oJwCrmEtN8r/vFMi7Dkl2efOMqOWI4UCPMBx5zDUkDQWL5iCsW48HXN0W
         myhg1T40ZlRO8hNwpYZs2kJ3iIbi1jzaVG/geRQtULJguS/QJaATpl1VuSfJSTqjtipn
         KNDA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798175564; x=1798780364; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XrLkFFX1ota0/M6+5ZIW6m7PmbYyHS5iCobj+DSyXzg=;
        b=VdoPlNE4dIQGCRbpv37tJ8i3ftlq6chnpzL5RMlL9fkAO6i7rGveINz7C0gqSch7xo
         Ir+DQO2uUy4n+6XBXFzq8qpljiudlCbi1Mwccbbs0CVvHZ2v0GtGJf7oWBM1+k3xOmhC
         SqkU7JPaA1gFi09U8lZG6aaHRA8ODLY4W2U6atfKq67kIWSmFBo5RmJHAQPkdY2LL4Di
         eWZrNw29cijUeknK+7s3ALPmQ+R+5kpypJK2PFW/CMtclL96bAsRa526swcyWGs+ezLB
         pmXzxcv+oN0T1exphim/oS5PXTItEfdZdckWfSm2vU/XGygKwizrhzsC49H4WEfu06Rr
         b4ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175564; x=1798780364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XrLkFFX1ota0/M6+5ZIW6m7PmbYyHS5iCobj+DSyXzg=;
        b=K/kpptNWGAMSwEpDuoSuA1dlFeWxPAm0UixylQe3PHjQlGGvyatxeTkSnsM7tKzPeu
         C3dLQOOOYCuq5IWnTvlt3dfBVM4XosfcFatMYgREHzE7DCSFjuwr8NPk/8eN1gVGgiGj
         CSmTJbCExBU/KyOsE6l3aVX+B2OxGqLo0IiaPCrAwTUeDdACwXjmoCL2eLWzsuIBIAgR
         Ll5b7yWFu3iDOYO3wwDnwQ5dX3s26V1aFiHC+OmeLDolAmwTxMNwa1NIgTGWBTy7fJCZ
         XaF6UrfFEp5GqhD6Ji5QxVBKGBT7PXJMyPyczohBs0K8ayJPFb4+w56QzVSHw6u9w3nS
         nKJw==
X-Gm-Message-State: AB4q+uGQ9jTmZi3bCdIgn8nK5RN8ygB9FQ9I0M7pk9qQhlOBt5HzPB2c
	ii/avUXVupwZPHpmofwW6+ce6/I98Mh1CEu9tMEnCKN1oNX1otzxl+eOPI6uL9qYsob4NjqR/Wp
	uL5M6T056LIEPasXKhyZOKmyaTZnAviKKUINygm9PYiOtAh1W3M39fEGoSA==
X-Gm-Gg: AZFdTZecWU02FBDN5qUJBExhUPWfysVAoulhQP51Sdn4LZs1qj4NZ6RBT39NBI/RZN/
	HmO8EOKKRLXTlsVDH1D6BOdfdK5q0jvu6BeiSKKtIcRsHmZZbzzS6Op3PeD9BfljTK2uzF1MYIG
	2mZ3+TXf7DljnMnUZUQoP4MNy9BGmkF1dAQ0zjVyiQlJUwagPExx14zun/88qm7xNdyKW6IMcRY
	c87nZ9HBhduAF70l3jmXt0aoy1vbaqlDGtO92MiyexnXuumC1iz752wsLLLEi0A5xNu4uaMUiWS
	/iHtwY5vcoI1XFdwutLqLEMTwAf4Bp92BS33sxGn3RWnFApH84PT0lh5LnsQYXhma6yvigOYjZ0
	7ts9W+rhlSNs8i/9w8TOq1uBydVbYQDrV3j100Yv14acbhYS+Y/n59mZp2PQ05Ht8ysnutU30DX
	lF64cipSdmIzLdMQstxFJU1JELjRBTG7ZDnLcSsrQVsvrpibehIWxw42PrPtwMuHmbpxpa0Q1Gw
	TOmxQJK9kUwweVb/H4J89YLSA==
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id
 5b1f17b1804b1-4bdcf8bed1fmr185471985e9.31.1798175563777; Thu, 24 Dec 2026
 21:12:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214165436.111932-1-clement.leger@linux.dev> <20261214165436.111932-2-clement.leger@linux.dev>
In-Reply-To: <20261214165436.111932-2-clement.leger@linux.dev>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 10:42:32 +0530
X-Gm-Features: Aa3M54o3dnSmih5oVc8F0PipON_3p37jbpbDm0c5rZxFcfqCMMrguumS8FegVyU
Message-ID: <CAAhSdy1BVRNo_hDGENjg54MxCeb813f=02=wHs9gE7mOPnmGXA@mail.gmail.com>
Subject: Re: [PATCH 1/2] lib: sbi: sse: Check sbi_hart_protection_temp_map_range()
 return value
To: =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_211245_709985_66A04C09 
X-CRM114-Status: GOOD (  17.55  )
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

T24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMTA6MjTigK9QTSBDbMOpbWVudCBMw6lnZXIgPGNsZW1l
bnQubGVnZXJAbGludXguZGV2PiB3cm90ZToKPgo+IEZvciBzb21lIHJlYXNvbiwgc2JpX2hhcnRf
cHJvdGVjdGlvbl90ZW1wX21hcF9yYW5nZSgpIHJldHVybiB2YWx1ZSBpc24ndAo+IGNoZWNrZWQg
aW4gdGhlIFNTRSB3cml0ZS9yZWFkIGF0dHJzIGZ1bmN0aW9ucy4gVmVyaWZ5IHRoZSByZXR1cm4g
dmFsdWUKPiBzbyB0aGF0IGFueSBpbnZhbGlkIHJlYWQvd3JpdGUgYXJlYSBnaXZlbiB0byB0aGVz
ZSBjYWxscyBmYWlscyB3aXRoCj4gU0JJX0VJTlZBTElEX0FERFIuIFRoaXMgY291bGQgaGFwcGVu
IGJ5IHBhc3Npbmcgc29tZSBtZW1vcnkgYXJlYQo+IHN0cmFkZGxpbmcgb3ZlciBib3VuZGFyaWVz
IGFuZCByZXF1ZXN0aW5nIG11bHRpcGxlIGF0dHJpYnV0ZXMgdG8gYmUKPiByZWFkL3dyaXR0ZW4u
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXgu
ZGV2Pgo+IC0tLQo+ICBsaWIvc2JpL3NiaV9zc2UuYyB8IDEyICsrKysrKysrKystLQo+ICAxIGZp
bGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1n
aXQgYS9saWIvc2JpL3NiaV9zc2UuYyBiL2xpYi9zYmkvc2JpX3NzZS5jCj4gaW5kZXggNzY3ZWEx
MjguLjA0MjIxOGFjIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX3NzZS5jCj4gKysrIGIvbGli
L3NiaS9zYmlfc3NlLmMKPiBAQCAtMTAyMiw3ICsxMDIyLDEyIEBAIGludCBzYmlfc3NlX3JlYWRf
YXR0cnModWludDMyX3QgZXZlbnRfaWQsIHVpbnQzMl90IGJhc2VfYXR0cl9pZCwKPiAgICAgICAg
IGlmIChyZXQpCj4gICAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4KPiAtICAgICAgIHNiaV9o
YXJ0X3Byb3RlY3Rpb25fdGVtcF9tYXBfcmFuZ2Uob3V0cHV0X3BoeXNfbG8sIHNpemVvZih1bnNp
Z25lZCBsb25nKSAqIGF0dHJfY291bnQpOwo+ICsgICAgICAgcmV0ID0gc2JpX2hhcnRfcHJvdGVj
dGlvbl90ZW1wX21hcF9yYW5nZShvdXRwdXRfcGh5c19sbywKPiArICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2YodW5zaWduZWQgbG9uZykgKiBhdHRy
X2NvdW50KTsKPiArICAgICAgIGlmIChyZXQpIHsKPiArICAgICAgICAgICAgICAgc3NlX2V2ZW50
X3B1dChlKTsKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUxJRF9BRERSOwo+ICsg
ICAgICAgfQoKVGhpcyBpcyBhbHJlYWR5IHRha2VuIGNhcmUgYnkgY29tbWl0IDFhOGU4YTBlMDgx
MiAibGliOiBzYmk6IGNoZWNrIHRoZSByZXN1bHQgb2YKc2JpX2hhcnRfcHJvdGVjdGlvbl90ZW1w
X21hcF9yYW5nZSgpIi4KCj4KPiAgICAgICAgIC8qCj4gICAgICAgICAgKiBDb3B5IGFsbCBhdHRy
aWJ1dGVzIGF0IG9uY2Ugc2luY2Ugc3RydWN0IHNzZV9ldmVudF9hdHRycyBpcyBtYXRjaGluZwo+
IEBAIC0xMDUwLDcgKzEwNTUsMTAgQEAgc3RhdGljIGludCBzc2Vfd3JpdGVfYXR0cnMoc3RydWN0
IHNiaV9zc2VfZXZlbnQgKmUsIHVpbnQzMl90IGJhc2VfYXR0cl9pZCwKPiAgICAgICAgIHVpbnQz
Ml90IGlkLCBlbmRfaWQgPSBiYXNlX2F0dHJfaWQgKyBhdHRyX2NvdW50Owo+ICAgICAgICAgdW5z
aWduZWQgbG9uZyAqYXR0cnMgPSAodW5zaWduZWQgbG9uZyAqKWlucHV0X3BoeXM7Cj4KPiAtICAg
ICAgIHNiaV9oYXJ0X3Byb3RlY3Rpb25fdGVtcF9tYXBfcmFuZ2UoaW5wdXRfcGh5cywgc2l6ZW9m
KHVuc2lnbmVkIGxvbmcpICogYXR0cl9jb3VudCk7Cj4gKyAgICAgICByZXQgPSBzYmlfaGFydF9w
cm90ZWN0aW9uX3RlbXBfbWFwX3JhbmdlKGlucHV0X3BoeXMsCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mKHVuc2lnbmVkIGxvbmcpICogYXR0
cl9jb3VudCk7Cj4gKyAgICAgICBpZiAocmV0KQo+ICsgICAgICAgICAgICAgICByZXR1cm4gU0JJ
X0VJTlZBTElEX0FERFI7CgpTYW1lIGNvbW1lbnQgYXMgYWJvdmUuCgo+Cj4gICAgICAgICBmb3Ig
KGlkID0gYmFzZV9hdHRyX2lkOyBpZCA8IGVuZF9pZDsgaWQrKykgewo+ICAgICAgICAgICAgICAg
ICB2YWwgPSBhdHRyc1thdHRyKytdOwo+IC0tCj4gMi41NS4wCj4KClJlZ2FyZHMsCkFudXAKCi0t
IApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
