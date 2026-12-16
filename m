Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BCF606A331
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 06:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f/SJZlDp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Hsjk7FIV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m653az3ynFuJv8NTwW5DZL5UPq4ceOvOXCKRNAuEbwI=; b=f/SJZlDpGXB3su85QbNCR8j+7T
	w21dWd/Bd9lB8M6J6YkJj8fCUX7jrBu8W92/Gpds89TLIySyzGrnv4NjazlcRB+X+f29sZT6pQyxZ
	5dlxQXSEmS80jjnn+35OXMMiPdDOwgxGV7WwIIpslapRVXEYNhhs3sZIkkCBT1/Mr33PxvwTXzwWe
	YZvcmef4xSD7dnfF9yjra67tJ1HIBmiI3pnG24e7Hkg6gS7GrP22PBwq68SjxpmSTZhkB+dKM/U/p
	A9DzY0PqTpb24QXL7Deb6l3uGJy7sHLEKbZT1nkKyK95qJFSNWJBH861qbdW+Ji6s9HXkxBPi1q33
	w8WjwyiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiVC-0000000CiVZ-0kVx;
	Wed, 16 Dec 2026 06:28:38 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiV7-0000000CiSq-2ef8
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 06:28:35 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a358881793so928017f8f.0
        for <opensbi@lists.infradead.org>; Tue, 15 Dec 2026 22:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797402512; cv=none;
        d=google.com; s=arc-20260327;
        b=ecKZ/uzaa47FTMieHyOsQoB3uL+6RVX2v/ztJm2c34Ae/9WOF57ud+2Ke8cBrRgPDn
         YplOwQlmFuAq/Vn36ofmZrLfH+oQqp2hg195cb7rkZ0Qzmy0Sr/cg5Wr/M7jI97+2jaD
         QjU9IPnJ8sflqqv9RfiahfEVCYk/gIJ6TWM49DWT6lfV/Em92Xdxt9SFMQXvRkB/47XU
         n8njrILsUEo+JNLM3zqi8pUfByYm3OyvnepspavAk5d2ezmxltrQ9+HUYfDBDjSwF9vN
         zpoB7eK3EHMzLcg39GV0Dn2k0Evl98s57KwKw8R49aQowKuBr9VunvRhaFfDAUYQMUzE
         qlxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VtYUvV2gx1ADq692Cct8v0BuYZ4xfSYQApOkBX/9zM0=;
        fh=22XqWjmzeQ/b5LaSFOtmffBLVtXO4hbntgRxYmru8Po=;
        b=ez7hIlnug2dYlJeXi1H3DRMhD13xtBQ/dUUF8w6cPns80i3yCxZeiNqBbWHFBu50r7
         X7w5DFZR8KHMXP5OwPDPx7B5eNRYBRAlYepoZaetCO5D/u9fP5fJlqfzmZzWuJom6crV
         QIW/MFp03on+3bl/4B02v17ogIABpGBqscs8JQiOI/SN3+qiBzVpWbfxYj6wbkx+SwDE
         89ykP06/xU9zO8UWUhqGP5BjisFXfcvQtcpN10K6d0885fARXkZhBgsO94PI7bcHkBE+
         5hWHOrXTvqbxxfdHs8Hs8nrHSBp+GWzUcJVSjs/iC1PaUncDsWwtvYAEnA9j8X7cuEJH
         5Gsg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797402512; x=1798007312; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VtYUvV2gx1ADq692Cct8v0BuYZ4xfSYQApOkBX/9zM0=;
        b=Hsjk7FIVGOLFvxDVcTZ1pvUoqfT5h+w2eJies2hq3DHw/05D+O/HKS8FHDlxl4XjKk
         Ebyemd/Pu0B+Aa2nVX7BAJZBGTOGeUfMjt4G41L3RMx+7MH1ThUKu2bDaW+V/UxlxhvO
         kSq6KJvTEbmSz+gwAE3BsNkcwxc5IQlx2gKqUtQ63Lj44Ajf9jc9YmRhDUik87DydVLr
         qPnmHjHtXnzDFbVDk2b7AxIZmueREYRQRSGHwoFnv7eGvUdYpYL9MMss4Hpuxs5OSx0g
         UygW3m/Tnau6ZUfaiiAHw2fV7cZvqE6hfwpLa/lSExrpxzX/DMWn5D1/b7qDMVNLadyS
         0CKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402512; x=1798007312;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtYUvV2gx1ADq692Cct8v0BuYZ4xfSYQApOkBX/9zM0=;
        b=ZwMf27grUP7ikquwTCcPGDrxPVpRDBYb25eQFy92qeMLXXCOGB3oRZi8sLhzlp1/ke
         Efo62A4NPZuABunQgEwm7U+nQllpHpl+NrjcsAjFQr5JCaXqI5kbW6OGQ85hRj6GgRef
         ZSPu2Gw28znVU+VrkZSYG4pXwCELiqo1gAtrAiRY/MkiI4yA12WpSDqz6JQklVcyyC56
         cfLTzzqiYYrgCxYOh2QhY9uXigy0ZzHBrVIWvq+Kg/q+VV9B6LAfYO7FwoG2Qkfixrsp
         rLbOwBJUlavYgZD+tGmhrfjWmbso03QERbnUDZNIpIW+u4jKfIU8KW/FwLwbYutK8slo
         U8IQ==
