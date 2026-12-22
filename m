Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8994606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u3bDo3DH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=m1a7/c0D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kt2PEYi2F5bMxp+gDt3oau0ZVKE8kjiZQhqXCRSw9GY=; b=u3bDo3DHFbUwnoM9jJNqTHo58j
	S6FuuYlVKgTmh9aLt9dKhaG/lsMLwr5w5Id15VIZh+Mz7ag7RVLodgzhR9AMg3PHqW3mO5TcLaZLh
	aUK6+kqrj3zjlQn/gRz5TCleZYOq0bhp7EIbnULU7s4vDQsRn5oxf1fXTbo0Ov9CBR6SGYo/EDzCX
	G1futErJ8HxadnKD2w2/Gy7IQnwrdKi/Jd6JEYKQQBRxu9YTOYNMF9NhbCCC/FvVGNgGiYN6Oi/tD
	xOuXN1s4jr36+86OMvBlfZ/tZgn9XhEN8GqV/uu7TYOmhFCW9PMh7uWuzB6z388L0q07dAeV+x/3m
	fOAsmnRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaE-0000000Aavw-470Y;
	Tue, 22 Dec 2026 12:03:10 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaC-0000000Aauh-0PIu
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 12:03:09 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7091175e9.3
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797940986; cv=none;
        d=google.com; s=arc-20260327;
        b=AoStuWa07o5aMn8B/Qiys7/qwvXm7WMjwUknkatjuKC1a3sGViOfzIK6HQHtAd1i2n
         I92bbzkzSE6SCY6FCm8mcQenwqbnvuqWnnfjXGgQtaE4GHCKvrkI630UkCtEmY47koNE
         Leof3dKNWVjwFcvWzoUnwwpCAQvj7gswxd13HDISJ1rN+RVpI8aSmSmPqpR0I5UznNmt
         xPtl90jJXpxv5AtFBxbTxON1iCvlkx8UOO0ZvkziI5mdeeujK3qr1Be+BE8FDp13tXk/
         OEO8KfzcHnQSYw16e3DhIVmsQxjN+pjhDJIJ0I9JjxuxJlyx5zpCEhFJogNaprV0d5vU
         d06w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ZffUFGd6Io3/nZrZ5s8eRtbh9QKyd7KpPGoYV+cAmA=;
        fh=KrYJhzZvIgXYjgi9IqeDq7QDVTAAX0EvLn/l70df43w=;
        b=Y4b0GyrYxI3tkz0gfDqir9ap07BNpkkqOD6UIlvGRIMVlzgBSznHNQSEfZNxtQ4TGN
         Sv0D6X/QYJsqUiMEea0EcKqS1N7R4e4pPxpU8ATBXBx3fmFZIdwbqMgjoD+x1QrE+fJE
         A/jgY7U6eeDSASYv0vwo9emW3dlnY8Unn/Go7DQWltx5W8Y6brRV5mHnAlTiNb7+ZLxr
         u3DiWfYJHWSK7M6HEu5UCa/+1Mq+BTegJ+BRVz6oeQsdkTC+ChCMuUsqpcQbMIGre98Z
         HHav18iKCNS/FEnI0TI2xMK2VmnmgR70nWqaStNPrmvH1m2H9zi1ok4PjpJz3o4gnBhw
         z1jw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797940986; x=1798545786; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ZffUFGd6Io3/nZrZ5s8eRtbh9QKyd7KpPGoYV+cAmA=;
        b=m1a7/c0Dbre/ZFsmOaNGdFIBD9NqLlxHREnXvriBKtyWEdlIy2v0k6vF16LPc9s/b8
         CEciCwL1NJ8tqrVeqduf5mdIgsKx9U0wGeDuvfw+bNV3hZTbL0og3KNNBFM3L6uLj9HI
         5rdUnt4LfVELjS/hqayoFXuY2LezVWGXEcUTd4eZzrD4NIpwLf+PbTX3ybAo1+xIdJMN
         Q09IAm/8+7aBbMW75wpx5IAbbt8oiQjiem9wMO8c+rphpZolg/55G9nnWoubcQLw9rW4
         WBd0aRzMEw9jbV/DNxkNgrJ8XUxMND0DSPI7BAHDy9JYoDf7DldImKIjtmFxG3DNuhbg
         te1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940986; x=1798545786;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZffUFGd6Io3/nZrZ5s8eRtbh9QKyd7KpPGoYV+cAmA=;
        b=OQlxWBrD8Pl/ycSY1yADRXOR1KRbEN3eKghIPVlH46jkB4ej82sO9Q91D3QIpIrg4/
         Gy8GjEcIJ7oMUGy3G/1rRe9s+O4xamj1KEdTms+SF+6dqQGkabGWd5Qy0lg56HZZa3uU
         cdkhznIFPE1E19p9SciwCTqeBACMaaV0gYtc9MTxXV2NoNerSfNjudYUyg5yjJfkJ9X6
         xUZymqesHc5nZeO4Boh8lzLiivH32Jdf4klk2PmhHQrv50Sl/yHETdSOhdxrZFEr0e3j
         hhDHEOzAWpWPbDnlDIoAOJ9kb24Qq78rRyKTHQ6GoS52PEN5YDR4Rfq72PUvZtU1LwMp
         bgeQ==
