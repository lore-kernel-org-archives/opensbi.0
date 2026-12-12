Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A25606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 02:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YyTNgedE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Sb5v99vQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VC9nN9+yy5PphC6VTMjOH78FhiDtfz1NJsB+kn0d/fo=; b=YyTNgedECIKn9csG9t4QgxCKpP
	xeftQv0ukJRJmwO9P385uGPMFeRlwq/mznHzhomGwuKFkonPEx6P3evNnPNp8hq/E2G6Soq2q4z6s
	TRvADywS8oRRRvX/0t3dge0raxMS15bD1xpn5JCk0xoWXdFMoXJemdCUJvHbhgvz5IwfVysmsNyFl
	wjSeXnl8QRF6bLKT4nPLJTNukr4dfLEcySYaZQrAVFzQmf1fcHhqpLeX9hZ37ukXo5y/rhbpvZ4eR
	K0C/99SMFDpGTAVzui+THP5Ga4WOsCdQmphCKpnSBvfbZxtPEateWQy5llpHXWXrj+ewkgfhnhW5p
	CwDOO7ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCr7-00000002Kn2-0lL6;
	Sat, 12 Dec 2026 02:29:01 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCr5-00000002Km3-0oUY
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 02:29:00 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1067502f8f.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 18:28:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797042537; cv=none;
        d=google.com; s=arc-20260327;
        b=QyGVaOe4H1rncbfHNWgDQuApXG/TzCEsztj4zmcFZ6kKtNBMNqjosuworg84gp39JJ
         egYnZlXJqE9gU20PVshzZCGusWi8ADwf1I0psOuQ5B5U0uC8JoM4/rvMvhlhJh2dRV9t
         FwrMTaKzrXHAq0Ai38aWih2KKwCwRdVgY3XngsVrw/mpyN4RWYrEE0xU4pnMgtz9WTNd
         j6P5hwceJ3rSfi63yEh3ndmz5HAa4+NHMi/pdq+7W78Mbd70DFNn8IpITJon6aq7NrYC
         OXQmTop1PvDt7qf7B/fs2A3kJXmsT7S11GSAXyGrld+7cvNJo525gk3NuHqLZPmBkMyf
         fFfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZYIh1y4bCyu2QIRty4TRogttqNbTf9jkeC53nT8nTKE=;
        fh=BXKd4CpWd3vNThLDJs1YZuRlY9Ez2dMdjjfMzSaYFaw=;
        b=q5GgdQvNbE20i4v346QvijIH2L4Q8ebVBSMgWfseGhosdhjFE4Qdh89mzY4DEBJIT5
         N9vVG1O6bM1b9AKOAyRBOk/9N6Hd8B0OsshVRjU8W4EBuwViDCys+rry9zto7ILeh+2J
         5xvPEqfpQxQ1bAuHfiZ0rptzPHjsErFC9LlOOe29TodKJGu20oYRPoKxlIMMCbzvoLHI
         98EgFXQKZ0FsRrLB07hrfYdKJgpz8XBFs+DFmshk3odPsIpNfxAt4B5wWh+Wfjglaeiw
         ZQo30DApVU8SWLWlivecwKdadhLPsdTPQLn/bTSZdUxZXwx+5UmjKS0hr/X22kApRqYN
         MraQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797042537; x=1797647337; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYIh1y4bCyu2QIRty4TRogttqNbTf9jkeC53nT8nTKE=;
        b=Sb5v99vQ4VGLgMoNkGLZR1mFveLZLvvSYRpz6FOQoCkEht4icFStMu5f4ojKIpq0TX
         RWLTCV86acdbFm58Z/HHa1o/bRqFPJ92pAAgl3OtQRXpQyNIB9qD/aW94+b1mw3j5IQm
         YQBAqyCtuJBCATUKmvyz6eMAJ6LmZC37+zEOFRcamI2IhX064TOHtW68doLWibiUkWg1
         xbjWWcJJCBHWdDWQ4cncGyAxlHou32/+xDLnQw9omUAbgu9LHLf7JHBsgxFxB5F2l5MT
         8XmSzM5uzRwOL2jfrgmdnmrlUezkIMGBczKA3yl76w0nixXeVYhvUvm/ESC1whkJZtAA
         Kg3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042537; x=1797647337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYIh1y4bCyu2QIRty4TRogttqNbTf9jkeC53nT8nTKE=;
        b=qrWewd3fWi6b2VK8cdm1LLPMB1wkwkJDPCcXBkuZjIL4O25AnGyYltsjnH/jZ81Z25
         l/G8lloqUDUqIAK90n9k0DIBG8ojAEr66C0Y4IEuBFQpMhjUZeB+F2Xm5aKemQYSH4eQ
         bQxGIuMs4U5XM8Gc0emBvYsCyRMBQzYwcW2GuNh7FpurohGRdk5sKAzzpqY2BE59Ui7g
         qq4OwvaYais9wxVfEey0pATHvBcM/UUy7ewl0cZI87EB36w6aF0jEvbxm/7B2Nq0ByXq
         Lveo0apf3BD03WThIMRa1LBI5jtC2X068vm2klMz3v0i2Xw82fzBd860an6RxF4g+UfA
         Lz3g==
