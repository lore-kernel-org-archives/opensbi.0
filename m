Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FCD606A339
	for <opensbi@archiver.kernel.org>; Fri, 18 Dec 2026 06:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wLFw01lR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mganaPH+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aLRP1xIvYWC013Jxf0Ts0k/sgfChIU97EnqS2y+15AY=; b=wLFw01lRMlfTD5Q7R8mL8xK5PQ
	Lu8YXOqR21xOYhdLmpMc4zFyrcH7IQyYcJwdjokVEDtLOwUYpiNWBSsGxbqopkrW25BjQz9A8tTJ3
	+Olxzx34NGCQW2MknYlyaBpNzYS4ILlfVPs5S0w2BJJA84UJtM52LyjJKiEslKEITONXsAIIUzLVq
	3AHeddZ4ktGgXge8/hYmaNFuP6F4e2DvkvmBmeXGXfZo6Fr/U2+8RorjOmj5yQa3UMUDtceEP5ZSb
	DX3iVrilQWcPdlpzYzzcVCNkTzVuabVYkAIvToVAQDibjkH7mJvFDie0aJz1xmfuZ7ZPQvrY+3VCo
	+1jemAFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRm5-00000001NUy-1xVl;
	Fri, 18 Dec 2026 06:49:05 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRlM-00000001NSH-3z1J
	for opensbi@lists.infradead.org;
	Fri, 18 Dec 2026 06:48:43 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso15054275e9.3
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 22:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576499; cv=none;
        d=google.com; s=arc-20260327;
        b=qGZ+EvOLTduvrR6OL742FkgRxR9K3fpS2heGmhuzx3rsAgo9AGHmH5jO7bhZ2fXSg/
         v7CI6xEV/8llnbEgCA4aFMbLZ17+V6SxfmtHFC03PxDi/NUb/dUjBXppflzPiZQ40tMj
         MrOyXi7rXBTnFjQamlzd8Uvuwlk35xUva/Rw2/BadEFrVy7r+gI3ZhBFH0spqHg/sk8A
         VRsodqJa37klSNX9mt5fRCKfdBwo1/XwhBx7XKkmrl5hZtDbZ7THF5UNp5DSAvDjAnXm
         VMc3hwhryP2ycrDy8AhcUdq/AI9+cB5Ec/Tl1vxL9xFrkdv0W+Ns1aKx2ZgsGTejHsjE
         bH8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nSXI1d+RBFbaRpqoT89yOmaCT6nctkOIOBvNyt+2FmA=;
        fh=S97k7xPPT8Wr2XZix0qMquiKXmn3/ATLPda37S4LseQ=;
        b=sRk+pnPFntdmfxswLqO60hAIPbOOrPKZ9Ei9XDkBgtFv0QlQ6TuIKGEgKrEiwNPWfa
         sZR4lekXeUGEIUbtbVW+c8r/yggZAuDDwEfiSSkWiySz4hTFGoNuxxiID83gESXswvEH
         SEXSHIgnU2+Gu4Vs0vKQRn1zGJBTCTBUbPsJcxfsxNDLejUKW81poiHLUO8Fgq+geDtx
         9HiGS4y1FxqJjbgexec9h4NpJIsRYUWjMORi2TV0ogkc/xx80aqsbDPVe/JtmjnDys98
         KhPfKAC2JYFlcy8HKCV02ws1zPjweZGuIdzPfsHvZW1FBVRg2zWgSGhUl3n10v/F2uYI
         lplw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797576499; x=1798181299; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nSXI1d+RBFbaRpqoT89yOmaCT6nctkOIOBvNyt+2FmA=;
        b=mganaPH+JYeBeTxpxR3JRmcqNi1T3mYcgbqUTBRZC43NAb1oPQigFaG7/f1BXA9qRj
         Mr7ymyW9MTaNXvAb9XzYu9+xdZsxXU1Le3yyF47fhpzOVPwYuRUsiNBe2nt4QxdO+fdT
         5iuoA/kH+P/8NDx7maamPg0J57WxCV5xFHLd61+ilEc9wgVNLhG90TnO8Ft5FvsOrmu/
         wuK+hUAe33bAz94bHA0/S3aZYcNtJ+cFdjwzgV4Wb7+tlqzCgiwO5lf/a66JUyADM+6L
         c0RenSXhBu8jfYx99gl2Bkwsc5Hvz30yO+O3ZU81jEtA8cnZXsofrVv0dmsxYsHuNpfS
         wiAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576499; x=1798181299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSXI1d+RBFbaRpqoT89yOmaCT6nctkOIOBvNyt+2FmA=;
        b=QEIbGe41DhlBO5fdnAdxfnRMICAGznk4pOU7tkmML7avq/OP6PCrcHN9gu7c5sF4XL
         30gZX4MVZ97xFtL4/RnGiA+SwD6iRVkwB9cyfKoQ/uXPJqFjIZYvoDPv9i4VD+BesgLY
         5H1zr05lm3VvEmHvNR/SMtSz8fLMDeTQ1HXXqT/se26THFf+OFZ12gV4wjMmNv/Pd3A6
         kcD9CidBDnMBFqJxS7z/JxZSV7DmjjXRPOb32tL3/FAF572FFgXqwMFtmXUo3OgkzvXV
         tdqmA4CsD1c4p+nGnTxIcm1OPzo7WWt4+LmXxgscHQwcK55a3qThhaBdZAV1IT2CMB0Z
         apLA==
