Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902190;
	b=R2p8zOTg3Tm3WBftovum6E4uYfAT8qDXOOeXrEIaWq8c4JN0JWhBwelqXBHKFXQbp0IN
	 2KbI5b4w+oN2pjlSyZj+cd1qkMTVmkl5Vzc2n30glAMut9IUpyw+1c2R+JqX6sXVvMSvI
	 oOhqiyZGHJejiyLat1mh6vRR92NMjGuK1InTQqu+2y9tEqEOSd03ZqXGBh2Iizd7RpmO8
	 iopytTx7vTDY/Gt3QvzUU2a475FiUfQuH9hjym2n8epF/D+7f0H6zBiINlsraLBWz2chf
	 YofYtaOAJQLi8EqV6pGRf8n2ylbrNPih3LwVpFh0u1qOKmHHSpiJUN7ZzpAcrN+SmlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902190;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UGCmOvC9TDZrfj6SQ4p+H7O+Rn5tTRrc073F0gbkECI=;
	b=rXAOV2SAo9KKRpPe+/lKBozUhhUZ4Pr9Da87p8XiHbcw7QanuP3ZGAuSzmCfE8/hWHmJ
	 Ea4FQrGtkdMMTfzuXuOiHp1YaIcHQsdu2ocTk1c5cUeKpyj1b8TzylP7rdf3ynb8UDT6U
	 dcR130WrKKK+1RtlpQeDwguEpR4b+Rcekf7qLISOBo0xd8O4IzfdsSLGN9OYf/K2LkEu4
	 C0Nte2BVctExf9Bp1Iq2ybOrcISsDZDE0Rxbswvy3F60LbD5WF7SNPZOjlBqnUw6wi/uJ
	 E/71Wv5wsn5SKaWerT8FSkFJFTP7stQccOi8GXviRbqBMTgjvacTgwymQhzDGXOiKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNEf9X3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0629606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 01:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNEf9X3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5061F000D9;
	Tue, 22 Dec 2026 01:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902189;
	bh=UGCmOvC9TDZrfj6SQ4p+H7O+Rn5tTRrc073F0gbkECI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BNEf9X3y9EzEKHvYk4BM1PVD4keuaN/LKUwWdGXkl71fkdYq+G0RRhZfjGVEkDMbQ
	 +X+VHOtC/xaFGV+umKRWxMMxOh4t4SoJzwWC77d5Iaz9UZASzdka84/D8d2NHzhVnw
	 jp/yG2chQO9vshT+evcjcx8ZeFYB8c4aVhypiji8xPcxpetlu4KFfrN7F432glJ3iq
	 Zn8Vn5vsY/Up25ob3QoKYifBSmfCtv9ksR1IswtYzwEyFl9jYrpIcqc6bpzHc34qBq
	 fW4a4PpVHNnda7XBNHScY/tZJhfeGWG+E/ByR3leWzAmoMoL4lTfBLsHBSN/gr+riR
	 7LUiF77xYSUAw==
Subject: Re: [PATCH mptcp-next v5 2/7] mptcp: no longer fully_established
 after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Tue, 22 Dec 2026 01:16:29 +0000
Message-ID: <179790218911.3131.17337501164722521229@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-2-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-2-cfe29618da22@kernel.org>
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

- [Low] A comment in mptcp_pm_nl_add_addr_received()
  (net/mptcp/pm_kernel.c) is now inaccurate.

--

mptcp: no longer fully_established after a fallback

After a fallback, __mptcp_try_fallback() now also clears
msk->fully_established. Some operations can then bail out early, e.g. in
the PM or when an MP_JOIN is received. The comments above the
mptcp_is_fully_established() checks in mptcp_finish_join() and
__mptcp_subflow_connect() are updated to mention the fallback case.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..963e4b842cd69 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
>  		return false;
>  	}
>  
> +	WRITE_ONCE(msk->fully_established, false);

[Severity: Low]
This isn't a bug, but should the comment in
mptcp_pm_nl_add_addr_received() in net/mptcp/pm_kernel.c be updated as
well? It still describes only the "too early" case:

net/mptcp/pm_kernel.c:mptcp_pm_nl_add_addr_received() {
    ...
	/* No subflows can be created yet: don't mark endpoints as used */
	if (!READ_ONCE(msk->fully_established))
		return;

	mptcp_mpc_endpoint_setup(msk);
    ...
}

With this write, the check also fires after a fallback. Nothing sets
fully_established back to true afterwards, so the "yet" here can now be
permanent.

This patch updates the matching comments in mptcp_finish_join() and
__mptcp_subflow_connect() to say "or after a fallback", but this third
site was not changed. The comment comes from the earlier patch in this
series, "mptcp: pm: kernel: no endp used before fully estab".

A related observation: mptcp_pm_create_subflow_or_signal_addr() calls
mptcp_mpc_endpoint_setup() before its fully established check:

net/mptcp/pm_kernel.c:mptcp_pm_create_subflow_or_signal_addr() {
    ...
	mptcp_mpc_endpoint_setup(msk);
	if (!mptcp_is_fully_established(sk))
		return;
    ...
}

After a fallback, the two in-kernel PM paths therefore handle the MPC
endpoint accounting differently. No new subflows can be created at that
point anyway, so I could not find a visible effect from this. Is the
difference intended?

>  	msk->allow_subflows = false;
>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22%40kernel.org