X-Gm-Message-State: AB4q+uEbVW7PjWaFv4WeEXJt7fzrb5X3kbKxMegyNTtlgzWGIeYpfUqM
	sFeDe6TH2ctZLaxSRwt5xYGXeJwuq5v3ZsiIhd4VaYULyFVHEQ9ACi9FhNjhP6ol2sQ2Rs1WS9Z
	mREOlxqjhSgP9wl+4v7cMMNjfQYbbMp22PWoz8vFf58p5pmjsZzlk5eY=
X-Gm-Gg: AZFdTZcSoJa2z2vWLxFgOufJdc8Sx281ccqfTbTb5SdKwvkjbvuVD0zdIWsJnUJ0qWy
	/zHDyE883KBU4XAauyyKZWbtF3m4Am6nqThf3ofWRTymL1Oa/1dN6hCJAhYltjHG/aGU8DFDxnN
	mTP/eigBq8egGeuBNGRhCslPO5YikU4Od1g53ZqbS5haaEk+EXKNidsfiSAzJBcW1JvhVBfma0d
	0DtGCPIiv6NTw85kRy/Kb2FQOYqaZDkDIkNliHp2kJfaaNUjbieTxolz/jpweoBZbL+jVtB+hLV
	0dWKuUiUhCpTUc6N/8tYSkxoz2ZLgqJ4gXs1UeF7EPH/cgYt2pR4X04JwzycMfujiMDNo/CRHyD
	ZEqzxF16MSzUtp9mLeL2r4C5HGVSDNxcoQYl68t9pARTPr5D2ulcQ8uBecoUatpsYnXR5JX5J8b
	H6dO69OmJJLT+2UollglCBeNS5aGmsPMuLSNLz4rddsCjKpuwWLvCN9PKvOJh/jMDFCTC4SaPBk
	sP6
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id
 5b1f17b1804b1-4bdcf8e35ffmr32926145e9.28.1797940985898; Tue, 22 Dec 2026
 04:03:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com> <20261222001222.466434-2-pawandeep.oza@oss.qualcomm.com>
