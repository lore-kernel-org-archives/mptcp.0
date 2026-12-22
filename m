Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902189;
	b=f59v0mvk2w8L2DX0DFwNzGlM78sRkz5Hro526WdiJkntjhkanSrxtv433zUTRkJZlYp1
	 V5zCY5P/AnXRgcHretLPlNArrtmQYoUgNiM+MzB8D4oGEBz2syO3Oyy/cF8/HmidbHGEz
	 lwd9jCgg1RnEWPdmr3PAxsjgdsQW5aGm5Uc9ZlgE5gmbrFDsRQG+4/5v17qZjnIU4nEhX
	 hdbUpZNmxGiF25Y7RlxNCRrJKXZwVQWmT+I4BoI1tgaAOqKfmgKWZdMeUNeQyu8NUPeNd
	 v433fgkmheKdMyZgF1e48onZwc93uTgdC2sARa5FaP21E7mRkWXiYEWhUZNtZgeM/Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902189;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tR5ObCKd8litKXfj0PiOYITrcE9jETxUuCDV3Np888g=;
	b=Aux7iv3xrjpLv4wPrY/nQoYF0vK7m36x5IlKB9w62qfXm6DglDxbSWUKfMoYdIdEIRBP
	 LcEbZIugc4Jw3n7YCTNIQ+yRN06GmhmdcG1M+KQyPmHRo2ZhCBHQHgMkYTLRP1z8ZeaVk
	 KcxzsNWZD8inas559yFsPztc35+RnkLe9wTAtgVe84NtNq8l8kyo+R2QjAseU+ITkRy24
	 /hJjfuzM4pml7WK9yIKEIL659/K3628n3RsrlCH7p6kuYpgCeLlH62zyyOVSpxRHy/CBY
	 D01W9OSJ6wX02po+TiZQE4vBDiLMP/0VAfcoRoyv3IhpvK+iIhgQmLLjwR6n+3tFhwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="heZDrMe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B013606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 01:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heZDrMe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28511F000D9;
	Tue, 22 Dec 2026 01:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902188;
	bh=tR5ObCKd8litKXfj0PiOYITrcE9jETxUuCDV3Np888g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=heZDrMe/RGPoyfWg18aPsv8eD8Nlq+6dyLrmEw2irjTDQQwWB6LzrgidCepnQk1Od
	 QVuWlaoVlOyqLJFBTHudfcVgkisjmy5n4xCW+iwc/q9BdF+BXUtEDFStdPxfxy7QOX
	 Br7FlT8q7QR+Sne53zHVekcKeewr+t4HOXtNOxKBPAvVwxKps5m7lMJB5/Yp5LHiG9
	 ejMUFzPdVvgynJFgFgFF+aRFCxSTk4MGnbB+oK0g1JhOW5dwTOOXCFQB/MaQaAiXqh
	 0pDo+18GL7dXVm21atpdAZGwS7WUiDMdjrQxV/3/YgyBfr5O1lJsPaq+YRMHdOshxV
	 Tn8sUBUV9iTHQ==
Subject: Re: [PATCH mptcp-net mptcp-next v5 1/7] mptcp: pm: kernel: no endp
 used before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Tue, 22 Dec 2026 01:16:28 +0000
Message-ID: <179790218819.3131.8842917659751149354@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-1-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-1-cfe29618da22@kernel.org>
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

- [Low] In mptcp_pm_nl_add_addr_received() (net/mptcp/pm_kernel.c), the
  new guard only tests READ_ONCE(msk->fully_established).

--

mptcp: pm: kernel: no endp used before fully estab

An ADD_ADDR can arrive out of order before the MPTCP connection is fully
established. Before this patch, the in-kernel PM marked some endpoints as
used even though it could not create subflows yet. The patch now only
sends the ADD_ADDR echo in that case, and skips endpoint accounting and
subflow creation.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..95810e835b6fb 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -675,6 +675,11 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	remote = msk->pm.remote;
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);
> +
> +	/* No subflows can be created yet: don't mark endpoints as used */
> +	if (!READ_ONCE(msk->fully_established))
> +		return;

[Severity: Low]
Should this use mptcp_is_fully_established(sk) instead of only testing
msk->fully_established?

The check that actually gates subflow creation is stricter. In
__mptcp_subflow_connect():

	/* The userspace PM sent the request too early? */
	if (!mptcp_is_fully_established(sk))
		goto err_out;

and mptcp_is_fully_established() also requires TCP_ESTABLISHED:

	return inet_sk_state_load(sk) == TCP_ESTABLISHED &&
	       READ_ONCE(mptcp_sk(sk)->fully_established);

The other in-kernel PM path that marks endpoints as used,
mptcp_pm_create_subflow_or_signal_addr(), already uses the stricter
predicate:

	mptcp_mpc_endpoint_setup(msk);
	if (!mptcp_is_fully_established(sk))
		return;

msk->fully_established stays true after the msk moves to CLOSE_WAIT,
FIN_WAIT1/2, CLOSING or LAST_ACK. An incoming ADD_ADDR is still processed
in those states, because mptcp_worker() only skips TCP_CLOSE and
TCP_LISTEN before calling mptcp_pm_worker():

mptcp_incoming_options()
  mptcp_pm_add_addr_received()
    mptcp_pm_schedule_work()
      mptcp_worker()
        mptcp_pm_worker()
          mptcp_pm_nl_add_addr_received()

So on a half-closed msk the new guard passes and fill_local_addresses_vec()
still runs. Depending on the configuration, fill_local_addresses_vec_c_flag(),
fill_local_laminar_endp() or the fullmesh helper then clears bits in
msk->pm.id_avail_bitmap and increments msk->pm.local_addr_used.

Every following __mptcp_subflow_connect() call then fails with -ENOTCONN.
Its err_out path only rolls back extra_subflows, not the bitmap or
local_addr_used.

Doesn't that leave endpoints marked as used while no subflow can be
created, which is the case the new comment says it avoids?

The practical effect looks limited to per-msk PM accounting, which shows
up as mptcpi_local_addr_used through MPTCP_INFO / diag. A half-closed msk
never returns to TCP_ESTABLISHED, so it could not have used those
endpoints later anyway.

Using mptcp_is_fully_established(sk) here would still cover the
out-of-order case from the commit message. It would also make this path
consistent with __mptcp_subflow_connect() and
mptcp_pm_create_subflow_or_signal_addr().

> +
>  	mptcp_mpc_endpoint_setup(msk);
>  
>  	if (has_subflow_daddr(msk, &remote))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22%40kernel.org
