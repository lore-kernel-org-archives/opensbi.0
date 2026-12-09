Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B543606A31D
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fjbj9z6k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=N6z2KyLI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lNCW1L4iUg96F9ai515w5+HovdcX98xsHPrVLuZIxwg=; b=Fjbj9z6khbS6dqvwTsPs3fRfhz
	MpwVTBxcGQo5riVcoI2+RzyU3IH4veViL23L637Aogv3lJLCScnlJPDu6IfYlYq6Eb/8X8BF73Q9W
	2bF72kRntDjQ2X9BgPpmJAPswyhVuqJf/8EUFg9V6hEc/mub17lx/LhExYnmESQ0U5W6KKzpAJCgn
	vLzAQE4TPSwmK0XS/0P8QDShrRWp3rLRpo7zZW1G1Qz074+Hd+JbXT+f5PCi8tjp5eE7YZMSUd08A
	/mgRZkzHQAYfrEZCPzxw6FcHHwywxdBa1B2Mys0G4W8zw+cCnOSRaQi/qpR9thMXkY9s1XbiqZUFL
	PIR+iXsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6N-0000000CYuE-2q2d;
	Wed, 09 Dec 2026 16:01:07 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6K-0000000CYrD-2uQd
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:06 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c3974c774fso726902e87.3
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 08:01:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832062; cv=none;
        d=google.com; s=arc-20260327;
        b=NM4e7e1jBW81EPK7ptgwvIzsjnt1xOpxK8PB7DdYDU7aM6TLyABcj10pkBwdsFsA9O
         d2oWkHd81XhZsT6Y4w6krQgXUyP6SwZOM+BbfgCAw7K6HC+EO6Lr8d0rgL5qz9PMe0eX
         D18IjVhQ4KSoW9qrnjGRDEnlscxrsrTeJzx4BYTlWh+1qBHWd+jN9jn2IKg6c3xkQrb4
         2uIBDb6Y5w8ihGn59P+tVVGLmOJKdfGAMKXECV+jobpbuM2Uzmh632AiDutazRO58RE+
         WD2WExpYU+IORACG54zsCIPo7UCOuRXUryxFoREIpqSKB1nXm6dtB9ypIL8sFGg5vuT5
         o9yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YrCT4AwCQaHD1s6JC2zPbe/nuAw54qq4vYuSWpzDcA8=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=jSgjgj7wXl9Egatp9wdtGQWz4Slw7LPSjhd49pjrXHlgcC8jLkX/ozhFRx23OfbohT
         omlW1V8IVH4n4wPu8Dk6vrKVNgL3+8KjeP+HAfUTtUDQuHma+LJVkhQ5phk+jrvUeAXi
         A44d04BZbf4HGrZQIgvJ64tR0+eXzNXNqQVEQkv51wEJJQb9j1TyaDfJ1jhe4OhfS71x
         Zo1UCLO3Kfm/BV1FmlorNCLtIRAcB6O8Y6rGY6Bn/+qy3hPO50XqKlphnzwfpVAyDaHj
         5fvXTyJio6e2aRYFzoyam/D2+i/ZesHvMr2AfljOIhjV4KwDZZTLBOx912IXFWMyG1iw
         CmpQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796832062; x=1797436862; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrCT4AwCQaHD1s6JC2zPbe/nuAw54qq4vYuSWpzDcA8=;
        b=N6z2KyLIJJPO0eQhpD0iFc6QKSW+PdBVVudmSkC5CJ4+CIOOfNB9uI4IdfnAZt/pSo
         woWQ/TKCyoOSNSqVa4bb8aggEy0OwOOiIFoaYVORHl0JsMFglwESMqjlB7uBJDvhW5iB
         gENHVuVJAgeDdSgjGtEr5mtafuTHymUUrftndgdoncaKTDhhGZQvBtK//RZLr1HsveMa
         EuyuOT8KO3z9idgN8i7/upuJUQ4V3pF7YtmUES3GpJm/IPrbuyYQijyQKcTVnlN0DA2T
         0+s4QBk7uq7s7SyHlS4m7YT0Btel7RLsCPUuWzcCZhHvm2ZUH9K8RlccnEIsr2vVjWO+
         anDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832062; x=1797436862;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrCT4AwCQaHD1s6JC2zPbe/nuAw54qq4vYuSWpzDcA8=;
        b=AvduYQ6c5d9nXMKAqTJdXF/jgF0V7ajOVmlZW5NffsXqOxTl8qfsXJ/db0ZBOFH9tQ
         kuy00kX6NCSl2fa2ZnaFPIgERmSM2n2Tz7+Oj1FQ0j75UlwVLr7HP98EJGv33KWZ8NZs
         CsnH1EgNCjuu3X+DDPcF0+zmiiJBsunQJYVHp6cBx48flY/QHJtHPpYDUshqfpf0dMra
         w65u8dHD9l7Zt6b04UF9eQ85p1Y/u5T1MocyUTnEcpYcDb1Z4NuwmrJUFWDbDpGyf2Ed
         xASZ5arVMewibomXDqaM0VrI4trtfjdUOBrPwKYB6LAFWRJWB6ABAbPaoQJaTd98yGId
         8N2w==
