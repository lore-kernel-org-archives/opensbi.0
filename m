Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01767606A322
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 15:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i63fHvbO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Uk8a3fkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SOCyz78nViibOTWZIoYSyusZyF2wqysqdyE0cDQb78w=; b=i63fHvbOQz/oMRThAoNTvYmyhv
	H68TFjxSUxKJ8J03Ku4HPMyK95OoGKxfHe/3YODH1WHwHyBmH4FmB4gagJHvRwvCgX+5OjzgU8A5s
	vRUNKsGeugu9CLVgbMB8OXB2MpZKR3A5YgM49Rt4geQba2usl9Dpjz+9EYhfVnZ5Q9ixiFNWRJ+wz
	9dqrMiYvg87jCr+a0hXags6ExuTeS4wjRxLizz9d4CfnQEN0C6PSw1CpykYnItI9FFZu4TSG7P5lc
	7I3hB9s0pHe4YWIAB3tIMt39nZ9NXK0V/s+NGEOnftcZTxcxm7xFXlKPlfQEGIat07iFg1asnz14T
	hMMfYUTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr8C-0000000EDK1-0uMs;
	Wed, 16 Dec 2026 15:41:28 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr89-0000000EDJh-4BfF
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 15:41:27 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1556946f8f.3
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 07:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435684; cv=none;
        d=google.com; s=arc-20260327;
        b=FyFovWDLRt2wimRlrMv5C4kWAuKg2YCot5ZkTa22+7xqBb9hiIAXkW2FidEQj9SsVy
         rLBKibjmJ+tV9LAFAj9E0K4HCh351crvieGkyLBomLIMMXnha2miaWBBRFECbBjiyJiY
         ABcXzJhnAnCSZpPVzVVLl6QKXEyeVIZagXX6dLGurkPYJY3KjD/9YOYHhuEPUFlu7JEj
         IYgWRXZrQi2/HY2MyHrngRxv9GihPedcaV6GrZa7U8m/ulxx5bASt2jHmANZOYupw5L+
         0l8IiIXtY/bJ0NyutgG8YiSlLUfaAOwpzNaJZ5el4RVMe4AOmLVYU1j51ar690dMHEpz
         2bsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nq/NTozBaGOTvGG68zmf9VE+BDzpyXpsgrzaX4Kys4w=;
        fh=gOvbOkY1zP9B9Vt/MtejvaChoQisFdFrAANaokFMCa0=;
        b=b2D7wZufWwwgvbXlZH/lABeNqJ9faO1WrFDZEk0QJ8vnL4A7iFdAs6lesYOSV91P+5
         rtUhIcYCG2LGWI38XD6uBvZL4t1qumqOp1jUIjUlbD1rR9I72ENM5RT+3hJlAdVIlqNc
         04uMte8VqezyYFxgnG0lV2WdficOmfcKXA4VnoHtrZIZOpiuZsAlqdfjyMhVSOJwkKcx
         sFp6JEqMm7XEUMJD6EPJDbWu5vz2b/0ow/NjjpGVnVO5Bbw7h4shR0A+oV1tIitDv1ui
         AIAS4zo//347c00GMv9EJokvWNSUOwg4K/86nkWnMP3PjRcRFusBOO4ftoygiQ/2XbTo
         m89A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797435684; x=1798040484; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nq/NTozBaGOTvGG68zmf9VE+BDzpyXpsgrzaX4Kys4w=;
        b=Uk8a3fkJ73A6r4hv94xOGNIRZhIe2u05A91Ra/NxptgKjB7t6LOuMTE5KdRxUK2UxC
         IOl426QCprQyZaIwPGo9CyOoAC6nnvuAcOvhyacQttE7TI66xnCEAU6+lAlu/ka23erp
         gU7KK2uEQ+pMAURvAZ5h+AIv18U1vqN4gPm7iJhZBfGTdlg7WcNdaN+6RevuFwMYj/MX
         3WXQsH+58qgXNn86tgVfn+Od9/Xu1Yse+bJQrrAvzboSMl2A5eRMqxOZ9Zj3qUIR+zFG
         WNOun97qEBWJHNbpYZ3WapmaD2pu8T/HJhk+CUGXilpB2xXQTRqM4HpN9vhooYPMNSt0
         iVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435684; x=1798040484;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nq/NTozBaGOTvGG68zmf9VE+BDzpyXpsgrzaX4Kys4w=;
        b=KvGn/UUnrGwbZzllQwDsNkN24ASWXLbj8TxtaigZ+c5XDthiIClmE+URkzbxBGeBif
         RgJhivNJ64B/JG7F3j5/w9O/HZoXExARpP6Mn6TYoLWXL9WZER42whNZcik2PkHzsqqY
         DqspIexO+4oWk/84NDIT9vwK/f+vhRvJWfEgb7jIYBr/v9Ak+a2YkvwcY5GJhukXGpg4
         4id/eOGSd7Mk3o5KJtRj9opc0Jqnw0IBzvW0tTwpNCUW6w6h4IrXdN274Nw/691j7mtv
         2dsqe2lYE/gH97t9KzJLSSz+XQgsusG4268Av55W8K3TYzpTs2LPU3/mgZcZrdAT2GQE
         GrXg==
