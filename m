Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151E8606A690
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdQ3HthK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=UhzMZWpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZDRmlXKiRTWRydI7Yvb2nd6HG6LBjqYzSTXjaqpV8WU=; b=qdQ3HthKOoAsLuvYU2LV1bLs9s
	L3puFf34YUw9rhAbEscHhhumLOgI92HX8G8kk216B7rtuOMnS/8M2UGRDxJkXB5d0Ku54xAkkT+0Z
	JM0hah62bbxR3P4I+2xOl7AjQXH0httDWo9n7tG2MlftxF1eeuS07B6N+SGh8PwbrnEXU/klIUhUB
	hMk439ZUMnioxqKmitANNyEjjgQWkgrcmqncqgd65OmY8FmlU6eGodZZJDlYL4NjWMo8gSgTXHre2
	8QMvvSF53KNOFVRt2CD7v0M5FTQQl/v+2OZfgGmY6kj2Q4lfCJwvPDxC+b7mBhSoDhW18J6iJMOIo
	QeyyfH0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BC-0000000GH5L-38gj;
	Fri, 25 Dec 2026 11:09:46 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BA-0000000GH3X-10SW
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:09:45 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so117729f8f.0
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196982; cv=none;
        d=google.com; s=arc-20260327;
        b=ah75hUjZd2w05+jqTtMk3GVS1mBjanzPWJu4kXZpAo5ZwLkd11gpeu2USlpm636b8t
         WaC1qFklzMKZ6fgPXN3LBRsz5zRAkaAKGsljYF5eDfUo4bnMhbcJS8fLoqbTPfHA6bOF
         mnGOdv59yq749dgbmjAi32yjK8oTjf1ai5PR4JNUtthAPPZZeQxi0x4ebVGkdAIGifGl
         c4qMK+b0Ei567/VekfrTnjC/EYI37HEXIC/zNPWlsFMOcMhd8EM+hthu/lCurMCHA7ij
         wVQL6bnSyTxHlgrDx8yRBG8Y6LGKIiGmJIAGnTMWPtC4R9LEHMVPH4Phh2XXj+qMep2s
         /G+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zC+y2/ldycNljReDLTTuHve3s+O4/6FNcPeX5SfkRdU=;
        fh=v+pJtCwJNi25dvCTaWP6Ht3jLwkygL1HTn59hwIJBb8=;
        b=dgtyDfF57dBveJOsZQyUavbCDvdbvpOIFVHkFqsC+oCP3TdKe0/y9k8tOnsEtOnRN7
         TBsG+uEDOdPB1V8e8+g8UftvRhmTRkxsrqAvF7A72YxTZCre2BbnkTKBRAd6ax6/Xcbn
         1hUUP9kKcN1o1Y5d8gRewDGrN5H2WGKQNCYYjcs9ct3st0JEzL2O8a0ZK2b366soEAw2
         b4M4XUW9YiKpvS+rmqfJKueUKm08OKYKsgFpO2p3VxI0yvVEYaK5eMsLye0daFdm91JT
         +Ox1zl9bLDhoSksBa6yM92i4duRy6LElsTN/6ifvFRwrOaSYitwk2a0sPGMarBX9jVhI
         eK9A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798196982; x=1798801782; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zC+y2/ldycNljReDLTTuHve3s+O4/6FNcPeX5SfkRdU=;
        b=UhzMZWpJPELq2t8Wsc516SdcTIveU7bOPxTR4P0oDsoIsHHSD23Ke/Bz9/0IlAC328
         v1psvNOen0Ad92PolOBRNLigMdmmpc6QvwP/isiBzSZn09KASkKynpf7rxoeR0g605O9
         V+LZKz8YHi6TSPGPPqnX9etMgWXsfSPSh+gjTkNTw3d5cJ8c/pM2UAxvrmDc/O23L8AI
         fHoshTD6CSyZaIWpjE940oS/Iz6+veDOFjBfeZiiD4U3pXtDEM71FJ0NJXzvLljoK2Cm
         fUQD1v8Ig4ce7Jh/Ang4zoVYIKMZ/Geuq2J6+x4MS5lEeBarIdEgsprm82EEbIc+UgDw
         hf9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196982; x=1798801782;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zC+y2/ldycNljReDLTTuHve3s+O4/6FNcPeX5SfkRdU=;
        b=CLy3NNj6QZ7DEiVnxrONX/s2QdLdzrYc3gTOCMekBZU092299torUQlb5acbL1klHK
         xatlG7S0/sf2YSWM+DpH8HZW7L7/jAXv/aKtMywpnJLGqdO6/ew0EEH/f1Yv6HClCa3i
         Dxk/km5cmA1vU00M7JX5efAF4tvTs4m+t5dfpkRWgcK0fk+cFiuj0GNzpFDLbeBUvon/
         latE13hd5eF2SmfhtayU7qzUnL23NnpCEdSoiomglEfDrn7yq16DWUY5tkH1KnoEW/lr
         +cE2FfH9I8DjSJSoOFDXObSel9E2pgmY4+wyFzQkf+zXtEy+aHqAbWkMiAdbQWVzZ0sq
         b4bg==
