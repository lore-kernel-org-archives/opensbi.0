Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C78E606A31A
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rtT2XG7D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ngw2bHdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EN1mQjTG0StFj1/QR8mIoQt8q96PPsceILyb/Lst1IM=; b=rtT2XG7DH6xAbKNM7VsLt+RWhP
	bZ/m5IN3pdLqmce8KzzeT/bUgu0Gm8/qdwKe1SAuhla7PsSdnJHG+4TOuF6hqN/pQgDwrsHp0Skjj
	Yw9fGRmiJ5zYUsfdFmoPgnNfRfV03mucNlRIwxHGaxpl5crYmY66czYwSRM+Um6Y/ObZYwEVNrIfy
	JfpoNwR5QBhgu8MfpPSfAMZgJHSVOasfrc7+I/jywdk1r998ImGRgFsdqaDOpLWUr+AFe4PriSN41
	kfKyOjsW63NN4k51Dch+ldglPRBtidCn1/tvZb8DvSkGF9BO9e5XEq92NVIQb08/OFXEUvvVjHKZd
	gzerx3/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrY-00000007U5E-1qhx;
	Mon, 21 Dec 2026 08:35:20 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrS-00000007TzK-3FMp
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:16 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efce145bdbso490118f8f.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 00:35:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842113; cv=none;
        d=google.com; s=arc-20260327;
        b=hSSLNRhnfF0MuBY8IrrTQREiAONXe3qzASK0oRkk4gT+KWaV51iR6t85r3OXZTE/TC
         y+p+uNyIF+KhBalPIt7GrdjygtN5EvrVpgwebLrgoKhv8BWkzpliOKYIQhyjd5Olqk+b
         vIYWFMj3/QqDKgBf99DZjEOtcqbF7B1l6QTFvMKGm1ypaB469BTkkTOPBixUF1JVt2M+
         7wMndniiLZ+hikPvNn1k3uIcrA+X3nct2+7cUTg5XGs87ok1rKgAi11hSOZYkWJ/KF1Z
         Su+1aAdUz5qWDC4xjKYDbYVPqIxOLqQyims0KvBXAbFJX8THgwoc9UwZxU4fvYV1s9p4
         YNCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dza8A7m7G1d0I/j3c8n/DibOcu7I3hNMPzLgLFJrUxM=;
        fh=gpXNpNsAUFLTawk+CaNTuTLWqtI1ncjiAXBzatt4Jm0=;
        b=AcLntTVHtRNfA1t0YmDEhFmLBImZf/OmnFcFULvBX1tNqfHDEARlHVl/TOCz4iwZNe
         hgFD+bxdTnkFQkCN+LTbcGIZU8rm+3oai++cvKte8QqL/dXnfdgtf/B6tC8jTZBpZnqz
         9u9bxrklOGaCJ9pxyfs455HxDxPLwBFlek2BtbSE2qPKbborVsU2kLw3gxb8JXjnZcvP
         HojrGxPd9UsdtpneRmKTteZbe1FYxiTaeJbb/IIziiWIQgrXSk9RjLIhrZrE+dUvoVSD
         G/vD0m5YN0j40I+9lhM5M+pAUqBG73rWdMUPGdKE2ZxJSP+iy4Gz3tUTMkDfdx9X5rUJ
         OKNA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797842113; x=1798446913; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dza8A7m7G1d0I/j3c8n/DibOcu7I3hNMPzLgLFJrUxM=;
        b=ngw2bHdBt1HB8HWgS0v90uGikQodTxi6FeqLXQhE2DUm1o7nPlM1WjooXnersxNctc
         vj2oc/417Vha8mX/ramQsTcZGZ0RUPlSq+Ie0tZkyjs7L1eBR6DCCMvBi9oWrw62DV+O
         Y8UFE2OwoH1cjrwrkhvUfbB5KFIZ06OsFBOCRj5FSrtmmuJ+9D78gFViZqGhJ41TqHaQ
         X+kwOCLhhft4DgbBMoJXz9Oxd9stCPNVHTZk45UNG8p8nwyTd6g3gXXcOdw+PZ2sfoTN
         yveXhJuFGvpCZEjCpWHlv59MXzmaOuTrlcEoV9fasGn2naP6x4UclMNnnib5wTyhxkEU
         tyOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842113; x=1798446913;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dza8A7m7G1d0I/j3c8n/DibOcu7I3hNMPzLgLFJrUxM=;
        b=SLXLnTs94yi9jtAS2Q6z7zCxscjKPV27pKx97P59BX9JeNKex0k6gSEZpRyaG+cTAy
         xLhoMpnJvOyO0qDI05yIlgw54NpqEKuPG3yRTXjybdzZH5KJOPIlo+rMIoH9z/nV+jQx
         BDWS/MmqzJSNzISn3allPxCoTnMozmMcAr4HhcBEdTqk5biJ7e9jxyd8DZVQ25C2FNmN
         sYNhM8IhqFGctKDlShE+W1GkHOh0PVqNJFM1/oXPQHz2M9b/7n3k/xAYAiV8zfMuNako
         +Ynekd+ABz2dasD7eCtMNV7vCi6bfKadBLKMY6U8Ke8EsQOQQitOlYWw6h4/jart/f3y
         98FA==
