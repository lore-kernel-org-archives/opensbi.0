Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15191606A31C
	for <opensbi@archiver.kernel.org>; Sun, 29 Nov 2026 01:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zzep/qJs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l01rhm7s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nXukj9hZdOev7fi+zMR5wd6Rq4YJWifF0Sa3J0MubZQ=; b=Zzep/qJsWXtMUJp0HLUT0BVP64
	oloo/psoAjUR/4xNjvSgslVeWuphQb/g87SJZEozGcpKlXlLVS+BeK3JXWmadA3h/PjrptThRc0qm
	j1tyTuhhC03C0BXCBmUqRG9JlWoWNfx21bhjrOe5EEX/WXl5T4b136M8/iSN82WioL8WFgrOxaIVy
	0/Ou66koS5ozb/fEcCo3B2K22pXQ0zDVpSBM2njkBJ/m+CLmhbFp2r1PqcNsIffyJMQmdJBY9jyiK
	QsbJKemrDV39rFUv8yuK6Dqheii/ISGesn8UAQHHJnvAZTUmEx88+pULLNWvMsU8A9IHyurwUbm/N
	Dyg0NdVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXTog-00000001POy-3JSn;
	Sun, 29 Nov 2026 01:34:58 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXToe-00000001POb-1NKO
	for opensbi@lists.infradead.org;
	Sun, 29 Nov 2026 01:34:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LycVy2vgI1eji6WDKbwcZrWqZeWuozIjQbYY+/i++s5OUcc35NSFJ47OgSVpw3NyFxoF4m/mET00dWwJsZ2kc99a3p5EcbYblCNocQEjtEecr6YKKYR5h6kbebZGV4XIMv27bW0OV4Kw7PEv2aOt2th3ieD/kzzR5VaeXbqI7JjhPUJqsym4kcqHFIco20gQSfcawwoABFs5mq9f6vEtvqIJBGZtoes6HQ6UU7gOSyw9iZa1sCws2ZUj8tT69q8796oKPjC8mf5qwJYU6MpfjFpfs+g5v22WP8b2V0RyWuYtf+2OmcdpwEl2Er8tMccX92QkYCAYicFnVlbnpbLPFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gzepVH+k1B2xVyUq1j1UHrbRQOJRQe3IrVrvIem1kkE=;
 b=YM+RwBQ+3FuqWv3TNKvG/026Pbm+UnTp++//CDF00PWmT2NAcXAC7Ihe7Zw5PMiHYJTSfK3rBTDIaIeekKexaanczcZiRrxeECqo5PHu6xmASxoYz9ZZs1+C/wISSO3mOGWd/YFKn5F5AQHbjsUNOlnljgRqLhRzHTWd0DxYg9GkkRJTG4HAP+4JDpNFa+klRMbRcyWFi3tsD5JchOo6iQNl9ESjyTKamgZ6Ok88oNsxUza+4G/ybu+RshpkdEVv8bmOnCWV8+PMy+W8VlEmFyPhTgIdgRoizVmTHt86kv1HoZ4ZxUXeHSQ8NtffhUyXoiH76/alIGMUjMwiEx1G0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gzepVH+k1B2xVyUq1j1UHrbRQOJRQe3IrVrvIem1kkE=;
 b=l01rhm7sKA0zwDeBS4RzK1W0q9BPGoJMhK4odGTtwQaxoNLUudxGT3FY+1u4AS8MDe1bpiZJl2k9ToArNCG6MxM5KxFK9RonTkZOchjWroQv5Xsj3TKQJueUaOJooosq4QwsPm65bV/6P5u87mIhriK/fACDxRXF0fkUR1jTEIRfXV69x/GJAIFOLnO0hpmRJUOaUQFi7K9tDREszvDREwS7nHvnNJxI7/DgsGKKBHTFel/+WQtgKcdywH70/s9Iuy+tdRRsboF3N1dkmMPyhfbWZC8Y31bXOqzLbiSQNXhjI6ZJhbvhyhqP49uPxRiUVfd1ke4xXsGtjtiEzmIyqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by VI0PR04MB10590.eurprd04.prod.outlook.com
 (2603:10a6:800:264::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 01:34:50 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 01:34:49 +0000
From: marouene.boubakri@oss.nxp.com
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	=?UTF-8?q?Manuel=20Hern=C3=A1ndez=20M=C3=A9ndez?= <manuel.hernandez@openchip.com>,
	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH] platform: generic: ariane: fix stack corruption on early init