X-Gm-Message-State: AB4q+uE+6f9gKHxx/aZXNmRnjf43UO/1aVHwHDMDREarVSjjQL4923it
	Idt0ISTwI0Bggs1ZCsCJEJEXWApbV6VfOgLcaVxg9NIXpzB5jOUb53uV4JRZIzD5wtvC3Ce6j56
	Z9zSrPwf79Vr6BPrF1xlvRVp6QL+Keq6bAHXHX3748jaRekMVAYkbo4A=
X-Gm-Gg: AZFdTZeqpGnNRsQfpo1+FPuXtf/AGgmhP9S4eB+Duzq/Ef3I+U7m8NOGbCQ6xXuNWIP
	uBODRKqMNc3m6F45uiw0LB6+lNxgCXWSWzU2YMsTGoFTwoQ0DqbVloeim7CgAnrqZ8kbfAcWUQS
	eT02UkYZDAVlM1E0/8QNdAA/GGuoufVFQ5z7X3g8FTy+XC3gdM5ZJTvveh4FDcAk2XVtdvLeDJM
	1mh7xtqthRWh6F98FXolkmYs1YOAlEQMjslQqpIVeGC/JA4pwhpbayVbAYOTgot/luqK4C5viMI
	HTuR+mSP7ggGEMfzXs6Odga4AJSPaKtRLOwH0lMj9p8P1QoiUKxAwAbGQkW+OuGYS8TDZ4JXPAt
	G7Zqmc87Y6YTZySkxrXniXcBD7SbHRS4erg6Sv/mk/OybhGXzCgvplFuIzzbYqF9uPe2sInn1C8
	PXwG41zeX4vW0PS898DW8TVPaMT58tv8PROJ0AQXTtKwyFTG+ibFrcFD1T0cNdBA/j/1XH4eBmX
	tg5
X-Received: by 2002:a05:600c:3e12:b0:4bd:9a29:3cee with SMTP id
 5b1f17b1804b1-4bda5f7422dmr14526385e9.34.1797576499129; Thu, 17 Dec 2026
 22:48:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124124900.92404-1-mmamayka01@gmail.com> <20261124124900.92404-2-mmamayka01@gmail.com>
