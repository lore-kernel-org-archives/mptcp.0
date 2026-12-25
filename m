Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158458;
	b=n6EPkjSKaLmhSmM0gNJnTofxp6AFJWnq/hJ6vgaclQGDsKXhWXqac772+2l/xy4btmgV
	 i42rzkH30CG8FeAM/eENQUhXWVGRnIwkDI3yMqUg9aBhX2NgopaPjQzTwtvwHTdWDkm6L
	 0CSr/y8BIvAgwHABdjPwutF3IBS+xHWYXOyXOzmvJpeW6iP1BAEf6MARToWNvsqdRFEQ5
	 lK4dt8c36SIOCp1RbYV42+YJ+C/66nIvaxXEb8d7jkokulAX7rBYYrZGkkNP1W/VIxriT
	 83aGvr5VHuuU7XnYjFocrMP8lBBENJVM9RVKKXu5F6tvaMeHjWUNrG2/zVscCOvLATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158458;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/apjm6LpkKCsNwtEiqbD4bUoVHgCI28YtiELVrwT7iQ=;
	b=sjkRyMUQWEC92S0cas/DkiCmYo9y1722igCBNUFekIy/34QPQaiPOw8UW2yGD6va0FWK
	 BQSrLl0zC4ojPX5GMSOayZbrnbKesFxZfsh5h/+5b7nJubhZbjIGVyM2Gak07ed1Btzdc
	 M8S+mtyG88RWIn+7unAOE2koMRQQ0hXPzh9Fh1ca4EsVVoC0+q5iEdG1HH5UzKeWWKhUg
	 rnwnVOpLmHqco3puI7/SLpttWRF6Kk25TDSOVaFU/mhxEtGtzfakT/POTs448sI/+qtD4
	 /QH56b1EER4snn4xR4XBYWG7KDSm4l7gsktqAX05o2+c6Ynpw7rMC3souiAOQkkSdRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvhu64Tg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D4606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bvhu64Tg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC8491F000DA;
	Fri, 25 Dec 2026 00:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158458;
	bh=/apjm6LpkKCsNwtEiqbD4bUoVHgCI28YtiELVrwT7iQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bvhu64Tgc6ss21YbtCkymEi3yBlYkLBGFomO0wOIF6DyZTLJu+xTvTTbK4pzIJy9H
	 +jSV3mz5HojdST53RALlG10z1vnI92Cjw4Wbh981jLBfG+4s+LUAH8FoKR1oDBQ/ov
	 aMkZmTYeXSYzHpTROnzIvR8jXEO5mpM6bvoRamWGVkjPrUzeoqbdFWEWuViKba8g1p
	 4etn8FH68ItSxfCg2lxj6RE9TBgj2lYCY2VD56iC3kS6Y1DbI3wgJBD6WEklVA3FT6
	 Mn6zxofF2RQXZIBgiUWPy22fUQVEEAor8vA3vQ/x+jVejFAgpIVq6tSEl9MTDVwhos
	 Cf8ENsjYM3dCw==
Subject: Re: [PATCH mptcp-net mptcp-next v7 1/9] mptcp: pm: kernel: no endp
 used before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:37 +0000
Message-ID: <179815845743.3131.7653690924472870589@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-1-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-1-b2675bf64324@kernel.org>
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

- [Low] The new comment in mptcp_pm_nl_add_addr_received()
  (net/mptcp/pm_kernel.c:699), 'Not fully established: endpoints checked…

--

mptcp: pm: kernel: no endp used before fully estab

This commit makes the in-kernel path manager only echo an ADD_ADDR received
before the connection is fully established, without marking any endpoints as
used. On half-closed connections, the endpoint linked to the initial subflow
is still looked at, but no other endpoints are marked as used.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 5aa085009ecd9..939225eb8aed2 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -695,8 +695,19 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
>  	remote = msk->pm.remote;
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);
> +
> +	/* Not fully established: endpoints checked later, once it is */

[Severity: Low]
This isn't a runtime bug, but is this comment in
mptcp_pm_nl_add_addr_received() accurate for the C-flag case?

The later processing goes through:

mptcp_pm_nl_fully_established()
  mptcp_pm_create_subflow_or_signal_addr()

which skips the loop selecting the 'subflow' endpoints when the C-flag
conditions are met:

net/mptcp/pm_kernel.c:mptcp_pm_create_subflow_or_signal_addr() {
    ...
subflow:
	/* No need to try establishing subflows to remote id0 if not allowed */
	if (mptcp_pm_add_addr_c_flag_case(msk))
		goto exit;
    ...
}

With the early return, local_addr_used is no longer incremented beforehand,
so mptcp_pm_add_addr_c_flag_case() can still be true at that point. Only the
endpoint linked to the initial subflow and the 'signal' endpoints are then
handled there.

In the C-flag case, the 'subflow' endpoints are selected from
fill_local_addresses_vec(), which is only called from
mptcp_pm_nl_add_addr_received(). Doesn't that mean they are not checked again
unless another ADD_ADDR is received?

In the other cases, the later path does look at the 'subflow' endpoints, but
it doesn't use the address that was just announced and echoed.

Could the comment say what is really deferred, and that this ADD_ADDR is
echoed but not used to create subflows?

> +	if (!READ_ONCE(msk->fully_established)) {
> +		WRITE_ONCE(msk->pm.work_pending, true);
> +		return;
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
