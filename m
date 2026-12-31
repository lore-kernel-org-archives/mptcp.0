Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720292;
	b=k37wK21kYFhob8Twwh4iwNH1caQBnEgMOsqZYHhH9H3kbE0bSwE9a0APy9txThtHx6Lj
	 VIAUL8FEqPYt9Wjb1ovBHz1sL2zICYArRcNEUIz23ajxKrCjhDV6uJCv01P+b4mEbifPM
	 VxMhVwhgivIO9Ry1FWFT6sepeQ5RzWLK7ngJVreGqC8TdhwDgaGwmv1YJY1pFYTBsXSPf
	 ow90sEY4Zb2bhYZYTsNywC6mGhY+hQ5W3Kg+wBP+c3Dc1+r2ygCoG4zTfzEWkUFo+Szic
	 sCGj2OC8WJ724zOVszkUcwkqqaL3+7vIdFM/L6I/8PJYvAZsZoGTsNFN2GAmITwpmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=E3aCBkbyy9oSF9IkwTjVx9/LHsptj2tRroN2KHddiIA=;
	b=KPHc8826GwFKLah3LeYsDL+eILMe5Tx8jKk6QHAPGcINQz8jNdRmLyskIqDQQKMmFOGr
	 /8eLFusGKo8jtc4JRWPwgleWwDZeRfAceGAFdYPNE2CeCYJoW92tz5iVuJwBnICbwUdsG
	 Le+zCLKBgeh8Q3Jn120+PEngxGeIwOyC79VY08j9aAD9KqeWVTMIZKfo8Hc/z90ug41hH
	 aoFojqMRkbsQqBv8sfVhabErTiRbd4QP/tR+BG+20BHpontbf68r9hpNazGwzC0CwPHkc
	 MuuOuZP4hMAuhShii2Igd/GEpmELDj3+Pu8Yy7U7puOZajCM3ohexcIkyqRGwBfWvkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2KKleLJ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC800606A31F;
	Thu, 31 Dec 2026 12:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC800606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2KKleLJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798720293; x=1830256293;
  h=date:from:to:cc:subject:message-id;
  bh=E3aCBkbyy9oSF9IkwTjVx9/LHsptj2tRroN2KHddiIA=;
  b=D2KKleLJoJPkqhBuhlYycgKqqaou2QicJ8s7SgOAe8c8QlASu9TX3LCV
   OTVgrmlP4t3toO8Nfj3GgRQ/uzHMvi8v8YmENdBbkZC9EodmX9fsKZTt0
   ZLe7oS3O8OnOrmtpvV/UhaosrZKKht6fSRYrYGSKa4h83XGqcnytD+dC5
   DLLhLF8KX+qEpyaDLj21FKwBvpBLcyusDO6c+lcHccPEvhI+kHBPqnAUh
   JR2dzZ+eLYRcC7Zy2RJLC9M/kTVhS71h3kXvhxdu1mGJtazmbqTAHGHBA
   wpR0u7RnIn346QmA/RokMEjX8KUvVKbp6AWsYvy3kRNlc5L8usKtYf6Xr
   A==;
X-CSE-ConnectionGUID: jO/xVMcpSUahPd1Ak6+f7w==
X-CSE-MsgGUID: Yfv/Im4LRNucei7qpNzCDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7527599"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7527599"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 04:31:32 -0800
X-CSE-ConnectionGUID: Zx9lL3sORL+srIqyDj5TZQ==
X-CSE-MsgGUID: XwjN5OklQhmksaD+CNm81w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20639531"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 31 Dec 2026 04:31:31 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjFJY-000000001n1-10pZ;
	Thu, 31 Dec 2026 12:31:28 +0000
Date: Thu, 31 Dec 2026 20:30:28 +0800
From: kernel test robot <lkp@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, mptcp@lists.linux.dev
Subject: [mptcp:export-net 1/29] .b4-config: warning: ignored by one
 of the .gitignore files
Message-ID: <20261231202504.H8vLgp0A-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/multipath-tcp/mptcp_net-next.git export-net
head:   843d4face553e9bf3a41885e7ff65e4dbb30b1b7
commit: 4a2de174d293c508277c57b156c8fd4d1ed001cd [1/29] DO-NOT-MERGE: git markup: net
config: x86_64-rhel-9.9-kselftests (https://download.01.org/0day-ci/archive/20261231/20261231202504.H8vLgp0A-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231202504.H8vLgp0A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231202504.H8vLgp0A-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> .b4-config: warning: ignored by one of the .gitignore files
   .git_markup: warning: ignored by one of the .gitignore files
   Documentation/.renames.txt: warning: ignored by one of the .gitignore files

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
