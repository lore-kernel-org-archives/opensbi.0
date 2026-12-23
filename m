Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084F8606A336
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RdZeYLzj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yNBC1k0g8TNLk3Egz98RP0wDMYlGs/dfqbPjPGIe7GU=; b=RdZeYLzjUfgRWbt/57wOLWURT8
	JNnMzEMVKUwRsJc8vicXhMtAKnxh7ib3n9b95mzSAjH2EOyERsXTGmb6mph6zItOoZFQ7E29NobGY
	UrTA5YC7htucJzgocNgSzYTe7e8ICQ7OY51wzsds/XMI66gzXyCL5SRvICyc6PLwdplcopmVVgtTm
	+FfZWSxCSC+i1H6ZayXvLoeUCkE+MuSi9Xg97mBmMxRdYrIeXBXUS0Cs92EiQ6L7XcbYKk3kVKi+L
	9GCzzba1ABknINxlGaLC3LAcu1QMlSqe3bmayKboCvjtHWdtj6k/g/k8ts8/JG6Oc/D0ErLH7G4am
	ykRJxIPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFdz-0000000CYdy-0LZK;
	Wed, 23 Dec 2026 06:16:11 +0000
Received: from mail-sh0chn02on20729.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::729] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFdt-0000000CYcl-28OQ
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:16:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Q4sNweUY7K49wF//vTwMhB8RrNb2krnDD6mCcBIYxYUTfhW4IygvgR8V5HuwY0CikE2j1zECIetWWIfu5NJ5B91Z+nLEKGDYZI+77H5X65NKW1KGC6isD0IQgrsaNTvRvZPrrEWj0yPKNjfE56oS9vNdT6F70Ol71/CYm7wYI54AIxJFMsf7mdvSzimON+/yPeOAHw/WAMMwDm3/YtOEX5+Hz+Oo+xbc08qdLwazupg3RXCnMbv8zhwDrwqWMD2tv/ckR+WH2CB0FgApjhPXlGPXnEmljiCzGc5DeWADFxu9io4NUrPnGmhFNzoFJ4rpWlf6kJVGHsBL1zTJDS3jpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h7jMGhR0t2a8Ybp+Eiyb1ZptYaw8vey4SKCYtidF0iw=;
 b=NAzUfukG8R2sCRGkPjWuAJDheOKHsPHkEDKjK9ppc+0gYJbyq9bhhOC8/4QW1LF5DU1EwgrbQ+r1v21jy2MIGSLhHQO8wmCrFr9iRKV10ZiXWifl0Pg4adIkw7F+16jDLRiD+yhtfd63m8mPOyzq18PFWJSfIG0+kl3Y+ncwhTdtIEmVyOIJ3cvRYRerlDYwRoHPnwHIQCcMmnWNiQLvxv2EumWZoVLKl9lq9Hm/qM7ikYNRmjFrM2PpkVUI9WbyH1pIuarONI+Ihaf7t0tSJWeP1xHW774hNGk3fuWhUxqMhu4M9ES9QPZ7xguWQJcA+VdSiamVY6k4slKsEBO4Bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0582.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 06:15:44 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:15:44 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	rahul.pathak@oss.qualcomm.com,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] lib: utils/mailbox: Make the RPMI message timeout configurable
