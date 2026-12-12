Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE616606A325
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 16:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZeFfenXg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=RNtaGSn9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w6y+L/tPdnRmBwbRBwWX29OZk9+tDw73RWs55TWiMyE=; b=ZeFfenXg7TpzFn5km4cag4EU/W
	A51t9/axxgrqMk/QDH3mx7j0YlQ9gO9v34mWHcoFJCC7v4AaD/C+Mm2E7iQvaMU6mvNxLWi9ts+du
	M/yG9eJQPf/1R1OunakUnHRgiprv9Lgz6IWwaS2Uy4vCljPUK82rmoJK2L9HkEUJ2ANulvQdhwr7T
	mqzArqd7Sg1MJ+5Eb4rLrEnWZwJk+LwZscFyUADBIUdjWKBumYWYFwj+hTUmHwXp6QnYY+JoWQjzZ
	e+4YEhBqm21BMLtJXO53TsfjslAZZ6Qd/sysdDmwpE4rXZ5rCVuwugn+QWCIdAZwxLLJUgnLEsuh9
	SrXMPBhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQGL-00000003Kvg-0x1u;
	Sat, 12 Dec 2026 16:47:57 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQGH-00000003Kus-2gSw
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 16:47:55 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11120115e9.1
        for <opensbi@lists.infradead.org>; Sat, 12 Dec 2026 08:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094072; cv=none;
        d=google.com; s=arc-20260327;
        b=Ewqqi87rTVDQ4nyJArb76UPN+sSgIFEg7Cq+DoCvDd4E5aROjPmSc+wDCzeEc54Gsk
         RXUcPPbVuqWBaZY6GKoH0W8WoMpKonKBPBQnbU9h3AU/PhchuqcgITK1qTiTFcW2JSBl
         xS8rvlMDSbcE+iqItZiYbQUANbvTzLOvzMdBlRIcHs+rl8BLeiDsmXJh8nUuOrntZNx1
         eH3D1Sx11JNOxv5/kljHM/ORl9FxHHtP/+7ZM8A3hBXrtLSZd5ymzQeHH8WdQDKf+pJ4
         /vt3akimm4cEQtEx/YfM/lwkfjMv1M0SdMFD7PORK+9e1Qw9cNUzy1ib//U9+iMoXisW
         0g6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DDtkfGsHzR0fz/Nh8X3c4yEWUbaz2iGzbRy6HClvj8U=;
        fh=ZUqQPSUh2DoLs7XBEgCu3qqGjvW0zO8wibH9kfoUbkE=;
        b=XkbDISgytyVoPhZ9Eqp0QM8MtmmrKoYJt8TGM922xSFXKs/qVUmstbutTpk1ll/9q3
         t3xQvFWw1Ba4J91W5pgqQWb6+gh97+JXZWYRNUwjwl5pa9kfdw//evERWGlb+rypzqxo
         FMCJ7jnODIK/v0ULWFPQhtEhphf+sWqS9gahCDcfNOTsrUEBHZqZNfmDahCuncE8fdCd
         E4zCHVaNnHa1WZ8hUQi0YzZ8BJpjU5rcTJcPTGpkdmEfJatrZarJsGhPiM6QG87UjhA6
         iPbihBm9wzRAmGiZAQh9ayRvPWilnGBy5NsoK2HcyFqHaTTUKHmc4qqsKo42gwfTyw8r
         qejw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797094072; x=1797698872; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DDtkfGsHzR0fz/Nh8X3c4yEWUbaz2iGzbRy6HClvj8U=;
        b=RNtaGSn9wdfAiAIRGYwmtre7QfeGxcKwbljY2JI6TV6EH4FT34nicpVcy7ddQsuFHx
         AhM9BjdRSom2M/XXfzhiXYg3fkwwBjkVFcCXgk5cXqEkuX7W/hZF3ar+mUkZ0eUfwbVj
         zA96TaeDDIwtvY5v36FClVm7lfOc1oK01CqIMTmsU3mVfzID7KWhZihrOoWVq3EkMHVg
         LCtJSugLT3O/CTWCBtI1fZOUkyIq3Vmjr7WvArN7MkuKYybGn0hf7UD2QXn0Zo77ro1j
         teeOXxOfYfTmIrFfzFeGGt9ZQIKOTX/og9yw6DZCsBwjFB9MCvlDt9XXbzVZKjOxTWo0
         oPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094072; x=1797698872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDtkfGsHzR0fz/Nh8X3c4yEWUbaz2iGzbRy6HClvj8U=;
        b=rW+epWJaN4/N7Zxv/3Wl3z6s9k7yzLSEetxuTprWfugcDHGQQMtCSpmkvUIykiQB0f
         kE39mPdZlzNaI3aV9DiwQYWJNagMso/od8C69EpdSSvJVagAqgBezHlwfTJRY33uyQEF
         4cAePCeauzDFjywzxWxTve8Ug/0Erl0FCGh3wWbjRo5WKbfWRwmgqWhIwwzBYE+2/wkK
         2+pe7zBSmZIOYcVtwL1P8MEkma9SisQ+Fk0TnowTZv9ZDld4c9ZdIauWKA8cv9h6bwOJ
         asbzEFapruwwnJ3XhiqCPIDxUQLFKBeDvHkUJFH+oTXZh+mBd6S6ZnWVT0a7cIw2qrWo
         yq7A==