X-Forwarded-Encrypted: i=1; AL+hErH2pS8Bk+A9FHwK0LP2GIqzs3jVhKpqk3A3V4KpZefSJQHFh2u9w0NQkO8k+szxOY2fZgk63SDO@lists.infradead.org
X-Gm-Message-State: AB4q+uE8lRj3zMpzzTCHa7tRN0C1x9lBGg1tEKXt2d2yCBj80cD3c1E2
	VGCkz9nW9Fj2ZsrpdFSNiPfFGVlcttnpFhwxd2MBlFn4pC9rCNXbMj2fdaWUx2MCcmPS9SeSg4f
	21J5a2ad3lAAjnhzCdldJm+0xTK1oKUib9W8E5nftYg==
X-Gm-Gg: AZFdTZdl2D2H2EI6mXxGe7gSrJqN2IWOaXzZtFI5iFrfDHbc/xCrPbghA+HJSHu/EqD
	pY7WSCQICriYK1rNRLT3kkbJz+NbhiCEvzNW0DVJ2kfzvTWMNK28GnrvKHynI9NC3Q4K2WoEtPQ
	/ZmwCVzExbxTukfAmw49cJCGjtypCQJh0SiVAl9VyaLcu6H78FkpyW1fPF8fe3aCFurucx4eXgj
	Mpax5yfQU3CfW+fbixrggxCJ8eXiZOUee844DC0nnsEHbBW1NdxjR7hQ+PlJP9ktXPvUU377x1X
	UaQCM6hR9V0VIhP2OnC3R0kP+zR6X6pahufMaktzulxj4iEluJRaUuUJ71+7pW6eyyP/n041y0J
	C7Skmhz7FiR34VxX7minfCGvab2chHEVgSrqdovmWHzSlzKruHVwaXmI/sQSjSzNuquxdsoyH1Q
	XeXavDe1iVjydxYI5DgFJ/vhEtLLtquK1O1hI7SZAU6Kb2AELGffF0TpFeVo3jG2I3iTieP2dL8
	o8a
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id
 ffacd0b85a97d-4ea5c41f2bbmr3021641f8f.33.1797402511641; Tue, 15 Dec 2026
 22:28:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120132335.55713-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120132335.55713-1-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 11:58:18 +0530
X-Gm-Features: Aa3M54rSdEr4BUv_e0Aw_wl5uZ0azhTccKYOo98X3mQuZmoRpZ3_6dPOkNEauOw
Message-ID: <CAAhSdy2cPg6uxfWju1r3bMu5BrJKbZKmG9joY+nBf4kMPnzDDQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] lib: utils: mpxy: mm: move attr_rsp before the first case
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_222833_697963_B5FCC78B 
X-CRM114-Status: GOOD (  19.58  )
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