Date: Wed, 23 Dec 2026 14:15:26 +0800
Message-ID: <20261223061526.2957840-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: BJSPR01CA0012.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::24) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0582:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d0abd1f-fc5d-4629-7076-08df60bc2d71
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|18002099003|38350700014|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261021135927099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6WQW5ZLPDL5o/JlBbUgoR2eMMJcYRYKVXe3naQkMXewkz0uhHEumtTWBK1azaoyE3we6NVz8SIyOZgwWOeH2ongXzBMZxBStgK8aXJ50yT+7UUtoImY5rTFT3xgaqEduqcWraCFPdOQyVfTtH7dOQcuy8aD9wcpGqEHi3nF3Jk+zl2bSfJDbvDFNEuoMrJbfLobqeDAxvxf4GZtZBdS9M7gpOkWabU8XIgjdYBHeiGD7MILpJqbk+Ma9idP/AijF5l1GdZ1ppvMLVyRRVVVuo6oIQTyrIaXpSlRvxnxF0MZEUPf1fd+UxTOhtGgMYvIpqBxAB1tVaZw6DeKmC3zgZt2hwFqBQBR05o05efnp33gwJtWFoYgQxPweqAkyGwgRFWe6nKCof6B4AXVitnAbcgIfbECOBhECgPhird+m8btWJlOudGPFqa6ftUMkwb9P+xjB15buuHaPjodoXG10zm5wS5CH99hreH4D9J5qWNoFxordaRCArWfxaDay914f0XuBZbPUrRi4NC64k3EhlUgrrBbxYG0iwP0vUuaqYbO38jKJbUoq2WD3xy0VIgbe
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(18002099003)(38350700014)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Df9iZOP1d4mquGlmJoMpDLVRN0D+oeTpqpC9bD7766pVqW03I3ZMVtg08ggw?=
 =?us-ascii?Q?bpL84agvrMdJiDITJrDCjo4vby0x1Ez/Nr3QSAWvNx/vpFUjWH2o5ck52cX7?=
 =?us-ascii?Q?DeWDK+3fTiDleYAX6YLehJO8C5rWXAzWg9PgwO+9S8EvS/A78GRRgOGAXOOQ?=
 =?us-ascii?Q?61j7CJQb/zckZ829BBYUSnf5QDs/xYcv0a0BpxqngRJVpQPpDJCwEk27qBTx?=
 =?us-ascii?Q?ejQ8rgNfAUS/9M150F+Kx00vJhaMcrcC0EsfnUcl7B6iXu5vgDOtunnhsoi/?=
 =?us-ascii?Q?PN9UKl5o1oz8Cms8eibruVUgMEvxUVVLbLHL8KrY1YRxhtS5d4qssLxQYDdv?=
 =?us-ascii?Q?hicOMv/vhjiKfUgKOQ3zbxHAiMCZ1ZxojaUn8m3kMhuKssEVve5uaR6oHtmf?=
 =?us-ascii?Q?cqIg6PBa8HJ/OvDvPihYuHHgd+BtqqwGjsS4JDN/TsO+zFR8ibeM9ltHvH+P?=
 =?us-ascii?Q?JNRHFdJI8SK3RykhH9tfg9g852vbLELWgxMy6w8dJbsVEvmOhPxUaEQKs9zi?=
 =?us-ascii?Q?u1Wf04kGwJn2UNrNN6L1UItbFrIGNl6lWwgcApwhpdHCIAwkbzvk+4hz/3xT?=
 =?us-ascii?Q?Z+C7IZvMJ4n31ksCc1qSMJ+gjf/UyOe67qpx5+v1aZXhfIM0xDUVFCi3mGGh?=
 =?us-ascii?Q?dSyUwwNJTjY8ZkYXkrpeGrKfFid3OGFOZdBTfCO42NEzc88KccVBx/mos1tf?=
 =?us-ascii?Q?9V1Y/9CHmUWQ3wHrlKaeymCIK/TsK9XypulmQGGUu4Asx61tc0Fv8lwo5G+S?=
 =?us-ascii?Q?SmrW5o4mVAZiaWLWA9wsYlpk2rsC94SZOcCd+j+H2L+7xNwSv5/jGfHqCGEK?=
 =?us-ascii?Q?eNq/bnbxPY5Db59l7u0hgLbuYx4A1yI0eI5hMsAfPlXGno+Sy/0hykPtR9X9?=
 =?us-ascii?Q?dNMsv2Us3FXuHcNvK2Pc63MWW5oR9m0LKj2HCbq7g4ws4Y2pgVPXg0tgTAlp?=
 =?us-ascii?Q?W+uFI8lbgB1COYbDA7osJ8UinirF1mFcPjtmxTGNZ+g1deE5QjsIbqbFqq/J?=
 =?us-ascii?Q?dX5YVA6gdSrDZosFmIaEZ5cTVHBwMy0YZVuXEsavJkaX1O4QNLwObs+fyP6B?=
 =?us-ascii?Q?thuWRkI0wgkPes8lqE/Pk3+4sXuBFC+Zq+4qqUyru6T0iAvcObeCj+C76wSN?=
 =?us-ascii?Q?misHwbU2yXmkpoTIp3rF7eb7QII/ymeTEblcZ5WE9ZnBpoOAcVmNyV3bF09J?=
 =?us-ascii?Q?Ul1jcR0B1U67r/lfD16Dcrs1kmCBV9mgv2NIk/tiZ0i0ctz7/kO3dnbcxMpC?=
 =?us-ascii?Q?sO1dqG3o1N/jFBJN75oX6StaY+VyybJPBIJOxV1ylYiy2fI1fgCxRPsxyea3?=
 =?us-ascii?Q?6N9cld9PczJ4XYC230WjCzEOyHGm3rKlFs/m7H/g5gU35s6ajB5VDEJ3TPpO?=
 =?us-ascii?Q?l9ZuTRkiDyYAB800x39mCLYivD95VLqJMyq1zbZuJEcgtPVISdZwx7QBbfM0?=
 =?us-ascii?Q?WOYZazbLkZUNzfI7qo2OCs9pGVJCI+sQ0K4oa2JJ7RTEOcKsu3HiMa2LT/l4?=
 =?us-ascii?Q?FNWOTGrh7cYdwyDe2qBO0wsiVp+VmIWiSVrCbrzHPFNhg6tov2TfhMiR4373?=
 =?us-ascii?Q?22P3bIVS5uvnZ91BSCgqplAWoYNfeSSsIevHy4Pn+U+XXT338Njy4Bajks6A?=
 =?us-ascii?Q?OWFlibEhD4KFKaQZcDnL50DgHpR5Jg3kEEwNaM8x1TDIc/bN+aqCLdrhamGj?=
 =?us-ascii?Q?SKnh1EOE/MpA1uIGRbtVGxIGmNCLWVDrRwa6SvWKmDHrZZpTRWFKMlD9xgEt?=
 =?us-ascii?Q?ndvbi+pbxe0qP+ZlBBKQwB5rug4XHB0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d0abd1f-fc5d-4629-7076-08df60bc2d71
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:15:44.4473
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IubBB8y7CjKCu40jjFwpzUgmj1E1EnMcXov/Ur0klOzLxq+N8AzfRMd6/Fuu3VXe/raY0e5fuyvNo4ghEFJSnMNtyT2UWC0NwbVfx7v1DJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0582
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_221606_256241_557BCC8C 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RPMI message fails when the platform microcontroller does not respond
within 20 ms. That is too short for platforms where the communication can
be slow.