X-Forwarded-Encrypted: i=1; AL+hErEPgl7Xq9WByxMRHvR3cQVp5HAdenVInFCGEyHR0XFnQwfEUCsNAX+lMolypHEJiBiN9I0xxBuc@lists.infradead.org
X-Gm-Message-State: AB4q+uFhuO059MMYP3HSUGuM27G7gIohvd1+4LwK0Xj76rZh0tmzbcZD
	uFR/jAw1xDpYtP+1kPQXQG2ByJk7LMZS+mJwB1HwOo9Sb7W5OxhZJoiehAN4n5w5Hd7951yrY4n
	onndu/2zSmlQ4vl5HaPM5HC6D5C/A2Lrg2HlcEeDSuA==
X-Gm-Gg: AZFdTZdnTPCRV3e14QNnAjJTGUoKqlSvfczTcbd/e1BnCi2Hbs2erXwE7FeqOH6X80s
	TewFDHclaBAC++950w/sRgXcUySttpG2Acj+LtNC8Y7PmQiAhKe8/hKWGwJ854f5AycWpytN8Jz
	vaEqPR60uvcKwDlAvLlzwi7WjJ4pjEmXyZky1GItcZrNrkX/tVm32QV32w1uvfP99JrFU4/PQfo
	8onGFtAcbMs2hN0CJsQ1dnejp4fpBAKfyKwB8ywXPErWIx6FKWcqC3cAY+SVXidHQZqAv/YGBoJ
	KsCGJALwU4lAgdlxKG3q+fSTeWAxH1OyTxdGaVD2WX2dq6km/OAovY/PGeIIrfCrI89h/mKIq7f
	BR34BYM9u4K0dr9f2LXODy20kWGYDPspIjZiiw6rH0UdkR0awi/zTGTIqZ/Lx+JlS5/XdJYsM9R
	X7jBVAGvKi0abPhoVe1eIeEcQSiHdty3jBYQoU0hDA8wdsrDHW+IoWVpQhTXNGHVTo/Yi3WoLsI
	OoW
X-Received: by 2002:a05:6000:2002:b0:4a2:6542:989a with SMTP id
 ffacd0b85a97d-4ea7fc2cd03mr5042881f8f.52.1797435683984; Wed, 16 Dec 2026
 07:41:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com> <20261120231119.90214-6-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120231119.90214-6-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 21:11:12 +0530