T24gRnJpLCBOb3YgMjAsIDIwMjYgYXQgNjo1M+KAr1BNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgc3dpdGNoIGlu
IG1weHlfcnBtaV9tbV9jb21wbGV0ZSgpIGRlY2xhcmVzIGF0dHJfcnNwIHJpZ2h0IGFmdGVyCj4g
YSBjYXNlIGxhYmVsLiBBIGRlY2xhcmF0aW9uIGFmdGVyIGEgbGFiZWwgaXMgb25seSB2YWxpZCBp
biBDMjMsIGFuZAo+IHRoZSBidWlsZCB1c2VzIC1zdGQ9Z251MTEuIEdDQyBhY2NlcHRzIGl0IHNp
bGVudGx5IGlmIG5vdCBidWlsZGluZyB3aXRoCj4gLVdwZWRhbnRpYywgYnV0IENsYW5nIHN0b3Bz
IHdpdGggLVdlcnJvciwtV2MyMy1leHRlbnNpb25zOgo+Cj4gICBmZHRfbXB4eV9ycG1pX2JyaWRn
ZV9tbS5jOjE2MDo0OiBlcnJvcjogbGFiZWwgZm9sbG93ZWQgYnkgYQo+ICAgZGVjbGFyYXRpb24g
aXMgYSBDMjMgZXh0ZW5zaW9uCj4KPiBzbyAibWFrZSBMTFZNPTEiIGZhaWxzIGZvciB0aGUgZ2Vu
ZXJpYyBwbGF0Zm9ybS4KPgo+IERlY2xhcmUgdGhlIHZhcmlhYmxlIGF0IHRoZSBzdGFydCBvZiB0
aGUgc3dpdGNoIGJvZHksIGJlZm9yZSB0aGUKPiBmaXJzdCBjYXNlIGxhYmVsLiBUaGUgc2NvcGUg
aXMgdGhlIHNhbWUgYXMgYmVmb3JlLCB0aGUgd2hvbGUgc3dpdGNoCj4gYmxvY2ssIGFuZCB0aGUg
Y29kZSBpcyB2YWxpZCBpbiBDMTEuIFdoaWxlIGF0IGl0LCByZW1vdmUgdGhlIHN0cmF5Cj4gdGFi
IGFmdGVyIHRoZSBhc3NpZ25tZW50IG9wZXJhdG9yLgo+Cj4gRml4ZXM6IDM3YmRlOTVjOGMzOCAo
InNiaV91dGlsczogbXB4eTo6IEFkZCBNUFhZIFJQTUkgYnJpZGdlIE1NIGRyaXZlciIpCj4gU2ln
bmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5v
bmljYWwuY29tPgoKVGhpcyB3YXMgYWxyZWFkeSBmaXhlZCBieSBTYW11ZWwncyBwYXRjaCAibGli
OiB1dGlscy9tcHh5OiBGaXggY2xhbmcgYnVpbGQiLgoKUmVnYXJkcywKQW51cAoKPiAtLS0KPiAg
bGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYyB8IDUgKysrLS0KPiAgMSBm
aWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1n
aXQgYS9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZV9tbS5jIGIvbGliL3V0aWxz
L21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYwo+IGluZGV4IDU1YjMxODcyLi4yOWUzZmNh
MCAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZV9tbS5j
Cj4gKysrIGIvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYwo+IEBAIC0x
NTYsOSArMTU2LDEwIEBAIHN0YXRpYyBpbnQgbXB4eV9ycG1pX21tX2NvbXBsZXRlKHN0cnVjdCBt
cHh5X2JyaWRnZV9zcmNfY3R4ICpzcmMsCj4gICAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4K
PiAgICAgICAgIHN3aXRjaCAoc3JjLT5oZWFkZXIuc2VydmljZV9pZCkgewo+ICsgICAgICAgICAg
ICAgICBzdHJ1Y3QgcnBtaV9tbV9nZXRfYXR0cmlidXRlc19yc3AgKmF0dHJfcnNwOwo+ICsKPiAg
ICAgICAgICAgICAgICAgY2FzZSBSUE1JX01NX1NSVl9HRVRfQVRUUklCVVRFUzoKPiAtICAgICAg
ICAgICAgICAgICAgICAgICBzdHJ1Y3QgcnBtaV9tbV9nZXRfYXR0cmlidXRlc19yc3AgKmF0dHJf
cnNwOwo+IC0gICAgICAgICAgICAgICAgICAgICAgIGF0dHJfcnNwID0gICAgICAoc3RydWN0IHJw
bWlfbW1fZ2V0X2F0dHJpYnV0ZXNfcnNwICopcGF5bG9hZDsKPiArICAgICAgICAgICAgICAgICAg
ICAgICBhdHRyX3JzcCA9IChzdHJ1Y3QgcnBtaV9tbV9nZXRfYXR0cmlidXRlc19yc3AgKilwYXls
b2FkOwo+Cj4gICAgICAgICAgICAgICAgICAgICAgICAgbW1fc2htZW0uYWRkciA9ICgodTY0KWxl
MzJfdG9fY3B1KGF0dHJfcnNwLT5tbWEuc2htZW1fYWRkcl9oaSkgPDwgMzIpIHwKPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICh1NjQpbGUzMl90b19jcHUoYXR0cl9yc3AtPm1tYS5z
aG1lbV9hZGRyX2xvKTsKPiAtLQo+IDIuNTMuMAo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QK
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
