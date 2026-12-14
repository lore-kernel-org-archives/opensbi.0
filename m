Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C2F606A31D
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 08:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OyGc+PbZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rug10HGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2oTHsLjeJSaDwa4M4gwj4UkCCLwpwLu+VxbIzYf4ufg=; b=OyGc+PbZbjbmT0NELAhgzvJJLx
	XVZzXxT+QyrPkKc/R/KMQ2S1Z+Ei5FsToeHgunCVYZtDHYlJxmf4VHDW9bfxDHw/bgVpIGQTgsWes
	6n80bnM+QsgN0svI4CVmCSrU9JarKZGeSZRs2J4ZEZN/JeqSs3mTmyMdbG7ZjcrY2px6ePw3RmVN/
	6riACUX57Q+VECAVLwIgkcpRkaeNXWokmDIh8HnDcaZb53mZJGROg/kjQcBVRDDgebek+L4cg2x9C
	g3GwVSRDhVe/M1zdv1cR7XuDwJioM9xBiqQ5Zo2yeUGmPtPPK9tPdv7IYHxIgIr2QKP2FTkHzf/sM
	CE+x0BVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1C1-00000006dmz-3Z3f;
	Mon, 14 Dec 2026 08:13:57 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Bz-00000006dkf-3CeS
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 08:13:57 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso27203135e9.2
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 00:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236034; cv=none;
        d=google.com; s=arc-20260327;
        b=jAPL4ySHUPrvfXeleTLZxKPb50BYUlJ2DAWDNUGtXx/h7NsveBpFl1L1ZaO6yXqH82
         1/PYfjuEdfTAv2yysie6iGpZ25DDqRydjpEHxeAeZM+H1+aIkH45Uxe7l88SFC/zjVjK
         RN6nxfY9j0xx0rxdbXR3lfXO2rQNxYrtVIkjHZLYIZR1u4NCW9lsbM/U4gUDMdButtRF
         tc1Ms6KoXTekiTIG0D2veflWTIRHgVsqv3bir/fqdaTdedyeZ+EppI/ldw/sGqTFVm4m
         I54DPhV3GiwEDvj5ZBjVeY7iIsuGmoojEvccMM9RnwBTX5A+Ld2yuLzuR+Zz8dwNou2u
         fOMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xSmV8v4a41W1ZEQKkx8KLVLRKj3sD7WbacKKuJVrwVs=;
        fh=tPpVsBU6IMlKNRykecTXiyGrUV9xzThVCQNHerOY01M=;
        b=X+fPYbDIesF4f11a8RRKGmhQRkNFDhzsIeyBQehD7NgHsQs6ZTOAIbxMF13zzDUkUC
         Q1T6YfbjLaA1/5E8vb6ixaJcZG8/3imTLJ8vptqvfMiGvyT8vEdzHYwlFs6xDbW1Pgvq
         rZAuhJagQGlIaXwfF9tSATV7A0bkw8sEugqD9u4tEY+bRE95QRt/I0rYJ0gDoi5Lbk67
         vEbqazqb8Ua4hK+ulesSGlySo1RoftQdcWgiPGpcSunm+as9wzcFsyRPMD3/GgPF+2N/
         RhGPaWXgcyG86DAADH0okqIAo8gKStWLr3GWmp1UrxtVtkvxhkVjKH7SJMn5a2fWtyjb
         CcSA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797236034; x=1797840834; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xSmV8v4a41W1ZEQKkx8KLVLRKj3sD7WbacKKuJVrwVs=;
        b=rug10HGM1N4nPnyElrVL+48lVDAg86+lF9Wu8wXTpik9XoJaDHa+10iIgHzsqAwjif
         ida9rTZaP/BkvgVhv7blyoupR4EMHe//eMhYq81GFklEbO7W4B3hz8ab48cSbvUtpsxQ
         RhxyzSCBdW9G3QqNsUTkH9ZTYdE4pJ+S6EcTPHSzEmk633efCBjuP59qOiW5ahgdoXm4
         l2p1nFjMG0isTg56I4oQUkOSU5crNZoraI9nl2H1huHw5HtoSX0WDTbshXgOlGK4/raq
         TdMXVfDTSBr4mbvderlG6zRqRM7jNbVqh6f1VTTzDzoMQ86x0IjZQO+hvanba7Uq6N1s
         aNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236034; x=1797840834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSmV8v4a41W1ZEQKkx8KLVLRKj3sD7WbacKKuJVrwVs=;
        b=x90aB+hqxcxm9zERcR3/ZH807gZjzNiLNdQ0Me+tSsQMRqS/CziLkfi2N0qVKe+XsW
         dxcBGnmenNdzCls3QqLlPIcjlrr7tytsGKdG2FXSbvei22GkdD3XK7md/JKpA5018ENM
         A67LoJMn9mIcknJFo22kBrqgqZ1lwb4dpskzCDSlud/s453kdTWbNhk78q6yln6GZIHq
         Ml2Ln7IXETfNfp9S46mONhmiT45HYqWXVVPCoYiqbdmDqn/EgtKLlx3tql/nNz48O4Eu
         uTsgAflwoQwLlCL4IX9Xp3keDonGJjps6r98HEfisiJ5fv1CX2XNPeYbQtQGxRbTGRiX
         c0cw==