Add RPMI_MAILBOX_TIMEOUT_MS, with the current value as its default.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi_utils/mailbox/rpmi_msgprot.h | 4 ++--
 lib/utils/mailbox/Kconfig                | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/include/sbi_utils/mailbox/rpmi_msgprot.h b/include/sbi_utils/mailbox/rpmi_msgprot.h
index 987664c0..5ab177cf 100644
--- a/include/sbi_utils/mailbox/rpmi_msgprot.h
+++ b/include/sbi_utils/mailbox/rpmi_msgprot.h
@@ -84,8 +84,8 @@
 #define RPMI_QUEUE_HEADER_SLOTS		2
 
 /** Default timeout values */
-#define RPMI_DEF_TX_TIMEOUT			20
-#define RPMI_DEF_RX_TIMEOUT			20
+#define RPMI_DEF_TX_TIMEOUT			CONFIG_RPMI_MAILBOX_TIMEOUT_MS
+#define RPMI_DEF_RX_TIMEOUT			CONFIG_RPMI_MAILBOX_TIMEOUT_MS
 
 /** RPMI Notification event header constructor */
 #define RPMI_NOTIF_EVENT_HDR(eid, dlen)		((u32)(eid) << 16) | \
diff --git a/lib/utils/mailbox/Kconfig b/lib/utils/mailbox/Kconfig
index 6e7f2cdd..788663fc 100644
--- a/lib/utils/mailbox/Kconfig
+++ b/lib/utils/mailbox/Kconfig
@@ -26,4 +26,13 @@ config FDT_MAILBOX_RPMI_SHMEM
 
 endif
 
+config RPMI_MAILBOX_TIMEOUT_MS
+	int "RPMI message timeout (milliseconds)"
+	depends on MAILBOX
+	default 20
+	help
+	  How long to wait for the platform microcontroller to accept an
+	  RPMI message, and then to respond to it. Increase it for platforms
+	  where the communication can be slow.
+
 endmenu
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
