Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6455606A690
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 15:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJ0eVaMc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=TLfAHhoc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eSWADL4IKc/61wTbZyPeMNJ5cqQpYpjQeQr4xY6essU=; b=RJ0eVaMcQ+hMRJiR3ZclWtuRYE
	L24F0cZgSd71Q8xuflt40Df0N2+JKTg02gRBz0bPa0SBFmqiDyPjaQmkwj8NBF2xK28ol8X5L8O2P
	U9q4YQnFghMSxUjB6mARr4Gk7zI2eVILMCcp4535Sg7tJOz99m4E+rUefhYMtDKrJ/fAP+cuFj56c
	FS1QTP3QSK/ZOBHgoF+0+1UhSN3UvCQs49IC1MyXgLg9cdtU8/dm76g1yS6goRqrk6QRst82KiftM
	3dw/6VFJq9Fthw6aOQIAuCC/SIQmM3Hyo31/DaFDF9fOiyBFNWaPLVPgr8BA+6pfqjaWGk8Jk/mIv
	C2n3r1lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrH3-0000000EEhC-0jc1;
	Wed, 16 Dec 2026 15:50:37 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrGv-0000000EEfH-3x6S
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 15:50:34 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1140344f8f.2
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 07:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436228; cv=none;
        d=google.com; s=arc-20260327;
        b=Y2g5UfMnKf3Fy3HwN1MErDtAXc6n1WDPPxbDj/Z/H2MRC87gUq/zKMesFRNUaRaoXe
         R9mvmU5cV/B7840aNQZ4W32j20rDlhty2DYaq+I0dp9eHL/+YgQgq9MsDvj0/1cI+1Rq
         9JXXXuHcAJKqF74DWHbF7zTSwFVWtHTFQ+lsHXCkw8HXiFiqrrghnRq+PHxgbR6qfvnL
         P0JMxIqQLhx0gEBpV/8MZkiPdJiHQ7j+iCtuL1D3waX8WqlYbtmHyk7+mrssIXYLGFQD
         8nBjLkzUkLU55PDN23ahgFb4CdPtIM6GRqOBr5aHe45SEUfkpQU6g21QES0xtXMgIiOQ
         Kpzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m091vs8qKYdMAqGxGqLlACekHrILSjZ1B2KlvKVYFVU=;
        fh=TJzZWK0tFvuTtETrYeN9n1pGoOsctxcKOiuJM8YXDAA=;
        b=jn6d51+uqXV455e6ZJLrzm/WArQYNR4v426jd0zPkWCpH1x1TIA+cb0o7ioCYRTYKk
         FeIbKvN1lcV52klAl//UG+mEhXxROnrJCJ/Ejl6G+oUo/+77Qz6thpGr3gVTwzEI1DgC
         WH1rEJitHEqQD3zKsu+RrpV/jMVgR6B/1MvDeLCk6abJ20219OTiz9+LCWsIT2z3QjHx
         4o27+MYhHlDI7uzQn97SJQcic9y8KACz6z1O4/hLFHHhZHI6ftBiO6Va8Jv4Jiehinei
         ciG/nQFEq8dZo1L3ziuNFjMaZup0qTZqQd6KL+kWrYcM9qMTLng92FgDB+LwhjgFb0Wd
         TX3w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797436228; x=1798041028; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m091vs8qKYdMAqGxGqLlACekHrILSjZ1B2KlvKVYFVU=;
        b=TLfAHhocdqm2BXgJudw7cU84wi2yC+VYMkYJ/bgaHv1AJmyn+uSGszRwFe+G9PhrK0
         +OW5yNWdntS/gHDnvdmzXZgnSx+4tuZVLy3YibJ1GRi9Ae2X3KId97JYThn1sTwQKRrV
         Hyu3eQ/RbnnQ6cJDk/kBNxDehUFCEjAHiTpUMR9yVRDoX0mRCYYvqW4ekfEUVGzy+ePA
         3eHa6+xOWwPnMD++vVYPhd8v0kiWoVViLlkXQ43d4540VDbDrPSoot5/TOJz2jQGXo2i
         NIW6UMyeY8FX2JLJ8jLrCOlw2iYG91+iDhHGc+nzOaIFiWdOed6MIrgW1OS7ShBwZo6T
         ejwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436228; x=1798041028;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m091vs8qKYdMAqGxGqLlACekHrILSjZ1B2KlvKVYFVU=;
        b=EEdLlovgrRKgOF1Dz+P5w8fwPurJgXQ8CEmB1m13Y0FjujhUSAGVe0YlJa/O6nmzEj
         n37762H5i2fD2pY8oW2HTGFzZer2asU4m4IjHc1wnC2ElAsX5EpK7PfpqW0zs/88dlPT
         ybG1FJCvgVRYBnJd5ejZaIhkAeDusGO+E3zkd7D0qCmVxamHcNeqUb++p+iCHvy0ftAr
         wJTX0t5XOuVZ5svJwHUjYjB+VzS8QvoAyhi/xPjoJlI0XX8sjdir8gg8JvXOVr6OcxUA
         dSLzJZeCW6JGKq+Ia5/naMUu/y6reei4NTZ6Mngir/AX2qHqSn8YgcdbugZsSseAgSQ3
         2hWw==
