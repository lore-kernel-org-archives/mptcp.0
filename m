Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662230;
	b=j0lp6mPqlGNO9w7mc+03ch9fjOR95OcckTkjT6RdhmaCCvbldqocBmmaKItCP5pryte0
	 TKV38Mwww7n0HrSvQwCBMZkxP4vuhfdtZJ7E89pvvZfBa48/p2dl8GjsK8UZKdchQOAr4
	 Fd4WulgzaJYn1BXSqY+T2KbSkii0i+ZT+cvi5p6am7rq9w/C8gKf4VjGCRRB3YFU++mNW
	 4A/zyZKmLMIL3xQF+LxM3j16/lajm5zna33WzIytDi+CdP/BzCfrbywST9mLEHXv19bxl
	 u1YfEOP9F2q8pE76P5Za9skptCNAwfmAoQySAw5ZLJ/sDJ1SdJNUqXBK4WneiSHoDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SVSlM0kVkK+U8KGuY/CAAVn6BszSu1zTKbs3rQz+epw=;
	b=P/pa8zXVNtbmQ1sHTX68f9MY2/8H2hd2i5wt7zu2ZOo8cKsNX4HrExPoQurphovMYJ/m
	 tXNBw0G4DZtm4QbX4vfS0yXa2QNXAyp9lJY5NxM59zXvhDbkYXQTGaSeRyaEwWE0kMZRK
	 nVUFK1Z464n4zdULzyhRIeLkc4WmgPzQMN9i2Yj3jSLWK6eFPgFhqxaov9hwwZdQL+ivv
	 OwN4yvgHgDMDshJuE8EjhWgEjtMJ58LQvD49eYWtiCADQt96N8jAyqmOIet85O0fghBm8
	 xvh/tbVksq7iaRB/peXNocaufrrd/kgJAXD1K8BmfewB4M8QKcLdfo95NDltqnUN0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV6J+Um5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36187606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 20:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV6J+Um5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B346B1F000DA;
	Wed, 30 Dec 2026 20:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798662229;
	bh=SVSlM0kVkK+U8KGuY/CAAVn6BszSu1zTKbs3rQz+epw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bV6J+Um5ZbeNchV21L1cJQasq5oBWyU4CtpeyFgRsH/iJe+85q7JFT3tu1TbCk6xj
	 4YBBnrV+GhuVMoibI+NLHisyqxmoeDl4ug/KOv3nA3Rg7sV5cdD/BWP+fcNdlgqkBF
	 O4cI3OTpxlPfKvFCU2pXPOdncNVU1IwoJ+lZsGOypt4PT7pCyELikhFKB0xryFtXiQ
	 pI5g0336ZvdVLy/Q0AGmsK7IyuZqEpzT/W3gbGPCsG34xZQzqecfweNbKAk8YZK6PP
	 XgDpPSQ+uQyQrYHrY1IixCZPV+ABHVbmUQ8tyWNNyQlM39EcwZ4rVG5Rge7bly+HyW
	 NnCnm1Lx2wVgA==
Message-ID: <sashiko-outbox-293291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests: mptcp: diag: Wait for all listeners
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?= <ricardo@marliere.net>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
References: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:23:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: missing Fixes trailer for commit f05d2283d111
--

commit ec0df225056640fa05a2a2f0169ef25e78d16b1f
Author: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

> selftests: mptcp: diag: Wait for all listeners
>
> The "many listener sockets" check starts 100 mptcp_connect servers in the
> background and only waits for the last port to listen before counting the
> listening sockets. The servers are independent processes, so the earlier
> ones are not guaranteed to be listening when the last one is. On a loaded
> or low-CPU machine, ss then reports fewer than 100 sockets and both "many
> listener sockets" subtests fail, e.g.:
>
>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
>
> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
> replaced a wait for each port with this wait for the last one, since
> listing all sockets once per port is slow enough on debug kernels for the
> listeners to reach their poll timeout.
>
> Instead, count the listening TCP sockets with one ss call every 100 ms
> until all servers are listening, for at most 10 seconds.
>
> This was reproduced in a VM with a single vCPU and CPU load, with 2
> failures in 10 runs. With the script and three busy loops pinned to a
> single CPU, the old check failed 1 of 5 runs and the new one passed 15 of
> 15.
>
> Signed-off-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

[Severity: Low]
This fixes a test race introduced when waiting for only the last listening
port.  Should this include:

  Fixes: f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-selftests-=
net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net?part=3D1
