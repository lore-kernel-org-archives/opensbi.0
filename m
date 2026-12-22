Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41029606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xopcv9XV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=foU6HUC/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ip4NxGr+1ct6/DVuN5WpO5beMcLUO76MZ2JnTrzYMVc=; b=Xopcv9XVsFmW4Qpc39PiN3nyJh
	4MZUQK2B2X9RG2mlfkZAaMesiLWIAAzD018/oMhvTjlHstIL/VZkztecxCh6joGu3CFady7+KDank
	HgVnU+Gc5CnLHHDvm1ya896NZuUML5UwpbhYJzR/HwgcYT3uRqy9aWMfyT8RpskxjwSTSmZ4gLwUb
	8lMvjOFqlThKUEt54aRDKYnPyE5B+oRodRiDVoqh+HGCD0ih3QPDV0OdwDl9ls8AaVPeY5U436BW8
	eHaK66BumNdRmwK1UG+/0Dlk9HHu5NVyPxDY4ojpL4ZUieTkMoVwnW7oQ4QGbR9ON1tAa9TlfUCwJ
	tEkzXCOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrok-00000009hDN-21zO;
	Tue, 22 Dec 2026 04:49:42 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfroh-00000009hCn-4AaN
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:49:41 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so168373f8f.1
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:49:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914978; cv=none;
        d=google.com; s=arc-20260327;
        b=KC8n99mRf4fWzgDH38nc0vT9Mk5QWvLjMVH+lnySw5XBrwrHGWj+N+2LJ3DSEQiHnD
         2AC+05sV32VC7z3tYlxaKq6r6WiCO2OfWTOLdJGBRKSzFTNuZ/Uvy+gEVYYS7sco3PNN
         NW2MQhGV3VJAZf8cY9ToDbrrYMRIR+sH0OGnY+Aum38YdiMCS7S+gQB0nRzeFi+n8M/G
         is4bBDfVLHI+T8FT5y7FAMHea6F557dPB6HiRpzZp4Qapn5rA+OiJD/yEJGseCSUgy1Q
         g6JjVjLY8+BgoSZoyRugumJB0FUtspbRjkp5THSO6Gbm5X83JYkxwZqnPRsou00f9dZg
         vIPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kkdvu4RbQR8vieTsyjmOYPKa1EyOoFoBUYpx1z29IP0=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=rlAglmJCgsEUeqCCLs+BaJYAJw79Qwi6IE/48LeLmcQV70/pcX3bdJAakJdPIwE+WQ
         2YUBIIlPYEaH6A2r8AYyRWYnVcRpPcbKMUf2bV/qyEbIN/66o1Fsj0Oi9kZbqH/QJXfB
         l+CSITW+pT8W5vNxzEHwNJWA88mCls6wX5DVHT7gm6Xu6yGLryP6GBqAxwjAdd1aYFAI
         yH/0eCqac30p7qMKzAevXXvDf6f9AdD0UPP3LV3OaJjYhTcgXlIBexVzPEjeEFbD+EIl
         RWOzuZgTvF7Aj6w+pe0mkfYfG0qey1CnVttvk+A9Fk8xjTlo6LLEb+QYz+zBq/qyCNcI
         xYaA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797914978; x=1798519778; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkdvu4RbQR8vieTsyjmOYPKa1EyOoFoBUYpx1z29IP0=;
        b=foU6HUC/1vJYo1SZG+qQO6Duui5gTqieBT1jXP9tKvSIFn3AT5kktV1A1/EXOk243y
         5tT7mpLAH2mLhoos9bcGD5fI1w3jfECBaDUdfei4GxBwQEDuPU8LkrXY0S/7eO/pUXy7
         Ak7UbB6nc1SyZVSmepGCmx911ahOqDcIxci4JN5+UpvDTFSKfff068bFdyweodrSu8K7
         7hsrV843fxHS50SoKLxmjB6iejl9KIYpeIPhcOgfsjrND1EXspuHqLWHCEtLiiMOlZp/
         ThPNlGCtIb+X8GgEM9wBlJfnkm0aa9hW5kqfvYKIvrsB5X+E3iAAeiW6wQIx54U9JfI3
         LsFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914978; x=1798519778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkdvu4RbQR8vieTsyjmOYPKa1EyOoFoBUYpx1z29IP0=;
        b=Jt/JLVqrNpCSWdh4XDZOLhUlUgynhuDr21CAdTMsJgpwwANBG+3TcqTQ09zvpvFvKF
         6iVm42EP56mxPEffMTug1RO1irtcxyFF+mea8dk3+LzJqdc/X++g6Q04WMPbs37vBdWR
         GDdhghJS/vnIJLk+ssBYe8t9MpeawTCBVUV4my1eAcWXv5gA1cZ/6Pf2VOlIKF6uR1ty
         UIU7lRJWxVAIGJx/uYrkPd5yNEr3B4O3usz5vb65XMxV10kX83tI8JvjdDQNABRXkwtZ
         OCchR2p/kXPI6qMqM67q0NmxvAag1S48LuTJstJb6Q3wxiR+K2phN88L2WxDQ7mO755r
         J9mw==
