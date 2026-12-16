Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401457;
	b=zbYK+I4GBiPu3ZzbveCfbL8m9UgsQMWJBOaZdxPHnxEAbgZMFI0wLhxoRvzokaVi6M+p
	 /FbHgWSpENGcMig1wDsEYRaRcteukq0sfTvVOBGUpdG0L/WJIGUOy7UvURVEE/66eT9/z
	 S3Id2OAq0qvmgfJrvwh2T8nE4Si4uCYnxNFtuXjESnZV/OojSmG1spyCGVLqP7CVaaHsG
	 WF5K9fgsgr3YqHPQpe1I72EM3FSv+FGHlrRujbAdOf/FErRzAo1+nOZ5gs3bSIpije9YI
	 0zvatzPTYq0hhPhMY+jyL64t9cP905Ku7r3Tx3nQm87kCLnaOZGS4o0/4VFFXPRu+Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401457;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=BfuCYHhlyOrH1kwA0ILZ1XX5ACedLfOaUz6LGWhK418=;
	b=u9GJOba3vw/hb2OwcxCl0eoD4um8kyI08asKborb6GvOPS0/LATu8pDbnIJpmeoICOkL
	 8CnnKrSqbufRU4A4bQpaSBFPfVlsdy8/9EVsEiJDNN4+8COeAuH7z5sMAIiekNnxfkZgl
	 2iSEXuGZU/o1xhbRaVP62sDfAArXE6MDRpljkZ2vQ/sYSrcaOWsVWVzqTvtXYOlTKCkpL
	 RxES23Af1gJxMtlA0VRvhU9AHrgwajgkldV/9XRXIOlHJ79biDBAqacKXteHNfEMXKpMG
	 L4nEHuSGi7qTy2yvqBc9YJprdpXqn51rob7P61jpJIItmyezl2bpn6R24pmRS4Sa0gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=r8zvi24+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010022.outbound.protection.outlook.com [52.101.61.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904E1606A31D;
	Wed, 16 Dec 2026 06:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=r8zvi24+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KmveXj3yOMXtPhhdLF/4pglCyO/dFLMSuCK6ypE9supRICabFjTqI3r8RQQylzs0SSnGha0z8Uu87EAuP30VdM0HT2TyFAUsrb8auE75yvJPicbt9opyQPSvp5zCRXUmwr73BcI29xQ6G4M0IVsiy9j+EL7I5eZ3FclNuqev8SDpFy4puFD4sernTNa2w1Sua3zU5TB+6QDcY27K3a/SYwK/9yGOYEP5pbrydawKL6JxRva6xcweUIZsEep2auUvHcViswDtgV+8/GhdhQCWvlVqZpjAJXT37+G6zSXYM1zndqTYyBSbn7UZK+zYut1dKOfCjHVBupdmTlBOXlqrvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BfuCYHhlyOrH1kwA0ILZ1XX5ACedLfOaUz6LGWhK418=;
 b=FNBWTc3dDyLrYhbyLQBZXPnUatnJkW3xuag+OnrLh+Xl4SQxO01Y20zfQ8f2IJfXBIr0AyDOtt5fTVFVHk6zI4xUmryPTN4q2XEkj4fCvlBCXs7hxWyfm6RRFh+NySh6wgtePlv/fMxYqdz2lz137ET0xPf8gEYpLFbx16iYNdnypFdND9d1wx1QDk0qyewpKPs2zEOmg9YgeLTLnx5aI6jzWP820+dKIbFkFyRhw9zqSKnAinNNZGsFVDgL83AfGAvG0k3uA0IMuFAK4WniB0mIQWYwEXUQvf/E6ayd9j/pyjwWxzijB5FBnrkrH8cDESAptjNJ5T62gG0LdHt78g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BfuCYHhlyOrH1kwA0ILZ1XX5ACedLfOaUz6LGWhK418=;
 b=r8zvi24+PVSZJz9sCVVYEcsGAIZ6Vi/aufGV0w7Yh1m5IPOS8rhDeL1OLodDwiEH6x85FjphjTfoZRKOljIJjLWrM7pz0sNpQd5uFhccbiwxg+lSgqRc8ONWcCF9sEymD9mURk1oo4I7IrViq2DO3BqSRhfRamIDNOWEbgf53aPns0n6ty8A/3vmEHtYVhOz13GWqomb5ea/WTZdlrtIBXf5mUf3Cycerld6LbA3EwhZ7P698MCEoZNuGmQ73x44Ikq51wDw+jMzIzAzbw81UqEh1h2Kq3bYRt8cp5XtwbtVEdYBGwhySzP211pg5G8mOk+IE/gjSSNBDe6sMRIO2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CO1PR03MB5668.namprd03.prod.outlook.com (2603:10b6:303:6e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 06:10:52 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:10:52 +0000
Message-ID: <7ead0977-850d-4f45-bcb6-af825eab2edd@altera.com>
Date: Wed, 16 Dec 2026 14:10:46 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] fpga: altera-cvp: Handle truncated bitstream
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
To: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
 Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202082654.91189-1-tze.yee.ng@altera.com>
Content-Language: en-US
In-Reply-To: <20261202082654.91189-1-tze.yee.ng@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR02CA0001.apcprd02.prod.outlook.com
 (2603:1096:4:295::8) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CO1PR03MB5668:EE_
X-MS-Office365-Filtering-Correlation-Id: 80925ceb-d6a4-4331-86bb-08df5b3b564c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|55112099003|10067099003|261022075727099003|260925021911599003|260925021311599003|260925022911599003|261022113327099003|261021121427099003|261021130227099003|261026140227099003|261021135927099003|261022105027099003|261026135527099003|261022115727099003|261026121527099003|261026130827099003|261021123027099003|261021133027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	MBpWahaGB566gg5ypNWQ3uoY5z3xoiopNqPBMbv137vsFETIUulixsrgZicHb4kKF5lAw84Lc7x5z3UUNgA6wNVQt/ENwILP2gwTE8xS2fv0yZVdEnamJu36+JpvO7tGXoRXA2I3Tzr14BkMUXqYOs3mG/Y2TbrzFHOSt/b9rLrX7qRh8khHomXO3WS83OEBm4VS7mnVw0m8BCgVsKnTaZp3Hdvuz7G5iyCWr9eNL8zLOFIhVD3w1G/wQrPZmqyr66OBIZ197E+ITtyWskFoEZ4Q6+6qvo3nnFDyRhIw01veSYO8ZFYSH/peCq5K0ppgcKykk5LKgKsgZvSSApeOuW4gtrENjb8+2/T5jcdouz7a5hxt9w/bXf76Il6PuCna5tCKWGeQg6Yc1cKFPlkr4yPhsQKcUYVGP5341VJZOeht5NkdL2zVXRaXjei33/7hk778Pg66Xb27DN7vC25Y2QoKDjYHVX7QDemwNLljkUBjvL+LgVBmS/FR1m32HWz5a6iuXZ572pO2Wo+dD1snK32Tc2mojsak9CLqJxu3pbK2EsKGCUPJdDqqCkmlELj1/BQ0g8PT8W73QwWqD+bAsXYCx7KnUvjmAi3VOvjNXQg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(55112099003)(10067099003)(261022075727099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022113327099003)(261021121427099003)(261021130227099003)(261026140227099003)(261021135927099003)(261022105027099003)(261026135527099003)(261022115727099003)(261026121527099003)(261026130827099003)(261021123027099003)(261021133027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c0pyREU5aC83a2Mxcnd1K1BuMldQVVZJa3RuN1E1QWpiZWpYWWVlT0xreFk1?=
 =?utf-8?B?RnVOUHVjZmpkTkwvMWxRanNyUGx1cmZCdXo5bmlGRUQ1VUY3YXJ4NjZ2dzhw?=
 =?utf-8?B?M1FaZS9QaDB2Vlh5eTJ3ZVhneGM0UURDRVM0TkVoSnB3RkRlZ24wRUlJT0Nx?=
 =?utf-8?B?OWh6aFZ5NGc1NXU0M3Fuam1jOHFVSkZMRUw1VXJjaDJUV3pSV0hjc3NQRm1V?=
 =?utf-8?B?eVZ4elhsYUJwZkxNM3VUK3J5RTN6MHN2WDZqdmI4ZlA3T0ZMUldkb1Rlb3FC?=
 =?utf-8?B?dWVHOWRiMU9hQmdheUlzS3Q3eHdoMmpsZWVueXlGSmtibndKSlNqV2p1SkRD?=
 =?utf-8?B?bDVFZE9EUlpsYmpzdi96QjFyVXgxeG9ibDBmbFlXSjZFMlZ2NzArbTV1bHBM?=
 =?utf-8?B?dkF1TFhLemp6VTZOMkJxMDY0Vm9hRDJZa21qRHByTDUrVTNrNnhVdXhaNDVx?=
 =?utf-8?B?SFlGTG10YllyZ2IrYWtoRU02Q2JKVU4vSUFnYUlkMVVkTzI0ejNBNTlnQmh5?=
 =?utf-8?B?cVR1dTAxNTB5U0M3ZTJlV3dwYUU0MXgxcGlWWnlhNGxBcUpENHhuMmtXZmhQ?=
 =?utf-8?B?RzFVVUlvOWxWZ3BHdzdRV3JzT01EU25JTkFPenM2R091M04ra1RwYVU1cjNu?=
 =?utf-8?B?cFd4VXl6MnUxcjhVYW1seGJpWS9DQmNXekxCUjJjR205dHR6aFZwc0NuVTdB?=
 =?utf-8?B?UFVDeWVLSUxuUldLU3BpVjJUS3dvUWQwSmVXNHBnM3J1UkY1dzBIZytqVGx6?=
 =?utf-8?B?V0xySjVBL0RIczd1MmNNTjFuYnZ5Ny9pZmRjaFhHNlZaUDBZZFdxT3BIM3JZ?=
 =?utf-8?B?bkJuSHg4WDJTbWJOK3NPTUlnUS9KSWRhSzQreThwODVUcUVMeUNDOEEwbWlh?=
 =?utf-8?B?L0VkOFFPd05vNEFQN0FzMUc3WXMrbnV0UGd3VUNsY00wTUE1eGFhUFFVSXlP?=
 =?utf-8?B?NjZMU3Z0cEcwejJZcFczcTVHRUZMbnJyanMzMGMvUExMRW9NWGFIQ2I2dWNZ?=
 =?utf-8?B?NEEyeWlQUzRQdEhTVEhGNys4VlR5M0pVRkViemdVeHVvL0tNSXVDZ3IyeE1j?=
 =?utf-8?B?alZoZ1lHbndyc253blM3VXcvSEVwTVBMdUc3Z09jN1Y2ZnpnSVZWL0xSeUgy?=
 =?utf-8?B?eU1EdGRoazJGSlpmNkk0b282QnN0NktkYU9mZEJzbTd2Sk1OZG4zVnhQbkRz?=
 =?utf-8?B?TTV5ZnlFcjR3NXNFVFNrVGZ6UXhHV2ZPRDZmakRaN2VTQ29ORU51WFFwN3lr?=
 =?utf-8?B?NHYrZTN5UWxjY1BoTUpTNW5lL2tGcEtxUnlodFYyT045akJIYUdQRnNoUVdL?=
 =?utf-8?B?ZHpoQnF2RHRTWkRaamNDcWkwRzN1Q0FnekNZTFZLbFpadW1oaXhyTFYrSXRz?=
 =?utf-8?B?VEpITFJ6YzExOSt5WHZQMTd2dU5YRGp2WnNxWU1EeEtudmhHdC9kSHJBRlFT?=
 =?utf-8?B?WU9VSk9sUWpBZ0FjdFE1Y3QyQjhkL0xiUzBhb1JXU3BqbGpBcDNmSXhMMWVm?=
 =?utf-8?B?TDNFdEw4eG9RRmxEc2lzNkV3WDduZjJSbTYwOHVXbUw1SUE0OGU1QXJUeHdV?=
 =?utf-8?B?aHN3YU5VRjVBK3hpTFBPVU12Z1k3azJpT0wwLy9xSHJUczNNNEdyUkJuV3Zn?=
 =?utf-8?B?YWFIdXZpYzN6aWhYMUt4aHAwQ3IwR0FzQTcvMkxQeHZyWTJCTXdvOEUxMkRF?=
 =?utf-8?B?UmcrSHgwdUk2cUlVWVBzRk5oVkx2ZjB0cUVhZVhUSEt2L3pDZjRDUnZVQld4?=
 =?utf-8?B?WXBHV2RLb3I2LzhVU2dGZXBLZEhDZWw2SFRpMkVPZjRKdXk0bkpXUUcxMCtm?=
 =?utf-8?B?LzNJbHJmUURVK1JqNG9xWjhHTDJzSkl0Nm9qWWs5d2FteVFHZ2hLcjR1UzZE?=
 =?utf-8?B?MUFNT1NlUlZ6SEkreWk2SmtROC91SXo1S3BTenJhZ3h5clNzaGNVYUhvNEZJ?=
 =?utf-8?B?TlFjcVYyRG9BM0tpY0ZUUkdBZ1kyb3FpQzZiN0c0VkJ1QWY5ZkNRcFRzSXRj?=
 =?utf-8?B?Qm8vaWtiQVZpUXAxbHRldm5DdTBLT1I3VEtVaVBwZU5nSG13bFkvcDRpeTMy?=
 =?utf-8?B?UkhMQkxudEJlb2NHZU13a3NzUDdOaGxKMGxuSzIrR25OQkdwSTVCNXlRSUhI?=
 =?utf-8?B?UEVaZUROc2NMUTFOMFhNUm5UdWlxeDJFRDZ1S09NNTlTRTVPOEtpSTN0Smxk?=
 =?utf-8?B?WndrV2NyNk9VNGZZenRkNUNnWGs0VHIvVS9TeEFzMjJWU1RKTVRhSnFsWVZh?=
 =?utf-8?B?RmYxOFhDN25DV2MrS0FHaVBJM0pIRXdmZkVQR2gxMkluNWhVV2QxVVhBVk93?=
 =?utf-8?B?NmhXcjN5TGh3cFRHWjNadWpaenhwaVNNMGR0SnRTODB1ZTBNYk0ydz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80925ceb-d6a4-4331-86bb-08df5b3b564c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:10:52.2287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qd612AsD1J6HsDGMrhKehzu210iLvvbmxYBZM7BGEyK3khY/btMY+AhPHkge3UuKBqlQodEua+vFIfhcGJVIbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5668

Hi,

Gentle ping on this patch. Any chance for a review when you have time?

Thanks,
Tze Yee

On 2/12/2026 4:26 pm, tze.yee.ng@altera.com wrote:
> From: Tze Yee Ng <tze.yee.ng@altera.com>
> 
> Recovering from a truncated bitstream fails on CvP V2 devices for two
> reasons.
> 
> First, the CvP firmware moves data internally in 4096-byte blocks, one
> block per TX credit, and requires the host to send exactly 4096 bytes
> per block. Sending less leaves the firmware DMA waiting for the rest of
> the block, so configuration stalls. The driver sends the last block
> with only the remaining bytes, so this happens whenever the image size
> is not a multiple of 4096 bytes (e.g. 4096 + 1), which is typical of a
> truncated bitstream. Pad the last block with zero words up to the block
> size in altera_cvp_send_block(). Full blocks are still sent directly
> from the caller's buffer, so no copy is needed. V1 devices use a 4-byte
> block size, which the existing trailing-byte handling already fills, so
> they are not affected.
> 
> Second, write_complete() detects a failed configuration by reading
> CVP_CONFIG_ERROR_LATCHED (bit 5 of the Uncorrectable Internal Error
> Status register). This bit is a sticky RW1CS copy of CVP_CONFIG_ERROR,
> set whenever CVP_CONFIG_ERROR rises in CvP mode. The driver never
> clears it, so after one failed configuration every later attempt is
> reported as failed, even with a good image. On newer devices it is
> also only reported on PCIe port 0, so an error on other ports goes
> unnoticed.
> 
> CVP_CONFIG_ERROR (bit 19 of the CvP Status register) is driven by the
> configuration firmware, which keeps it set until the next configuration
> starts, so it is still valid after teardown. As the latched bit is only
> a sticky copy of it, checking CVP_CONFIG_ERROR covers every error the
> latched bit reports. Use altera_cvp_chk_error(), which already checks
> CVP_CONFIG_ERROR for the optional checks in write(), for the STEP 16
> check as well.
> 
> Co-developed-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
> Signed-off-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
> ---
> Changes in v3:
> - Take authorship, with Nazim as Co-developed-by, as the code changed
>    substantially.
> - Drop send_buf and the per-block memcpy(); zero-pad only the last block
>    in altera_cvp_send_block().
> - Reuse altera_cvp_chk_error() for the STEP 16 check instead of
>    duplicating it.
> - Rewrite the commit log to explain the 4096-byte block requirement and
>    the difference between the two error bits.
> 
> Changes in v2:
> - Rebase from linux-fpga/for-next without code changes.
> 
> v2: https://lore.kernel.org/all/3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com/
> v1: https://lore.kernel.org/all/20260619040811.20038-1-muhammad.nazim.amirul.nazle.asmade@altera.com/
> ---
>   drivers/fpga/altera-cvp.c | 22 +++++++++++++++-------
>   1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/fpga/altera-cvp.c b/drivers/fpga/altera-cvp.c
> index 103446465e0c..42febad9c4e4 100644
> --- a/drivers/fpga/altera-cvp.c
> +++ b/drivers/fpga/altera-cvp.c
> @@ -297,6 +297,7 @@ static int altera_cvp_v2_wait_for_credit(struct fpga_manager *mgr,
>   static int altera_cvp_send_block(struct altera_cvp_conf *conf,
>   				 const u32 *data, size_t len)
>   {
> +	u32 block_words = conf->priv->block_size / sizeof(u32);
>   	u32 words = len / sizeof(u32);
>   	int i, remainder;
>   
> @@ -310,8 +311,16 @@ static int altera_cvp_send_block(struct altera_cvp_conf *conf,
>   
>   		memcpy(&word, data, remainder);
>   		conf->write_data(conf, word);
> +		words++;
>   	}
>   
> +	/*
> +	 * The CvP firmware only consumes whole blocks and stalls waiting
> +	 * for the rest of a short one, so pad the last block with zeros.
> +	 */
> +	for (; words < block_words; words++)
> +		conf->write_data(conf, 0);
> +
>   	return 0;
>   }
>   
> @@ -550,19 +559,18 @@ static int altera_cvp_write_complete(struct fpga_manager *mgr,
>   				     struct fpga_image_info *info)
>   {
>   	struct altera_cvp_conf *conf = mgr->priv;
> -	u32 mask, val;
> +	u32 mask;
>   	int ret;
>   
>   	ret = altera_cvp_recovery(mgr, info);
>   	if (ret)
>   		return ret;
>   
> -	/* STEP 16 - check CVP_CONFIG_ERROR_LATCHED bit */
> -	altera_read_config_dword(conf, VSE_UNCOR_ERR_STATUS, &val);
> -	if (val & VSE_UNCOR_ERR_CVP_CFG_ERR) {
> -		dev_err(&mgr->dev, "detected CVP_CONFIG_ERROR_LATCHED!\n");
> -		return -EPROTO;
> -	}
> +	/* STEP 16 - check CVP_CONFIG_ERROR bit */
> +	ret = altera_cvp_chk_error(mgr, conf->sent_packets *
> +				   conf->priv->block_size);
> +	if (ret)
> +		return ret;
>   
>   	/* STEP 17 - reset CVP_MODE and HIP_CLK_SEL bit */
>   	altera_cvp_disable_cvp_mode(conf);