X-Gm-Message-State: AB4q+uEyx2beV7YPJ6L4BnJTujI1t1KWZFMZcLD0s4wdZ9fr3MsgTyOu
	gEoxlnJUen9iZGSDrsjG2nhZoDUKk+94HyUCkIWfTZvsE0J8A2p0jVUHHyXPZiDglWMAW06ZDjN
	8RQR6n4608J/cPyt+uDgSYIVBEu7OP7C9QfN/p+q1JzuL/ZeFOO4Ya5U=
X-Gm-Gg: AZFdTZe7v4RqeBVEhAK0GemaBsN1qQXEE+tySpq6AuQVrA7FCAmB+UI4djZPErkGrBh
	kY+DPjWqgB9jSZVAWz8q8yfbR4hp8Tq5h2UZ1loSUVsD54zoOtwa8RsCAL2t67lgoT0Z2sPcfL7
	yNx4Osf8TisPob7IhvYgHdKkaWSdCYCkmGl9VycTm6qI6V5poz+03xAeXadwGqX5KS7ePi8QFzU
	pRGiK2lsV/mz7ZBoE4S+ZkyqVdLfmwSbHbsrD3wz3YMbpRwOwylxQYqbEwiomhe3pGKVfDoSV27
	kSA0jrN9euieGwckgCm1CnMX3yy6i6Ca5iiuT7ZvyBvSCXliweQdYEdHKDNg7bA4tt7RAhDhi7I
	RlVVMzZ/ebs1twxRyK69kJqvWiFrydxz8531MJUvFRTLyhxrfRrkKShX9FN3/DXLofRWHyUh79Q
	e6ty1EKXkB0PKcffkT3WDEQDXHIxdpgdtslrhneBdi1Oxk133wdNpkQFm7qa9IEOm+qtqwKqD4h
	/yu
X-Received: by 2002:a05:6000:22c4:b0:4ea:3377:7c98 with SMTP id
 ffacd0b85a97d-4ea5d28361emr5609082f8f.31.1797436227972; Wed, 16 Dec 2026
 07:50:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129014849.987040-1-marouene.boubakri@oss.nxp.com>
In-Reply-To: <20261129014849.987040-1-marouene.boubakri@oss.nxp.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 21:20:16 +0530
X-Gm-Features: Aa3M54ppeCbZbiYkumtWdIieBA8_vGo2mgKTHrS2dhSbF9APFRUE3wESNswjEyw
Message-ID: <CAAhSdy0LARQ8K+Nk03bPw=GU-NAFrP9vEH7Gv7CBMD5P=zyGGg@mail.gmail.com>
Subject: Re: [PATCH] platform: generic: ariane: fix stack corruption on early init
To: marouene.boubakri@oss.nxp.com
Cc: opensbi@lists.infradead.org, 
	=?UTF-8?Q?Manuel_Hern=C3=A1ndez_M=C3=A9ndez?= <manuel.hernandez@openchip.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_075030_030658_F604AC6F 
