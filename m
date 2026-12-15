Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81BB606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 04:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=toWWH9M5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=RM/yn9uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/qLWrqTVR6ix/o0R+SB/2KAH0vuF0ytOMpiZc8I8edE=; b=toWWH9M5Qc+i9zYcs3xNUwY2Fa
	ofggaSOxERxe8xvxanMsLENcdzKhIMiOwWp99dCdvoQQSTYcc5UbrfpEQ8CiniBXjI9nBCZe/DkJb
	jXIq5L0WPyxbolQHhLx7YndAieBuEAg2chYB7XGs7oQ4uhnnO+YKJdgAiSq5F+4cpwf9pqfcufDWI
	lj3tGha1KqJXwEL+16c7m+wP9pPAtaGC63P1aZM8BL3DqctUAKdDnm/AsHDxqNFrjX8+TKQ8FXZA6
	wukSXyiucejerOahGYE0dcA+Hzl6mVA3F5gC4yNTwzsnTgCdU2bmN7f+yXo3T3QhqB6aYULVblIj4
	LKIF8hMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdK7r-00000009b2T-15Z7;
	Tue, 15 Dec 2026 04:26:55 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdK7o-00000009b20-298b
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 04:26:53 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so178395f8f.3
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 20:26:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797308810; cv=none;
        d=google.com; s=arc-20260327;
        b=OVD2ea8ajoURjQWpvNHh2uwmbHnkfY68r8U/+Yz6yIiTzFUfyJt8H80dtGeyFiVoT1
         LGQ+7gI9J6cgeLsmN/OzQVRoh9V4rHdI+zbXwl7UzZL0wpNgbWDcTA1WcnjcQETir7Qk
         POfD3sV02zPKi/JRNZ/EeiEegIrxkW4At6YX0DuFcJJlTavniTycsOF/SPuxnPjwbh6H
         r99EOO79o9ernYQZaQIXVcaUMOZQCWUnaMDfdXjmfGoPY6pKvp08217a/ZlMvcOiHmNz
         R0kh5fCW9m7AmgU9RvzZUOBeiYepKI0rucOM4nJz0Rrm4DDnp1iAMH9kzNy9stCPLSnZ
         6reg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rwJXu3Iy3gGPRZcu1BdAVKbhCN3Q1mE/lpNONwAQpR0=;
        fh=RBpWrKvSuG1FyHxe+17hDBZhFPw9P7sYuA6GhHjKM9c=;
        b=IXCBgftdDNv51OKYwU/kKXGhjzUVSEDZ7MZYiX0DUE6KbrCOOFt5oAz5/GhNhZQn5K
         gyMAqzUGRqtD7XHws9y/FJr2hpLtEW2tfPS7fc4fnRCXyAPwuFpBz2ogadge8M2JdLER
         zb82dNOl41UvoqCzi9iJ4rU9d0kl0O3O/TmJhEEc6hLmydeZYZl5XtaaVU3Jtbzv5l0U
         8HI2Ekv3ZvB1LC5FT9lpBPOiAfwp0AVRYmT1Z8jAd6iIDSePV61Kih6e/ltosM5iFOtc
         4cjyX3pjIkLuvq0yMJ43MhyrGNFjqx3qCayfdrY2O+6kWCq+ysvaYwObUtxPK7kkUgdz
         u54A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797308810; x=1797913610; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rwJXu3Iy3gGPRZcu1BdAVKbhCN3Q1mE/lpNONwAQpR0=;
        b=RM/yn9uqMkH9vcXB9PK7Xh38m6VWxlXIecynupJ/UqjHf0y3KxVo4+/SpULsWVfRDq
         BqeOSB7Arld4nMZlCOTghTYVR9BbBMnoPE0hcugo+N1zK212BuMp5oejCfAjhYXWl4Gd
         pLG45JwRuBfHbcwCxdvmJpz2kI+enwpjq0FyaXSQ8ZpvfkSoKFcB8Sv4jWuCS4TPxdeC
         qEPZ4meFYd2FYLpaaFSH2FrVzt3R31LBKE99LLW0x/MRqDf+wG4ynvHqitepT14ZuUJi
         89CJZMSyAtYtf2+Ti2t9vcUBhe1CmT8eCkeckZCpp5g0twvwOsdgNtTNAxgJrfnUVS/c
         NWvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308810; x=1797913610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwJXu3Iy3gGPRZcu1BdAVKbhCN3Q1mE/lpNONwAQpR0=;
        b=ozelTxvFnPOhPLwUYLy2RFrEcQCjRg/JggUkj/QSzZMFDPeAG/l6fR7WQHNUTh8HOt
         3mF9IDVDvc0lyrIwHEQFJYMyICUcURponIvL9DFLu1FlcFi/44VkPN+n+rtwm2MerAqu
         VbjmHlsDD5ZapQHxgus3EHfyxgvh+uqLWPlBOf6EaB4RsdV1ktMAgtFB/zNv14AcuOk7
         8ClwGcVaBJBAKyNzeQsyAaiQnKy6iU4VEt9lKu3MYYgBzL+I4AqjYSLkkty8DlgGoah2
         Bq+BvC61MCydP6l5pTrbhieNLjo4BDOPt7h6jfGBBwMlyQzBgxCao76+SxDZTcztquvs
         MiRw==