X-Gm-Message-State: AB4q+uHDrf+qUF1HThkxCFTTSr446ip2ARXa6/n5cIqXeFau8OlEjOl0
	qB3v/8DrN2m8/iZSLKwS153ZUNPUCGRcUaRUAc7BGVxJWC5tiVo8dQYI7sMQZzwz90AtIop8oR5
	/s6yQmdPEwjiOV0CHRuC+7dI49XXgZkPTxDY6f13uoXOWdSrptbOZphgg4Q==
X-Gm-Gg: AZFdTZe8A6dWmM88hOZn/Oc8owJ9sf59qKXTTcrMxI1UOsA9QrPPmIVle60Up4hYKAF
	RCsv13u964kcjwL7KmNNM/IxmJXLeDJt3UpbQu2UoywebTl1RU7bf7Nuh1TGqT/ZZBkzcZuDVT8
	q0DibzD5kykgZcpYE6ONNuKZn2pTpRd63x76jgHoimCCZRQNFxLJrCF+LOer5N8qXHT08S2xEwf
	qIaxhL6JtqSnJEjj3GHifCt+HAW2EQcIc5uya8QzbY13zzlA4w0ubvB21Rthv44PVDKKlsQaWvB
	3Mu/IKpqwBSDGmptpfYaIi1H/B7SPC92ce3GlGUtR+uxST1HhRVqLqJDPoHBdAM8uuWdEVJiHQp
	X5AGWFHvbLUjUnCciyfmU+q8seoWBfCZZE3KDqBWk/DqJ+ig9+j6qeC0YAoGXie+Xnc82TFWndK
	vngEAryOzIiDGus8LfMONQFGjnw2x3Fw+OgvATPtMg6/F5wGQjMl5r3xQ=
X-Received: by 2002:a05:6512:3d26:b0:5c1:606b:ae8f with SMTP id
 2adb3069b0e04-5c3b4a715e8mr854055e87.7.1796832061550; Wed, 09 Dec 2026
 08:01:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261014113100.2192229-1-samuel.holland@sifive.com> <20261014113100.2192229-4-samuel.holland@sifive.com>
In-Reply-To: <20261014113100.2192229-4-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 21:30:48 +0530
X-Gm-Features: Aa3M54q_qmrADzjhqTu7sxkVLIXdVQuaYTtLUdpDBnLw5TJbx7Lzp73AsLvxkLU
Message-ID: <CAAhSdy3PQ7y4WR-63zmOyQKPwesbqW-fbqcpidRrPSSvdJvYGw@mail.gmail.com>
Subject: Re: [PATCH v3 3/7] lib: utils/fdt: Indicate when cached FDT blob
 offsets are valid
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080104_788685_20CF1B5D 
X-CRM114-Status: GOOD (  21.59  )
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

