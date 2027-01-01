Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787799;
	b=GZEuWD4NBc/+k1EMQ3x1OiqBv6y81LR6QuFX1ETdaOkPkki3oPPgUJVHLyLfxgDaQbtE
	 wETwXST6w9wZTS2sHp1epOtfXiQd0YaEWJ4x5uG0evpQdaZk9ltR2NBNT1F9SHPT//tTT
	 neEZFrSkTvCaNNJHaHW+bA6awK7cTbb1Y4+T6QAo/4F1X0s/oTm0oWKGV6YKBDMZ2jzxs
	 S9IW+IF4MJ7/uCfwrrleCUq2m5Qp3ez0CDBOy+nDuMMNQZg8qyE16Fu4M1NLPshZOJ+wb
	 6H17s5+jZkdaFWF87A/YCdJuT8jTEEx46Pf9JtffTRrRwipDjq27hugEevoVEC2TlYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=40Vo/L98/37TykMz0sNEtQD7Ri4qDxfGI0BXK5IIquM=;
	b=cNFc9rtCY43hhn+n7VyuzYg6ad/y6qxIjGVjn19ObiXa0yK1KlCrq1s05/ljT/mF93YL
	 bH6kppeY9KY0VvzJmZsjgqlRENAl4W9DusXxgX7KfAwPn9AzkV+6helCeN7u+icGxvDA3
	 XsdUD0Zf3/cuzmXo/AeoLqqtCMHFNJ6IoLgLwdLSWO6X0CoYbd6YB/X45D9ghl+pDplNN
	 VBYEpNfUE848WZdKQUwHDCt97ZS0k3wkEMxNV0LKXIKm/3u7a9JtYGuQ7H/Z0khfifbi9
	 RfGbQpLvhcUhqnaZNL/8846s9P4QZFV4E7JgiYkLhkXErgt/PmQIlWHPsu2BSkvhL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=haCxYTVb;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1413606A685;
	Fri,  1 Jan 2027 07:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1413606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=haCxYTVb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798787799; x=1830323799;
  h=date:from:to:cc:subject:message-id;
  bh=sR+w05GL2R871EAPW/+PTnAuAvVB/6e49oTKCBYu0AQ=;
  b=haCxYTVbYSos7gDv8QYQe+r92xXTLhdn9GE7afv8iRnmdaVPJR/jBAX1
   kT4siMxnKVdsI59o8U9F5X5cH/5PAJoak8UE8mdOXEhUgjFx+x+dzq2Nv
   ItE28e/Argt0p9O1NiuJ15Mn7USrRE+ri63O2OnedDb7degcrlLvSqrpC
   jomnBMx4Ku/ueDzJxxiA6Maaoq6nJlooJ0MVrqFkaIeVnKMaotYB3/cSN
   nqtRBptKLaEFVEJmED20QeR0YyZRbJMqCbOhITggvN16pApe1YawDlD0R
   /W7DeV02Ca+IIdlARUHdzKX7L+SeAdwDNeuZOZKrrqMgaD1Ah/06XcTYc
   g==;
X-CSE-ConnectionGUID: zzw+OMxPTpq4fiQdjaIQ0w==
X-CSE-MsgGUID: 98liohsMTH6aRYZamBlLqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2416434"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="2416434"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:16:39 -0800
X-CSE-ConnectionGUID: V4j7pAW0QuKl3qM06idULQ==
X-CSE-MsgGUID: rT3tb2g7QJGwaij8Z/CBAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22989337"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 23:16:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjWsM-000000000qL-1bb5;
	Fri, 01 Jan 2027 07:16:34 +0000
Date: Fri, 01 Jan 2027 08:16:19 +0100
From: kernel test robot <lkp@intel.com>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 mptcp@lists.linux.dev, matthieu.baerts@tessares.net,
 Jakub Kicinski <kuba@kernel.org>, Mat Martineau <martineau@kernel.org>
Subject: net/mptcp/pm.c:142:1-20: mptcp_pm_announced_lookup() asserts
 &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or
 __must_hold_shared(&msk->pm.lock)
Message-ID: <20270101080816.d0RibnB2-lkp@intel.com>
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
commit: 7d4dacc8ccca8e40fcb5f2ece9ea3e502da1bd3f mptcp: pm: uniform announced addresses helpers
date:   7 months ago
config: m68k-randconfig-r2111-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101080816.d0RibnB2-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7d4dacc8ccca ("mptcp: pm: uniform announced addresses helpers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101080816.d0RibnB2-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/mptcp/pm.c:142:1-20: mptcp_pm_announced_lookup() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
   net/mptcp/pm.c:236:1-20: mptcp_pm_addr_send_ack_avoid_list() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock)
>> net/mptcp/pm.c:441:1-20: mptcp_pm_announced_alloc() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype
   net/mptcp/pm.c:500:1-20: mptcp_pm_announce_addr() asserts &msk->pm.lock is held but lacks __must_hold(&msk->pm.lock) or __must_hold_shared(&msk->pm.lock); check prototype

vim +142 net/mptcp/pm.c

e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  135) 
350d76dd6e79468 Matthieu Baerts (NGI0  2026-06-05  136) static struct mptcp_pm_add_addr *
7d4dacc8ccca8e4 Matthieu Baerts (NGI0  2026-06-05  137) mptcp_pm_announced_lookup(const struct mptcp_sock *msk,
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  138) 			  const struct mptcp_addr_info *addr)
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  139) {
350d76dd6e79468 Matthieu Baerts (NGI0  2026-06-05  140) 	struct mptcp_pm_add_addr *entry;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  141) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07 @142) 	lockdep_assert_held(&msk->pm.lock);
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  143) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  144) 	list_for_each_entry(entry, &msk->pm.anno_list, list) {
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  145) 		if (mptcp_addresses_equal(&entry->addr, addr, true))
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  146) 			return entry;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  147) 	}
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  148) 
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  149) 	return NULL;
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  150) }
e4c28e3d5c09097 Matthieu Baerts (NGI0  2025-03-07  151) 

:::::: The code at line 142 was first introduced by commit
:::::: e4c28e3d5c09097b5ca7bc5690e01f48adb33811 mptcp: pm: move generic PM helpers to pm.c

:::::: TO: Matthieu Baerts (NGI0) <matttbe@kernel.org>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