X-Gm-Message-State: AB4q+uG076sdbpiH+tAf1ywtxw2mn/m/H4CgXibdWb9j0hv8iVlK3wim
	/ZGJDwlbUM4HIoYYvxaO8g3YFrJ+PDnItRNkdl7N7FPIJmUkBgCrq5p4x8lncUWNNlzJuTOajF8
	OdKhEN3c1ZZ58bU1m+W3Rz0cO3MvbXBGYvuQLcPGkVw==
X-Gm-Gg: AZFdTZenOmrCtVFohLKHUaax2+eY1MF/zeJd/E8NtluoWQAqBBirV4PLOepud0nOamO
	IwAadtA5Z43vujM65BUQK6FhOyqgle88rq3kFZP9vwzTwdfSubjQlzbqztUVv2S4mG1VHzL9DhV
	cs0SES3elpiAKTaWo45Vu9u7oV+iKPUaNv1co7d1VqcF5T0UPVzHAyBd0FTu3NMfHOBUUn2kKsv
	MUum/8R+8nmfi2XpFD527lVekgh7RmU3If9StOLAf/5VFTVpuK93bhe4EASqKf/wTagxWAemt3O
	rgD6IvWbzr2MPtKjrf2zLGKsp6hir93HUuyN06WJNfBGcN4w6mAQcqsfid7QPfL0+8I9JTliZzW
	PX9i5glhXHCKzHn34zjUmWE9V/W03xjjURvmlk0tvTmcMtQsGypgPMxMMVqaZlN2Q5KmT/5440m
	1dEOVM63MGt7yTLlrXiwObKRfEVlFYehOXosFvb8LMyNls5vT/OzhUt/9TQKtsoTJBIHaoOSgCX
	NOxUA==
X-Received: by 2002:a05:6000:984:b0:4e1:7006:35d1 with SMTP id
 ffacd0b85a97d-4e55ad99a9fmr13406860f8f.53.1797308809708; Mon, 14 Dec 2026
 20:26:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107234421.137100-1-theodoruswensanfebruanto025@gmail.com>
In-Reply-To: <20261107234421.137100-1-theodoruswensanfebruanto025@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 09:56:38 +0530
X-Gm-Features: Aa3M54rZABoY35b0StUyrBvQL2q0u0501cQhLGWGrlbTrWLXh5aBnyzaaoBkM9k
Message-ID: <CAAhSdy2aU+yg5katVSx=h+ei8PFK62mghbNFeFjQTx0xoxjGcQ@mail.gmail.com>
Subject: Re: [RFC PATCH v4 0/5] Preserve more architectural state across
 domain switches