X-Gm-Message-State: AB4q+uHndhkuhDTIxlA4LuHWdVu+zJHYlB/CvAMVH9eUQg/xcgMkPhmR
	MGmc+Ncx9JbEl9Pgv2Xev1O24y/mGn8k/qIHsvf1ZmJz0gUt/ulxwehJEjhwvVe0HjSZQdHUzQ2
	VG0mxHHwVHVLS/AbueDKzQW/Ztsc/X+9HtB2neceYCx4OHEcZtBktw18=
X-Gm-Gg: AZFdTZcFzhb9Hy53A5C8YJF3W7MYaC8iGumoFx927k8xzblc9Bm0Y+9g9k3hIREqRqB
	z3h1LYn6mHk3feo/B29XuzKbkhCKvfUBJo3UPCpGvLcQboBaVGJtZitWDi1r7NTiWIMpnE/9u1K
	Jh29Ub5YVsk0JSUBeWGg98qiExxjcRyTWgprTllhliELBbZ9aEa4BDlhzDIphwdSTZEoy9NfpaI
	8UV57zBvNuYuOPJiePH89HX8WOaUERYjl6/xwB17F127dAIQGdtGQsia6CLP4GXgp1C6eDnT49y
	Ydx0M/KfU1UiWLpISPuSTxTeKyx+rtt5W5blXtzuTVI2PPQV/HrIaXWid3lL4LdE/929To3+Cuk
	zTm4YwUXuIzhMl3Q1dqQQIv20YJWvx4EkdEnmxvKsDTN63ilSBC48q2VOX9x47PBsIPF3kniTnA
	3lbaP01PTYb0frskTp/8YhEayhH/A4bucIa+QstcNbxT13DdWLBj7VkKZ+C2ZM6gZdhFJ8u1nEV
	FHEwA==
X-Received: by 2002:a05:6000:220c:b0:4ef:d9c8:f7b5 with SMTP id
 ffacd0b85a97d-4efd9c8f8c5mr3417232f8f.44.1797842112699; Mon, 21 Dec 2026
 00:35:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210052636.458733-1-dalance@gmail.com>
