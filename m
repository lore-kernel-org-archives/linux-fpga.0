Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200022;
	b=dyNKISVBs2I22Xnmu77xjy4mpeaHsA6oYP3HEeWcffQkBLN0JzAJtDmGbFw7t4IoFckK
	 6o9DDZ+0+YCgjPRpq1tUrBWu7DicuMQozPch3Xg7PkgtXrkMLh2IruPC6hBWCS8GA2z+i
	 cDPW7e2tjnCPRlZiqAkGdZlFaEebe8sBT7AgVw/Dgob9wgCkLXpjdD8vAMAUqPj0HTpyM
	 ZQpgODlb3u/1ckF03YdPTU8v6REe0IJpyldBdsmFQA/LfP/hNlBFDXjoccJtyYzF49w51
	 M8+jkjfbew9REQcn6ifUOA/PcytHxYbamhRqejAni1iEi2owJbPNEoL1ohX9FmZ1QKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200022;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=o5DP6Yr1/PjKpF9N5GedxaJAckft/BA92LYQd1qRJD4=;
	b=TPTxRvZV3YVagHA+As36WGZBnfDxXssApgLHji1Nk2MiCJccjzyZTWXZL1FIu5939X7C
	 JrtZ2fGiN5NXLt0GR2gZgL+F0mB3vdavYzXxF2ITkG4c4/AvKMtZ67GO9kZWmrUMvNA4B
	 Zi1bRR98GbAet4MI7RSvbrBR15Skv7xpG5Lbqhq0k7ggAAqnBxU6jqWYfiAOLSEejHJVq
	 8Tg72T5b1/SJX2f40KGXxk+2SZcxqp+6pgExFxRwqkwz9vK5lao/JYyYL9IO2k+jxzWRX
	 1rXaMRqYZruPZCQ4IE10FswxEdpTqsNSRdE/ZG+kh3hNQxWL8K2YEEw377Gt9jZO07w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=jNgwwp4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B32606A322;
	Wed,  2 Dec 2026 08:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=jNgwwp4Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qs3E4cwMrGvb54VO5Auo+6KYvBl5fzFxe1Ni6uHCNPcZ8ax8fJUit/hOmvpohQ/iyw02sLwRNEvwnAmaslK9SZMpHXsEYGMFbO58cmUFJWY4+mEK2p75bywh7XSSONLGdD4p0IazqNFA93FNoefT5wsnY+826fckSkAqlmPPT6GyF5TRoXOsEPuPhhyoBskcU1g17HC2TQGJNJNJW83iATQIzUKvLnGy+y3+s4RVUNyEJJnArAzmb6jvb+JeKg63J78c+poXnrGNBtj/cF0MQnDZuablRoBG0SDLISExqNsHGGY4JA9ZvInVRMM0n/8o1/ecoNF/1fZ4kq1VP4yswg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o5DP6Yr1/PjKpF9N5GedxaJAckft/BA92LYQd1qRJD4=;
 b=BMKfsO+AKEt1NID7Pi3IJYSExd0H3+7RbiK2M8Gq71AlIiJRbRw1W1mABMJbD/7a1een8GWBNCYDywYftw4McK7e2iFgejfP/AVMl9QzR1A3ONXkJv9P7mRHrvhcaFRtZqAcDJHfa7gcmQEbqbYOc9iVVXPY3iSEO+OVgfGWqBke+D4yBmj9/Gk3sjuUv94zaUgYxnjndKYO7BaIUM6D3EowY/VHga3tu5dWXsGPBxKs+swSToT4xz8f6lezvESwaptKqEH5wr1S6McdZlMQdoEhItwD1sl6uyzugyQAT0SU8dnE/KFS5OT2B07JBj7daiKDD/dsjmzn4qwVj43HXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o5DP6Yr1/PjKpF9N5GedxaJAckft/BA92LYQd1qRJD4=;
 b=jNgwwp4YLo6UU9bD7Q7iTOLDUsD8BAA5xXjibe4gTYfNWoqAt+OkmYJyECczTFTA3mROzdp2QsMsiRPcdNKmNnHdqwuJYG6zP3FPVt0X5RrgGKcUKD9TqcQFjl5ZdY0mIuWB6fruRc9MmhTybNm5JUX4s7fUEAqn9PnqUJRBFRiF6hKn90L/mB3wT39JlGOQ1nySzvyWgcha3dxS39W1/LBqFAaoh6Hh0AChSOisiig1TY19IrPsfFFt0zHAz3Fn+D14JePABVQaESHG3ZF+apC6mahalOYF6T6/ZoxOqSlKSeQ3aH3NiwZ1WpcfvK3a0yTD6QtPffN0ZzS/oK6cgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CH8PR03MB270794.namprd03.prod.outlook.com (2603:10b6:610:32d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:26:58 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:26:58 +0000
From: tze.yee.ng@altera.com
To: Moritz Fischer <mdf@kernel.org>,
	Xu Yilun <yilun.xu@intel.com>,
	Tom Rix <trix@redhat.com>,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] fpga: altera-cvp: Handle truncated bitstream