Date: Sun, 29 Nov 2026 02:48:49 +0100
Message-Id: <20261129014849.987040-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
X-ClientProxiedBy: AM0PR10CA0053.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:150::33) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|VI0PR04MB10590:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c338021-f382-4aca-cbb6-08df4db8f56f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|261009223027099003|18002099003|3023799007|10067099003|56012099006|11063799006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: mgJWUGt6Fneh5T4qHXMei/0jzzjIUxHB30XtxG8xI94dirn4GfqFEUy+omeQ4MqBnaOhzR/bsM7yBkzqMMRnO0++jZhyApfMmj0OMD1bjSAvQrShjOwABWykSWrp7g7ClbedNq1cEPtjlE3fU7RILAB0fA4B6EkMBv2rXMFwh7xRHkakSO3sNjMJ++oKa4TDu/1xdTlUhjRtyaGoB15VGF8u67P4Fgt1iKz+hX3hnZJhw1S19kIn9XQJdqEWbIczmKg97SeZpD1bao80cF/+TvRMu14t32ldVBR89Nd6faRlIr+JdnO056Vs8+3CJE3a6uSiUogAvIGQbaBcuZQQph3ese7mYBczLijKctUFNcPI7ypwAePLvhreznqi/Gd3UosoRjpUZaheHzW8xmhDtftmu1HwuuZqCPh/k/j4T0Ws7XU0GlzEbNduaot6D6qmse8zyTJcQlVrURHjrFuToD666AHAUqz6ACaPRpXYjDgaBl9sgz7aenpiwQM0d9J7I33KzuotvQtz6y8LZF+63l60bu0QS5Bw4g8qrvAnL+yrGZoPQuZyKMAj2LaD9JVzB5FZ26HPxT7U0n1Po5AOJkKnR1lN0JqbcTrO9F6K088ToOHJyhmLGQcG3gDmGRcbo96Szj30c2nJW3+x2Dlk4PHkqq+OLkUDdab4D3DVVN4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA3PR04MB11203.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rk54OCsrQfCYKkdXaxkPRFAcS1bmQ6jbjqym5RbnAOHQG6kdenqNkZMz1uY0?=
 =?us-ascii?Q?DT2eVjx3dXeFDVxjc8wTaySB2wpj8LSSg8Vzp7IK6kRz1YqkaKAkkB2yBiPg?=
 =?us-ascii?Q?4SJrZqQDRkgxTX4YA2oNRAxqfXn6o5qZB8ALUINosjbrzMq1GxarYb9DwgAA?=
 =?us-ascii?Q?C5mTtIVAIgftTezqlKhZraixjrqiDSMFVY8OxI9J6hz8V25eKZ4ztskyMocU?=
 =?us-ascii?Q?gJ44GhB0cleofFTyOF4U//ZAHZxHw9cn/hLurfUbELBVKYsHGlhyc2q1OUEp?=
 =?us-ascii?Q?SfahXIQgujbnHqQLrDrWw8yP2IlY4yCe+QgF6zhDYVupr7Hy+dtm36ytFhxD?=
 =?us-ascii?Q?qizUL0U8jsftJtijsODubVjaE/pEfvee9UUFXppLdRyYe41sByhd+kdf6g0n?=
 =?us-ascii?Q?H0GoI8mDFrvZwVXCfp0rFEQY9FZkkfxvnUU3DbEpcy/Je/ocY16fy8gAiRDs?=
 =?us-ascii?Q?U3qGFyRa+bU06HZFBT+8bVFyp5sAeWRFaZVgAIGN1DCmPbKtRaOgcKCPb3XV?=
 =?us-ascii?Q?ThWTiu6HbYZYKh5kvayQvRBcioKzZcwj55rmyQRFJL8Bsvj0c2EMkrwczydw?=
 =?us-ascii?Q?+cvJqrAaooEy3MrMGV2GpUg2u2Howw0p/6867+h7Up0DS554dhUg1ah5wjY6?=
 =?us-ascii?Q?C5Kvw9RDMF6esHnKPD0e9dtrTsHbWz0ivGC62la8C0+hbSwN+oOyWKbo2lY9?=
 =?us-ascii?Q?txgr3wiJnVg9cSCnWbfriiiPni2Fso3u1mtLqptAue4VclV+Q0ub3SITOxi5?=
 =?us-ascii?Q?DfXZu57elaBT39scrLgzJRUJBZuIoU4dTPwoXE3GMQS3X74EbvMhVtA40Cbf?=
 =?us-ascii?Q?oiW0YsB5Xk8zT0vAL31tsOuMwS8FTCXYj0HU+MKTFDknwyPVVi8DWn38iA1E?=
 =?us-ascii?Q?haeX5tCu/I0v7cYB7JYQW8RjqxTf8+rZL9Ydy4H8d23nX6pPy8/lOe34n9ED?=
 =?us-ascii?Q?Z9ohg9q0W0WZ093ycvLjSJdsebJXgdsH+/inlIkKbJXUbd8xlX19en8AkFtm?=
 =?us-ascii?Q?NzFRHuuwaUxnSxpzCizvI9xrxT1ilQbrBXp6qUUokrGRmoA29FNmCJ/+qIxf?=
 =?us-ascii?Q?qM4XthDLLiYuff4L3z9c1+QEI5VMa9s1SDhgymzuCU3s7zuzhwaTV+AqB6cb?=
 =?us-ascii?Q?YC5PXswIndTROLxKr4iNqFYfOw8PeTSoopOorCRMrTYjXPTjjywfe1HSWQ/J?=
 =?us-ascii?Q?vZkljVRf7WmdLHlAo521Q94bbpRiAe+2H3KLgWnNmcvitN5/JBvrdfe+xERh?=
 =?us-ascii?Q?EbhWEq+/Gywtn+n2BEc/niv9b70nl4xSOfQ9/6CGuIcR2MJIRGTDbqlzqoKL?=
 =?us-ascii?Q?5wkxvRVjL/RXC/5FY/qK5CdQvE3rj830wgAk6FBCRw/+YQ2wb/FthYzmDkzY?=
 =?us-ascii?Q?DYjAvGsHhRzYsaPV15jZCXEi0aXch/dDU2WK2akFOPHk8PPtDONkmPf6hKvK?=
 =?us-ascii?Q?j36jfdERDCMt0ZBm09J7SWTjmKq1xvpSI7WVNIvKtzkfqMQ9ml0buE38Fwr1?=
 =?us-ascii?Q?XpbWAExHtKgsaSmEHZ2bXQK5ELjkron1M9AtoXYrENRBpIFm9KGFA9aA6lBW?=
 =?us-ascii?Q?26xc3/bUEexqZWKkvzTEl1API3Yc8qrtbEyTDE24GAgacZ0ZbQe48JAWTaX0?=
 =?us-ascii?Q?JYT2/UHwFcylIwUz+o4aGYA2MnmN1Q/0hNvNfD6OXMKkFlho90v0XuPUGcWB?=
 =?us-ascii?Q?ACjZYkMVxKL5qRuQQ8aBCoWKts0jken6pT717LtJBoImpnTyrjCmxPuOiJ4F?=
 =?us-ascii?Q?JR+K9s0UI+/GH6pALYVOjeD23/pIqFxj11NMoRMahgnugtUVftEWquREyadW?=
