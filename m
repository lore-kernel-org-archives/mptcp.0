Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953628;
	b=QhUHGLZrqzgErLkYinv6tWopLPWnxwUXb85FhtL83jECbdp/U8M7WqgteUG/uKT67r1P
	 mulCf59aVurm51JKt8Ldss8680NcROHgQoUeNty7VqOph4fW5ndqbyhxGv97gjmzoM8U0
	 RcSp1ZKaHcZeYZ77W75ajjDZW+snO2ptNTZSxSlh0wRSCsfWEotPUqCbQiqix9WUuUsHD
	 5QMzDAzeGNk1rk3m04q8yYDetQqFYol15xyGpFPOk4lr/5Qk3Xfl8C9Tcg+rV07mCcJ3m
	 eFb+TJ/yzBxvZKgm1qx+jXhG/uKvFkLWHxZOsvHy06gyylW6V8c0YvwPdoFh9Dte1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953628;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iOq4O3RsUXLglCrB0MA9+NoHZ8oHZ1AYFDUQUf8nEkg=;
	b=VYQGvtlJe+a9g+q1yBRiVqNTgHClmfG3p0zUxLj59emKTgbKpJc9Mh+ZqJwYJ36c9k9F
	 BQOUne/4QOfbAj4qvLkXJMu7RjoETDu9vo8WZmOAbp4UvgDLNWhQprqBISRIqXwuPW+0D
	 blEPllqDMA1XCnKVGJngHtVSnUOH0Zp8eygjkCqDd5yqUF6pPyPBvGBIQH4yM41ZyLn2u
	 QhgQx/uf1xWHj4ZpojpAA2Tp72vaTOPuAo8rctg3gJAYk+kvcEBs44GLIWTsZA+62uOCU
	 i1b3COBX+IurOYHvlsYSAqluo2gOG1ogxMr/nAtKBOS1E6SnOVr/7JrOUgPWc0Ue/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElOOx6nm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABB4606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElOOx6nm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B80D1F000DC;
	Tue, 22 Dec 2026 15:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953628;
	bh=iOq4O3RsUXLglCrB0MA9+NoHZ8oHZ1AYFDUQUf8nEkg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ElOOx6nmiNiQ/xNcWa/VqayibElPlMXLS+NhqdZKTVhWO4uZ7sC8DCYPLRoDUww5c
	 n/E3AzvLMM9D+JUxswkyl2gvNaa3kC2d5xoVq16A/zO9oZstylKkcNXAAJMLxZEBWF
	 hhMDmhGR21a6MTe4tXj6aBjMP6b9FG+TIHCVqbAe6BQQLQUoHzjxAyYprLdqa19WF2
	 5mfQ0o0Re7mY4cwOBW5yrv1l2P35FXxWS6mdZOUJpFBbtpasvWfbe8L8G+g6092t2N
	 zQ54pJmdk3CO76bxlJ4BP3vTel4D1fzD8EeiCaO1lCksHUuUDW1tcfGV0c/bXfXU5R
	 kRrlNd+gZxFzQ==
Subject: Re: [PATCH mptcp-next v18 2/7] mptcp: remove redundant orig_offset in
 carve_data_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:47 +0000
Message-ID: <179795362778.3131.16337626737286961837@kernel.org>
In-Reply-To: <5a5e20c280d2fc229c05c04cfd37c29d4b1bc5e6.1797818330.git.tanggeliang@kylinos.cn>
References: <5a5e20c280d2fc229c05c04cfd37c29d4b1bc5e6.1797818330.git.tanggeliang@kylinos.cn>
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

- [Low] The commit author and the sign-off use different email addresses.

--

mptcp: remove redundant orig_offset in carve_data_frag

This commit removes the orig_offset parameter from mptcp_carve_data_frag()
in net/mptcp/protocol.c. The function now reads pfrag->offset itself, and
the caller in mptcp_sendmsg() is updated to match.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author and sign-off email addresses don't
match. The commit author is:

  Author: Geliang Tang <geliang@kernel.org>

The only trailer is:

  Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

No Signed-off-by uses the author's address, so checkpatch.pl will report
"From:/Signed-off-by: email address mismatch".

Could the patch From: be changed to the kylinos.cn address? Alternatively,
a Signed-off-by with the kernel.org address could be added.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