To: Theodorus Wensan Februanto <theodoruswensanfebruanto025@gmail.com>
Cc: opensbi@lists.infradead.org, samuel.holland@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_202652_566965_7F411325 
X-CRM114-Status: GOOD (  12.09  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgOCwgMjAyNiBhdCA1OjE04oCvQU0gVGhlb2RvcnVzIFdlbnNhbiBGZWJydWFu
dG8KPHRoZW9kb3J1c3dlbnNhbmZlYnJ1YW50bzAyNUBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhp
cyBSRkMgc2VyaWVzIGV4dGVuZHMgT3BlblNCSSBkb21haW4gY29udGV4dCBzd2l0Y2hpbmcgdG8g
cHJlc2VydmUgYWRkaXRpb25hbCBhcmNoaXRlY3R1cmFsIHN0YXRlLCBpbmNsdWRpbmcgaHlwZXJ2
aXNvciBhbmQgdmlydHVhbCBzdXBlcnZpc29yIENTUnMsIHN1cGVydmlzb3IgY291bnRlciBpbmhp
Yml0IGNvbmZpZ3VyYXRpb24sIGluZGlyZWN0IENTUiBzZWxlY3RvcnMsIHN1cGVydmlzb3IgY29u
dHJvbCB0cmFuc2ZlciByZWNvcmRzLCBhbmQgdmVjdG9yIGNvbmZpZ3VyYXRpb24gc3RhdGUuCj4K
PiBDaGFuZ2VzIHNpbmNlIHYzOgo+Cj4gLSBDaGVjayB0aGUgcHJpdmlsZWdlZCBzcGVjaWZpY2F0
aW9uIHZlcnNpb24gYmVmb3JlIGFjY2Vzc2luZyBIRU5WQ0ZHLgo+IC0gU2F2ZSBTRU5WQ0ZHIGJl
Zm9yZSBzd2l0Y2hpbmcgSEVOVkNGRyBhbmQgcmVzdG9yZSBpdCBhZnRlcndhcmQuCj4gLSBVc2Ug
dGhlIHNvZnR3YXJlIHRpbWVyIGRlbHRhIHRvIHByZXNlcnZlIEhUSU1FREVMVEEgd2hlbiBaaWNu
dHIgaXMgdW5hdmFpbGFibGUsIGluY2x1ZGluZyBSVjMyIHN1cHBvcnQuCj4gLSBDb25zb2xpZGF0
ZSB0aGUgU21haWEgY2hlY2tzLgo+IC0gTW92ZSB2c2lzZWxlY3QgaW50byBzdHJ1Y3QgaGFydF9j
b250ZXh0X2hleHQuCj4gLSBSZW1vdmUgdGhlIFNzdGMgcGF0Y2ggZnJvbSB0aGlzIHNlcmllcy4g
UHJlc2VydmluZyB0aW1lciBjb21wYXJlIHJlZ2lzdGVycyBhbG9uZSBpcyBpbnN1ZmZpY2llbnQg
dG8gaGFuZGxlIHRpbWVyIGV4cGlyYXRpb24gZm9yIGluYWN0aXZlIGRvbWFpbnMuIFRoaXMgcmVx
dWlyZXMgYWRkaXRpb25hbCB3b3JrIG9uIHRpbWVyIHNjaGVkdWxpbmcuCj4KPiBWYWxpZGF0aW9u
Ogo+Cj4gLSBBbGwgZml2ZSBjb21taXRzIGJ1aWxkIHN1Y2Nlc3NmdWxseSBmb3IgYm90aCBSVjMy
IGFuZCBSVjY0IHVzaW5nIHRoZSBPcGVuU0JJIGdlbmVyaWMgcGxhdGZvcm0uCj4gLSBUaGUgY29t
cGxldGUgc2VyaWVzIGFsc28gYnVpbGRzIHN1Y2Nlc3NmdWxseSBmb3IgYm90aCBhcmNoaXRlY3R1
cmVzLgo+IC0gUnVudGltZSByZWdyZXNzaW9uIHRlc3RpbmcgaGFzIG5vdCBiZWVuIHJlcGVhdGVk
IGZvciB2NC4KPgo+IEZlZWRiYWNrIGlzIHdlbGNvbWUuCj4KPiBUaGVvZG9ydXMgV2Vuc2FuIEZl
YnJ1YW50byAoNSk6Cj4gICBsaWI6IHNiaTogUHJlc2VydmUgaHlwZXJ2aXNvciBhbmQgVlMgc3Rh
dGUgYWNyb3NzIGRvbWFpbiBzd2l0Y2hlcwo+ICAgbGliOiBzYmk6IFByZXNlcnZlIHN1cGVydmlz
b3IgY291bnQgaW5oaWJpdCBjb25maWd1cmF0aW9uCj4gICBsaWI6IHNiaTogUHJlc2VydmUgUy9W
UyBpbmRpcmVjdCBDU1Igc2VsZWN0b3JzCj4gICBsaWI6IHNiaTogUHJlc2VydmUgc3VwZXJ2aXNv
ciBDVFIgcmVjb3JkcyBhY3Jvc3MgZG9tYWluIHN3aXRjaGVzCj4gICBsaWI6IHNiaTogUHJlc2Vy
dmUgdmwgYW5kIHZ0eXBlIGR1cmluZyBkb21haW4gc3dpdGNoZXMKClRoZSBQQVRDSDMgY2FuIGJl
IHNxdWFzaGVkIGludG8gUEFUQ0gxIHNpbmNlIGJvdGggcGF0Y2hlcwphcmUgZGVhbGluZyB3aXRo
IFNtYWlhLiBBbHNvLCB0aGVyZSBhcmUgc29tZSBjb3NtZXRpYyBjaGFuZ2VzCm5lZWRlZCBpbiBQ
QVRDSDEuIEkgd2lsbCB0YWtlIGNhcmUgb2YgdGhpcyBhdCB0aGUgdGltZSBvZiBtZXJnaW5nLgoK
VGhlIFBBVENINCBuZWVkcyBxdWl0ZSBhIGJpdCBvZiB3b3JrIHNvIEkgd2lsbCBub3QgbWVyZ2Ug
aXQgZm9yCnRpbWUgYmVpbmcgdW50aWwgaXQgaXMgaW1wcm92ZWQuCgpBcHBsaWVkIFBBVENIMS10
by0zIGFuZCBQQVRDSDUgdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwbwp3aXRoIG15IFJldmlld2Vk
LWJ5LgoKUmVnYXJkcywKQW51cAoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL29wZW5zYmkK
