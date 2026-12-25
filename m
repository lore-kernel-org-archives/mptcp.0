Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202790;
	b=J72XYwDYgGpFrhgGGH5tTI7ie5I0gtenyC3OlimSD7NZzQIegSdnPRYQkDCqubculThO
	 vrkiFJbz3jaseIgbwZgaueJEVvTKXtgnsslKfiMTQvUvmw3/1ZvtCwCLYF//G6IZ6AqfX
	 In27on8+adrW8LHaXa6fwyDCe+VEoWX6s4JFO6IN3xL3rP0Bu+k0rv5exaLXPskh3QbDj
	 4VUQyBxTxxYcRdr2nZcMYtEJc1/E4dUP7KMx9bxYU+5CJiKHB2KT1ntyqPZcKadJZN9n5
	 7TehWKogC12j4RxC3OQ7SYvVuS9EVM1cq2hizWwWQZQAi2/mPfMR3yMYb71s7sIybNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LaFhPNPqPJMD+upJMIQGIuOwlwXtTPn4S7YYJxGv+8U=;
	b=V6f5KWLszyfGxoHAnE2gN2lIZbC5emgzyKdO7EsUkgt6O3QFXmQ/SgBo58jXJZe3J3jZ
	 g57QH+dRoG/1RKKuq6u1woD+yoQS1y+FZnp2lnsIeB/gcUhV/VmHX4GHcgpCyMZEPnxA0
	 y6lfhVlktiTo/gO+Vmy1dsPcs6PvKzgN3ZigFnojLcHIIXtyMaKSQ7aO4mp/D4CB1rgja
	 rv+mRouZj7a3WDgcGhXGsdNivWafkqDaIZH1Cv3WuOIVsdMsc4LcSQzG8doVAVoO8BuM+
	 FEnZWE3MfWW7+b+3aiGJeo886qBuPx24AqtHGTdVKIBFsM1veb4lU27QterOYJSeETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTFyEEgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10D6606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTFyEEgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584F71F000D9;
	Fri, 25 Dec 2026 12:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798202789;
	bh=LaFhPNPqPJMD+upJMIQGIuOwlwXtTPn4S7YYJxGv+8U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jTFyEEguBhgcEtPAwshbwIEaAORuiDeQaIgNtf2+Wt0kO20TXnCb9fNrYVshm4tZq
	 fTaJVVM+JHgUbLZIxmmgzPGwmO31O8Tg+MMGipEQUD4Wbkk9RMccyCNNSq+KEBukp3
	 5H37Rm04J2+VK2exLwl2y8NZau78Vm6mh4qp2r+F+vWEmsKcFqp4JJEmZzvMIltQuC
	 fB3a/t/ApSef55o8k2G2ib4UY+aaqAloVKpHMHiKpG2Blvaa1HwFhFNWpiKB5ANvBR
	 WHuLAjI/zgO8+TK4zH8+uuh4hNjNyyNSTDvNezAc+IyIsTEgmpX0frTQoi0wKWltvm
	 2VpIogJduZvpA==
Message-ID: <sashiko-outbox-288255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v3 15/19] mptcp: pm: tolerate extra_subflows
 reset on disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-15-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
 <20261225-mptcp-cmason-fixes-extract1-v3-15-1a7bf2a84b41@kernel.org>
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
Date: Fri, 25 Dec 2026 12:46:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: duplicate extra_subflows guard in
  mptcp_pm_subflow_check_next()
--

commit d104a308d8aba01fbf68205b0f66ddad3d0c0a88
Author: Tao Cui <cuitao@kylinos.cn>

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on extra_subflows underflow
with clamped decrements and rate-limited warnings (skipping the warning in
TCP_CLOSE), and takes the msk socket lock before accounting the subflow in
mptcp_pm_nl_subflow_create_doit().

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 765a8f579a1f4..96cc74bda8c8b 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -666,8 +666,11 @@ void mptcp_pm_subflow_check_next(struct mptcp_sock *=
msk,
>  	if (mptcp_pm_is_userspace(msk)) {
>  		if (update_subflows) {
>  			spin_lock_bh(&pm->lock);
> -			if (!WARN_ON_ONCE(pm->extra_subflows =3D=3D 0))
> +			if (likely(pm->extra_subflows))
>  				pm->extra_subflows--;
> +			else
> +				pr_warn_ratelimited("extra_subflows underflow, msk=3D%p\n",
> +						    msk);
>  			spin_unlock_bh(&pm->lock);
>  		}
>  		return;

[Severity: Low]
Can this branch call mptcp_pm_close_subflow(msk) instead of open-coding
the extra_subflows check, decrement, and pr_warn_ratelimited()?

Now that commit "mptcp: pm: userspace: don't set accept_subflow" guards
the accept_subflow write in __mptcp_pm_close_subflow() with
mptcp_pm_is_kernel(msk), mptcp_pm_close_subflow() is safe for userspace
PM sockets and would also keep the TCP_CLOSE warning suppression
consistent with the kernel PM path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-mptcp-cmas=
on-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org?part=3D15