T24gV2VkLCBPY3QgMTQsIDIwMjYgYXQgNTowMeKAr1BNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IER1cmluZyB0aGUgY29sZCBib290IHByb2Nl
c3MsIGRhdGEgc3VjaCBhcyB0aGUgQ1BVIG5vZGUgb2Zmc2V0cyBpcwo+IHJlcGVhdGVkbHkgcGFy
c2VkIGZyb20gdGhlIEZEVCBibG9iLiBDYWNoaW5nIHRoaXMgaW5mb3JtYXRpb24gY2FuIHNhdmUK
PiBjb2RlIHNpemUgYW5kIHNpZ25pZmljYW50bHkgc3BlZWQgdXAgdGhlIGJvb3QgcHJvY2Vzcy4g
SG93ZXZlciwgYW55Cj4gY2hhbmdlcyB0byB0aGUgRkRUIGJsb2IgbWF5IGFmZmVjdCBpdHMgc3Ry
dWN0dXJlIGFuZCBpbnZhbGlkYXRlIGNhY2hlZAo+IG9mZnNldHMgYW5kIHBvaW50ZXJzLiBBcyBh
IHJlc3VsdCwgYW55IGNhY2hpbmcgbG9naWMgbXVzdCBjaGVjayBpZiB0aGUKPiBGRFQgYmxvYiBo
YXMgYmVlbiBtb2RpZmllZC4gU2luY2UgYWxsIHdyaXRlcyB0byB0aGUgRkRUIGJsb2IgZ28gdGhy
b3VnaAo+IGZkdF9nZXRfYWRkcmVzc19ydygpLCBwZXJmb3JtaW5nIHRoZSB2YWxpZGl0eSBjaGVj
ayBpcyBzdHJhaWdodGZvcndhcmQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8
c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRl
bCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KClJlZ2FyZHMsCkFudXAKCgo+IC0tLQo+Cj4gQ2hhbmdl
cyBpbiB2MzoKPiAgLSBOZXcgcGF0Y2ggZm9yIHYzCj4KPiAgaW5jbHVkZS9zYmlfdXRpbHMvZmR0
L2ZkdF9oZWxwZXIuaCB8IDMxICsrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQo+ICBsaWIv
dXRpbHMvZmR0L2ZkdF9oZWxwZXIuYyAgICAgICAgIHwgMTkgKysrKysrKysrKysrKysrKysrCj4g
IDIgZmlsZXMgY2hhbmdlZCwgNDEgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKPgo+IGRp
ZmYgLS1naXQgYS9pbmNsdWRlL3NiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oIGIvaW5jbHVkZS9z
YmlfdXRpbHMvZmR0L2ZkdF9oZWxwZXIuaAo+IGluZGV4IDEyNDZhYjY5Li4yNjNlMDdjNyAxMDA2
NDQKPiAtLS0gYS9pbmNsdWRlL3NiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oCj4gKysrIGIvaW5j
bHVkZS9zYmlfdXRpbHMvZmR0L2ZkdF9oZWxwZXIuaAo+IEBAIC0xMSw3ICsxMSw2IEBACj4gICNk
ZWZpbmUgX19GRFRfSEVMUEVSX0hfXwo+Cj4gICNpbmNsdWRlIDxzYmkvc2JpX3R5cGVzLmg+Cj4g
LSNpbmNsdWRlIDxzYmkvc2JpX2RvbWFpbi5oPgo+Cj4gIHN0cnVjdCBmZHRfbWF0Y2ggewo+ICAg
ICAgICAgY29uc3QgY2hhciAqY29tcGF0aWJsZTsKPiBAQCAtMTA2LDE0ICsxMDUsMjggQEAgaW50
IGZkdF9wYXJzZV9wbGljc3dfbm9kZShjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2Zmc2V0LCB1
bnNpZ25lZCBsb25nICpwbGljc3cKPiAgaW50IGZkdF9wYXJzZV9jb21wYXRfYWRkcihjb25zdCB2
b2lkICpmZHQsIHVpbnQ2NF90ICphZGRyLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgY29u
c3QgY2hhciAqY29tcGF0aWJsZSk7Cj4KPiAtc3RhdGljIGlubGluZSBjb25zdCB2b2lkICpmZHRf
Z2V0X2FkZHJlc3Modm9pZCkKPiAtewo+IC0gICAgICAgcmV0dXJuIChjb25zdCB2b2lkICopcm9v
dC5uZXh0X2FyZzE7Cj4gLX0KPiArLyoqCj4gKyAqIENoZWNrIHdoZXRoZXIgY2FjaGVkIEZEVCBi
bG9iIG9mZnNldHMgYXJlIHN0aWxsIHZhbGlkCj4gKyAqCj4gKyAqIElmIHRoaXMgZnVuY3Rpb24g
cmV0dXJucyBmYWxzZSwgdGhlIHN0cnVjdHVyZSBvZiB0aGUgRkRUIGJsb2IgbWF5IGhhdmUgYmVl
bgo+ICsgKiBtb2RpZmllZCwgYW5kIGNhY2hlZCBvZmZzZXRzIG11c3Qgbm90IGJlIHBhc3NlZCB0
byBGRFQgYWNjZXNzb3IgZnVuY3Rpb25zLgo+ICsgKgo+ICsgKiBAcmV0dXJucyB0cnVlIGlmIHRo
ZSBGRFQgYmxvYiBoYXMgbmV2ZXIgYmVlbiBtb2RpZmllZCBkdXJpbmcgdGhlIGV4ZWN1dGlvbgo+
ICsgKiBvZiB0aGUgZmlybXdhcmUsIGVsc2UgZmFsc2UKPiArICovCj4gK2Jvb2wgZmR0X2NhY2hl
ZF9vZmZzZXRzX3ZhbGlkKHZvaWQpOwo+Cj4gLXN0YXRpYyBpbmxpbmUgdm9pZCAqZmR0X2dldF9h
ZGRyZXNzX3J3KHZvaWQpCj4gLXsKPiAtICAgICAgIHJldHVybiAodm9pZCAqKXJvb3QubmV4dF9h
cmcxOwo+IC19Cj4gKy8qKgo+ICsgKiBHZXQgYSBwb2ludGVyIHRvIHRoZSBwbGF0Zm9ybSdzIGZs
YXR0ZW5lZCBkZXZpY2V0cmVlIGJsb2IKPiArICovCj4gK2NvbnN0IHZvaWQgKmZkdF9nZXRfYWRk
cmVzcyh2b2lkKTsKPiArCj4gKy8qKgo+ICsgKiBHZXQgYSB3cml0YWJsZSBwb2ludGVyIHRvIHRo
ZSBwbGF0Zm9ybSdzIGZsYXR0ZW5lZCBkZXZpY2V0cmVlIGJsb2IKPiArICoKPiArICogVGhpcyBm
dW5jdGlvbiBzaG91bGQgYmUgdXNlZCBvbmx5IGJ5IGNvZGUgdGhhdCBleHBsaWNpdGx5IG5lZWRz
IHRvIG1vZGlmeQo+ICsgKiB0aGUgRkRUIGJsb2IgKGUuZy4gRkRUIGZpeHVwIHJvdXRpbmVzKS4K
PiArICovCj4gK3ZvaWQgKmZkdF9nZXRfYWRkcmVzc19ydyh2b2lkKTsKPgo+ICAjZW5kaWYgLyog
X19GRFRfSEVMUEVSX0hfXyAqLwo+IGRpZmYgLS1naXQgYS9saWIvdXRpbHMvZmR0L2ZkdF9oZWxw
ZXIuYyBiL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jCj4gaW5kZXggZjc4ZWEzOWUuLmM1ZDc2
NzA3IDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jCj4gKysrIGIvbGli
L3V0aWxzL2ZkdC9mZHRfaGVscGVyLmMKPiBAQCAtOSw2ICs5LDcgQEAKPiAgI2luY2x1ZGUgPGxp
YmZkdC5oPgo+ICAjaW5jbHVkZSA8c2JpL3Jpc2N2X2FzbS5oPgo+ICAjaW5jbHVkZSA8c2JpL3Ni
aV9jb25zb2xlLmg+Cj4gKyNpbmNsdWRlIDxzYmkvc2JpX2RvbWFpbi5oPgo+ICAjaW5jbHVkZSA8
c2JpL3NiaV9oYXJ0bWFzay5oPgo+ICAjaW5jbHVkZSA8c2JpL3NiaV9wbGF0Zm9ybS5oPgo+ICAj
aW5jbHVkZSA8c2JpL3NiaV9zY3JhdGNoLmg+Cj4gQEAgLTMzLDYgKzM0LDI0IEBACj4gICNkZWZp
bmUgREVGQVVMVF9TSEFLVElfVUFSVF9GUkVRICAgICAgICAgICAgICAgNTAwMDAwMDAKPiAgI2Rl
ZmluZSBERUZBVUxUX1NIQUtUSV9VQVJUX0JBVUQgICAgICAgICAgICAgICAxMTUyMDAKPgo+ICtz
dGF0aWMgYm9vbCBjYWNoZWRfb2Zmc2V0c192YWxpZCA9IHRydWU7Cj4gKwo+ICtib29sIGZkdF9j
YWNoZWRfb2Zmc2V0c192YWxpZCh2b2lkKQo+ICt7Cj4gKyAgICAgICByZXR1cm4gY2FjaGVkX29m
ZnNldHNfdmFsaWQ7Cj4gK30KPiArCj4gK2NvbnN0IHZvaWQgKmZkdF9nZXRfYWRkcmVzcyh2b2lk
KQo+ICt7Cj4gKyAgICAgICByZXR1cm4gKGNvbnN0IHZvaWQgKilyb290Lm5leHRfYXJnMTsKPiAr
fQo+ICsKPiArdm9pZCAqZmR0X2dldF9hZGRyZXNzX3J3KHZvaWQpCj4gK3sKPiArICAgICAgIGNh
Y2hlZF9vZmZzZXRzX3ZhbGlkID0gZmFsc2U7Cj4gKyAgICAgICByZXR1cm4gKHZvaWQgKilyb290
Lm5leHRfYXJnMTsKPiArfQo+ICsKPiAgaW50IGZkdF9wYXJzZV9waGFuZGxlX3dpdGhfYXJncyhj
b25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgY29uc3QgY2hhciAqcHJvcCwgY29uc3QgY2hhciAqY2VsbHNfcHJvcCwKPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGludCBpbmRleCwgc3RydWN0IGZkdF9waGFuZGxlX2Fy
Z3MgKm91dF9hcmdzKQo+IC0tCj4gMi41Mi4wCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxp
c3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
