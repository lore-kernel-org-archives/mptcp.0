Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805520;
	b=vKwfVTx4igrh02MAt9TlPVvnbp8Nkv9KQawTPbivaXQsphtmgEnYELhgTUAvjifm5hI2
	 ad24+2/jkEMgVjpkYVdxJFO2sDAjdYPk9t89/coPAih9GNp1vDXQefPzn4EUs+vclfSA6
	 KXmXCW4UJXrH95DQN3Dm1SuVUxw2BRUssrZ/dfDDtxvVWPH+W7XRTR5BncNwr33/Kp3CQ
	 uVrcFPv0NpGJDwI08eIoWthRDpM4pwjExqeVBnl8JYEzB7FwUcrkDSCwcG+OL1unBPwFo
	 x+Tj2r8dGSVQOcIVKUtjAcjqn6Z+S0vBIdGi0LKnrc900JbjTIRq97pD3BNi1khmlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zoa2GTwA+d48mqFjffFZZuNEnAbDuaAOFXTp/JC+Frk=;
	b=FI5eqzcf6LC3a9oqInnUdphVhgtQuo9PeiA6xy8SERuqVuxLh4IIINn1Ujyjq6dnAKCO
	 aueh9Euj8x67zogrxvUFGTvUh+WOlSSZBjDo4o2zeL330wm5yimnZ6J2ptTTxzzJvvUeU
	 54cDF2MLoFHSC9E/lKlkcNbKaXb5oJRSQ8Mba6K6/41p76dXiyw1vqgN6iutOmzDF8gbo
	 Gnz+ZAxSDxrXypM+00Sm6J6DYPN7aSH/9lSeW+XMsKec/u3GD/epLi6YxyKzPUvWLXfnB
	 LGyjKbs0HFYtAtS66rRgyc80sw1Wc1CuE4TBepPpPHJ543SwnKReoI2p8LulT72sTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFH7mMR2;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9299F606A31F;
	Fri,  1 Jan 2027 12:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9299F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFH7mMR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798805520; x=1830341520;
  h=date:from:to:cc:subject:message-id;
  bh=zoa2GTwA+d48mqFjffFZZuNEnAbDuaAOFXTp/JC+Frk=;
  b=iFH7mMR2KYjeWjVStB6MBmZxl/9wBEBQMCknLkJoPAw3cOQBHx+S20AV
   EiMEHPIGi1JBY2fD/LqdBwnOCnHnoKsB6wxQ3AafmLq0XnNFzFxXYKHc1
   tmVPFN/yNcFdV5vqvv1tVfnf3WxfUYSaYeLslUMi/J0O0OTMEckiFCoU5
   +Pjfxf5tsfPfvnJvd7yJ6A7X1xllyHVHxI/xHvwiX78d2+ILsOHE9O16a
   gM5pKsEYpgpjh5ZPCEm50wIx2K8TxjKNVI0tySTzi3OYFN+CoUq2wPSd+
   H8oclyvSaSS0BZ82UuR4L+viwMByduoMFRGeU5rn056DUk6U3lZgnchBz
   g==;
X-CSE-ConnectionGUID: qpzNoSaCR2SS7arobdkaoA==
X-CSE-MsgGUID: 6u6Y5bPhTfyC8gQyAiNewQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7611452"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7611452"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 04:11:59 -0800
X-CSE-ConnectionGUID: jyTj3U5wTgWL6B0fOaE7kw==
X-CSE-MsgGUID: oiCVW1qGTJGKrh8j7/tOzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21115235"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 01 Jan 2027 04:11:58 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjbUA-000000003Oh-4AEq;
	Fri, 01 Jan 2027 12:11:54 +0000
Date: Fri, 01 Jan 2027 20:10:55 +0800
From: kernel test robot <lkp@intel.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, mptcp@lists.linux.dev,
 matthieu.baerts@tessares.net
Subject: [mptcp:export-net 25/29] .github/ISSUE_TEMPLATE/01-bug.yml:
 warning: ignored by one of the .gitignore files
Message-ID: <20270101200758.uKeW21L8-lkp@intel.com>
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
head:   e1d6ed9ddcf18f05e645c0b15b485f9150957ff2
commit: 742a0b91db7013f331a0f6a0f09ca085ce402e66 [25/29] DO-NOT-MERGE: mptcp: add CI support
config: x86_64-rhel-9.9-kselftests (https://download.01.org/0day-ci/archive/20270101/20270101200758.uKeW21L8-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101200758.uKeW21L8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101200758.uKeW21L8-lkp@intel.com/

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