Date: Wed,  2 Dec 2026 16:26:54 +0800
Message-ID: <20261202082654.91189-1-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR07CA0019.namprd07.prod.outlook.com
 (2603:10b6:a03:414::31) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CH8PR03MB270794:EE_
X-MS-Office365-Filtering-Correlation-Id: 848698d2-8674-444b-2680-08df504e080c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|18002099003|55112099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026135527099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|261026130827099003|261021121427099003|261102123227099003|261021130227099003|261021135927099003|261021133027099003|261022113327099003|261022075727099003|261022115727099003|261022105027099003|261009223027099003|261009221227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	lWvM5bCTTWdVQuO6M7c6i30CEHa/2XfYKmY/ajT9iwjU7nZEEehECniqSrSp6jj0BG5HpdkjhN7EccL2MhGJX90KMsxUo05Sd6tw5NdYiW3BRqiSNYJWEa2Ggy+0+rONl7Q47bJzzE7f+Es0V3Uj+RZXHBRFNqkCl+DY53/LKXRzem6+RM+hwxLilVbUz9aM1DRL8ZcyvAwlQxMZ2XgPNy/qmh74RN+lCk6iiPQRmXEoI7KrxQxJvZsk0WmVtdS4UmLoqXGA3QPDImGhkMcCAJz0YjhR05XUOyGf6eBc3eSRvStvjXtymNPYt18uoVQh2ur3d10uvw0V1kLQ8KdV41kFDpKqj083d0EjyA71t7bV79jwXSuveEK4MxUdYcco9pScITpfar8K/Rzz63ZOUbhKw31oAEgx9epJepW3tYwue+CXidXKaIm92oTXmia120HDIeMUsteH/EuXvkhTe8jkLX8AOo4EoJ8pZdYcjJFQ3XK61b5HjDfHjRfGRM4mR4acV8/IscRhmt7Fp9OzjhIzPi84vjNUkB2T994v9g8pACdqQ/nnh2iiTWuzm3EUerX1CWpDeX/xjcqtzkdVTgART4llmKA2N6ShnYnRmo0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(55112099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026135527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026130827099003)(261021121427099003)(261102123227099003)(261021130227099003)(261021135927099003)(261021133027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261022105027099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xrQ6sluk4uPVk2LDp14qk8uiHoSwOMQ4uqtILMuaCT0pobY5GX6NnF/LSHnP?=
 =?us-ascii?Q?RezRl+EuX0beZ5CNb9qp2WutZib3Zno4eiBhfLO5RFSnh0zz8BLMBT2ogbt5?=
 =?us-ascii?Q?FwqiVaSLTSynzuD2XrCgtZjb/J1LobTitCW/S0P8+rTZ982Uiw+ExH4afmtC?=
 =?us-ascii?Q?XPXNZO0kenMx2dVqYx7Mw6q9dCOmFCU5c5nOM0lOUntPyET15UVsIY7YcNde?=
 =?us-ascii?Q?kt4E3hdG1PcMNmDdC6MxlecpvB6HIb3Q7wv15Dey3R7wKbtF4EXUBWS/f8zI?=
 =?us-ascii?Q?zly3arGhuxM3I+cYrGCXWZMp19tSyng4DD1LlAtjA61h+Z9OmchY2VzqG2Ab?=
 =?us-ascii?Q?8GnK6JFtCKBWbhD5RcGYUvarK7ds5VrZ2tYGLSEIWmc/dAVHl0HOLtc1tq2T?=
 =?us-ascii?Q?u6dKiauGtlu9Zh85aF/pIXgkgjm7iPi4LM/oWqQzYBn9eUm1PApuaeyeleWX?=
 =?us-ascii?Q?hpHAXMW1bMDPkMokjsqpFJekFOYICa78unKfmR2VahBFATBiZ1FwK4CHuKAR?=
 =?us-ascii?Q?kLA0U/xGb9mt/oDW6dDwaSXhpAvw21av6ezM//jGNGJaU6dUSc9fyu5oy4ZD?=
 =?us-ascii?Q?d2WrLT00k+/R7RZDAEVvvif7D5Xn8d65FSKHLU1Z6e6OnFyEqtTu1bW3Qq+v?=
 =?us-ascii?Q?c70ma5tNu0nsmSkNDsosZqsZ39LyZLTmx30sCkvzaDyga3hBObzWzR3iXVSt?=
 =?us-ascii?Q?qJC3VXe0l+AFjkGMnRuZmFr5SL+Uh63HoOoON9AhWeQ1EJ60jNcVqu+rTAxv?=
 =?us-ascii?Q?RoT0neBXYAuOVBMcEcCJpTPyPFzFoSnx3yedUrWTyPVR0f598gjhI9Uf9Gh/?=
 =?us-ascii?Q?Urut8NL5Th0b272yZhEyvq/Er2C5JAUD/FURSnulTjHRDYjZZJUYPmD6qjad?=
 =?us-ascii?Q?pLGMokyF8WxGXPgpI6HXcXny9QAxnJiu8jbUce+MI6JPvkZJROpiPzYYpSnH?=
 =?us-ascii?Q?YV9A0lqQKzyBqClej2smAI6jo47ihPQsuOijgElllLK1xGDQxrdV/qfLD0va?=
 =?us-ascii?Q?V352yeWCibi2tyQADKHeOIV0kTH4D/nxFpS++yv7E1FL+eiLlVSvUGavoTgf?=
 =?us-ascii?Q?dDZ2jzrt+Avv23Qp2lMtEl3/3lMQfSlHS3zB0j5IWl9rzLA4yrK0af2SaMFW?=
 =?us-ascii?Q?zW2Ijf3Lokh4dpBFOUgloFu7tNXHsf9k7uptTvA/Dh24Lyp9uU7Yua8lmo8N?=
 =?us-ascii?Q?UPXu1DG4iPNTsZT8h45TJQyldCsHgUp/OR0lodfei91QkLdOwjzkZuK2oCvZ?=
 =?us-ascii?Q?H3/w8bUVvCaDFmZ3jk2g+0+rc2+++ezt9GEx/EZA8BWV9dVsboqsg46Fgkh1?=
 =?us-ascii?Q?Kj+FmIU+AKuQ/egevfK162CxmdyR4AlNQ+CO9zyAIpZPFNxnDzLZ9lnlup1c?=
 =?us-ascii?Q?KqonPYfuHHBTnKY6xXYb+5TCr3sLVbqno5XOeskLGiW9QDwZkRSLTdZQteVd?=
 =?us-ascii?Q?p+pVoLa/FuQxtRFWCqAWvovVgbLvhj4Ni6pfiXGYwX6x514P1eRXMRGLOpzN?=
 =?us-ascii?Q?ExfX4/8+brCJXMqoHlIse9t/+m9G8JpbLI9EipaOOmAhy54jTT/M/sLkRtAl?=
 =?us-ascii?Q?FChRuE+o7sxxBQiBxtKMueH0lx3ID0naGZaty4WwAHPr1zxB51QeE+QENCsw?=
 =?us-ascii?Q?ubGr/h8I63nLf6rzGTK4ubGdlJT9JAQcPKdRVAPK/belbFIn8qtwhx4svcgX?=
 =?us-ascii?Q?Xh+6kNW/Y2ODyf6yr73nm7MSqs2ue5GKZBB7xI/ZU+5krq/oR4wX6G+vWb1x?=
 =?us-ascii?Q?iWfKNKWiHQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 848698d2-8674-444b-2680-08df504e080c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:26:58.5882
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CzkO8FlMtmSxNvZGjSktpKH6Q8UHNX3jzwfxrXGqxoKN1lNSMKu8xtxr7wdCLae/IfFhyIjS1/R8fmGeoXPnNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR03MB270794

From: Tze Yee Ng <tze.yee.ng@altera.com>

Recovering from a truncated bitstream fails on CvP V2 devices for two
reasons.

First, the CvP firmware moves data internally in 4096-byte blocks, one
block per TX credit, and requires the host to send exactly 4096 bytes
per block. Sending less leaves the firmware DMA waiting for the rest of
the block, so configuration stalls. The driver sends the last block
with only the remaining bytes, so this happens whenever the image size
is not a multiple of 4096 bytes (e.g. 4096 + 1), which is typical of a
truncated bitstream. Pad the last block with zero words up to the block
size in altera_cvp_send_block(). Full blocks are still sent directly
from the caller's buffer, so no copy is needed. V1 devices use a 4-byte
block size, which the existing trailing-byte handling already fills, so
they are not affected.

Second, write_complete() detects a failed configuration by reading
CVP_CONFIG_ERROR_LATCHED (bit 5 of the Uncorrectable Internal Error
Status register). This bit is a sticky RW1CS copy of CVP_CONFIG_ERROR,
set whenever CVP_CONFIG_ERROR rises in CvP mode. The driver never
clears it, so after one failed configuration every later attempt is
reported as failed, even with a good image. On newer devices it is
also only reported on PCIe port 0, so an error on other ports goes
unnoticed.

CVP_CONFIG_ERROR (bit 19 of the CvP Status register) is driven by the
configuration firmware, which keeps it set until the next configuration
starts, so it is still valid after teardown. As the latched bit is only
a sticky copy of it, checking CVP_CONFIG_ERROR covers every error the
latched bit reports. Use altera_cvp_chk_error(), which already checks
CVP_CONFIG_ERROR for the optional checks in write(), for the STEP 16
check as well.

Co-developed-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Signed-off-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- Take authorship, with Nazim as Co-developed-by, as the code changed
  substantially.
- Drop send_buf and the per-block memcpy(); zero-pad only the last block
  in altera_cvp_send_block().
- Reuse altera_cvp_chk_error() for the STEP 16 check instead of
  duplicating it.
- Rewrite the commit log to explain the 4096-byte block requirement and
  the difference between the two error bits.

Changes in v2:
- Rebase from linux-fpga/for-next without code changes.

v2: https://lore.kernel.org/all/3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com/
v1: https://lore.kernel.org/all/20260619040811.20038-1-muhammad.nazim.amirul.nazle.asmade@altera.com/
---
 drivers/fpga/altera-cvp.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/fpga/altera-cvp.c b/drivers/fpga/altera-cvp.c
index 103446465e0c..42febad9c4e4 100644
--- a/drivers/fpga/altera-cvp.c
+++ b/drivers/fpga/altera-cvp.c
@@ -297,6 +297,7 @@ static int altera_cvp_v2_wait_for_credit(struct fpga_manager *mgr,
 static int altera_cvp_send_block(struct altera_cvp_conf *conf,
 				 const u32 *data, size_t len)
 {
+	u32 block_words = conf->priv->block_size / sizeof(u32);
 	u32 words = len / sizeof(u32);
 	int i, remainder;
 
@@ -310,8 +311,16 @@ static int altera_cvp_send_block(struct altera_cvp_conf *conf,
 
 		memcpy(&word, data, remainder);
 		conf->write_data(conf, word);
+		words++;
 	}
 
+	/*
+	 * The CvP firmware only consumes whole blocks and stalls waiting
+	 * for the rest of a short one, so pad the last block with zeros.
+	 */
+	for (; words < block_words; words++)
+		conf->write_data(conf, 0);
+
 	return 0;
 }
 
@@ -550,19 +559,18 @@ static int altera_cvp_write_complete(struct fpga_manager *mgr,
 				     struct fpga_image_info *info)
 {
 	struct altera_cvp_conf *conf = mgr->priv;
-	u32 mask, val;
+	u32 mask;
 	int ret;
 
 	ret = altera_cvp_recovery(mgr, info);
 	if (ret)
 		return ret;
 
-	/* STEP 16 - check CVP_CONFIG_ERROR_LATCHED bit */
-	altera_read_config_dword(conf, VSE_UNCOR_ERR_STATUS, &val);
-	if (val & VSE_UNCOR_ERR_CVP_CFG_ERR) {
-		dev_err(&mgr->dev, "detected CVP_CONFIG_ERROR_LATCHED!\n");
-		return -EPROTO;
-	}
+	/* STEP 16 - check CVP_CONFIG_ERROR bit */
+	ret = altera_cvp_chk_error(mgr, conf->sent_packets *
+				   conf->priv->block_size);
+	if (ret)
+		return ret;
 
 	/* STEP 17 - reset CVP_MODE and HIP_CLK_SEL bit */
 	altera_cvp_disable_cvp_mode(conf);
-- 
2.43.7