X-MS-Exchange-AntiSpam-MessageData-1: kBnPdnwKZT3l0Q==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c338021-f382-4aca-cbb6-08df4db8f56f
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 01:34:49.9110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GYgAtrsQBHR7UjmHvzz1M+0IWyPMDlvCqt26nkyZ6kGED1WvPLyK7qKx/huKD77X/x48kApJLDqCRlYl+kMmg7ylKBXwrg14IW+dW1+8KDFg9R7vhN2lKSb9yMJ/k/+WvU0DlJjdqjqG/0VZstasMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10590
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_173456_383872_FED2D3D9 
X-CRM114-Status: GOOD (  14.60  )
X-Spam-Score: 0.0 (/)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

struct plic_data ends with the flexible array member context_map[], and
the static "plic" instance initializes context_map[0].
ariane_early_init() copies it into a local "struct plic_data plic_data",
which only has room for the fixed part of the structure. GCC still
copies the initialized context_map[0] entry, so 4 bytes are written
past the end of the local variable.

With GCC 13.3 (rv64imafdc, -O2) these 4 bytes land on the stack slot
where ariane_early_init() saved s2, so s2 is corrupted when the
function returns. sbi_init() keeps the cold boot HART id in s2: it
turns from 0 into 0x10000, no longer matches the boot HART of the root
domain, and the boot of the CVA6 APU on the Digilent Genesys 2 stops
with:

  sbi_domain_startup: failed to start boot HART 0 for root (error -3)
  init_coldboot: domain startup failed (error -3)

Parse the PLIC node directly into the static instance. This is
equivalent, as fdt_parse_plic() does not modify the structure when it
fails.

Fixes: c75f468a ("platform: ariane: parse dtb for getting some initial parameters")
Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
---

Notes:
    Tested on the CVA6 APU on the Digilent Genesys 2 on top of OpenSBI v1.9,
    where this change makes the board boot to Linux (U-Boot SPL, OpenSBI
    fw_dynamic, U-Boot, Linux 7.3). On the current master it is build tested
    for the generic platform with GCC 13.3; the disassembly of
    ariane_early_init() shows the out-of-bounds store before the patch and
    none after.

 platform/generic/openhwgroup/ariane.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/platform/generic/openhwgroup/ariane.c b/platform/generic/openhwgroup/ariane.c
index ce2f5512..9909391a 100644
--- a/platform/generic/openhwgroup/ariane.c
+++ b/platform/generic/openhwgroup/ariane.c
@@ -60,7 +60,6 @@ static struct aclint_mtimer_data mtimer = {
 static int ariane_early_init(bool cold_boot)
 {
 	const void *fdt;
-	struct plic_data plic_data = plic;
 	unsigned long aclint_freq;
 	uint64_t clint_addr;
 	int rc;
@@ -87,9 +86,12 @@ static int ariane_early_init(bool cold_boot)
 				       ACLINT_DEFAULT_MTIMECMP_OFFSET;
 	}
 
-	rc = fdt_parse_plic(fdt, &plic_data, "riscv,plic0");
-	if (!rc)
-		plic = plic_data;
+	/*
+	 * struct plic_data ends with a flexible array member, so it must
+	 * not be copied to or from a local variable. fdt_parse_plic() leaves
+	 * the defaults untouched when it fails.
+	 */
+	fdt_parse_plic(fdt, &plic, "riscv,plic0");
 
 	return aclint_mswi_cold_init(&mswi);
 }
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
