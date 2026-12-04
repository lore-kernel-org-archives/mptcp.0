Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365383;
	b=mGCpS/imf2699FVpk+0mmmkk2/Evuyw7bMj3XdLjbhH/4LU3NhTniHoQ5JCCV48nNBNL
	 /W6Bv+ZaHr7us3d1dDPzYm3nh08gO9P2MF0yRLujqrHhCwIWOHWuqL7IYLw7qDjnHeq6S
	 /hgpMJDQzBtiy6r2NYLfywuTnwHIu2EUK9fUAunpDPRql9H4HxbdT4JrVuTWwZ4SsEWgZ
	 Ijp145TgByQ3czlGNL6krTJ0wAQA4hV+3/Ep9DYVEjjMYpq++kiWixrSfMoQvihGTmXxC
	 HSWiBDtTJaumQM0pCpXBT8tjIiVGINLaS/Y3LLr6s3Fo/qCqbkfhF8Ml9gQNILzRJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/6wVr7d8PAe3vr07ALmosJw8M4bEV2FG8Cl0n7zDbs8=;
	b=NMC8K87TaUEZ1nZM1mdWVXAwkaJNBSDlomDawlCFJuTCPGBro6HEg0X9iZYthHErPif3
	 YRf9Vig9FxyhTSifc6XvnSw+fRysUSq7jgCZJtrz+lC61lgiYBYKKA+YT+kU/jzd0Z3O7
	 MgUF+TtT81wMkcqzi8fhERG4VxEirhjFnMtcY1KBWVOpLlKYibSB80ACEMooaZ95g3K8y
	 ETD74kb9eWUx+lzK3HtZTgz6DEy0T03bqJyuqk8AxVO4nzqvPvhreZdh984HgWWFhkspx
	 uiSkQKtD7Xv5VQFYT3PJZ+F5sJ9sOp6ipGQhvaceHIn8bH/Pd/8R9dWMD6Wq0x+/D+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+IhEM1p;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A875D606A322;
	Fri,  4 Dec 2026 06:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A875D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+IhEM1p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796365383; x=1827901383;
  h=date:from:to:cc:subject:message-id;
  bh=/6wVr7d8PAe3vr07ALmosJw8M4bEV2FG8Cl0n7zDbs8=;
  b=M+IhEM1pqpAxz6O2XcYtKs5GrdgNJe8wjy2j7wXlo8bmKAcSGTamVquj
   8J4QQIA4eBep4+1pEamKZUzJpg4IJYL9m9i6/KoDMSKalt8mHtJLBKbRI
   u9oa4zwe+ZZrnWoF857wHLX5PCt+WH19CURPURXtQRUMwLH8bDQqOA8SS
   4Vtxr4lKDM2+yy+jPhaLig9ttZ59H4OQj9uY3HCkC4XZc//KObXZL2t1c
   EydU+r6C9gjnU5TdE+8J5wQYWnCtlN7TS9a0UjyfdidxjoPjOQ6V2tcIa
   vyKawOa3CmjA4xGZGW/w3Dw+X8ueo7/WD+iw61xJaWV+ILv+3mzohLx9e
   A==;
X-CSE-ConnectionGUID: 5YTLkUb4QtWwfhZ+GNkJ2g==
X-CSE-MsgGUID: r92WZRtqRwitCt59jkGrTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5319698"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5319698"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:23:02 -0800
X-CSE-ConnectionGUID: fNTpnk5bSTuBtcDPmgWhjw==
X-CSE-MsgGUID: btXkVRtHR6OYbOf91WxITA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13912801"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 03 Dec 2026 22:23:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZMh7-00000001jQc-47Vi;
	Fri, 04 Dec 2026 06:22:57 +0000
Date: Fri, 04 Dec 2026 14:22:18 +0800
From: kernel test robot <lkp@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, mptcp@lists.linux.dev,
 matthieu.baerts@tessares.net
Subject: [mptcp:export 48/81] .github/FUNDING.yml: warning: ignored
 by one of the .gitignore files
Message-ID: <20261204141332.dWN8BFwl-lkp@intel.com>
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
head:   033ea9dd8c2a762003e9d2141b22b06553cc137a
commit: 521ab8b72d59e9e7dffec30d89157d5a72ef6f83 [48/81] DO-NOT-MERGE: mptcp: add CI support
config: i386-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204141332.dWN8BFwl-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204141332.dWN8BFwl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204141332.dWN8BFwl-lkp@intel.com/

All warnings (new ones prefixed by >>):

   .b4-config: warning: ignored by one of the .gitignore files
   .git_markup: warning: ignored by one of the .gitignore files
>> .github/FUNDING.yml: warning: ignored by one of the .gitignore files
   .github/ISSUE_TEMPLATE/01-bug.yml: warning: ignored by one of the .gitignore files
   .github/ISSUE_TEMPLATE/02-feature.yml: warning: ignored by one of the .gitignore files
   .github/ISSUE_TEMPLATE/03-question.yml: warning: ignored by one of the .gitignore files
   .github/dependabot.yml: warning: ignored by one of the .gitignore files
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