X-Gm-Message-State: AB4q+uFLbpMvGrqvm9yhZ6bmOQFjcx9Ed81TWb/47t785U+TSQIQEagB
	1mA8hAGOLBsL/Ab7XVBbHCeryHFORa6d4x63LYsumKB4BbAAfKNq/VSOiWMmS2ZrNMYc30P86m5
	B3Z5pgnyiTsJEjCcw2VExo0hz/lznNk+erCSUlMCn5g==
X-Gm-Gg: AZFdTZcngaze7rkOzb6oe/aR5W0zvr0N0A/VZBCeqD2m2E2XK5jyK6xMpbCcPrdv6jN
	D7cnxkpc8lOUq5QHMg1DJvd76iMIBTR6BU2i2QdrIokh4vf2yBrJtTNcaWciwtQhp9Kf2mt5FA/
	ZTX7s+cGXxUCRSo0jOH92rrhE/l4tzVIxQZJYViM6XMv2a7SdI6Bwsk63zdFlsgAxwZW+quULLV
	jdJcHoK81wQRrMZkR8fhgPhsadiT5T9pn/ABeTls3hcz5LPcop2kf7CszIcyslN6OkjeKt9UbUy
	cFO50vIoj2/NS0kMsZkYPONByBdKf1roY2/mh5S6AVNddi1bnwVRYc61B8jFsJxl7BdBKtAVCGb
	nzZncCeoK57rAuHyAaztRC8CB4OXrBHNmas797BXKcylaiGHh0/NwetI2cmwb2YZq0hpYWgJBVm
	d2v2CpPW5qoBsdI/mRydCfRWfXwqIBMc2dSY3Ed4/Se36bQT8jxtH3n3KFJnfamSt68i9YGEyJX
	IOQ
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id
 ffacd0b85a97d-4effe8b8679mr19165830f8f.33.1798196981990; Fri, 25 Dec 2026
 03:09:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com> <20261213-dr1v90-non-cacheable-wip-v2-3-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-3-76fa0bb1b4b7@zohomail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:30 +0530