In-Reply-To: <20261210052636.458733-1-dalance@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 21 Dec 2026 14:05:01 +0530
X-Gm-Features: Aa3M54qebNQiJdtqHr4W9Wfz5HTsOT63UGAFeQ7Nw58U8SZXNPJuY2rpGhpHyXc
Message-ID: <CAAhSdy2Ymnejtdb9sC+0CNFoTggJvn34-GK8tVeq-EE07_3Baw@mail.gmail.com>
Subject: Re: [PATCH] lib: htif: make the custom tohost/fromhost pointers volatile
To: Naoya Hatta <dalance@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003515_203378_7F4B8F26 
X-CRM114-Status: GOOD (  19.38  )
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

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMTA6NTbigK9BTSBOYW95YSBIYXR0YSA8ZGFsYW5jZUBn
bWFpbC5jb20+IHdyb3RlOgo+Cj4gV2hlbiB0aGUgSFRJRiBiYXNlIGNvbWVzIGZyb20gdGhlIGRl
dmljZSB0cmVlICh1Y2IsaHRpZjAgd2l0aCByZWcpLAo+IHRvaG9zdCBhbmQgZnJvbWhvc3QgYXJl
IGFjY2Vzc2VkIHRocm91Z2ggaHRpZl90b2hvc3QgYW5kIGh0aWZfZnJvbWhvc3QsCj4gd2hpY2gg
cG9pbnQgdG8gbm9uLXZvbGF0aWxlIG1lbW9yeS4gaHRpZl9zeXN0ZW1fcmVzZXQoKSBvbmx5IHN0
b3Jlcwo+IHRocm91Z2ggdGhlbSBpbiBhbiBlbmRsZXNzIGxvb3AgYW5kIG5ldmVyIHJlYWRzIHRo
ZW0gYmFjaywgc28gdGhlCj4gY29tcGlsZXIgbWF5IGRyb3AgdGhlIHN0b3JlcyBhcyBkZWFkLiBH
Q0MgMTYgZG9lczogdGhlIGN1c3RvbSBwYXRoIGlzCj4gY29tcGlsZWQgdG8gYSBicmFuY2ggdG8g
aXRzZWxmLCB0aGUgcmVzZXQgcmVxdWVzdCBuZXZlciByZWFjaGVzIHRoZQo+IGhvc3QsIGFuZCB0
aGUgc3lzdGVtIGhhbmdzIGluc3RlYWQgb2YgcG93ZXJpbmcgb2ZmLgo+Cj4gVGhlIGRlZmF1bHQg
cGF0aCBpcyB1bmFmZmVjdGVkIGJlY2F1c2UgdGhlIHRvaG9zdCBhbmQgZnJvbWhvc3QKPiB2YXJp
YWJsZXMgYXJlIGFscmVhZHkgdm9sYXRpbGUuIE1ha2UgdGhlIGN1c3RvbSBwb2ludGVycyBwb2lu
dCB0bwo+IHZvbGF0aWxlIG1lbW9yeSBhcyB3ZWxsLgo+Cj4gRml4ZXM6IDZkZGU0MzU4NGYxOCAo
ImxpYjogdXRpbHMvc3lzOiBFeHRlbmQgSFRJRiBsaWJyYXJ5IHRvIGFsbG93IGN1c3RvbSBiYXNl
IGFkZHJlc3MiKQo+IFNpZ25lZC1vZmYtYnk6IE5hb3lhIEhhdHRhIDxkYWxhbmNlQGdtYWlsLmNv
bT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4K
CkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApB
bnVwCgoKPiAtLS0KPiAgbGliL3V0aWxzL3N5cy9odGlmLmMgfCA0ICsrLS0KPiAgMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9s
aWIvdXRpbHMvc3lzL2h0aWYuYyBiL2xpYi91dGlscy9zeXMvaHRpZi5jCj4gaW5kZXggMTM2MDYx
M2MuLmY5YTAwNDRmIDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9zeXMvaHRpZi5jCj4gKysrIGIv
bGliL3V0aWxzL3N5cy9odGlmLmMKPiBAQCAtNTMsOCArNTMsOCBAQCB2b2xhdGlsZSB1aW50NjRf
dCB0b2hvc3QKPiAgdm9sYXRpbGUgdWludDY0X3QgZnJvbWhvc3QKPiAgICAgICAgIF9fYXR0cmli
dXRlX18oKHNlY3Rpb24oIi5odGlmIikpKSBHVUFSREVEX0JZKCZodGlmX2xvY2spOwo+Cj4gLXN0
YXRpYyB1aW50NjRfdCAqaHRpZl9mcm9taG9zdCBQVF9HVUFSREVEX0JZKCZodGlmX2xvY2spID0g
TlVMTDsKPiAtc3RhdGljIHVpbnQ2NF90ICpodGlmX3RvaG9zdCBQVF9HVUFSREVEX0JZKCZodGlm
X2xvY2spICA9IE5VTEw7Cj4gK3N0YXRpYyB2b2xhdGlsZSB1aW50NjRfdCAqaHRpZl9mcm9taG9z
dCBQVF9HVUFSREVEX0JZKCZodGlmX2xvY2spID0gTlVMTDsKPiArc3RhdGljIHZvbGF0aWxlIHVp
bnQ2NF90ICpodGlmX3RvaG9zdCBQVF9HVUFSREVEX0JZKCZodGlmX2xvY2spICAgICAgICAgID0g
TlVMTDsKPiAgc3RhdGljIGJvb2wgaHRpZl9jdXN0b20gPSBmYWxzZTsKPgo+ICBzdGF0aWMgaW50
IGh0aWZfY29uc29sZV9idWYgR1VBUkRFRF9CWSgmaHRpZl9sb2NrKTsKPiAtLQo+IDIuMjkuMgo+
Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQu
b3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2Jp
CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