X-Gm-Features: Aa3M54rKF9Ru6B4s2My6CTj8Fkc-iK_iewS8MtxPY_173mHIras0X5cd5rmVPoM
Message-ID: <CAAhSdy1YpMj+tqO-oZuC7TTppkk68arYTn=WjtwX0eKX3=4Sqw@mail.gmail.com>
Subject: Re: [PATCH 5/7] lib: sbi: dbtr: keep type and chain of a trigger in UPDATE
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074126_567837_CDB22208 
X-CRM114-Status: GOOD (  29.17  )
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

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgNDo0MeKAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgc3BlY2lmaWNh
dGlvbiByZXF1aXJlcyBhbiB1cGRhdGUgb2YgYSBkZWJ1ZyB0cmlnZ2VyIHRvIGZhaWwgaWYKPiB0
cmlnX3RkYXRhMS50eXBlIG9yIHRyaWdfdGRhdGExLmNoYWluIGRpZmZlciBmcm9tIHRoZSBpbnN0
YWxsZWQgdHJpZ2dlci4KPgo+IFRoZSB1cGRhdGUgb25seSBhc2tlZCBpZiB0aGUgaGFyZHdhcmUg
dHJpZ2dlciBjYW4gZG8gdGhlIG5ldyB0eXBlLiBBCj4gdHJpZ2dlciB0aGF0IHN1cHBvcnRzIHNl
dmVyYWwgdHlwZXMsIGxpa2UgdGhlIG9uZXMgb2YgUUVNVSB0aGF0IGRvCj4gbWNvbnRyb2wgYW5k
IG1jb250cm9sNiwgd2FzIHN3aXRjaGVkIHRvIGFub3RoZXIgdHlwZS4gQSBjaGFuZ2VkIGNoYWlu
Cj4gZmllbGQgd2FzIG5vdCBub3RpY2VkIGVpdGhlci4KPgo+IENvbXBhcmUgYm90aCB3aXRoIHRo
ZSB0ZGF0YTEgb2YgdGhlIGluc3RhbGxlZCB0cmlnZ2VyIGFuZCByZXR1cm4KPiBTQklfRVJSX0lO
VkFMSURfUEFSQU0uIFRoZSBzcGVjaWZpY2F0aW9uIG5hbWVzIG5vIGVycm9yIGNvZGUgZm9yIHRo
aXMKPiBjYXNlLCBzbyB1c2UgdGhlIG9uZSBmb3IgYW4gaW52YWxpZCB0cmlnX3RkYXRhMS4KPgo+
IFRoZSBjaGFpbiBmaWVsZCBpcyBkZWZpbmVkIGJ5IHRoZSB0cmlnZ2VyIHR5cGVzIG1jb250cm9s
IGFuZCBtY29udHJvbDYgb2YKPiB0aGUgUklTQy1WIERlYnVnIFNwZWNpZmljYXRpb24uIE90aGVy
IHR5cGVzIGhhdmUgbm8gc3VjaCBmaWVsZC4gRm9yIHRoZW0KPiB0aGUgc2FtZSBiaXRzIGJlbG9u
ZyB0byBvdGhlciBmaWVsZHMsIGZvciBleGFtcGxlIHRvIHRoZSBjb3VudCBvZiBpY291bnQsCj4g
YW5kIHRoZXkgYXJlIG5vdCBjb21wYXJlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IEhlaW5yaWNoIFNj
aHVjaGFyZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KCkkgYW0gdW5hYmxl
IHRvIGFwcGx5IHRoaXMgcGF0Y2ggZHVlIHRvIGNvbmZsaWN0cy4gUGxlYXNlIHJlYmFzZSBvbgps
YXRlc3QgT3BlblNCSSBhbmQgc2VuZCBhbm90aGVyIHZlcnNpb24uCgpSZWdhcmRzLApBbnVwCgo+
IC0tLQo+ICBsaWIvc2JpL3NiaV9kYnRyLmMgfCAyNyArKysrKysrKysrKysrKysrKysrKysrKysr
KysKPiAgMSBmaWxlIGNoYW5nZWQsIDI3IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9s
aWIvc2JpL3NiaV9kYnRyLmMgYi9saWIvc2JpL3NiaV9kYnRyLmMKPiBpbmRleCBkNGJlMWJlMy4u
MDFiNzRmNWYgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZGJ0ci5jCj4gKysrIGIvbGliL3Ni
aS9zYmlfZGJ0ci5jCj4gQEAgLTY5Myw2ICs2OTMsMjQgQEAgaW50IHNiaV9kYnRyX3JlYWRfdHJp
Zyh1bnNpZ25lZCBsb25nIHNtb2RlLAo+ICAgICAgICAgcmV0dXJuIFNCSV9TVUNDRVNTOwo+ICB9
Cj4KPiArLyoKPiArICogVmFsdWUgb2YgdGhlIGNoYWluIGZpZWxkIG9mIHRkYXRhMSwgMCBpZiB0
aGUgdHJpZ2dlciB0eXBlIGhhcyBub25lLiBPbmx5Cj4gKyAqIHRoZSB0eXBlcyBtY29udHJvbCBh
bmQgbWNvbnRyb2w2IGRlZmluZSBhIGNoYWluIGZpZWxkLiBUaGUgb3RoZXIgdHlwZXMgdXNlCj4g
KyAqIHRoZSBiaXRzIGZvciBzb21ldGhpbmcgZWxzZSwgZS5nLiBpY291bnQgZm9yIGl0cyBjb3Vu
dCwgc28gdGhleSBtdXN0IG5vdAo+ICsgKiBiZSBjb21wYXJlZCBhcyBhIGNoYWluLgo+ICsgKi8K
PiArc3RhdGljIHVuc2lnbmVkIGxvbmcgZGJ0cl90ZGF0YTFfY2hhaW4odW5zaWduZWQgbG9uZyB0
ZGF0YTEpCj4gK3sKPiArICAgICAgIHN3aXRjaCAoVERBVEExX0dFVF9UWVBFKHRkYXRhMSkpIHsK
PiArICAgICAgIGNhc2UgUklTQ1ZfREJUUl9UUklHX01DT05UUk9MOgo+ICsgICAgICAgICAgICAg
ICByZXR1cm4gISEodGRhdGExICYgUlZfREJUUl9CSVRfTUFTSyhNQywgQ0hBSU4pKTsKPiArICAg
ICAgIGNhc2UgUklTQ1ZfREJUUl9UUklHX01DT05UUk9MNjoKPiArICAgICAgICAgICAgICAgcmV0
dXJuICEhKHRkYXRhMSAmIFJWX0RCVFJfQklUX01BU0soTUM2LCBDSEFJTikpOwo+ICsgICAgICAg
ZGVmYXVsdDoKPiArICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4gKyAgICAgICB9Cj4gK30KPiAr
Cj4gIC8qCj4gICAqIENoZWNrIHRoZSBjb25maWd1cmF0aW9uIG9mIG9uZSB0cmlnZ2VyIHJlYWQg
ZnJvbSB0aGUgc2hhcmVkIG1lbW9yeS4KPiAgICoKPiBAQCAtNzMwLDYgKzc0OCwxNSBAQCBzdGF0
aWMgaW50IGRidHJfY2hlY2tfdHJpZ2dlcl9jb25maWcoc3RydWN0IHNiaV9kYnRyX2hhcnRfdHJp
Z2dlcnNfc3RhdGUgKmhzLAo+ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VSUl9OT1RfU1VQ
UE9SVEVEOwo+Cj4gICAgICAgICBpZiAodHJpZykgewo+ICsgICAgICAgICAgICAgICAvKgo+ICsg
ICAgICAgICAgICAgICAgKiBBbiB1cGRhdGUga2VlcHMgdGhlIHR5cGUgYW5kIHRoZSBjaGFpbiBi
aXQgb2YgdGhlIGluc3RhbGxlZAo+ICsgICAgICAgICAgICAgICAgKiB0cmlnZ2VyLCBzZWUgdGhl
IHVwZGF0ZSBmdW5jdGlvbiBvZiB0aGUgc3BlY2lmaWNhdGlvbi4KPiArICAgICAgICAgICAgICAg
ICovCj4gKyAgICAgICAgICAgICAgIGlmICh0eXBlICE9IFREQVRBMV9HRVRfVFlQRSh0cmlnLT50
ZGF0YTEpIHx8Cj4gKyAgICAgICAgICAgICAgICAgICBkYnRyX3RkYXRhMV9jaGFpbih0ZGF0YTEp
ICE9Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgIGRidHJfdGRhdGExX2NoYWluKHRyaWct
PnRkYXRhMSkpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfSU5WQUxJ
RF9QQVJBTTsKPiArCj4gICAgICAgICAgICAgICAgIGlmICghX190ZXN0X2JpdCh0eXBlLCAmdHJp
Zy0+dHlwZV9tYXNrKSB8fAo+ICAgICAgICAgICAgICAgICAgICAgIWRidHJfdHJpZ2dlcl9od19z
dXBwb3J0ZWQodHJpZy0+aW5kZXgsIHRkYXRhMSwgdGRhdGEyLAo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdGRhdGEzKSkKPiAtLQo+IDIuNTMuMAo+Cgot
LSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