X-Gm-Message-State: APuU4Z8Ab0AxjljLSbEA1vLW1CObQS2HPy9B7+5lMy5Y4gmWETro7tmm
	xayDKzJqKESwgz0RdhvyfyKdcI0tLaaEBrKGCbeu6zZEIcNR2Au5FMLjyLwQ8uOAaUaMLF4b/cl
	BbjzColCfaKfoB8guqB19vMLvmCmS6hAGkc2D7dznmM9odFaH1T4cAn0=
X-Gm-Gg: AZFdTZd+ZlbA6xaAH5SAqgrDiyOu5AHMWLfCP64uKDciiDrWF1upHM+fshiYAfxbTCa
	EXCL3AQDOhlJxR88zgDB/QAt1P2xNxkGu++OhVzhVQedbqisTzJOdiHAFqqw47whqTnQZiiShCC
	5zsxYh2gsNkeNNIQQv53M78OQO98VzDWIfdfmP9++oCQ7FN6nB5QYJaLdebC2AOpVpNUv95TbQk
	ri2YWLjLg7zvbxioDOWxIu8YWTWeJB7yIWgDkgTyOta4HGNKISlX0UxWdl+IaCLNFMh+dCZoCH+
	s1BShxz6rUKnkDImX32WxbCeXT+FgZD9eaQ/+wR5JDfu2Lbl1YXdMwv1P1JShFeuz3blG+PVLV/
	0pD0DcW35+ILHY2rmaWjRUybKyraLYU62KO9CIM78RGrRLUd1lwqICDKpRlcy9TmvXIevK//rl2
	MKKt2xvq/fZhGfA+C1qjafK9uJVCLUcJS5h8vtbcciSIFGFyf3wuTAcYxk
X-Received: by 2002:a05:600c:8b55:b0:4bd:81fa:b086 with SMTP id
 5b1f17b1804b1-4bd81fab14cmr35961315e9.20.1797236033737; Mon, 14 Dec 2026
 00:13:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106094025.1734577-1-randolph@andestech.com>