In-Reply-To: <20261124124900.92404-2-mmamayka01@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 12:18:05 +0530
X-Gm-Features: Aa3M54q8ZXaW5BBVDoV05uot09PJjDdXsPTQaVTh6bDVqKNnrHybhc-wR3OvHyk
Message-ID: <CAAhSdy29d84N9Ti2SqOMBDu4SR2ZK9reFLah2uvgFFbw6WoTWQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] lib: sbi: Disable compressed instructions in sbi_get_insn()
To: Ilya Mamay <mmamayka01@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_224832_895054_541FCEBB 
X-CRM114-Status: GOOD (  15.25  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgNjoxOeKAr1BNIElseWEgTWFtYXkgPG1tYW1heWthMDFA
Z21haWwuY29tPiB3cm90ZToKPgo+IFdoZW4gYW4gZXhjZXB0aW9uIG9jY3VycyBkdXJpbmcgdW5w
cml2aWxlZ2VkIG1lbW9yeSBhY2Nlc3MsCj4gc2JpX2hhcnRfZXhwZWN0ZWRfdHJhcCgpIHNraXBz
IHRoZSBmYXVsdGluZyBpbnN0cnVjdGlvbiBieQo+IHVuY29uZGl0aW9uYWxseSBhZHZhbmNpbmcg
YG1lcGNgIGJ5IDQgYnl0ZXMuCj4KPiBJZiB0aGUgY29tcGlsZXIgd2l0aCBaY2IgZW5hYmxlZCBl
bWl0cyBjLmxodSBpbnNpZGUgdGhlIGlubGluZQo+IGFzc2VtYmx5IGJsb2NrIGFkdmFuY2luZyBg
bWVwY2AgYnkgNCBieXRlcyBvbiBhIHRyYXAgd2lsbCBsYW5kCj4gaW4gdGhlIG1pZGRsZSBvZiBh
IHN1YnNlcXVlbnQgMzItYml0IGluc3RydWN0aW9uLCBjb3JydXB0aW5nCj4gdGhlIGV4ZWN1dGlv
biBmbG93Lgo+Cj4gV3JhcCB0aGUgaW5saW5lIGFzc2VtYmx5IGJsb2NrIHdpdGggYC5vcHRpb24g
cHVzaGAsIGAub3B0aW9uIG5vcnZjYCwKPiBhbmQgYC5vcHRpb24gcG9wYCB0byBndWFyYW50ZWUg
dGhhdCBhbGwgaW5zdHJ1Y3Rpb25zIGluc2lkZSBhcmUKPiAzMi1iaXQgd2lkZS4KPgo+IFNpZ25l
ZC1vZmYtYnk6IElseWEgTWFtYXkgPG1tYW1heWthMDFAZ21haWwuY29tPgoKTEdUTS4KClJldmll
d2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBh
dGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+ICBs
aWIvc2JpL3NiaV91bnByaXYuYyB8IDUgKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX3VucHJp
di5jIGIvbGliL3NiaS9zYmlfdW5wcml2LmMKPiBpbmRleCAzZmQ5ZDlmZi4uYzI2NWQ1NGYgMTAw
NjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfdW5wcml2LmMKPiArKysgYi9saWIvc2JpL3NiaV91bnBy
aXYuYwo+IEBAIC0yMTMsNiArMjEzLDggQEAgdWxvbmcgc2JpX2dldF9pbnNuKHVsb25nIG1lcGMs
IHN0cnVjdCBzYmlfdHJhcF9pbmZvICp0cmFwKQo+ICAgICAgICAgdHJhcC0+Y2F1c2UgPSAwOwo+
Cj4gICAgICAgICBhc20gdm9sYXRpbGUoCj4gKyAgICAgICAgICAgIi5vcHRpb24gcHVzaFxuIgo+
ICsgICAgICAgICAgICIub3B0aW9uIG5vcnZjXG4iCj4gICAgICAgICAgICAgImFkZCAlW3RpbmZv
XSwgJVt0YWRkcl0sIHplcm9cbiIKPiAgICAgICAgICAgICAiY3NycncgJVttdHZlY10sICIgU1RS
KENTUl9NVFZFQykgIiwgJVttdHZlY11cbiIKPiAgICAgICAgICAgICAiY3NycnMgJVttc3RhdHVz
XSwgIiBTVFIoQ1NSX01TVEFUVVMpICIsICVbbXBydl1cbiIKPiBAQCAtMjI0LDcgKzIyNiw4IEBA
IHVsb25nIHNiaV9nZXRfaW5zbih1bG9uZyBtZXBjLCBzdHJ1Y3Qgc2JpX3RyYXBfaW5mbyAqdHJh
cCkKPiAgICAgICAgICAgICAic2xsICVbdHRtcF0sICVbdHRtcF0sIDE2XG4iCj4gICAgICAgICAg
ICAgImFkZCAlW2luc25dLCAlW2luc25dLCAlW3R0bXBdXG4iCj4gICAgICAgICAgICAgIjI6IGNz
cncgIiBTVFIoQ1NSX01TVEFUVVMpICIsICVbbXN0YXR1c11cbiIKPiAtICAgICAgICAgICAiY3Ny
dyAiIFNUUihDU1JfTVRWRUMpICIsICVbbXR2ZWNdIgo+ICsgICAgICAgICAgICJjc3J3ICIgU1RS
KENTUl9NVFZFQykgIiwgJVttdHZlY11cbiIKPiArICAgICAgICAgICAiLm9wdGlvbiBwb3BcbiIK
PiAgICAgICAgICAgICA6IFttc3RhdHVzXSAiKyZyIihtc3RhdHVzKSwgW210dmVjXSAiKyZyIiht
dHZlYyksCj4gICAgICAgICAgICAgICBbdGluZm9dICIrJnIiKHRpbmZvKSwgW3R0bXBdICIrJnIi
KHR0bXApLAo+ICAgICAgICAgICAgICAgW2luc25dICIrJnIiKGluc24pCj4gLS0KPiAyLjQzLjAK
PgoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