X-Gm-Features: Aa3M54oGiEdDYEw3qhwJz1FlNyo611yHNc7fTE1UA_f6ywrs-blH20coMatLMFw
Message-ID: <CAAhSdy3MGeUQgRYravSu0Uu7-tgjMROzT9ADBryd8mECjNVF8A@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] platform: generic: nuclei: Add cache and PMA CSRs definitions
To: Zhuxu Ran <zhuxu_ran@zohomail.com>
Cc: opensbi@lists.infradead.org, Junhui Liu <junhui.liu@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_030944_316352_A136C2F2 
X-CRM114-Status: GOOD (  14.09  )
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

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MDnigK9QTSBaaHV4dSBSYW4gPHpodXh1X3JhbkB6
b2hvbWFpbC5jb20+IHdyb3RlOgo+Cj4gQWRkIGNhY2hlLXJlbGF0ZWQgYW5kIHByb2dyYW1tYWJs
ZSBQTUEgKE1BVFRSSSkgQ1NScyBkZWZpbml0aW9ucyBmb3IKPiBOdWNsZWkgcHJvY2Vzc29ycywg
cmVxdWlyZWQgZm9yIGNhY2hlIGluaXRpYWxpemF0aW9uIGFuZCBub24tY2FjaGVhYmxlCj4gRE1B
IGNvbmZpZ3VyYXRpb24gb24gcGxhdGZvcm1zIHVzaW5nIHByb2Nlc3NvcnMgZGVzaWduZWQgYnkg
TnVjbGVpLgo+Cj4gTGluazogaHR0cHM6Ly93d3cubnVjbGVpc3lzLmNvbS91cGxvYWQvZmlsZXMv
ZG9jL051Y2xlaV9SSVNDLVZfSVNBX1NwZWMucGRmCj4gU2lnbmVkLW9mZi1ieTogWmh1eHUgUmFu
IDx6aHV4dV9yYW5Aem9ob21haWwuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVs
IDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUmVnYXJkcywKQW51cAoKCj4gLS0tCj4gIHBsYXRmb3Jt
L2dlbmVyaWMvaW5jbHVkZS9udWNsZWkvbnVjbGVpLmggfCA1MyArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNTMgaW5zZXJ0aW9ucygrKQo+Cj4gZGlm
ZiAtLWdpdCBhL3BsYXRmb3JtL2dlbmVyaWMvaW5jbHVkZS9udWNsZWkvbnVjbGVpLmggYi9wbGF0
Zm9ybS9nZW5lcmljL2luY2x1ZGUvbnVjbGVpL251Y2xlaS5oCj4gbmV3IGZpbGUgbW9kZSAxMDA2
NDQKPiBpbmRleCAwMDAwMDAwMC4uYzI2NTQwYmEKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvcGxh
dGZvcm0vZ2VuZXJpYy9pbmNsdWRlL251Y2xlaS9udWNsZWkuaAo+IEBAIC0wLDAgKzEsNTMgQEAK
PiArLyogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEJTRC0yLUNsYXVzZSAqLwo+ICsvKgo+ICsg
KiBDb3B5cmlnaHQgKGMpIDIwMjYgWmh1eHUgUmFuIDx6aHV4dV9yYW5Aem9ob21haWwuY29tPgo+
ICsgKi8KPiArCj4gKyNpZm5kZWYgX19SSVNDVl9OVUNMRUlfSF9fCj4gKyNkZWZpbmUgX19SSVND
Vl9OVUNMRUlfSF9fCj4gKwo+ICsjaW5jbHVkZSA8c2JpL3NiaV9iaXRvcHMuaD4KPiArCj4gKy8q
IENhY2hlIGNvbnRyb2wgKi8KPiArI2RlZmluZSBDU1JfTUNBQ0hFX0NUTCAgICAgICAgICAgICAg
ICAgMHg3Y2EKPiArI2RlZmluZSAgTUNBQ0hFX0NUTF9EQ19FTiAgICAgICAgICAgICAgQklUKDE2
KQo+ICsjZGVmaW5lICBNQ0FDSEVfQ1RMX0lDX0NBTkNFTF9FTiAgICAgICBCSVQoNykKPiArI2Rl
ZmluZSAgTUNBQ0hFX0NUTF9JQ19QRl9FTiAgICAgICAgICAgQklUKDYpCj4gKyNkZWZpbmUgIE1D
QUNIRV9DVExfSUNfRU4gICAgICAgICAgICAgIEJJVCgwKQo+ICsKPiArLyogU3VwZXJ2aXNvci9V
c2VyIG1vZGUgQ0NNIENvbnRyb2wgKi8KPiArI2RlZmluZSBDU1JfQ0NNX1NVRU4gICAgICAgICAg
ICAgICAgICAgMHg3Y2UKPiArI2RlZmluZSAgQ0NNX1NVRU5fU1dCQUxMRU4gICAgICAgICAgICAg
QklUKDI1KQo+ICsjZGVmaW5lICBDQ01fU1VFTl9TSU5WTEVOICAgICAgICAgICAgICBCSVQoMTcp
Cj4gKyNkZWZpbmUgIENDTV9TVUVOX1NJTlZFTiAgICAgICAgICAgICAgIEJJVCg5KQo+ICsjZGVm
aW5lICBDQ01fU1VFTl9TRU4gICAgICAgICAgICAgICAgICBCSVQoMSkKPiArCj4gKy8qIE1lbW9y
eSBBdHRyaWJ1dGUgVGFnIFJlZ2lzdGVycyAqLwo+ICsjZGVmaW5lIENTUl9NQVRUUkkwX0JBU0Ug
ICAgICAgICAgICAgICAweDdmMwo+ICsjZGVmaW5lIENTUl9NQVRUUkkwX01BU0sgICAgICAgICAg
ICAgICAweDdmNAo+ICsjZGVmaW5lIENTUl9NQVRUUkkxX0JBU0UgICAgICAgICAgICAgICAweDdm
NQo+ICsjZGVmaW5lIENTUl9NQVRUUkkxX01BU0sgICAgICAgICAgICAgICAweDdmNgo+ICsjZGVm
aW5lIENTUl9NQVRUUkkyX0JBU0UgICAgICAgICAgICAgICAweDdmOQo+ICsjZGVmaW5lIENTUl9N
QVRUUkkyX01BU0sgICAgICAgICAgICAgICAweDdmYQo+ICsjZGVmaW5lIENTUl9NQVRUUkkzX0JB
U0UgICAgICAgICAgICAgICAweDdmYgo+ICsjZGVmaW5lIENTUl9NQVRUUkkzX01BU0sgICAgICAg
ICAgICAgICAweDdmYwo+ICsjZGVmaW5lIENTUl9NQVRUUkk0X0JBU0UgICAgICAgICAgICAgICAw
eDdmZAo+ICsjZGVmaW5lIENTUl9NQVRUUkk0X01BU0sgICAgICAgICAgICAgICAweDdmZQo+ICsj
ZGVmaW5lIENTUl9NQVRUUkk1X0JBU0UgICAgICAgICAgICAgICAweGJlMAo+ICsjZGVmaW5lIENT
Ul9NQVRUUkk1X01BU0sgICAgICAgICAgICAgICAweGJlMQo+ICsjZGVmaW5lIENTUl9NQVRUUkk2
X0JBU0UgICAgICAgICAgICAgICAweGJlMgo+ICsjZGVmaW5lIENTUl9NQVRUUkk2X01BU0sgICAg
ICAgICAgICAgICAweGJlMwo+ICsjZGVmaW5lIENTUl9NQVRUUkk3X0JBU0UgICAgICAgICAgICAg
ICAweGJlNAo+ICsjZGVmaW5lIENTUl9NQVRUUkk3X01BU0sgICAgICAgICAgICAgICAweGJlNQo+
ICsKPiArLyogQWRkcmVzcyBmaWVsZHMgc2hhcmVkIGJ5IEJBU0UgYW5kIE1BU0sgKi8KPiArI2Rl
ZmluZSBNQVRUUklfQUREUl9NQVNLICAgICAgICAgICAgICAgR0VOTUFTSyhCSVRTX1BFUl9MT05H
IC0gMSwgMTIpCj4gKwo+ICsvKiBCQVNFIGF0dHJpYnV0ZXMgKi8KPiArI2RlZmluZSBNQVRUUklf
QkFTRV9TRUNTSEFSRSAgICAgICAgICAgQklUKDMpCj4gKyNkZWZpbmUgTUFUVFJJX0JBU0VfTk9D
ICAgICAgICAgICAgICAgICAgICAgICAgQklUKDIpCj4gKyNkZWZpbmUgTUFUVFJJX0JBU0VfREVW
ICAgICAgICAgICAgICAgICAgICAgICAgQklUKDEpCj4gKyNkZWZpbmUgTUFUVFJJX0JBU0VfRU5B
ICAgICAgICAgICAgICAgICAgICAgICAgQklUKDApCj4gKyNkZWZpbmUgTUFUVFJJX0JBU0VfRkxB
R1NfTUFTSyAgICAgICAgIEdFTk1BU0soMywgMCkKPiArCj4gKyNlbmRpZiAvKiBfX1JJU0NWX05V
Q0xFSV9IX18gKi8KPgo+IC0tCj4gMi41Ni4xCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxp
c3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