X-Gm-Message-State: AB4q+uGX1ruhlG8HySjQtE0prPBSuqAvyGvt3IKb7YjPLRSTHlDUbKyr
	OSTi/PFlh8MejDERA+TXQeaEWolVL2q51kZDBXSgk1CIgiGTSzB6BRyWOJ7Nh8aSMx09MbxB4aa
	U3xRF1k7ADn566T+F/jmRqtg9G5sXNRoxutgQLiMox3XC+3nU9pas
X-Gm-Gg: AZFdTZdj0T+FZwzNZMizP7fP8iOn3pwrk0lJmZ/C8uuodh0QpKJezi1YNU+pJF+Z0QX
	akMMUnJ4IGDX9sOfVxlBArI0ztFQoHgPfWSvkX9/Z4JAEs4vb8omtjlGLyPIQvuLLt3+u3Q+yO5
	EJjlb/jQx1O4sJF5mx98STOoG/50Kl5Dm88fW4ni4w8I5/vV2zVZ4bIpbvIRbHOMeT1Z97BXNy7
	H0AgtIW//r1V2OLZwr+7BkCzvv1cceyRJgB7vWgKJzlNdAhWkqNjCOe7nq8SvwIQXUAdvKrBpna
	nJZoWkhZmSVdnQ6EHDvoHLmcH652AId6HCwbyi+U5I5LXk7OZOsygdXRhOaKgwcJ+cECVrSYoXX
	IGXWGDsN58rCwZl10/97sB0HLBI8Jh1uCEUcyCN4+mZDqhZyWuRjTASYvP+jlCTr45X6HaQwaua
	oxemI2FHC3k0ngVcg9y81MxSwfJKbakRB14N+KamSJ0RUh7ltu1murNJeiYU2DF47lNBJ0MJiUK
	tEJnhE=
X-Received: by 2002:a05:6000:1a8c:b0:4ee:ea59:1d49 with SMTP id
 ffacd0b85a97d-4effbcc8debmr1146198f8f.32.1797914977252; Mon, 21 Dec 2026
 20:49:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:19:25 +0530
X-Gm-Features: Aa3M54pKwB-iPr4Yrfv5JLZ--sHns9jr9MoZD5f5mU4qj8tFA_lCOMCrmOq9sXQ
Message-ID: <CAAhSdy19T0iU_Z+YBm7+c7kjarxgzQ0a0_dvbzbBuTJ0BFh_YA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] lib: sbi: init the ret to fix error due to maybe-uninitialized
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204940_054276_1E486EF2 
X-CRM114-Status: GOOD (  15.12  )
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

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgOTo1OOKAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gT3B0aW1pemF0aW9uIGxldmVsIC1PZyBy
ZXR1cm5zIGludG8gd2FybmluZyBhbmQKPiBidWlsZCBmYWlsdXJlIGR1ZSB0byB1bmluaXRpYWxp
emVkIHJldC4gU2V0IHJldD0wCj4gdG8gZml4IHRoZSBidWlsZC4KPgo+IEZpeGVzOiBkYTM1NGZl
Zjk2ZDggKCJNYWtlZmlsZTogRW5hYmxlIHdhcm5pbmdzIGZvciBleGNlc3NpdmUgc3RhY2sgdXNh
Z2UiKQo+IFNpZ25lZC1vZmYtYnk6IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFrQG9zcy5xdWFs
Y29tbS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVs
dC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRo
YW5rcywKQW51cAoKCj4gLS0tCj4gIGxpYi9zYmkvc2JpX21weHkuYyB8IDIgKy0KPiAgMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
bGliL3NiaS9zYmlfbXB4eS5jIGIvbGliL3NiaS9zYmlfbXB4eS5jCj4gaW5kZXggYTA5YTA5ZGMu
LjU2MDM5ZjE1IDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX21weHkuYwo+ICsrKyBiL2xpYi9z
Ymkvc2JpX21weHkuYwo+IEBAIC02MjksNyArNjI5LDcgQEAgaW50IHNiaV9tcHh5X3dyaXRlX2F0
dHJzKHUzMiBjaGFubmVsX2lkLCB1MzIgYmFzZV9hdHRyX2lkLCB1MzIgYXR0cl9jb3VudCkKPiAg
ICAgICAgIHN0cnVjdCBzYmlfZG9tYWluICpkb20gPSBzYmlfZG9tYWluX3RoaXNoYXJ0X3B0cigp
Owo+ICAgICAgICAgdTMyICptZW1fcHRyLCBhdHRyX2lkLCBhdHRyX3ZhbDsKPiAgICAgICAgIHN0
cnVjdCBzYmlfbXB4eV9jaGFubmVsICpjaGFubmVsOwo+IC0gICAgICAgaW50IHJldCwgbWVtX2lk
eDsKPiArICAgICAgIGludCByZXQgPSAwLCBtZW1faWR4Owo+ICAgICAgICAgdm9pZCAqc2htZW1f
YmFzZTsKPiAgICAgICAgIHU2NCBlbmRfaWQ7Cj4KPiAtLQo+IDIuNDMuMAo+Cj4KPiAtLQo+IG9w
ZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNi
aSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