In-Reply-To: <20261106094025.1734577-1-randolph@andestech.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 14 Dec 2026 13:43:40 +0530
X-Gm-Features: Aa3M54qM187eVzoi4QV8L7rt-ho5PKEs76JAo_P71qcVu9Gj6pvwL1HrE9GyXzA
Message-ID: <CAAhSdy3=oDzVOEdEtGE3Ko4NEu6NdvkO0xru2VTsDK+9ZsCdww@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/cache: andes_llcache: match andestech,ax45mp-cache
To: Randolph <randolph@andestech.com>
Cc: opensbi@lists.infradead.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	=?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Randolph Lin <randolph.sklin@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001355_821738_27A5AC0C 
X-CRM114-Status: GOOD (  18.23  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgNiwgMjAyNiBhdCAzOjEx4oCvUE0gUmFuZG9scGggPHJhbmRvbHBoQGFuZGVz
dGVjaC5jb20+IHdyb3RlOgo+Cj4gVGhlIExpbnV4IGJpbmRpbmcgZm9yIHRoZSBBWDQ1TVAgTDIg
Y2FjaGUgY29udHJvbGxlciwKPiBhbmRlc3RlY2gsYXg0NW1wLWNhY2hlLnlhbWwsIHVzZXMgdGhl
ICJhbmRlc3RlY2gsYXg0NW1wLWNhY2hlIgo+IGNvbXBhdGlibGUsIGFuZCB0aGUgUlovRml2ZSBh
bmQgUWlMYWkgZGV2aWNlIHRyZWVzIGZvbGxvdyBpdC4gTm8KPiBiaW5kaW5nIGRlZmluZXMgImFu
ZGVzdGVjaCxsbGNhY2hlIiwgc28gdGhpcyBkcml2ZXIgZG9lcyBub3QgcHJvYmUgdGhlCj4gTDIg
Y2FjaGUgb24gdGhlc2UgYm9hcmRzLiBPcGVuU0JJIHRoZW4gdXNlcyBhIGdlbmVyaWMgY2FjaGUg
ZGV2aWNlLAo+IHdoaWNoIGNhbm5vdCBmbHVzaCBvciBlbmFibGUgdGhlIGNhY2hlLgo+Cj4gVGhl
IEFYNDVNUCBMMiBjYWNoZSBjb250cm9sbGVyIGhhcyB0aGUgcmVnaXN0ZXJzIHRoaXMgZHJpdmVy
IHVzZXM6IHRoZQo+IG1lbW9yeSBtYXAgYml0IGluIHRoZSBjb25maWcgcmVnaXN0ZXIsIHRoZSBp
bml0IHN0YXR1cyBiaXQgaW4gdGhlCj4gY29udHJvbCByZWdpc3RlciwgYW5kIHRoZSBwZXItY29y
ZSBDQ1RMIGNvbW1hbmQgYW5kIHN0YXR1cyByZWdpc3RlcnMuCj4gQWRkIHRoZSBjb21wYXRpYmxl
IHRvIHRoZSBtYXRjaCB0YWJsZS4KPgo+IEFzc2lzdGVkLWJ5OiBDbGF1ZGU6Y2xhdWRlLW9wdXMt
NS01Cj4gU2lnbmVkLW9mZi1ieTogUmFuZG9scGggTGluIDxyYW5kb2xwaEBhbmRlc3RlY2guY29t
PgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoK
QXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFu
dXAKCgo+IC0tLQo+ICBsaWIvdXRpbHMvY2FjaGUvZmR0X2FuZGVzX2xsY2FjaGUuYyB8IDEgKwo+
ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9saWIvdXRp
bHMvY2FjaGUvZmR0X2FuZGVzX2xsY2FjaGUuYyBiL2xpYi91dGlscy9jYWNoZS9mZHRfYW5kZXNf
bGxjYWNoZS5jCj4gaW5kZXggN2E2MWI2YWIuLmMzMmZmMmFhIDEwMDY0NAo+IC0tLSBhL2xpYi91
dGlscy9jYWNoZS9mZHRfYW5kZXNfbGxjYWNoZS5jCj4gKysrIGIvbGliL3V0aWxzL2NhY2hlL2Zk
dF9hbmRlc19sbGNhY2hlLmMKPiBAQCAtMTcyLDYgKzE3Miw3IEBAIHN0YXRpYyBpbnQgYW5kZXNf
bGxjYWNoZV9wcm9iZShjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLCBjb25zdCBzdHJ1Y3Qg
ZmR0X21hCj4KPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBmZHRfbWF0Y2ggYW5kZXNfbGxjYWNoZV9t
YXRjaFtdID0gewo+ICAgICAgICAgeyAuY29tcGF0aWJsZSA9ICJhbmRlc3RlY2gsbGxjYWNoZSIg
fSwKPiArICAgICAgIHsgLmNvbXBhdGlibGUgPSAiYW5kZXN0ZWNoLGF4NDVtcC1jYWNoZSIgfSwK
PiAgICAgICAgIHt9LAo+ICB9Owo+Cj4gLS0KPiAyLjM0LjEKPgoKLS0gCm9wZW5zYmkgbWFpbGlu
ZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