X-Gm-Message-State: APuU4Z/IJagDgqPWDk7IfpLtKtXmDyNEJ7iaLDT0P4Lfr5r+SEkigF4k
	aMPjCyq7DlsoCqcX0MqWo/WfNzyrATPTpIXI9t8Lz7UzlbuQW7/EFUTdYcndfQ8aq+9GGqiaI4c
	N86Y74ie9k0oVi7F0BDREtwgFLcRiDNz7hPmAtib/fQ==
X-Gm-Gg: AZFdTZcyJd2HgcXkO5xZbXVYMnFEUoKdxfmDUoQQzXciz+n1HVBOFNYlJ1MVO1REE/8
	TkvaAEoVxFKDYqA8JP99diUrKfeP6cEojbP2WM1gPmeSGeS4j34O9o81ThemMtW2rW22NOXOkoI
	9McxBg3e0Clof6OiDXoJ2ZKAYCFD3pNpfGYCBHgqFfU9tw1pJTjDofFf07MEDEBVWrPlTdJCBa0
	qSF/FDd89SySY11POCJGthyjG/nFSZCfQmGYpiG/B+UHo+GswlBX9bLdfJarreltBMEkDbMzCj9
	BNacouGI/hMDOcGjYfXMRKRSFwojvNYIE4zpcXyyiUffeiJ91S4QjMEeT0NqzRxvvMZRzVWYlv2
	AdEVBYVj5w+Hb2vHsptKkGxruEdJzPM8dMmDFDR8u4LVnjPu/64K/O6t7fraRolv44DdS5hnfCe
	pKW8ZSB5tOineBIm3eMyv5gQUDCqxk81cpViyu6jSzVC+rq5+LXfzR
X-Received: by 2002:a05:600c:3b89:b0:4bb:fb6e:bb17 with SMTP id
 5b1f17b1804b1-4bc34d7a345mr44779145e9.32.1797094071743; Sat, 12 Dec 2026
 08:47:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029063829.783449-1-huamao.wu@linux.spacemit.com> <2BBABD4FD63FC04E+20261029063829.783449-3-huamao.wu@linux.spacemit.com>
In-Reply-To: <2BBABD4FD63FC04E+20261029063829.783449-3-huamao.wu@linux.spacemit.com>
From: Anup Patel <anup@brainfault.org>
Date: Sat, 12 Dec 2026 22:17:40 +0530
X-Gm-Features: Aa3M54pbDIkB031TQFWc8iwpVqrXfIkRoht0a03ixCYEYDSKWjGfNi-Ki3aWpjY
Message-ID: <CAAhSdy2kyjeXxCRs0JwcPanLuFKpG4tnzGejPLzm_Ve5ysnBbA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] lib: sbi_hsm: Serialize HART start against domain reassignment
To: Huamao Wu <huamao.wu@linux.spacemit.com>
Cc: opensbi@lists.infradead.org, Anup Patel <anup.patel@oss.qualcomm.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_084753_706950_7593FA3B 
X-CRM114-Status: GOOD (  26.33  )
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