X-Gm-Message-State: AB4q+uGf7mVzv+ylowN4uTtau1XoZDFMBkUgRAbi1tr3ERQEIezZzA6Z
	YADPXNT61AYMdmvcc0/uWF9TgBlBIJFEuif53SoKhdKB4RdjhAmjHqHSPAblaTKNkeyUPG96LO+
	6eQEuYAPXLga4cNkhQRVcWNYqSZlXs75T5FjQS1DReIZmknhLNOaV
X-Gm-Gg: AZFdTZdQzo26LGHkv7HvTFd4DNnWVa28Hexi7c4mc/3gJM4Z2cJdXtbGl4wSag62P7g
	lFRlFqZSig3CNsqHm9PkSfdPYpH89BtI2U5buK/t6vJfyor8p0BfQorc+zZtrrA2tyof+pvsn5r
	OnMGWXYJAXVIucgA2WAqij2B834fXzNv3VtlZnGbZZ/GXmYZIcXSc8hlQWtk7V4TagKAY2QwcWI
	pRZqqOEKfYjEeZv+oFaVZIgSOiwPNW1ZbU4QJoc5M95op+rXmH52U3u/jrGSKJ1I2z+yDT9bXD9
	qxxkvxRcF1o4ljq/tUUpwS/fBdipbfC1yc2VMw36a1eH1hsIR0CCoyTZaNbF9x3wCjrGMqFE6oq
	IrMcm/CthRuWb7ZPK2cERqVyMPSkbh/rb2TTCIICqOowxaWMmH80xIUspZyswvn4wW3AaA5mbwO
	K8URP/XZbn6bSPnyS1WHA/Ue6Nc+JjaY7dhwprryVXB2KhUM3EK7JKezRF
X-Received: by 2002:a5d:5f49:0:b0:4af:e519:ccce with SMTP id
 ffacd0b85a97d-4e4e3405ce1mr930389f8f.6.1797042537360; Fri, 11 Dec 2026
 18:28:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101103931.26148-1-mokshpanicker.7@gmail.com>
In-Reply-To: <20261101103931.26148-1-mokshpanicker.7@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sat, 12 Dec 2026 07:58:38 +0530
X-Gm-Features: Aa3M54p4nKPh7J6t6XfxwMe6WpxxIilTWB4sDn7-sne9MIRU19wuI0rEpMQhS7w
Message-ID: <CAAhSdy2ZX2nPbGmTwx5Ga1BKudjWTtoawTvRCBUwVDU8YfpR7w@mail.gmail.com>
Subject: Re: [PATCH v3] lib: sbi: pmu: Validate reserved bits in counter
 config match flags
