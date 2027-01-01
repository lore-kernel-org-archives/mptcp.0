Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784079;
	b=EYHSZI9kDy1XpxlZ+r6J3REV9oSB0eeeGRsliGM4XbJNsDZ59S/wzFz24ahtRJeSOCix
	 NUqFtwf1Qe+lhah8gdvI2pHgv9nrSsmGTvh6zhH0COPScfBiJd6gY3JddmS8Rf9HwPkF2
	 jzwY7Zk6WdQx6Ttcg3BW3EuHLArm+2GLgNf8Msi7MbIU+Cf5r7WcccZu+LU+jjG7WvSKT
	 c0+8+kU9+fNkGPzcUeX3/FV7485FS+chqxpq5ZqzIc6/6f1y1hPzAmbPmN6GGNIpoIZPj
	 fvorhxc72/jJ7GtcX18BTNEkMhsfONqMNonptg1PCwBNLnGJgk50lNi7UiqpY4Ts1lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ab6nTWYQDhTSkxRPKteHYw+k+4zvpDQo5oUo+idJpTo=;
	b=s8oyMtVdPSKBglOzMxaOOCxKxbamNptTUNTUqD2EZGBS1VYdiWIoejFn7gUGq6TddnKD
	 fx1avueWBB08tndPttnbU0RZTJXqXY48PNanslwM5kNutuGYKgoivPNN5OWrD8SrHpDKN
	 tJSBTnN/MK1E6YT/EHHVrwk5mpSZ/cvsIxM4eH6BBA0IPu2uU9Am8oT5E/tuFur2qrOHa
	 CTETvMtikVAm4kQPYdFmwX594z6rx3h8cbPPB4yPf+bLfOx3ENjA9TXT5hc3e+ndZv2GF
	 Jlbt2FDUU/d/uEcCobEHHbZOWGF1/A+5iBN5MEHGZeZb5x81xf5hplOvrXkOmum2ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Muqj+W/9";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868BA606A683;
	Fri,  1 Jan 2027 06:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868BA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Muqj+W/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798784079; x=1830320079;
  h=date:from:to:cc:subject:message-id;
  bh=CMiBnwbRXhHaDzD5QsFK8PPHoiqpAeH06Z9UzW1IsSM=;
  b=Muqj+W/9RZ8Ye11OXJk6SKkq3CkJtq88kXWhedrzH8jjgAu0CS9i9gpE
   v8vH9pJKcypJ8PMjHpeWyBxdeRcSm//+FkNUPlnXlwTd74XFSwCeC7pYs
   VwCusXMZ+OCkrYRudU6dC+v+OlXqFrjqvvbBNoTRU1N6bsX3CkupNZiwb
   /HwAACAX5y2DYAzenSGJl/HXVLH0HUJFwCcqZgl/Ig9GjKX4qwkYkGfT1
   26tBnsZysjJyOe26hRBXWB2PQLqK7RlYnwExVjSoux7ICMcreUcinSHtf
   fWF0scyCBJLB5Yp1yktwVlEYuut5N78W6yor/RNNdrgHX5UGnQik8B2R5
   g==;
X-CSE-ConnectionGUID: jyqevM5QT1GCAp0CRSct+Q==
X-CSE-MsgGUID: 9f2vcrlfTQ2CdZVReILZdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2414855"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="2414855"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 22:14:38 -0800
X-CSE-ConnectionGUID: R783Jl2XQF+AHtuqoCa+Cw==
X-CSE-MsgGUID: 09R2YrgqSwm9OLseVwXq8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17704355"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 31 Dec 2026 22:14:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVuL-000000000pT-2czh;
	Fri, 01 Jan 2027 06:14:33 +0000
Date: Fri, 01 Jan 2027 07:13:50 +0100
From: kernel test robot <lkp@intel.com>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 mptcp@lists.linux.dev, matthieu.baerts@tessares.net,
 Jakub Kicinski <kuba@kernel.org>, Mat Martineau <martineau@kernel.org>
Subject: net/mptcp/pm.c:235:1-20: mptcp_pm_addr_send_ack_avoid_list()
 asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or
 __must_hold_shared(&msk->pm.lock)
Message-ID: <20270101070437.M7ncKQlv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: fb8d0bccb221080630efcd9660c9f9349e53cc9e mptcp: pm: avoid sending RM_ADDR over same subflow
date:   10 months ago
config: m68k-randconfig-r2111-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101070437.M7ncKQlv-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb8d0bccb221 ("mptcp: pm: avoid sending RM_ADDR over same subflow")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101070437.M7ncKQlv-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   net/mptcp/pm.c:141:1-20: mptcp_lookup_anno_list_by_saddr() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
>> net/mptcp/pm.c:235:1-20: mptcp_pm_addr_send_ack_avoid_list() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
   net/mptcp/pm.c:411:1-20: mptcp_pm_alloc_anno_list() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype
   net/mptcp/pm.c:469:1-20: mptcp_pm_announce_addr() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype

vim +235 net/mptcp/pm.c

fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  227) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  228) static void
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  229) mptcp_pm_addr_send_ack_avoid_list(struct mptcp_sock *msk,
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  230) 				  const struct mptcp_rm_list *rm_list)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  231) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  232) 	struct mptcp_subflow_context *subflow, *stale = NULL, *same_id = NULL;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  233) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  234) 	msk_owned_by_me(msk);
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07 @235) 	lockdep_assert_held(&msk->pm.lock);
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  236) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  237) 	if (!mptcp_pm_should_add_signal(msk) &&
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  238) 	    !mptcp_pm_should_rm_signal(msk))
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  239) 		return;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  240) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  241) 	mptcp_for_each_subflow(msk, subflow) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  242) 		if (!__mptcp_subflow_active(subflow))
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  243) 			continue;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  244) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  245) 		if (unlikely(subflow->stale)) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  246) 			if (!stale)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  247) 				stale = subflow;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  248) 		} else if (unlikely(rm_list &&
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  249) 				    subflow_in_rm_list(subflow, rm_list))) {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  250) 			if (!same_id)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  251) 				same_id = subflow;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  252) 		} else {
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  253) 			goto send_ack;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  254) 		}
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  255) 	}
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  256) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  257) 	if (same_id)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  258) 		subflow = same_id;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  259) 	else if (stale)
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  260) 		subflow = stale;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  261) 	else
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  262) 		return;
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  263) 
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  264) send_ack:
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  265) 	mptcp_pm_send_ack(msk, subflow, false, false);
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  266) }
fb8d0bccb221080 Matthieu Baerts (NGI0  2026-03-03  267) 

:::::: The code at line 235 was first introduced by commit
:::::: e4c28e3d5c09097b5ca7bc5690e01f48adb33811 mptcp: pm: move generic PM helpers to pm.c

:::::: TO: Matthieu Baerts (NGI0) <matttbe@kernel.org>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