T24gVGh1LCBPY3QgMjksIDIwMjYgYXQgMTI6MDnigK9QTSBIdWFtYW8gV3UgPGh1YW1hby53dUBs
aW51eC5zcGFjZW1pdC5jb20+IHdyb3RlOgo+Cj4gc2JpX2hzbV9oYXJ0X3N0YXJ0KCkgdmFsaWRh
dGVzIHRoYXQgdGhlIHRhcmdldCBIQVJUIGlzIGFzc2lnbmVkIHRvIHRoZQo+IGNhbGxpbmcgZG9t
YWluLCB0aGVuIGFjY2VwdHMgdGhlIHN0YXJ0IHJlcXVlc3QuIFRoZSB2YWxpZGF0aW9uIGFuZCB0
aGUKPiBTVE9QUEVEIC0+IFNUQVJUX1BFTkRJTkcgdHJhbnNpdGlvbiBhcmUgc2VwYXJhdGUgc3Rl
cHMsIHNvIGEgY29uY3VycmVudAo+IHJlYXNzaWdubWVudCBvZiB0aGUgdGFyZ2V0IEhBUlQgY2Fu
IGNvbXBsZXRlIGluIGJldHdlZW46IHRoZSByZXF1ZXN0IGlzCj4gYWNjZXB0ZWQgZm9yIGEgZG9t
YWluIHRoYXQgbm8gbG9uZ2VyIG93bnMgdGhlIEhBUlQuCj4KPiBIb2xkIGRvbWFpbl9oYXJ0X2Fz
c2lnbl9sb2NrIGFjcm9zcyB0aGUgb3duZXJzaGlwIGNoZWNrLCB0aGUgc3RhdGUgY2hlY2ssCj4g
YW5kIHRoZSBzdGF0ZSB0cmFuc2l0aW9uLiBUaGUgbG9jayBpcyByZWxlYXNlZCBiZWZvcmUgdGhl
IEhBUlQgaXMKPiBhY3R1YWxseSBzdGFydGVkLCBzaW5jZSBzdGFydGluZyBpdCBtYXkgcnVuIGNv
ZGUgb24gdGhlIHRhcmdldCBIQVJULgoKSSB0aGluayBpdCBpcyBmaW5lIHRvIHJlbGVhc2UgZG9t
YWluX2hhcnRfYXNzaWduX2xvY2sgYWZ0ZXIgdGhlIEhBUlQKaXMgc3RhcnRlZCBiZWNhdXNlIGlm
IHRoZSB0YXJnZXQgSEFSVCBydW4gYW5kIHRyaWVzIHRvIGFjcXVpcmUgdGhlCmRvbWFpbl9oYXJ0
X2Fzc2lnbl9sb2NrIHRoZW4gaXQgd2lsbCBzaW1wbHkgd2FpdC4gSSB3aWxsIHRha2UgY2FyZSBv
Zgp0aGlzIGF0IHRoZSB0aW1lIG9mIG1lcmdpbmcuCgo+Cj4gVGhlIGNoZWNrIG11c3QgdXNlIHNi
aV9kb21haW5faXNfYXNzaWduZWRfaGFydCgpIHJhdGhlciB0aGFuCj4gc2JpX2hhcnRpbmRleF90
b19kb21haW4oKSwgYmVjYXVzZSB0aGUgbGF0dGVyIGFjcXVpcmVzIHRoZSBzYW1lIGxvY2suCj4g
TVVTVF9OT1RfSE9MRCBvbiB0aGUgYWNjZXNzb3JzIG1ha2VzIHRoZSBjb21waWxlciByZWplY3Qg
dGhlIGFsdGVybmF0aXZlLgo+Cj4gU2lnbmVkLW9mZi1ieTogSHVhbWFvIFd1IDxodWFtYW8ud3VA
bGludXguc3BhY2VtaXQuY29tPgo+IC0tLQo+ICBsaWIvc2JpL3NiaV9oc20uYyB8IDM1ICsrKysr
KysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyOCBpbnNl
cnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX2hz
bS5jIGIvbGliL3NiaS9zYmlfaHNtLmMKPiBpbmRleCAwZTU0OThkNy4uOGNjZTk0ZTUgMTAwNjQ0
Cj4gLS0tIGEvbGliL3NiaS9zYmlfaHNtLmMKPiArKysgYi9saWIvc2JpL3NiaV9oc20uYwo+IEBA
IC0zMTgsMTkgKzMxOCwzNSBAQCBpbnQgc2JpX2hzbV9oYXJ0X3N0YXJ0KHN0cnVjdCBzYmlfc2Ny
YXRjaCAqc2NyYXRjaCwKPiAgICAgICAgIC8qIEZvciBub3csIHdlIG9ubHkgYWxsb3cgc3RhcnQg
bW9kZSB0byBiZSBTLW1vZGUgb3IgVS1tb2RlLiAqLwo+ICAgICAgICAgaWYgKHNtb2RlICE9IFBS
Vl9TICYmIHNtb2RlICE9IFBSVl9VKQo+ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZB
TDsKPiAtICAgICAgIGlmIChkb20gJiYgIXNiaV9kb21haW5faXNfYXNzaWduZWRfaGFydChkb20s
IGhhcnRpbmRleCkpCj4gLSAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMOwo+IC0gICAg
ICAgaWYgKGRvbSAmJiAhc2JpX2RvbWFpbl9jaGVja19hZGRyKGRvbSwgc2FkZHIsIHNtb2RlLAo+
IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFNCSV9ET01BSU5fRVhF
Q1VURSkpCj4gLSAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMSURfQUREUjsKPgo+ICAg
ICAgICAgcnNjcmF0Y2ggPSBzYmlfaGFydGluZGV4X3RvX3NjcmF0Y2goaGFydGluZGV4KTsKPiAg
ICAgICAgIGlmICghcnNjcmF0Y2gpCj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFM
Owo+Cj4gICAgICAgICBoZGF0YSA9IHNiaV9zY3JhdGNoX29mZnNldF9wdHIocnNjcmF0Y2gsIGhh
cnRfZGF0YV9vZmZzZXQpOwo+IC0gICAgICAgaWYgKCFoc21fc3RhcnRfdGlja2V0X2FjcXVpcmUo
aGRhdGEpKQo+ICsKPiArICAgICAgIC8qCj4gKyAgICAgICAgKiBTZXJpYWxpemUgZG9tYWluIG93
bmVyc2hpcCB2YWxpZGF0aW9uIHdpdGggYWNjZXB0YW5jZSBvZiB0aGlzCj4gKyAgICAgICAgKiBz
dGFydCByZXF1ZXN0LCBzbyB0aGF0IGEgY29uY3VycmVudCByZWFzc2lnbm1lbnQgb2YgdGhlIHRh
cmdldAo+ICsgICAgICAgICogSEFSVCBjYW5ub3Qgc2xpcCBpbiBiZXR3ZWVuIHRoZSBjaGVjayBh
bmQgdGhlIHN0YXRlIHRyYW5zaXRpb24uCj4gKyAgICAgICAgKgo+ICsgICAgICAgICogVGhlIGxv
Y2sgaXMgZHJvcHBlZCBiZWZvcmUgdGhlIEhBUlQgaXMgYWN0dWFsbHkgc3RhcnRlZCBiZWNhdXNl
Cj4gKyAgICAgICAgKiB0aGF0IG1heSBpbW1lZGlhdGVseSBydW4gY29kZSBvbiB0aGUgdGFyZ2V0
IEhBUlQuCj4gKyAgICAgICAgKi8KPiArICAgICAgIHNwaW5fbG9jaygmZG9tYWluX2hhcnRfYXNz
aWduX2xvY2spOwo+ICsgICAgICAgaWYgKGRvbSAmJiAhc2JpX2RvbWFpbl9pc19hc3NpZ25lZF9o
YXJ0KGRvbSwgaGFydGluZGV4KSkgewo+ICsgICAgICAgICAgICAgICBzcGluX3VubG9jaygmZG9t
YWluX2hhcnRfYXNzaWduX2xvY2spOwo+ICsgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZB
TDsKPiArICAgICAgIH0KPiArICAgICAgIGlmIChkb20gJiYgIXNiaV9kb21haW5fY2hlY2tfYWRk
cihkb20sIHNhZGRyLCBzbW9kZSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBTQklfRE9NQUlOX0VYRUNVVEUpKSB7Cj4gKyAgICAgICAgICAgICAgIHNwaW5fdW5s
b2NrKCZkb21haW5faGFydF9hc3NpZ25fbG9jayk7Cj4gKyAgICAgICAgICAgICAgIHJldHVybiBT
QklfRUlOVkFMSURfQUREUjsKPiArICAgICAgIH0KPiArICAgICAgIGlmICghaHNtX3N0YXJ0X3Rp
Y2tldF9hY3F1aXJlKGhkYXRhKSkgewo+ICsgICAgICAgICAgICAgICBzcGluX3VubG9jaygmZG9t
YWluX2hhcnRfYXNzaWduX2xvY2spOwo+ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZB
TDsKPiArICAgICAgIH0KPgo+ICAgICAgICAgLyoKPiAgICAgICAgICAqIEVuc3VyZSB0YXJnZXQg
aGFydCBpcyBpbiBjb3JyZWN0IHN0YXRlIGJlZm9yZSB1cGRhdGluZwo+IEBAIC0zMzksNyArMzU1
LDcgQEAgaW50IHNiaV9oc21faGFydF9zdGFydChzdHJ1Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gs
Cj4gICAgICAgICBoc3RhdGUgPSBhdG9taWNfcmVhZCgmaGRhdGEtPnN0YXRlKTsKPiAgICAgICAg
IGlmIChoc3RhdGUgIT0gU0JJX0hTTV9TVEFURV9TVE9QUEVEKSB7Cj4gICAgICAgICAgICAgICAg
IHJjID0gaHN0YXRlID09IFNCSV9IU01fU1RBVEVfU1RBUlRFRCA/IFNCSV9FQUxSRUFEWSA6IFNC
SV9FSU5WQUw7Cj4gLSAgICAgICAgICAgICAgIGdvdG8gZXJyOwo+ICsgICAgICAgICAgICAgICBn
b3RvIGVycl91bmxvY2s7Cj4gICAgICAgICB9Cj4KPiAgICAgICAgIGluaXRfY291bnQgPSBzYmlf
aW5pdF9jb3VudChoYXJ0aW5kZXgpOwo+IEBAIC0zNTYsNiArMzcyLDcgQEAgaW50IHNiaV9oc21f
aGFydF9zdGFydChzdHJ1Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gsCj4gICAgICAgICAgKi8KPiAg
ICAgICAgIGhzdGF0ZSA9IGF0b21pY19jbXB4Y2hnKCZoZGF0YS0+c3RhdGUsIFNCSV9IU01fU1RB
VEVfU1RPUFBFRCwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFNCSV9IU01fU1RB
VEVfU1RBUlRfUEVORElORyk7Cj4gKyAgICAgICBzcGluX3VubG9jaygmZG9tYWluX2hhcnRfYXNz
aWduX2xvY2spOwo+ICAgICAgICAgaWYgKGhzdGF0ZSAhPSBTQklfSFNNX1NUQVRFX1NUT1BQRUQp
IHsKPiAgICAgICAgICAgICAgICAgcmMgPSBoc3RhdGUgPT0gU0JJX0hTTV9TVEFURV9TVEFSVEVE
ID8gU0JJX0VBTFJFQURZIDogU0JJX0VJTlZBTDsKPiAgICAgICAgICAgICAgICAgZ290byBlcnI7
Cj4gQEAgLTM3Nyw2ICszOTQsMTAgQEAgaW50IHNiaV9oc21faGFydF9zdGFydChzdHJ1Y3Qgc2Jp
X3NjcmF0Y2ggKnNjcmF0Y2gsCj4gIGVycjoKPiAgICAgICAgIGhzbV9zdGFydF90aWNrZXRfcmVs
ZWFzZShoZGF0YSk7Cj4gICAgICAgICByZXR1cm4gcmM7Cj4gK2Vycl91bmxvY2s6Cj4gKyAgICAg
ICBoc21fc3RhcnRfdGlja2V0X3JlbGVhc2UoaGRhdGEpOwo+ICsgICAgICAgc3Bpbl91bmxvY2so
JmRvbWFpbl9oYXJ0X2Fzc2lnbl9sb2NrKTsKPiArICAgICAgIHJldHVybiByYzsKPiAgfQo+Cj4g
IGludCBzYmlfaHNtX2hhcnRfc3RvcChzdHJ1Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gsIGJvb2wg
ZXhpdG5vdykKPiAtLQo+IDIuNDMuMAo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4g
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgpPdGhlcndpc2UsIExHVE0uCgpSZXZpZXdlZC1ieTog
QW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0
aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgotLSAKb3BlbnNiaSBtYWlsaW5n
IGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