To: Moksh Panicker <mokshpanicker.7@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_182859_263842_BD85F553 
X-CRM114-Status: GOOD (  22.59  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMSwgMjAyNiBhdCA0OjA54oCvUE0gTW9rc2ggUGFuaWNrZXIgPG1va3NocGFu
aWNrZXIuN0BnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIHNiaV9wbXVfY3RyX2NmZ19tYXRjaCgp
IGZ1bmN0aW9uIChTQklfRVhUX1BNVV9DT1VOVEVSX0NGR19NQVRDSCwKPiBGSUQgIzIpIGRvZXMg
bm90IHZhbGlkYXRlIHRoZSBmbGFncyBhcmd1bWVudCBhZ2FpbnN0IHJlc2VydmVkIGJpdHMuCj4K
PiBQZXIgdGhlIFNCSSBzcGVjaWZpY2F0aW9uIFBNVSBleHRlbnNpb24sIFRhYmxlIDggKFBNVSBD
b3VudGVyIENvbmZpZwo+IE1hdGNoIEZsYWdzKSBkZWZpbmVzIGJpdHMgMCB0aHJvdWdoIDcgb25s
eSwgYW5kIFRhYmxlIDkgKFBNVSBDb3VudGVyCj4gQ29uZmlnIE1hdGNoIEVycm9ycykgcmVxdWly
ZXMgU0JJX0VSUl9JTlZBTElEX1BBUkFNIHdoZW4gdGhlIGZsYWdzCj4gcGFyYW1ldGVyIGhhcyBh
IHJlc2VydmVkIGJpdCBzZXQuIEN1cnJlbnRseSBhbnkgYml0IGZyb20gOCB0byA2MyBpcwo+IHNp
bGVudGx5IGFjY2VwdGVkIGFuZCB0aGUgY2FsbCBzdWNjZWVkcy4KPgo+IHNiaV9wbXVfY3RyX3N0
YXJ0KCkgYW5kIHNiaV9wbXVfY3RyX3N0b3AoKSBhbHJlYWR5IGd1YXJkIHRoZWlyIGZsYWdzCj4g
YXJndW1lbnRzIHdpdGggU0JJX1BNVV9TVEFSVF9GTEFHU19NQVNLIGFuZCBTQklfUE1VX1NUT1Bf
RkxBR1NfTUFTSwo+IHJlc3BlY3RpdmVseS4gVGhpcyBhZGRzIHRoZSBlcXVpdmFsZW50IFNCSV9Q
TVVfQ0ZHX0ZMQUdTX1ZBTElEX01BU0sKPiBndWFyZCBmb3Igc2JpX3BtdV9jdHJfY2ZnX21hdGNo
KCksIGZvbGxvd2luZyB0aGUgc2FtZSBwYXR0ZXJuLgo+Cj4gVGhpcyBpcyB1bnJlbGF0ZWQgdG8g
Q1ZFLTIwMjUtNjM5MTMsIHdoaWNoIGNvbmNlcm5zIGNpZHhfbWFzayA9PSAwCj4gaW4gdGhlIHNh
bWUgZnVuY3Rpb24gYW5kIHdhcyBmaXhlZCBieSBjb21taXQgNjlhMGYwMjQgKCJsaWI6IHNiaToK
PiBwbXU6IFJldHVybiBTQklfRUlOVkFMIGlmIGNpZHhfbWFzayBpcyAwIiksIGFscmVhZHkgcHJl
c2VudCBpbiB0aGlzCj4gdHJlZS4gVGhhdCBmaXggZG9lcyBub3QgdG91Y2ggZmxhZ3MgdmFsaWRh
dGlvbi4KPgo+IFRlc3RlZCB3aXRoIGEgc21hbGwgUy1tb2RlIGhhcm5lc3Mgb24gUUVNVSB2aXJ0
IChwbGF0Zm9ybS9nZW5lcmljKToKPiBmbGFncyB3aXRoIGJpdCA4LCBiaXQgMjAsIGFuZCBhbGwg
cmVzZXJ2ZWQgYml0cyBzZXQgcHJldmlvdXNseQo+IHJldHVybmVkIFNCSV9TVUNDRVNTOyBhZnRl
ciB0aGlzIGZpeCB0aGV5IHJldHVybgo+IFNCSV9FUlJfSU5WQUxJRF9QQVJBTSwgd2hpbGUgdmFs
aWQgZmxhZ3MgKG5vbmUsIGFuZCBDTEVBUl9WQUxVRSkKPiBzdGlsbCBzdWNjZWVkLgo+Cj4gU2ln
bmVkLW9mZi1ieTogTW9rc2ggUGFuaWNrZXIgPG1va3NocGFuaWNrZXIuN0BnbWFpbC5jb20+CgpM
R1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBs
aWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoK
Cj4gLS0tCj4gQ2hhbmdlcyBpbiB2MzoKPiAtIERyb3BwZWQgdW5yZWxhdGVkIFNCSV9FSU5WQUwg
Y29udmVyc2lvbnMgdGhhdCB3ZXJlIGFjY2lkZW50YWxseSBpbmNsdWRlZCBpbiB2Mi4KPgo+IENo
YW5nZXMgaW4gdjI6Cj4gLSBSZWJhc2VkIG9uIGN1cnJlbnQgbWFzdGVyIGFuZCByZXNlbnQgd2l0
aCBnaXQgc2VuZC1lbWFpbCBhcyByZXF1ZXN0ZWQuCj4gIGluY2x1ZGUvc2JpL3NiaV9lY2FsbF9p
bnRlcmZhY2UuaCB8IDkgKysrKysrKysrCj4gIGxpYi9zYmkvc2JpX3BtdS5jICAgICAgICAgICAg
ICAgICB8IDIgKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCj4KPiBkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9zYmkvc2JpX2VjYWxsX2ludGVyZmFjZS5oIGIvaW5jbHVkZS9zYmkv
c2JpX2VjYWxsX2ludGVyZmFjZS5oCj4gaW5kZXggZmQ0ZTc3Y2EuLmNmYzVkYjk1IDEwMDY0NAo+
IC0tLSBhL2luY2x1ZGUvc2JpL3NiaV9lY2FsbF9pbnRlcmZhY2UuaAo+ICsrKyBiL2luY2x1ZGUv
c2JpL3NiaV9lY2FsbF9pbnRlcmZhY2UuaAo+IEBAIC0zMDMsNiArMzAzLDE1IEBAIHN0cnVjdCBz
YmlfcG11X2V2ZW50X2luZm8gewo+ICAgICAgICAgICAgICAgICBTQklfUE1VX0NGR19GTEFHX1NF
VF9NSU5IICAgIFwKPiAgICAgICAgICkKPgo+ICsvKiBDb25maWcgbWF0Y2ggZmxhZ3MgdmFsaWQg
bWFzayAqLwo+ICsjZGVmaW5lIFNCSV9QTVVfQ0ZHX0ZMQUdTX1ZBTElEX01BU0sgICAgXAo+ICsg
ICAgICAgKCBcCj4gKyAgICAgICAgICAgICAgIFNCSV9QTVVfQ0ZHX0ZMQUdfU0tJUF9NQVRDSCAg
fCBcCj4gKyAgICAgICAgICAgICAgIFNCSV9QTVVfQ0ZHX0ZMQUdfQ0xFQVJfVkFMVUUgfCBcCj4g
KyAgICAgICAgICAgICAgIFNCSV9QTVVfQ0ZHX0ZMQUdfQVVUT19TVEFSVCAgfCBcCj4gKyAgICAg
ICAgICAgICAgIFNCSV9QTVVfQ0ZHX0VWRU5UX01BU0sgICAgICAgICBcCj4gKyAgICAgICApCj4g
Kwo+ICAvKiBGbGFncyBkZWZpbmVkIGZvciBjb3VudGVyIHN0YXJ0IGZ1bmN0aW9uICovCj4gICNk
ZWZpbmUgU0JJX1BNVV9TVEFSVF9GTEFHX1NFVF9JTklUX1ZBTFVFICgxIDw8IDApCj4gICNkZWZp
bmUgU0JJX1BNVV9TVEFSVF9GTEFHX0lOSVRfRlJPTV9TTkFQU0hPVCAoMSA8PCAxKQo+IGRpZmYg
LS1naXQgYS9saWIvc2JpL3NiaV9wbXUuYyBiL2xpYi9zYmkvc2JpX3BtdS5jCj4gaW5kZXggYTA0
M2RjN2MuLjI1NDAwNDNjIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX3BtdS5jCj4gKysrIGIv
bGliL3NiaS9zYmlfcG11LmMKPiBAQCAtOTMwLDYgKzkzMCw4IEBAIGludCBzYmlfcG11X2N0cl9j
ZmdfbWF0Y2godW5zaWduZWQgbG9uZyBjaWR4X2Jhc2UsIHVuc2lnbmVkIGxvbmcgY2lkeF9tYXNr
LAo+ICAgICAgICAgZXZlbnRfdHlwZSA9IHBtdV9ldmVudF92YWxpZGF0ZShwaHMsIGV2ZW50X2lk
eCwgZXZlbnRfZGF0YSk7Cj4gICAgICAgICBpZiAoZXZlbnRfdHlwZSA8IDApCj4gICAgICAgICAg
ICAgICAgIHJldHVybiBTQklfRUlOVkFMOwo+ICsgICAgICAgaWYgKGZsYWdzICYgflNCSV9QTVVf
Q0ZHX0ZMQUdTX1ZBTElEX01BU0spCj4gKyAgICAgICAgICAgICAgIHJldHVybiBTQklfRVJSX0lO
VkFMSURfUEFSQU07Cj4gICAgICAgICBldmVudF9jb2RlID0gZ2V0X2NpZHhfY29kZShldmVudF9p
ZHgpOwo+Cj4gICAgICAgICBpZiAoZmxhZ3MgJiBTQklfUE1VX0NGR19GTEFHX1NLSVBfTUFUQ0gp
IHsKPiAtLQo+IDIuMzQuMQo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vb3BlbnNiaQo=