In-Reply-To: <20261222001222.466434-2-pawandeep.oza@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 17:32:53 +0530
X-Gm-Features: Aa3M54oCqoZJVYsxDycJt7ErLPsZPDl5BEWJCAcSDI4Cu8mASWMH3mUMxXbT7FI
Message-ID: <CAAhSdy3v+G0jdDBXaU-cmSsCp0P9d_a0N_6Ke1AesJJtWqLr1Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] lib: utils/mpxy: Remove unused domain field and tidy
 RPMI bridge code
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040308_171520_4C5AAD9C 
X-CRM114-Status: GOOD (  18.85  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNTo0MuKAr0FNIFBhd2FuZGVlcCBPemEKPHBhd2FuZGVl
cC5vemFAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBPemEgUGF3YW5kZWVwIDxw
YXdhbmRlZXAub3phQG9zcy5xdWFsY29tbS5jb20+Cj4KPiBDbGVhbiB1cCB0aGUgTVBYWSBSUE1J
IGJyaWRnZSB3aXRoIG5vIGZ1bmN0aW9uYWwgY2hhbmdlLgo+Cj4gUmVtb3ZlIHRoZSAiZG9tYWlu
IiBtZW1iZXIgb2Ygc3RydWN0IGJyaWRnZV9ycG1pX2VuZHBvaW50LiBJdCB3YXMgb25seQo+IHdy
aXR0ZW4gaW4gYnJpZGdlX3JwbWlfc2V0dXBfZ3JvdXAoKSBhbmQgbmV2ZXIgcmVhZCwgYmVjYXVz
ZSB0aGUgb3duaW5nCj4gZG9tYWluIGlzIGFscmVhZHkgdHJhY2tlZCBpbiB0aGUgc291cmNlL2Rl
c3RpbmF0aW9uIGVuZHBvaW50Cj4gKGVwLmRvbSkuIERyb3AgdGhlIHN0b3JlIGFuZCB0aGUgbm93
LXVubmVlZGVkICIodm9pZCljaGFuIiBzdGF0ZW1lbnQKPiBpbiBicmlkZ2VfcnBtaV9zZXR1cF9n
cm91cCgpLgo+Cj4gQWxzbyBmaXggY29zbWV0aWMgaXNzdWVzOiByZW1vdmUgYSBzdHJheSBleHRy
YSBzZW1pY29sb24gYWZ0ZXIgdGhlCj4gaGVhZGVyIG1lbWJlciBpbiBzdHJ1Y3QgbXB4eV9icmlk
Z2Vfc3JjX2N0eCwgYW5kIG5vcm1hbGl6ZSB0aGUKPiBhbGlnbm1lbnQgb2YgYWN0aXZlX3NvdXJj
ZSBpbiBzdHJ1Y3QgbXB4eV9icmlkZ2VfaGFydF9zbG90Lgo+CgpNaXNzaW5nIEZpeGVzIHRhZy4K
Cj4gU2lnbmVkLW9mZi1ieTogT3phIFBhd2FuZGVlcCA8cGF3YW5kZWVwLm96YUBvc3MucXVhbGNv
bW0uY29tPgo+IC0tLQo+ICBpbmNsdWRlL3NiaV91dGlscy9tcHh5L2ZkdF9tcHh5X2JyaWRnZS5o
IHwgMiArLQo+ICBsaWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZS5jICAgIHwgOCAr
LS0tLS0tLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMo
LSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL3NiaV91dGlscy9tcHh5L2ZkdF9tcHh5X2JyaWRn
ZS5oIGIvaW5jbHVkZS9zYmlfdXRpbHMvbXB4eS9mZHRfbXB4eV9icmlkZ2UuaAo+IGluZGV4IGM4
NmZiNmFlLi45MWNiMzA0NSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL3NiaV91dGlscy9tcHh5L2Zk
dF9tcHh5X2JyaWRnZS5oCj4gKysrIGIvaW5jbHVkZS9zYmlfdXRpbHMvbXB4eS9mZHRfbXB4eV9i
cmlkZ2UuaAo+IEBAIC0yOCw3ICsyOCw3IEBAIHN0cnVjdCBtcHh5X2JyaWRnZV9kc3RfY3R4IHsK
PiAgfTsKPgo+ICBzdHJ1Y3QgbXB4eV9icmlkZ2Vfc3JjX2N0eCB7Cj4gLSAgICAgICBzdHJ1Y3Qg
cnBtaV9tZXNzYWdlX2hlYWRlciBoZWFkZXI7Owo+ICsgICAgICAgc3RydWN0IHJwbWlfbWVzc2Fn
ZV9oZWFkZXIgaGVhZGVyOwo+ICAgICAgICAgYm9vbCBvY2N1cGllZDsKPiAgICAgICAgIGJvb2wg
cmV0cmlldmVkOwo+ICAgICAgICAgYm9vbCBjb21wbGV0ZWQ7Cj4gZGlmZiAtLWdpdCBhL2xpYi91
dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4
eV9ycG1pX2JyaWRnZS5jCj4gaW5kZXggODM2ZDg1OGEuLjM3N2E4MWE4IDEwMDY0NAo+IC0tLSBh
L2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiArKysgYi9saWIvdXRpbHMv
bXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZS5jCj4gQEAgLTMyLDcgKzMyLDcgQEAgZXh0ZXJuIHN0
cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjICpjb25zdCBmZHRfbXB4eV9ycG1pX2JyaWRnZV9zb3Vy
Y2VzW107Cj4gIHN0YXRpYyB1aW50MzJfdCB0b2tlbiA9IDA7Cj4KPiAgc3RydWN0IG1weHlfYnJp
ZGdlX2hhcnRfc2xvdCB7Cj4gLSAgICAgICBpbnQgICAgICAgICAgICAgICAgICAgICAgICBhY3Rp
dmVfc291cmNlOwo+ICsgICAgICAgaW50IGFjdGl2ZV9zb3VyY2U7Cj4gICAgICAgICBzdHJ1Y3Qg
bXB4eV9icmlkZ2Vfc3JjX2N0eCAqc3JjX2N0eDsKPiAgICAgICAgIHN0cnVjdCBtcHh5X2JyaWRn
ZV9kc3RfY3R4ICBkc3RfcmVzcDsKPiAgfTsKPiBAQCAtNDUsNyArNDUsNiBAQCBzdHJ1Y3QgbXB4
eV9icmlkZ2Vfc2xvdF9zdG9yZSB7Cj4gIHN0cnVjdCBicmlkZ2VfcnBtaV9lbmRwb2ludCB7Cj4g
ICAgICAgICBzdHJ1Y3QgbXB4eV9ycG1pX2RhdGEgcnBtaV9kYXRhOwo+ICAgICAgICAgc3RydWN0
IG1weHlfYnJpZGdlICpicmlkZ2U7Cj4gLSAgICAgICBzdHJ1Y3Qgc2JpX2RvbWFpbiAqZG9tYWlu
Owo+ICAgICAgICAgc3RydWN0IHNiaV9tcHh5X2NoYW5uZWwgKmNoYW5uZWw7Cj4gIH07Cj4KPiBA
QCAtNDY4LDE0ICs0NjcsMTAgQEAgc3RhdGljIGludCBicmlkZ2VfcnBtaV9zZXR1cF9ncm91cCh2
b2lkICoqY29udGV4dCwKPiAgICAgICAgIHN0cnVjdCBicmlkZ2VfcnBtaV9lbmRwb2ludCAqZXA7
Cj4gICAgICAgICBpbnQgcmV0ID0gU0JJX09LOwo+Cj4gLSAgICAgICAodm9pZCljaGFuOwo+IC0K
PiAgICAgICAgIGlmICghY29udGV4dCB8fCAhZG9tIHx8ICFkYXRhKQo+ICAgICAgICAgICAgICAg
ICByZXR1cm4gU0JJX0VJTlZBTDsKPgo+ICAgICAgICAgZXAgPSBjb250YWluZXJfb2YoZGF0YSwg
c3RydWN0IGJyaWRnZV9ycG1pX2VuZHBvaW50LCBycG1pX2RhdGEpOwo+IC0KPiAtICAgICAgIGVw
LT5kb21haW4gPSBkb207Cj4gICAgICAgICAqY29udGV4dCA9IGVwOwo+ICAgICAgICAgcmV0dXJu
IHJldDsKPiAgfQo+IEBAIC01MzEsNyArNTI2LDYgQEAgc3RhdGljIGludCBicmlkZ2VfcmVnaXN0
ZXJfZGVzdGluYXRpb24oc3RydWN0IG1weHlfYnJpZGdlICpiciwKPiAgICAgICAgIGVwICAgICAg
ICAgICAgID0gJmJyLT5kc3QuZXAucnBtaV9lbmRwb2ludDsKPiAgICAgICAgIGVwLT5ycG1pX2Rh
dGEgID0gYnJpZGdlX2RzdF9ycG1pX2RhdGFfdGVtcGxhdGU7Cj4gICAgICAgICBlcC0+YnJpZGdl
ICAgICA9IGJyOwo+IC0gICAgICAgZXAtPmRvbWFpbiAgICAgPSBkb207Cj4KPiAgICAgICAgIGJy
aWRnZV9pbml0X2ludGVybmFsX2NoYW5uZWwoJmJyLT5kc3QuZXAuY2gsIGRvbSwKPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYnItPmRzdC5lcC5jaGFubmVsX2lkKTsKPiAt
LQo+IDIuNDMuMAo+CgpSZWdhcmRzLApBbnVwCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3Bl
bnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vb3BlbnNiaQo=
