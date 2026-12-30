Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664013;
	b=dpLqn4pyHicunzJcnAE9zQHT1eqWu2K5aL6C8dw8UD9P8zoJ6c7iZV0/1TXQY1pTjE6/
	 3rHu/N+wTD9eHr5AdyMJEGNr0YL7uyLi3w8WZ3HCPa2xzOiTd/xZQbjWx81fGpaUMYLKA
	 sMUDkVCNaciuI21oH7aBTfdtRxdL3HOCdZI2roB3fwohT7QA98wLiw69D06ZFW7Lf+6+c
	 gg+cqtKrfr8Yw09aZiiFgT8RZEqFL9xap/EoqZKO/rSfND/XIAsl4sjepdi0avyHCrOhn
	 nCN+5fGm2kZgjYbi2GxMIaG0ph02ZGtehfmzlv1Z5CNV3HyrJXDw3B0QkL90rWm4Wug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664013;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w+WcK4a/X2bx3e88FaGs6cQ2d9qcbDzd0AwabGs9bQU=;
	b=qoxMXxhF3iFjHu3yqSJ0n2BwQiCtUOsIN0W5bjbXgeLjLpmrN/ITrDO5lEeGYvI02ynp
	 WS9JyoADBAK+77y16xj3r1IDmhww9fBeYNYDfYwDoZs6zCaXA5VzmfBU710F98AUFjSAe
	 wuDfUUBE6anVErwG/p+15NXj60ATASZBDc0miUuO5Rxc0RoZVvpuymg4w0YN/uSCj3BOy
	 tqPO9j6ouJmJfMfcZ9OEHdF5MbYbE22rrY17wtb2UY+9K/sIKO5XulH00bXYPdokOttcG
	 ZurrXEpkmiGa1nglhCpwDtltnI+hs7MkcX/vdZ6jZPOcIWiXrMMdpXCcygKvOIiFcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNv7LyXo;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2D8606A31F;
	Wed, 30 Dec 2026 20:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNv7LyXo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798664012; x=1830200012;
  h=date:from:to:cc:subject:message-id;
  bh=w+WcK4a/X2bx3e88FaGs6cQ2d9qcbDzd0AwabGs9bQU=;
  b=gNv7LyXoBh/G29iiDNJQnJ7Ss+2vPA5gOq5k5P8J+vseTRXNHLwxflT5
   PkojCtN1xCQ2CWXzEZSmxS3c3m67wXwmwKXZ0i5s7oRp+A1wg8GV8sZQD
   K6Cottq3Go6PC6XBi0fMzvMYNWk33cWwFaAKmt5qmMt7oAYaHSajFVhQd
   FA/OXi6xLhyWkQRSNQdE8Mb7CHI/lTROVpzT0Mu4Urmjt87reRln7vrSG
   zJZGMvd2iBkRudNzRc/+gjg2B99t4KqR8IjYeAcCqzBMQ/EaWKeWyxzNx
   y3mxCz59lEc+w1DOX7eIhH2ZmSNXNppViVcMqBFyiA8q2G3JFPWSoymDK
   A==;
X-CSE-ConnectionGUID: JCEl4jDCSKiYVBGB7lg07w==
X-CSE-MsgGUID: P/4xH2lqQqmBla9QcuNLOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463909"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463909"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:53:31 -0800
X-CSE-ConnectionGUID: y9Az+aVfTBCLZhv4+LOLoA==
X-CSE-MsgGUID: iB8GbN/nQpaEdltvL5ImPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20425595"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 30 Dec 2026 12:53:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj0fo-00000000039-0PHs;
	Wed, 30 Dec 2026 20:53:28 +0000
Date: Wed, 30 Dec 2026 21:53:13 +0100
From: kernel test robot <lkp@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, mptcp@lists.linux.dev
Subject: [mptcp:export 1/52] .b4-config: warning: ignored by one of
 the .gitignore files
Message-ID: <20261230214920.OhtBHynS-lkp@intel.com>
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
commit: 09cd36832e6663e192c48cb3d677489c4466736f [1/52] DO-NOT-MERGE: git markup: net
config: arc-defconfig (https://download.01.org/0day-ci/archive/20261230/20261230214920.OhtBHynS-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230214920.OhtBHynS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230214920.OhtBHynS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> .b4-config: warning: ignored by one of the .gitignore files
   .git_markup: warning: ignored by one of the .gitignore files
   Documentation/.renames.txt: warning: ignored by one of the .gitignore files

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