X-CRM114-Status: GOOD (  24.03  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgNzowNOKAr0FNIDxtYXJvdWVuZS5ib3ViYWtyaUBvc3Mu
bnhwLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBNYXJvdWVuZSBCb3ViYWtyaSA8bWFyb3VlbmUuYm91
YmFrcmlAb3NzLm54cC5jb20+Cj4KPiBzdHJ1Y3QgcGxpY19kYXRhIGVuZHMgd2l0aCB0aGUgZmxl
eGlibGUgYXJyYXkgbWVtYmVyIGNvbnRleHRfbWFwW10sIGFuZAo+IHRoZSBzdGF0aWMgInBsaWMi
IGluc3RhbmNlIGluaXRpYWxpemVzIGNvbnRleHRfbWFwWzBdLgo+IGFyaWFuZV9lYXJseV9pbml0
KCkgY29waWVzIGl0IGludG8gYSBsb2NhbCAic3RydWN0IHBsaWNfZGF0YSBwbGljX2RhdGEiLAo+
IHdoaWNoIG9ubHkgaGFzIHJvb20gZm9yIHRoZSBmaXhlZCBwYXJ0IG9mIHRoZSBzdHJ1Y3R1cmUu
IEdDQyBzdGlsbAo+IGNvcGllcyB0aGUgaW5pdGlhbGl6ZWQgY29udGV4dF9tYXBbMF0gZW50cnks
IHNvIDQgYnl0ZXMgYXJlIHdyaXR0ZW4KPiBwYXN0IHRoZSBlbmQgb2YgdGhlIGxvY2FsIHZhcmlh
YmxlLgo+Cj4gV2l0aCBHQ0MgMTMuMyAocnY2NGltYWZkYywgLU8yKSB0aGVzZSA0IGJ5dGVzIGxh
bmQgb24gdGhlIHN0YWNrIHNsb3QKPiB3aGVyZSBhcmlhbmVfZWFybHlfaW5pdCgpIHNhdmVkIHMy
LCBzbyBzMiBpcyBjb3JydXB0ZWQgd2hlbiB0aGUKPiBmdW5jdGlvbiByZXR1cm5zLiBzYmlfaW5p
dCgpIGtlZXBzIHRoZSBjb2xkIGJvb3QgSEFSVCBpZCBpbiBzMjogaXQKPiB0dXJucyBmcm9tIDAg
aW50byAweDEwMDAwLCBubyBsb25nZXIgbWF0Y2hlcyB0aGUgYm9vdCBIQVJUIG9mIHRoZSByb290
Cj4gZG9tYWluLCBhbmQgdGhlIGJvb3Qgb2YgdGhlIENWQTYgQVBVIG9uIHRoZSBEaWdpbGVudCBH
ZW5lc3lzIDIgc3RvcHMKPiB3aXRoOgo+Cj4gICBzYmlfZG9tYWluX3N0YXJ0dXA6IGZhaWxlZCB0
byBzdGFydCBib290IEhBUlQgMCBmb3Igcm9vdCAoZXJyb3IgLTMpCj4gICBpbml0X2NvbGRib290
OiBkb21haW4gc3RhcnR1cCBmYWlsZWQgKGVycm9yIC0zKQo+Cj4gUGFyc2UgdGhlIFBMSUMgbm9k
ZSBkaXJlY3RseSBpbnRvIHRoZSBzdGF0aWMgaW5zdGFuY2UuIFRoaXMgaXMKPiBlcXVpdmFsZW50
LCBhcyBmZHRfcGFyc2VfcGxpYygpIGRvZXMgbm90IG1vZGlmeSB0aGUgc3RydWN0dXJlIHdoZW4g
aXQKPiBmYWlscy4KPgo+IEZpeGVzOiBjNzVmNDY4YSAoInBsYXRmb3JtOiBhcmlhbmU6IHBhcnNl
IGR0YiBmb3IgZ2V0dGluZyBzb21lIGluaXRpYWwgcGFyYW1ldGVycyIpCj4gU2lnbmVkLW9mZi1i
eTogTWFyb3VlbmUgQm91YmFrcmkgPG1hcm91ZW5lLmJvdWJha3JpQG9zcy5ueHAuY29tPgoKTEdU
TS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGll
ZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4g
LS0tCj4KPiBOb3RlczoKPiAgICAgVGVzdGVkIG9uIHRoZSBDVkE2IEFQVSBvbiB0aGUgRGlnaWxl
bnQgR2VuZXN5cyAyIG9uIHRvcCBvZiBPcGVuU0JJIHYxLjksCj4gICAgIHdoZXJlIHRoaXMgY2hh
bmdlIG1ha2VzIHRoZSBib2FyZCBib290IHRvIExpbnV4IChVLUJvb3QgU1BMLCBPcGVuU0JJCj4g
ICAgIGZ3X2R5bmFtaWMsIFUtQm9vdCwgTGludXggNy4zKS4gT24gdGhlIGN1cnJlbnQgbWFzdGVy
IGl0IGlzIGJ1aWxkIHRlc3RlZAo+ICAgICBmb3IgdGhlIGdlbmVyaWMgcGxhdGZvcm0gd2l0aCBH
Q0MgMTMuMzsgdGhlIGRpc2Fzc2VtYmx5IG9mCj4gICAgIGFyaWFuZV9lYXJseV9pbml0KCkgc2hv
d3MgdGhlIG91dC1vZi1ib3VuZHMgc3RvcmUgYmVmb3JlIHRoZSBwYXRjaCBhbmQKPiAgICAgbm9u
ZSBhZnRlci4KPgo+ICBwbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL2FyaWFuZS5jIHwgMTAg
KysrKysrLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9u
cygtKQo+Cj4gZGlmZiAtLWdpdCBhL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvYXJpYW5l
LmMgYi9wbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL2FyaWFuZS5jCj4gaW5kZXggY2UyZjU1
MTIuLjk5MDkzOTFhIDEwMDY0NAo+IC0tLSBhL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAv
YXJpYW5lLmMKPiArKysgYi9wbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL2FyaWFuZS5jCj4g
QEAgLTYwLDcgKzYwLDYgQEAgc3RhdGljIHN0cnVjdCBhY2xpbnRfbXRpbWVyX2RhdGEgbXRpbWVy
ID0gewo+ICBzdGF0aWMgaW50IGFyaWFuZV9lYXJseV9pbml0KGJvb2wgY29sZF9ib290KQo+ICB7
Cj4gICAgICAgICBjb25zdCB2b2lkICpmZHQ7Cj4gLSAgICAgICBzdHJ1Y3QgcGxpY19kYXRhIHBs
aWNfZGF0YSA9IHBsaWM7Cj4gICAgICAgICB1bnNpZ25lZCBsb25nIGFjbGludF9mcmVxOwo+ICAg
ICAgICAgdWludDY0X3QgY2xpbnRfYWRkcjsKPiAgICAgICAgIGludCByYzsKPiBAQCAtODcsOSAr
ODYsMTIgQEAgc3RhdGljIGludCBhcmlhbmVfZWFybHlfaW5pdChib29sIGNvbGRfYm9vdCkKPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBBQ0xJTlRfREVGQVVMVF9NVElN
RUNNUF9PRkZTRVQ7Cj4gICAgICAgICB9Cj4KPiAtICAgICAgIHJjID0gZmR0X3BhcnNlX3BsaWMo
ZmR0LCAmcGxpY19kYXRhLCAicmlzY3YscGxpYzAiKTsKPiAtICAgICAgIGlmICghcmMpCj4gLSAg
ICAgICAgICAgICAgIHBsaWMgPSBwbGljX2RhdGE7Cj4gKyAgICAgICAvKgo+ICsgICAgICAgICog
c3RydWN0IHBsaWNfZGF0YSBlbmRzIHdpdGggYSBmbGV4aWJsZSBhcnJheSBtZW1iZXIsIHNvIGl0
IG11c3QKPiArICAgICAgICAqIG5vdCBiZSBjb3BpZWQgdG8gb3IgZnJvbSBhIGxvY2FsIHZhcmlh
YmxlLiBmZHRfcGFyc2VfcGxpYygpIGxlYXZlcwo+ICsgICAgICAgICogdGhlIGRlZmF1bHRzIHVu
dG91Y2hlZCB3aGVuIGl0IGZhaWxzLgo+ICsgICAgICAgICovCj4gKyAgICAgICBmZHRfcGFyc2Vf
cGxpYyhmZHQsICZwbGljLCAicmlzY3YscGxpYzAiKTsKPgo+ICAgICAgICAgcmV0dXJuIGFjbGlu
dF9tc3dpX2NvbGRfaW5pdCgmbXN3aSk7Cj4gIH0KPiAtLQo+IDIuNDMuMAo+CgotLSAKb3BlbnNi
aSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
