Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667135;
	b=VVNyjzg7WGrZCTHdJI8p1OQ3vMB1Q9kn+taA58nB7IWVI4VE3LxYXnBfqmf89SkzrZ6o
	 H/dhtzYmllwc4+JCCyN498KpwfY/Lc7CBbglZFsHJqe2tPIXiwco5DB0Ifr97PxgDQO5x
	 g6S33qSUVk0QYenvkxZTMVFAt5nwdtggXDPxgiIHI/qy/HxjgfYxb8rVETo/yYYucepDI
	 7Tj4cxkEaT5CjbmFZvQvOWqXeAz/g3riNr5NMViqezsxovlR1dTkKRPRh7bDS4H73DVDH
	 aoJfYO/f4DAW1EiXDtS5rq8Q9CSM25LV1EF7h7dOCaWI+kp5fun1oTB8dEDI1lpu6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667135;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2ICNMRhgEwyky/oekLEGPO4RNLaLyosDcGxMfuLMQI8=;
	b=mfZnFny83qnBU1vXdgwi41pcWXeR7p4cb68eJqgtQqcrbAzhq8WVDdtWEib2FQ2j+oQL
	 plvemzozaWb/xE8MjinHoorb5hEXbSWKYp7o8nAZ4ww/r1fjhHRNJRVCZkbOMZhm2rbwE
	 +zeCT4OOjqcVVx90a7EGFk2tGbap5CoUjMWcn7tQfe2F9GUorBT0SMdm2DG0wvud4rJUX
	 n/JgqLDMCmMuGLcdNmpn78/iOLnMkLexPGQS2ejHCH5cAp1t0M6xQknFE3a+CxRgWMhzg
	 Ce0QEokKO7hVdzsCpn9stfp1OUVEIHypGNM/YGhcBQMgFbyYU1sXzphrkLs4Bx9dp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T3datcZP;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF686606A685;
	Wed, 30 Dec 2026 21:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF686606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T3datcZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798667135; x=1830203135;
  h=date:from:to:cc:subject:message-id;
  bh=2ICNMRhgEwyky/oekLEGPO4RNLaLyosDcGxMfuLMQI8=;
  b=T3datcZP4Hew0klwvCKuCEd2atIQbEFepcOtNNtTCVJF0JUwpFMPYUGK
   R8wkkyqc0spP/4meMixnjRf+MB2ZV8pUF2HUfv3MDitsT+39F3+fpyWXk
   Da68ajeCtKFSqDAjy5Qp+O24mOPE1CTS60nKRA2RokzVC6yns3aDapSXO
   rKdjuHaiIPjxhRTk+pOkp6/BKc54ZIoIwmAbtXXOA0BKrXzWiPTcF3X4p
   kVXJsCCKorUKIyV/5OEoUFENIr+F84YekfiVWnVzppJ5w8wj6zSel1yTT
   gcpiAQV/lEe9rZMaa96nUYnt1K+u6gVRKzTenxICrHENIptNTo1kM8VVa
   A==;
X-CSE-ConnectionGUID: 2M2ayMolS5SPDjwaZ2oCvQ==
X-CSE-MsgGUID: iwrYdRToRrG55BMBOceLUw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7633698"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7633698"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:45:33 -0800
X-CSE-ConnectionGUID: u+6MJrSlSgyf+RRbUmMvRA==
X-CSE-MsgGUID: efaFE40ITBGftJo+zxB5/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20620366"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 13:45:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj1U8-00000000045-3rXl;
	Wed, 30 Dec 2026 21:45:28 +0000
Date: Wed, 30 Dec 2026 22:44:57 +0100
From: kernel test robot <lkp@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, mptcp@lists.linux.dev,
 matthieu.baerts@tessares.net
Subject: [mptcp:export 25/52] .github/ISSUE_TEMPLATE/01-bug.yml:
 warning: ignored by one of the .gitignore files
Message-ID: <20261230224401.sLF8TRHA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/multipath-tcp/mptcp_net-next.git export
head:   c921906c341a05bda61babf63acb4b742d03549a
commit: 7231c34ecb093f2f9291b1198a5c89d603d7d145 [25/52] DO-NOT-MERGE: mptcp: add CI support
config: x86_64-defconfig (https://download.01.org/0day-ci/archive/20261230/20261230224401.sLF8TRHA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230224401.sLF8TRHA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230224401.sLF8TRHA-lkp@intel.com/

All warnings (new ones prefixed by >>):

   .b4-config: warning: ignored by one of the .gitignore files
   .git_markup: warning: ignored by one of the .gitignore files
   .github/FUNDING.yml: warning: ignored by one of the .gitignore files
>> .github/ISSUE_TEMPLATE/01-bug.yml: warning: ignored by one of the .gitignore files
>> .github/ISSUE_TEMPLATE/02-feature.yml: warning: ignored by one of the .gitignore files
>> .github/ISSUE_TEMPLATE/03-question.yml: warning: ignored by one of the .gitignore files
>> .github/dependabot.yml: warning: ignored by one of the .gitignore files
   .github/workflows/build-validation.yml: warning: ignored by one of the .gitignore files
   .github/workflows/checkpatch.yml: warning: ignored by one of the .gitignore files
   .github/workflows/notif.yml: warning: ignored by one of the .gitignore files
   .github/workflows/stable.yml: warning: ignored by one of the .gitignore files
   .github/workflows/tests.yml: warning: ignored by one of the .gitignore files
   .github/workflows/update-tg-tree.yml: warning: ignored by one of the .gitignore files
   Documentation/.renames.txt: warning: ignored by one of the .gitignore files

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
