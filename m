Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022607;
	b=cGDuvBJctKDE1uocAcp0kHYsDKjX54mgShlpL68zuXFxBYc7DP2Mo0qRbhAgtvRGKzPd
	 8gmUWLeQikwnRZW0T/9b5okG2Xip0YPbQsOKCqmCUxf1oB0uIXKRqEfjTNrHyRfbHj9QU
	 /XxL0+ktCJNU3qntCuK2yVUhESwzUpzZIlGGKkHaRKIwJW4Ww8ivEtckeUJN7pjb5jIbC
	 fWIUnTsBuN9S32UgpMwCptpZ7m6puA9dik36mJLFsUMFZWubqPp8HZCMl3X6xzeps1BSt
	 ccooU18S2m7/9gDQ+oXgkbH9P9ChojUfGa8MxTeC32lDsbop7luw4+3VGLP7NepV32A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022607;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cFkOvzeVVqoptug0QtQHYjPIe0JjRdlDMziexjJTeCw=;
	b=ojFzM3I3PpQTo79QV/qK6mmTwXFKsh8B9aAw5IXTFK6g7kEf/9DrmcDe7cbJ/adCgzx8
	 CT+7SJQb7dzmkgIBAmTWTfPz0JWWMRB5Fxh+zGNMRdzXJMGsCLvA7VV+yVO43n12yq2kw
	 wGTFX4htUmE2jELqvP0hN+kHlnVFzfv3nCL3FXrQWHRiqS+ZBJEqke3pABGYV63ah+Kbo
	 fYZKBMn2gFTRO+0veeop8PHcqMH1jJ/f1BwtkcitD3aLXLF8Gy8nb+e+lTONLY1tW+5sx
	 LyTLEV21b2R8ML403OIZ2kDpD5Qf0ui7VRmUSfpFF/fCUNHFsywwNewuD/tkheLp/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDkjx+YN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14900606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDkjx+YN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBB6A1F01562;
	Fri, 11 Dec 2026 20:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022606;
	bh=cFkOvzeVVqoptug0QtQHYjPIe0JjRdlDMziexjJTeCw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZDkjx+YNslSQmMV6SqOLKHpShCs21gbFrScSwzeMhkbvRoVcWYvjI+vT6kVWYhqoo
	 kOFeOp/JiBvythy4Oz55uidwlM9PtgKhr7EBDUMyqJ+/hZBcTL4d73tlFQ5njxv/4Z
	 TJ5pOdSev6QFppbS97t/BJuXP0CuuHLPvTM+pwvwCnSD5UEkfZiP/ZDncMUWDEMVGD
	 mG+YZknPQboE8C3jGzn5M0gCcSrfDdizBLCtQhC12dXoVQLXGOb4DZ8vxSwM1jvhpa
	 lwvkBWQqRig94z38f/y980gPsDa5zOvAL1r7W60u3UipjQFEDzQ/UOxy1BX8J45WO5
	 hGryesCJa4CJw==
Subject: Re: [PATCH mptcp-next v16 02/12] mptcp: remove redundant orig_offset
 in carve_data_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:46 +0000
Message-ID: <179702260630.3145.11267008968984691193@kernel.org>
In-Reply-To: <cff35a36f00f7d334ed0be4a15cf8030c9bdf89f.1796884991.git.tanggeliang@kylinos.cn>
References: <cff35a36f00f7d334ed0be4a15cf8030c9bdf89f.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The From:/Signed-off-by: addresses don't match in commit "mptcp:
  remove redundant orig_offset in carve_data_frag".

--

mptcp: remove redundant orig_offset in carve_data_frag

This commit removes the orig_offset parameter from mptcp_carve_data_frag()
in net/mptcp/protocol.c. The function now reads pfrag->offset itself, and
the caller in mptcp_sendmsg() is updated to match.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the sign-off address don't
match. The author is:

  Author: Geliang Tang <geliang@kernel.org>

The only trailer is:

  Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

Documentation/process/submitting-patches.rst asks for the From: address
to match one of the Signed-off-by: addresses. checkpatch.pl reports this
as FROM_SIGN_OFF_MISMATCH.

Could the author be changed to the kylinos.cn address, or a Signed-off-by
for geliang@kernel.org be added?

The code change itself looks equivalent to the old code.
mptcp_carve_data_frag() reads pfrag->offset into orig_offset before doing
anything else, so it gets the same value mptcp_sendmsg() used to pass in.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
